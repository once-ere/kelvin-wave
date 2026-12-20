//! Prepare an expendable, read-only input folder for a short Windows Sandbox
//! session. No program runs automatically in the guest. Only the user opens it.
use std::{
    fs,
    path::{Path, PathBuf},
    process::Command,
    time::{SystemTime, UNIX_EPOCH},
};

const ENGINE: &str = "266393f94aeae2f2bdc30c1062e0d3b69052a5ae";
const TARGET: &str = "x86_64-pc-windows-msvc";
const STUDIES: [&str; 6] = [
    "01-shallow-water",
    "02-baroclinic-ocean",
    "03-rotating-channel",
    "04-equatorial-topology",
    "05-warming-climate",
    "06-fjords-lakes",
];

fn run(cmd: &mut Command) {
    let status = cmd.status().unwrap_or_else(|e| panic!("{cmd:?}: {e}"));
    assert!(status.success(), "{cmd:?} failed with {status}");
}

fn git(dir: &Path, args: &[&str]) -> Vec<u8> {
    let output = Command::new("git")
        .current_dir(dir)
        .args(args)
        .output()
        .expect("install Git");
    assert!(
        output.status.success(),
        "{}",
        String::from_utf8_lossy(&output.stderr)
    );
    output.stdout
}

fn configuration(input: &str) -> String {
    // XML uses & to introduce character references. A directory such as
    // "Research & teaching" must survive the round trip through the viewer.
    let path = input
        .replace('&', "&amp;")
        .replace('<', "&lt;")
        .replace('>', "&gt;");
    let mapping = format!(
        r#"  <MappedFolders>
    <MappedFolder>
      <HostFolder>{path}</HostFolder>
      <SandboxFolder>C:\Input</SandboxFolder>
      <ReadOnly>true</ReadOnly>
    </MappedFolder>
  </MappedFolders>
</Configuration>"#
    );
    include_str!("../Kelvin.wsb").replace("</Configuration>", &mapping)
}

fn build(dir: &Path, binary: &str, guest: &Path) -> PathBuf {
    // Link Microsoft's C runtime into these copies. A bare Sandbox has no
    // vcruntime140.dll. Explicit flags replace Cargo config, so repeat the
    // upstream requirement for fused multiply-add in the engine build.
    let flags = if binary == "posim" {
        "-Ctarget-feature=+crt-static,+fma"
    } else {
        "-Ctarget-feature=+crt-static"
    };
    run(Command::new("cargo")
        .current_dir(dir)
        .env("CARGO_ENCODED_RUSTFLAGS", flags)
        .env("CARGO_TARGET_DIR", dir.join("target"))
        .args([
            "build",
            "--release",
            "--locked",
            "--target",
            TARGET,
            "--bin",
            binary,
        ]));
    let name = format!("{binary}.exe");
    let destination = guest.join("target/release");
    fs::create_dir_all(&destination).unwrap();
    let exe = destination.join(&name);
    fs::copy(
        dir.join("target").join(TARGET).join("release").join(name),
        &exe,
    )
    .unwrap();
    exe
}

fn main() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"))
        .parent()
        .unwrap()
        .parent()
        .unwrap();
    let upstream = root.join(".upstream");
    let revision = String::from_utf8(git(&upstream, &["rev-parse", "HEAD"])).unwrap();
    assert_eq!(
        revision.trim(),
        ENGINE,
        "check out the documented rustSolveIt revision"
    );
    for repo in [root, &upstream] {
        let clean = Command::new("git")
            .current_dir(repo)
            .args(["diff", "--quiet", "HEAD"])
            .status()
            .unwrap();
        assert!(
            clean.success(),
            "Use a clean checkout for packaging. Keep your edits in {}.",
            repo.display()
        );
    }

    // Never expose the checkout, Git configuration, browser sessions, user
    // edits or runtime files. Fail on a collision instead of reusing a folder.
    let target = Path::new(env!("CARGO_MANIFEST_DIR")).join("target");
    fs::create_dir_all(&target).unwrap();
    let stamp = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .unwrap()
        .as_millis();
    let out = target.join(format!("sandbox-{stamp}"));
    fs::create_dir(&out).unwrap();
    let input = out.join("input");
    let package = input.join("kelvin-wave");
    fs::create_dir_all(&package).unwrap();
    let archive = out.join("lessons.tar");
    run(Command::new("git")
        .current_dir(root)
        .args(["archive", "-o"])
        .arg(&archive)
        .args(["HEAD", "LICENSE"])
        .args(STUDIES.map(|study| format!("{study}/rust"))));
    run(Command::new("tar")
        .arg("-xf")
        .arg(&archive)
        .arg("-C")
        .arg(&package));

    let adapter = package.join(".upstream");
    for file in [
        "LICENSE",
        "jupyter/kernelspec/kernel.json",
        "jupyter/posim_kernel/__init__.py",
        "jupyter/posim_kernel/__main__.py",
        "jupyter/posim_kernel/kernel.py",
    ] {
        let dest = adapter.join(file);
        fs::create_dir_all(dest.parent().unwrap()).unwrap();
        fs::write(dest, git(&upstream, &["show", &format!("HEAD:{file}")])).unwrap();
    }
    build(&upstream, "posim", &adapter);
    for study in STUDIES {
        let dir = package.join(study).join("rust");
        let exe = build(&root.join(study).join("rust"), &study[3..], &dir);
        run(Command::new(exe).current_dir(&dir).arg("check"));
    }

    // Publish the configuration only once all six copies can run independently.
    let viewer = out.join("Lessons.wsb");
    fs::write(
        &viewer,
        configuration(input.to_str().expect("Unicode path")),
    )
    .unwrap();
    println!("Open {}", viewer.display());
}

#[test]
fn only_one_read_only_input_and_no_automatic_command() {
    let xml = configuration(r"D:\R&D\input");
    assert!(xml.contains(r"<HostFolder>D:\R&amp;D\input</HostFolder>"));
    assert_eq!(xml.matches("<MappedFolder>").count(), 1);
    assert!(xml.contains("<ReadOnly>true</ReadOnly>"));
    assert!(xml.contains("<VGpu>Disable</VGpu>"));
    assert!(!xml.contains("<LogonCommand>"));
}

#[test]
fn each_lesson_has_its_own_executable() {
    for study in STUDIES {
        let manifest = Path::new(env!("CARGO_MANIFEST_DIR"))
            .join("../..")
            .join(study)
            .join("rust")
            .join("Cargo.toml");
        assert!(
            fs::read_to_string(manifest)
                .unwrap()
                .contains(&format!("name = \"{}\"", &study[3..]))
        );
    }
}
