//! Checks of the published files that run without Jupyter or the simulator.
//! Run these with Cargo inside support. Model-specific physics tests live
//! in the numbered projects and can be run separately.
use resvg::tiny_skia::Pixmap;
use serde_json::Value;
use sha2::{Digest, Sha256};
use std::{
    fs,
    path::{Path, PathBuf},
};

fn studies() -> Vec<PathBuf> {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).parent().unwrap();
    [
        "01-shallow-water",
        "02-baroclinic-ocean",
        "03-rotating-channel",
        "04-equatorial-topology",
        "05-warming-climate",
        "06-fjords-lakes",
    ]
    .map(|name| root.join(name).join("rust"))
    .into()
}

#[test]
fn published_files_match_their_fingerprints() {
    for dir in studies() {
        let sums = fs::read_to_string(dir.join("verification/SHA256SUMS")).unwrap();
        let mut names = std::collections::HashSet::new();
        for line in sums.lines() {
            let (hash, name) = line.split_once("  ").unwrap();
            assert!(names.insert(name), "duplicate entry for {name}");
            let mut data = fs::read(dir.join(name)).unwrap();
            // Validate source and results even after a normal JupyterLab save.
            if name == "lesson.ipynb" {
                data = kelvin_support::canonical_saved(&data).into_bytes();
            }
            assert_eq!(
                hash,
                format!("{:x}", Sha256::digest(&data)),
                "{} / {name}",
                dir.display()
            );
        }
        for name in [
            "lesson.ipynb",
            "lesson.posim",
            "calculations/experiment.csv",
            "claims/README.md",
            "hypotheses/README.md",
            "src/geometry.svg",
            "src/balance.svg",
            "src/profiles.rs",
            "calculations/profiles.csv",
            "figures/geometry.png",
            "figures/balance.png",
            "graphs/profiles.png",
            "videos/profiles.webm",
            "videos/wave.webm",
            "figures/field.png",
            "graphs/comparison.png",
            "tests/physics.rs",
        ] {
            assert!(names.contains(name), "missing checksum for {name}");
        }
    }
}

