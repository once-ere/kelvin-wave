//! rustSolveIt has two useful entry points. Compare their *entire* output,
//! including function definitions, before trusting the numerical comparisons.
use crate::Study;
use serde_json::{Value, json};
use std::{
    fs,
    path::{Path, PathBuf},
    process::Command,
};

// Jupyter owns the Python process that connects to the Rust engine. The
// upstream module starts IPKernelApp and returns after the event loop stops.
// Finish normal socket cleanup *before* Python finalization. This gives the
// kernel's messaging threads a live interpreter while they stop and join.
// The same bound method was registered at startup. Unregister it only after
// a normal return, so errors during startup still have the fallback handler.
// The argument to Python's -c runs the pinned module, never notebook text.
const POSIM_KERNEL: &str = "import atexit, runpy
from ipykernel.kernelapp import IPKernelApp
runpy.run_module('posim_kernel', run_name='__main__')
app = IPKernelApp.instance()
atexit.unregister(app.close)
app.close()";

fn local_kernel_spec(mut spec: Value, windows: bool) -> Value {
    // Keep the upstream interpreter (python or python3), the connection
    // file and every trailing argument. Only wrap the pinned module.
    let args = spec["argv"].as_array_mut().expect("kernel command");
    assert_eq!(
        args.get(1..3),
        Some([json!("-m"), json!("posim_kernel")].as_slice()),
        "review the upstream kernel entry point"
    );
    args[1] = json!("-c");
    args[2] = json!(POSIM_KERNEL);
    if windows {
        // Windows ipykernel rejects a message interrupt during shutdown.
        spec["interrupt_mode"] = json!("signal");
    }
    spec
}

#[test]
fn windows_wraps_only_the_pinned_module_and_selects_signal() {
    let original = json!({
        "argv": ["python", "-m", "posim_kernel", "-f", "{connection_file}"],
        "display_name": "posim (physical_object)",
        "language": "posim",
        "interrupt_mode": "message"
    });
    let mut expected = original.clone();
    expected["argv"] = json!(["python", "-c", POSIM_KERNEL, "-f", "{connection_file}"]);
    expected["interrupt_mode"] = json!("signal");
    assert_eq!(local_kernel_spec(original, true), expected);
}

#[test]
fn unix_closes_sockets_explicitly_without_changing_the_interrupt_mode() {
    let spec = json!({
        "argv": ["python3", "-m", "posim_kernel", "-f", "{connection_file}", "--debug"],
        "interrupt_mode": "message",
        "language": "posim"
    });
    let mut expected = spec.clone();
    expected["argv"][1] = json!("-c");
    expected["argv"][2] = json!(POSIM_KERNEL);
    assert_eq!(local_kernel_spec(spec, false), expected);
}

#[test]
#[should_panic(expected = "review the upstream kernel entry point")]
fn never_redirect_an_unrecognized_kernel() {
    local_kernel_spec(json!({"argv":["python", "-m", "another_kernel"]}), true);
}

// A successful nbconvert exit alone missed a native crash in its child.
fn kernel_failed(stderr: &str) -> bool {
    stderr.lines().any(|line| {
        line.contains("Assertion failed:")
            || line.contains("Fatal Python error:")
            || line.contains("Windows fatal exception:")
            || line.contains("Exception ignored in atexit callback")
            || line.contains("Traceback (most recent call last)")
            || line.contains("zmq.error.ZMQError:")
    })
}

#[test]
fn reject_shutdown_failures_even_after_the_last_answer() {
    assert!(kernel_failed(
        "Converting notebook\nAssertion failed: Socket operation on non-socket [10038]"
    ));
    assert!(kernel_failed("Fatal Python error: Aborted"));
    assert!(kernel_failed(
        "Exception ignored in atexit callback: cleanup"
    ));
    assert!(kernel_failed("zmq.error.ZMQError: socket closed"));
    assert!(kernel_failed("Traceback (most recent call last):"));
    assert!(!kernel_failed("[NbConvertApp] Converting notebook"));
}

// Both ways of running the lesson must use the same local engine. A program
// called posim elsewhere on the machine might implement another grammar.
fn engine(root: &Path) -> PathBuf {
    let path = root
        .ancestors()
        .nth(2)
        .expect("expected <lesson>/rust")
        .join(".upstream/target/release")
        .join(format!("posim{}", std::env::consts::EXE_SUFFIX));
    assert!(
        path.is_file(),
        "Build posim first. Expected {}",
        path.display()
    );
    path
}

fn jupyter(root: &Path, module: &str) -> Command {
    let upstream = root.ancestors().nth(2).unwrap().join(".upstream");
    let local = root.join("target/jupyter");
    let kernel = local.join("kernels/posim");
    fs::create_dir_all(&kernel).unwrap();
    let source = fs::read(upstream.join("jupyter/kernelspec/kernel.json")).unwrap();
    let spec = local_kernel_spec(serde_json::from_slice(&source).unwrap(), cfg!(windows));
    fs::write(
        kernel.join("kernel.json"),
        serde_json::to_vec_pretty(&spec).unwrap(),
    )
    .unwrap();
    // The two Unix kernels use python3 in the activated virtual environment.
    // Keep the Windows launcher and its shutdown handling unchanged.
    let mut cmd = Command::new(if cfg!(windows) { "python" } else { "python3" });
    cmd.args(["-m", module])
        .env("JUPYTER_PATH", &local)
        .env("JUPYTER_RUNTIME_DIR", local.join("runtime"))
        .env("IPYTHONDIR", local.join("ipython"))
        .env("PYTHONPATH", upstream.join("jupyter"))
        .env("POSIM_BIN", engine(root))
        .env("PYTHONUTF8", "1");
    cmd
}

