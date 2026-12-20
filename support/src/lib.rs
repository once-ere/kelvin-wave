//! Common publishing and verification code. Each study owns its physical
//! assumptions, numerical model, executable, data and tests.
mod draw;
mod notebook;
mod video;
pub use draw::profiles::Profiles;
pub use draw::{Axes, Graph, Map};
pub use notebook::canonical_saved;
use sha2::{Digest, Sha256};
use std::{fs, path::Path};

pub struct Study {
    pub chapter: &'static str,
    /// Numeric output lines, in the order in which the user sees them.
    pub results: Vec<(&'static str, f64)>,
    pub graph: Graph,
    pub map: Map,
    /// A further numerical experiment specific to this chapter.
    pub experiment: String,
}

// JupyterLab creates a hidden folder of recovery copies even when the user
// only opens a CSV table. Exclude just that directory. A file with the same
// name and any other unexpected entry must still affect the check.
fn is_checkpoint(name: &str, is_directory: bool) -> bool {
    name == ".ipynb_checkpoints" && is_directory
}

#[test]
fn only_jupyter_backup_directories_are_exempt() {
    assert!(is_checkpoint(".ipynb_checkpoints", true));
    assert!(!is_checkpoint(".ipynb_checkpoints", false));
    assert!(!is_checkpoint("experiment-checkpoint.csv", false));
    assert!(!is_checkpoint("unexpected", true));
}

fn inventory(root: &Path) -> String {
    let mut names = vec![
        "lesson.ipynb".into(),
        "lesson.posim".into(),
        "chapter.md".into(),
        "Cargo.lock".into(),
        "Cargo.toml".into(),
    ];
    for dir in [
        "src",
        "tests",
        "figures",
        "graphs",
        "videos",
        "claims",
        "hypotheses",
        "calculations",
        "verification",
    ] {
        for entry in fs::read_dir(root.join(dir)).unwrap() {
            let entry = entry.unwrap();
            let file = entry.file_name().into_string().unwrap();
            let kind = entry.file_type().unwrap();
            if is_checkpoint(&file, kind.is_dir())
                || (dir == "verification" && file == "SHA256SUMS")
            {
                continue;
            }
            assert!(kind.is_file(), "unexpected entry in {dir}/{file}");
            names.push(format!("{dir}/{file}"));
        }
    }
    names.sort();
    names
        .into_iter()
        .map(|name| {
            let mut content = fs::read(root.join(&name)).unwrap();
            if name == "lesson.ipynb" {
                content = notebook::canonical_saved(&content).into_bytes();
            }
            format!("{:x}  {name}\n", Sha256::digest(content))
        })
        .collect()
}

// The C3 and WolframScript publications contain the same notebook and
// posim script, but have their own tables, image files and registers.
// Never replace them with Rust's files. The shared reader runs the native
// calculator and compares the answers against the lesson's equations.
fn check_publication(root: &Path, study: &Study, live: bool) {
    let expected = [
        "calculations/experiment.csv",
        "calculations/field.csv",
        "calculations/graph.csv",
        "calculations/profiles.csv",
        "calculations/scalars.csv",
        "claims/README.md",
        "figures/balance.png",
        "figures/field.png",
        "figures/geometry.png",
        "graphs/comparison.png",
        "graphs/profiles.png",
        "hypotheses/README.md",
        "lesson.ipynb",
        "lesson.posim",
        "verification/comparisons.csv",
        "verification/transcript.txt",
        "videos/profiles.webm",
        "videos/wave.webm",
    ];
    let register = fs::read_to_string(root.join("verification/SHA256SUMS")).unwrap();
    let mut lines = register.lines().collect::<Vec<_>>();
    assert_eq!(lines.len(), expected.len());
    for file in expected {
        let mut bytes = fs::read(root.join(file)).unwrap();
        if file == "lesson.ipynb" {
            bytes = notebook::canonical_saved(&bytes).into_bytes();
        }
        let entry = format!("{:x}  {file}", Sha256::digest(bytes));
        let i = lines
            .iter()
            .position(|s| *s == entry)
            .unwrap_or_else(|| panic!("publication mismatch in {file}"));
        lines.swap_remove(i);
    }
    let compare = |name: &str, reference: &str| {
        let bytes = fs::read(root.join(name)).unwrap();
        if name == "verification/comparisons.csv" {
            // The publishers use different numerical formats and headers.
            // Compare both numerical columns with the Rust computation.
            let text = String::from_utf8(bytes).unwrap();
            let rows = text.lines().skip(1).collect::<Vec<_>>();
            assert_eq!(rows.len(), study.results.len());
            for (row, (quantity, value)) in rows.iter().zip(&study.results) {
                let columns = row.split(',').collect::<Vec<_>>();
                assert_eq!(columns.len(), 4);
                assert_eq!(columns[0].trim_matches('"'), *quantity);
                for raw in &columns[1..3] {
                    let number = raw.parse::<f64>().unwrap();
                    assert!(
                        (number - value).abs() <= 1e-15 + 1e-10 * value.abs(),
                        "{quantity}"
                    );
                }
            }
        } else {
            let text = if name == "lesson.ipynb" {
                notebook::canonical_saved(&bytes)
            } else {
                String::from_utf8(bytes).unwrap()
            };
            assert!(text == reference, "mismatch in {name}");
        }
    };
    notebook::verify(
        root,
        study,
        include_str!("../start.md"),
        false,
        live,
        &compare,
    );
    println!(
        "PASS  {} numerical comparisons and project file checks",
        study.results.len()
    );
}

/// Each lesson defines the parameters and equations for its second movie.
pub fn run_with_profiles(study: Study, profiles: Profiles) {
    let root = std::env::current_dir().unwrap();
    let action = std::env::args().nth(1).unwrap_or_else(|| "check".into());
    let published = matches!(
        root.file_name().and_then(|s| s.to_str()),
        Some("c3" | "wolframscript")
    ) && root.join("lesson.ipynb").is_file()
        && root.join("lesson.posim").is_file();
    assert!(
        root.join("chapter.md").is_file() || published,
        "run in the individual study folder"
    );
    if action == "lab" {
        notebook::lab(&root);
        return;
    }
    if action == "media" {
        draw::audit::verify(&study.graph, &study.map);
        profiles.verify();
        return;
    }
    if published {
        assert!(
            matches!(action.as_str(), "check" | "execute"),
            "use check, execute, media or lab in a published edition"
        );
        check_publication(&root, &study, action == "execute");
        return;
    }
    assert!(
        matches!(action.as_str(), "check" | "build" | "execute"),
        "choose check, build, execute, media or lab"
    );
    let build = action == "build";
    if build {
        for dir in [
            "calculations",
            "claims",
            "hypotheses",
            "figures",
            "graphs",
            "videos",
            "verification",
        ] {
            fs::create_dir_all(root.join(dir)).unwrap();
        }
    }
    // Tests and reruns must never silently replace a reference value.
    let publish = |file: &str, value: &str| {
        let path = root.join(file);
        if build {
            fs::write(path, value).unwrap();
        } else {
            let mut saved = fs::read_to_string(path).unwrap();
            if file == "lesson.ipynb" {
                let canonical = notebook::canonical_saved(saved.as_bytes());
                if canonical != saved {
                    println!(
                        "Checking normalized Jupyter text and results. The saved notebook differs in file representation."
                    );
                }
                saved = canonical;
            }
            assert!(saved == value, "mismatch in {file}");
        }
    };
    let mut scalars = String::from("quantity,value\n");
    for (name, v) in &study.results {
        assert!(v.is_finite());
        scalars += &format!("{name},{v:.12e}\n");
    }
    publish("calculations/scalars.csv", &scalars);
    publish("calculations/experiment.csv", &study.experiment);
    for (heading, path) in [
        ("Claims", "claims/README.md"),
        ("Hypothesis", "hypotheses/README.md"),
    ] {
        let section = study
            .chapter
            .split_once(&format!("## {heading}\n"))
            .unwrap()
            .1
            .split("\n## ")
            .next()
            .unwrap();
        // The excerpt moves one directory below the notebook.
        let section = section
            .trim()
            .replace("](calculations/", "](../calculations/")
            .replace("](verification/", "](../verification/");
        publish(path, &format!("# {heading}\n\n{section}\n"));
    }
    let guide = include_str!("../start.md");
    notebook::verify(&root, &study, guide, build, action != "check", &publish);
    if build {
        draw::render(&root, &study.graph, &study.map);
        profiles.render(&root);
    }
    publish("verification/SHA256SUMS", &inventory(&root));
    println!(
        "PASS  {} numerical comparisons and project file checks",
        study.results.len()
    );
}