#[test]
fn instructions_precede_executed_cells_and_all_displays_are_saved() {
    for dir in studies() {
        let book: Value = serde_json::from_str(&kelvin_support::canonical_saved(
            &fs::read(dir.join("lesson.ipynb")).unwrap(),
        ))
        .unwrap();
        assert_eq!(book["metadata"]["kernelspec"]["name"], "posim");
        assert_eq!(book["nbformat"], 4);
        let cells = book["cells"].as_array().unwrap();
        let intro = cells[0]["source"].as_str().unwrap();
        let lesson = dir.parent().unwrap().file_name().unwrap().to_str().unwrap();
        assert_eq!(
            intro,
            include_str!("../start.md")
                .replace("@project@", lesson)
                .trim()
        );
        // Verify the reader's actual sequence in the notebook, independently
        // of the Markdown file from which it was generated.
        let first = |prefix: &str| {
            cells
                .iter()
                .position(|c| c["source"].as_str().unwrap().starts_with(prefix))
                .unwrap()
        };
        let expert = first("## Expert treatment");
        let student = first("## High-school treatment");
        let example = first("## Worked calculations");
        assert!(0 < expert && expert < student && student < example);
        let code_start = cells.iter().position(|c| c["cell_type"] == "code").unwrap();
        assert!(example < code_start);
        let pictures: Vec<_> = cells
            .iter()
            .enumerate()
            .filter(|(_, cell)| cell["cell_type"] == "markdown")
            .flat_map(|(i, cell)| {
                cell["source"]
                    .as_str()
                    .unwrap()
                    .split("![")
                    .skip(1)
                    .map(move |image| {
                        let (caption, rest) = image.split_once("](").unwrap();
                        assert!(!caption.trim().is_empty());
                        (i, rest.split_once(')').unwrap().0)
                    })
            })
            .collect();
        assert_eq!(pictures.len(), 5);
        for file in [
            "figures/geometry.png",
            "figures/balance.png",
            "graphs/comparison.png",
            "figures/field.png",
            "graphs/profiles.png",
        ] {
            let (position, _) = pictures
                .iter()
                .find(|(_, name)| *name == file)
                .expect("missing illustration");
            if file.ends_with("geometry.png") || file.ends_with("balance.png") {
                assert!((expert..student).contains(position));
            }
        }
        // A clean Windows guest may have neither Python nor a Microsoft linker.
        // Keep the setup and the optional linker choice ahead of the first build.
        let setup = intro.split_once("cargo build").unwrap().0;
        assert!(setup.contains("ports/README.md"));
        assert!(setup.contains(&format!(
            "cd {}/rust\n",
            dir.parent().unwrap().file_name().unwrap().to_str().unwrap()
        )));
        assert!(setup.contains("../../.upstream/target/release/posim --script lesson.posim"));
        assert!(setup.contains("py install 3.14"));
        assert!(setup.contains("$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-gnu'"));
        assert!(intro.contains("python -m pip check"));
        assert!(intro.contains("File → Shut Down") && intro.contains("Server stopped"));
        // Edge closed the tabs it opened for JupyterLab in Windows Sandbox.
        // Do not make the reader wait for a dialog in a tab that has gone.
        assert!(intro.contains("tab may close automatically"));
        assert!(!intro.contains("Wait for **Server stopped**"));
        assert!(intro.contains("Shift+Enter") && intro.contains("cargo test"));
        assert!(intro.contains("0:08") && intro.contains("Windows File Explorer"));
        let mut players = 0;
        let mut code = String::new();
        let mut count = 0;
        let mut displays = Vec::new();
        for (i, cell) in cells.iter().enumerate() {
            let source = cell["source"].as_str().unwrap();
            if cell["cell_type"] == "markdown" {
                // A regular link is intercepted by JupyterLab's text editor.
                // Only the browser's video element should open the WebM file.
                assert!(!source.contains("](videos/wave.webm)"));
                for tag in source.split("<video ").skip(1) {
                    let attrs = tag.split_once('>').unwrap().0;
                    assert!(attrs.contains("controls"));
                    let file = if players == 0 { "wave" } else { "profiles" };
                    assert!(attrs.contains(&format!("src=\"videos/{file}.webm\"")));
                    assert!(dir.join(format!("videos/{file}.webm")).is_file());
                    assert!(tag.contains("</video>"));
                    players += 1;
                }
                // All local links in these lessons use plain Markdown paths.
                for link in source.split("](").skip(1) {
                    let file = link.split_once(')').unwrap().0;
                    if !file.starts_with("https://") {
                        assert!(dir.join(file).is_file(), "broken link {file}");
                    }
                }
                continue;
            }
            assert_eq!(cells[i - 1]["cell_type"], "markdown");
            count += 1;
            assert_eq!(cell["execution_count"], count);
            code.push_str(source);
            code.push('\n');
            for output in cell["outputs"].as_array().unwrap() {
                assert_eq!(output["output_type"], "execute_result");
                displays.push(output["data"]["text/plain"].as_str().unwrap());
            }
        }
        assert_eq!(players, 2);
        {
            for name in ["geometry", "balance", "profiles"] {
                let folder = if name == "profiles" {
                    "graphs"
                } else {
                    "figures"
                };
                let pic = Pixmap::load_png(dir.join(format!("{folder}/{name}.png"))).unwrap();
                assert_eq!((pic.width(), pic.height()), (1000, 560));
                assert!(pic.pixels().iter().filter(|p| p.red() < 100).count() > 3000);
            }
            let samples = fs::read_to_string(dir.join("calculations/profiles.csv")).unwrap();
            assert_eq!(samples.lines().count(), 1 + 96 * 49);
            // Check the sampled lattice itself. A repeated frame can have
            // finite values, yet fail to advance time or reset position.
            let mut last_time = -1.0;
            let mut positions = [0.; 49];
            for (index, row) in samples.lines().skip(1).enumerate() {
                let fields: Vec<_> = row.split(',').collect();
                assert_eq!(fields.len(), 5);
                let values: Vec<f64> = fields.iter().map(|v| v.parse::<f64>().unwrap()).collect();
                assert!(values.iter().all(|v| v.is_finite()));
                let j = index % 49;
                assert_eq!(values[0], (index / 49) as f64);
                if j == 0 {
                    assert!(values[1] > last_time);
                    last_time = values[1];
                }
                assert_eq!(values[1], last_time);
                if index < 49 {
                    positions[j] = values[2];
                }
                assert_eq!(values[2], positions[j]);
                if j > 0 {
                    assert!(positions[j] > positions[j - 1]);
                }
            }
        }
        assert!(count >= 3);
        assert_eq!(code, fs::read_to_string(dir.join("lesson.posim")).unwrap());
        let transcript = fs::read_to_string(dir.join("verification/transcript.txt")).unwrap();
        let replies: Vec<_> = transcript
            .lines()
            .filter(|line| line.starts_with("Out["))
            .map(|line| line.split_once("]= ").unwrap().1)
            .collect();
        assert_eq!(displays, replies);
        assert_eq!(displays.len(), code.lines().count());
    }
}

#[test]
fn plots_decode_and_sample_tables_are_finite() {
    for dir in studies() {
        for file in ["figures/field.png", "graphs/comparison.png"] {
            let pic = Pixmap::load_png(dir.join(file)).unwrap();
            assert_eq!((pic.width(), pic.height()), (1000, 560));
            // An unavailable font can leave every curve and colour intact
            // while erasing the text. Look for dark ink in three regions
            // that contain only the title and the two axis labels.
            for (left, right, top, bottom) in
                [(55, 980, 50, 85), (100, 950, 517, 555), (5, 45, 145, 473)]
            {
                let ink: usize = (top..bottom)
                    .map(|y| {
                        (left..right)
                            .filter(|&x| pic.pixel(x, y).unwrap().red() < 100)
                            .count()
                    })
                    .sum();
                assert!(ink > 80, "missing plot label in {file} at {left},{top}");
            }
            // Catch a completely blank area even if there are axis labels.
            let mut colours = std::collections::HashSet::new();
            for y in (150..470).step_by(3) {
                for x in (115..940).step_by(3) {
                    let pixel = pic.pixel(x, y).unwrap();
                    colours.insert((pixel.red(), pixel.green(), pixel.blue()));
                }
            }
            assert!(colours.len() > 10);
        }
        for (file, rows) in [("graph.csv", 481), ("field.csv", 4410)] {
            let data = fs::read_to_string(dir.join("calculations").join(file)).unwrap();
            assert_eq!(data.lines().count(), rows + 1);
            for line in data.lines().skip(1) {
                let row: Vec<_> = line.split(',').map(|s| s.parse::<f64>().unwrap()).collect();
                assert_eq!(row.len(), 3);
                assert!(row.iter().all(|v| v.is_finite()));
            }
        }
    }
}
