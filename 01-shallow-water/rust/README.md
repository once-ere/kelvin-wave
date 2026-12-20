# 01 · Shallow water in Rust

Why does a sloping surface accelerate water, and how does a coast confine a wave?

Start with the [installation manual](../../instructions.md) for lesson 01. Choose Windows, macOS on Apple silicon or Ubuntu. The manual covers the compiler, the local Python environment for JupyterLab, the posim calculator and FFmpeg for video. Keep the full checkout. Cargo reads [Cargo.toml](Cargo.toml) and builds this lesson with the [shared library](../../support/Cargo.toml).

## Build and run after installation

Open PowerShell or Terminal at the repository root. Enter the appropriate command once. It selects the local Python environment.

**Windows PowerShell**

```powershell
$env:Path = "$PWD\.venv\Scripts;$env:Path"
```

**macOS or Ubuntu**

```sh
. .venv/bin/activate
```

On any of these systems run each line below in order. Stop on a failed command. Cargo stores compiled files in this project's `target` directory. The `--locked` option requires the dependency versions recorded in Cargo.lock.

```text
cd 01-shallow-water/rust
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
cargo run --release --locked -- lab
```

The tests check the model equations. The next three commands check the published files and calculations, execute the notebook in a new kernel and check the pictures and decoded videos. The final command starts JupyterLab. Open [lesson.ipynb](lesson.ipynb), confirm **posim** is selected and choose **Run → Run All Cells**. Wait for **Idle** and compare the outputs with the [transcript](verification/transcript.txt). Inspect the [diagrams, graphs and videos](../README.md). Save any changes you want to keep and choose **File → Shut Down**. From this folder, `cd ../..` returns to the repository root.

The [chapter](chapter.md) explains the model. The [test results and methods](../../PROVENANCE.md) describe the checks and their limits.
