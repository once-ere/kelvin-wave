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

pub fn run(study: Study) {
    publish_lesson(study, None);
}

/// Each lesson defines the parameters and equations for its second movie.
pub fn run_with_profiles(study: Study, profiles: Profiles) {
    publish_lesson(study, Some(profiles));
}

fn publish_lesson(study: Study, profiles: Option<Profiles>) {
    let root = std::env::current_dir().unwrap();
    assert!(
        root.join("chapter.md").exists(),
        "run in the individual study folder"
    );
    let action = std::env::args().nth(1).unwrap_or_else(|| "check".into());
    if action == "lab" {
        notebook::lab(&root);
        return;
    }
    if action == "media" {
        draw::audit::verify(&study.graph, &study.map);
        if let Some(extra) = &profiles {
            extra.verify();
        }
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
        publish(path, &format!("# {heading}\n\n{}\n", section.trim()));
    }
    let guide = if profiles.is_some() {
        include_str!("../guide.md")
    } else {
        include_str!("../start.md")
    };
    notebook::verify(&root, &study, guide, build, action != "check", &publish);
    if build {
        draw::render(&root, &study.graph, &study.map);
        if let Some(extra) = &profiles {
            extra.render(&root);
        }
    }
    publish("verification/SHA256SUMS", &inventory(&root));
    println!(
        "PASS  {} numerical comparisons and project file checks",
        study.results.len()
    );
}
