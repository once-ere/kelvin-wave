//! rustSolveIt has two useful entry points. Compare their *entire* output,
//! including function definitions, before trusting the numerical comparisons.
use crate::Study;
use serde_json::{Value, json};
use std::{fs, path::Path, process::Command};

fn jupyter(root: &Path, module: &str) -> Command {
    let upstream = root.parent().unwrap().join(".upstream");
    let local = root.join("target/jupyter");
    let kernel = local.join("kernels/posim");
    fs::create_dir_all(&kernel).unwrap();
    fs::copy(
        upstream.join("jupyter/kernelspec/kernel.json"),
        kernel.join("kernel.json"),
    )
    .unwrap();
    let mut cmd = Command::new("python");
    cmd.args(["-m", module])
        .env("JUPYTER_PATH", &local)
        .env("JUPYTER_RUNTIME_DIR", local.join("runtime"))
        .env("IPYTHONDIR", local.join("ipython"))
        .env("PYTHONPATH", upstream.join("jupyter"))
        .env("POSIM_BIN", upstream.join("target/release/posim.exe"))
        .env("PYTHONUTF8", "1");
    cmd
}

pub fn lab(root: &Path) {
    assert!(
        jupyter(root, "jupyterlab")
            .arg("lesson.ipynb")
            .status()
            .unwrap()
            .success()
    );
}

fn execute(root: &Path, book: &mut Value) {
    let path = root.join("target/input.ipynb");
    fs::create_dir_all(root.join("target")).unwrap();
    fs::write(&path, book.to_string()).unwrap();
    let result = jupyter(root, "nbconvert")
        .args([
            "--to",
            "notebook",
            "--execute",
            "--stdout",
            "--ExecutePreprocessor.timeout=90",
            "--ExecutePreprocessor.record_timing=False",
        ])
        .arg(path)
        .output()
        .expect("install JupyterLab in the active Python environment");
    assert!(
        result.status.success(),
        "{}",
        String::from_utf8_lossy(&result.stderr)
    );
    let actual: Value = serde_json::from_slice(&result.stdout).expect("executed notebook");
    let cells = book["cells"].as_array_mut().unwrap();
    assert_eq!(actual["cells"].as_array().unwrap().len(), cells.len());
    for (index, cell) in cells.iter_mut().enumerate() {
        if cell["cell_type"] != "code" {
            continue;
        }
        let new = &actual["cells"][index];
        assert!(new["execution_count"].is_number());
        cell["execution_count"] = new["execution_count"].clone();
        // Normalize multiline strings and discard variable timing metadata.
        for output in new["outputs"].as_array().unwrap() {
            assert_eq!(
                output["output_type"], "execute_result",
                "unexpected kernel message {output}"
            );
            let plain = &output["data"]["text/plain"];
            let value = match plain {
                Value::String(s) => s.clone(),
                Value::Array(lines) => lines.iter().map(|l| l.as_str().unwrap()).collect(),
                _ => panic!("no text output"),
            };
            let mut item = output.clone();
            item["data"]["text/plain"] = json!(value);
            cell["outputs"].as_array_mut().unwrap().push(item);
        }
    }
}

pub fn verify(root: &Path, study: &Study, build: bool, live: bool, publish: &impl Fn(&str, &str)) {
    let name = root.file_name().unwrap().to_str().unwrap();
    let intro = include_str!("../start.md").replace("@project@", name);
    let mut cells = Vec::new();
    let mut script = String::new();
    let mut add = |code: bool, s: &str| {
        let id = format!("cell-{:02}", cells.len() + 1);
        let mut cell = json!({"cell_type":if code {"code"} else {"markdown"},
            "metadata":{},"id":id,"source":s.trim()});
        if code {
            cell["execution_count"] = Value::Null;
            cell["outputs"] = json!([]);
            script += s.trim();
            script.push('\n');
        }
        cells.push(cell);
    };
    add(false, &intro);
    // Each posim fence is a runnable Jupyter cell. Everything surrounding
    // it stays Markdown, so equations and attribution travel with the code.
    for (i, part) in study.chapter.split("```posim\n").enumerate() {
        if i == 0 {
            add(false, part);
            continue;
        }
        let (code, explanation) = part.split_once("\n```").unwrap();
        add(true, code);
        add(false, explanation);
    }
    publish("lesson.posim", &script);
    let out = Command::new("../.upstream/target/release/posim.exe")
        .args(["--script", "lesson.posim"])
        .output()
        .expect("build posim first");
    let transcript = String::from_utf8(out.stdout).unwrap().replace("\r\n", "\n");
    assert!(
        out.status.success() && !transcript.contains("Err["),
        "{transcript}"
    );
    publish("verification/transcript.txt", &transcript);
    let replies: Vec<_> = transcript
        .lines()
        .filter(|s| s.starts_with("Out["))
        .map(|s| s.split_once("]= ").unwrap().1)
        .collect();
    let mut book = json!({"nbformat":4,"nbformat_minor":5,"cells":cells,
        "metadata":{"kernelspec":{"display_name":"posim (physical_object)","name":"posim","language":"posim"},
        "language_info":{"name":"posim","file_extension":".posim"},"posim":{"pairs_with":"lesson.posim"}}});
    if live {
        execute(root, &mut book);
    } else {
        let saved: Value = serde_json::from_slice(&fs::read("lesson.ipynb").unwrap()).unwrap();
        for (i, cell) in book["cells"].as_array_mut().unwrap().iter_mut().enumerate() {
            if cell["cell_type"] == "code" {
                for key in ["execution_count", "outputs"] {
                    cell[key] = saved["cells"][i][key].clone();
                }
            }
        }
    }
    let displays: Vec<_> = book["cells"]
        .as_array()
        .unwrap()
        .iter()
        .filter_map(|cell| cell["outputs"].as_array())
        .flatten()
        .map(|v| v["data"]["text/plain"].as_str().unwrap())
        .collect();
    assert_eq!(displays, replies, "posim script versus notebook");
    let numeric: Vec<f64> = replies.iter().filter_map(|v| v.parse().ok()).collect();
    assert_eq!(numeric.len(), study.results.len(), "{transcript}");
    let mut comparisons = String::from("quantity,posim,rust,absolute_difference\n");
    for ((label, reference), value) in study.results.iter().zip(numeric) {
        let error = (reference - value).abs();
        assert!(
            error <= 1e-15 + 1e-10 * reference.abs(),
            "{label} {value} vs {reference}"
        );
        comparisons += &format!("{label},{value:.12e},{reference:.12e},{error:.4e}\n");
    }
    publish("verification/comparisons.csv", &comparisons);
    publish(
        "lesson.ipynb",
        &(serde_json::to_string_pretty(&book).unwrap() + "\n"),
    );
    println!(
        "{} posim outputs match the {} notebook",
        replies.len(),
        if build || live {
            "freshly executed"
        } else {
            "saved"
        }
    );
}