pub fn lab(root: &Path) {
    // JupyterLab remembers the layout and open tabs, even across unrelated
    // projects on the same localhost port. Keep this lesson's workspace local.
    let workspace = root.join("target/jupyter/workspaces");
    fs::create_dir_all(&workspace).unwrap();
    assert!(
        jupyter(root, "jupyterlab")
            .arg(format!("--LabApp.workspaces_dir={}", workspace.display()))
            .arg("lesson.ipynb")
            .status()
            .unwrap()
            .success()
    );
}

// Jupyter saves multiline fields as arrays of lines. The notebook standard
// also permits single strings. Compare their text, preserving every newline.
fn multiline(value: &Value) -> String {
    match value {
        Value::String(s) => s.clone(),
        Value::Array(lines) => lines
            .iter()
            .map(|line| line.as_str().expect("expected a line of notebook text"))
            .collect(),
        _ => panic!("missing notebook text or output"),
    }
}

// Check the lesson rather than Jupyter's indentation, timing data or session
// counters. Keep every source and every displayed number in the comparison.
fn read_saved(mut saved: Value) -> Value {
    assert_eq!(
        saved["metadata"]["kernelspec"]["name"], "posim",
        "select the posim kernel"
    );
    assert_eq!(saved["nbformat"], 4);
    saved["metadata"]["language_info"]
        .as_object_mut()
        .unwrap()
        .remove("mimetype");
    let mut count = 0;
    for cell in saved["cells"]
        .as_array_mut()
        .expect("missing notebook cells")
    {
        cell["source"] = json!(multiline(&cell["source"]));
        cell["metadata"]
            .as_object_mut()
            .unwrap()
            .remove("execution");
        if cell["cell_type"] == "code" {
            count += 1;
            assert!(
                cell["execution_count"].is_number(),
                "Run All Cells and save before checking"
            );
            cell["execution_count"] = json!(count);
            for output in cell["outputs"].as_array_mut().unwrap() {
                assert_eq!(
                    output["output_type"], "execute_result",
                    "unexpected notebook output"
                );
                output["execution_count"] = json!(count);
                output["data"]["text/plain"] = json!(multiline(&output["data"]["text/plain"]));
            }
        }
    }
    saved
}

pub fn canonical_saved(data: &[u8]) -> String {
    let saved = read_saved(serde_json::from_slice(data).expect("invalid notebook JSON"));
    serde_json::to_string_pretty(&saved).unwrap() + "\n"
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
    let stderr = String::from_utf8_lossy(&result.stderr);
    assert!(
        result.status.success() && !kernel_failed(&stderr),
        "{stderr}"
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
            let value = multiline(&output["data"]["text/plain"]);
            let mut item = output.clone();
            item["data"]["text/plain"] = json!(value);
            cell["outputs"].as_array_mut().unwrap().push(item);
        }
    }
}

pub fn verify(
    root: &Path,
    study: &Study,
    guide: &str,
    build: bool,
    live: bool,
    publish: &impl Fn(&str, &str),
) {
    let name = root
        .parent()
        .unwrap()
        .file_name()
        .unwrap()
        .to_str()
        .unwrap();
    let intro = guide.replace("@project@", name);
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
    // Keep each major section in its own cell. Splitting only at a level-two
    // heading keeps derivations, their equations and their diagrams together.
    let sections = |text: &str| -> Vec<String> {
        text.split("\n## ")
            .enumerate()
            .filter_map(|(i, part)| {
                if part.trim().is_empty() {
                    None
                } else if i == 0 {
                    Some(part.to_owned())
                } else {
                    Some(format!("## {part}"))
                }
            })
            .collect()
    };
    for (i, part) in study.chapter.split("```posim\n").enumerate() {
        if i == 0 {
            for section in sections(part) {
                add(false, &section);
            }
            continue;
        }
        let (code, explanation) = part.split_once("\n```").unwrap();
        add(true, code);
        for section in sections(explanation) {
            add(false, &section);
        }
    }
    publish("lesson.posim", &script);
    let out = Command::new(engine(root))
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
        let saved = read_saved(serde_json::from_slice(&fs::read("lesson.ipynb").unwrap()).unwrap());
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

#[test]
fn saved_lines_and_repeated_execution_keep_the_same_display() {
    let saved = json!({"nbformat":4,"metadata":{"kernelspec":{"name":"posim"},"language_info":{"mimetype":"text/plain"}},
        "cells":[{"metadata":{"execution":{}},"cell_type":"code","source":["let n = 2\n","n"],"execution_count":4,
        "outputs":[{"output_type":"execute_result","execution_count":4,"data":{"text/plain":["2"]}}]}]});
    let book = read_saved(saved);
    assert_eq!(book["cells"][0]["source"], "let n = 2\nn");
    assert_eq!(book["cells"][0]["execution_count"], 1);
    assert_eq!(book["cells"][0]["outputs"][0]["data"]["text/plain"], "2");
    assert_eq!(multiline(&json!("text")), "text");
}
