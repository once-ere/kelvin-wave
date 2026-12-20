# How the two ports work

For installation and your first run, use the [beginner guide](README.md). These notes explain how to reproduce the changes, check a port and rebuild its outputs.

## Choose one engine per checkout

A **revision** is a particular saved state of a project. Git identifies it with a long string of letters and digits. The owner spells the name **rustSolveIt**, with an uppercase letter I in “It”. Both projects include the Rust implementation of SUNDIALS 7.8.0. These six lessons use the calculator and its notebook interface. They do not require a separate installation of SUNDIALS.

| Operating system and processor | Exact Git revision and project |
|---|---|
| macOS on Apple silicon | [f656982a9eed262f5d99a7dba1753f3f19171f87](https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0/tree/f656982a9eed262f5d99a7dba1753f3f19171f87) |
| Ubuntu on x86-64 | [c5eb83d9e27a7b3c7fc98823a87686e001121b2c](https://github.com/once-ere/rustSolveIt_linux_SUNDIALS_7_8_0/tree/c5eb83d9e27a7b3c7fc98823a87686e001121b2c) |

The [engine script](engine.sh) checks the operating system, processor and Rust compiler host. A **sparse checkout** asks Git to put only selected directories and top-level files in your working folder. The script includes the four Rust projects, their local dependencies and the Jupyter connection code. It checks the repository address and revision, then runs `cargo build --locked --release -p posim` **inside** the engine folder. That command selects the calculator program. Each operating system builds it from source.

To do that part manually **instead of** running the script, start in a fresh project root after installing the tools. Choose exactly one pair of lines.

**Apple silicon**

```sh
git clone https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0.git .upstream
git -C .upstream checkout --detach f656982a9eed262f5d99a7dba1753f3f19171f87
```

**Ubuntu x86-64**

```sh
git clone https://github.com/once-ere/rustSolveIt_linux_SUNDIALS_7_8_0.git .upstream
git -C .upstream checkout --detach c5eb83d9e27a7b3c7fc98823a87686e001121b2c
```

**Both systems** use the following commands. The manual download includes the upstream examples too. Compare the printed revision with the table.

```sh
unset CARGO_TARGET_DIR CARGO_BUILD_TARGET
cd .upstream
git rev-parse HEAD
cargo build --release -p posim --locked
cd ../01-shallow-water/rust
../../.upstream/target/release/posim --script lesson.posim
cargo build --locked --release
cargo test --locked --release
cargo run --locked --release -- check
cargo run --locked --release -- execute
cargo run --locked --release -- media
cd ../..
```

The first script has 14 replies. Its last number is about 0.864665. The lesson compares six numerical answers. Use `bash ports/verify.sh` to repeat the Rust builds and checks in all six directories.

## Adapt the code when moving from Windows

1. **Program name.** Windows programs here end in `.exe`. Both other systems use `posim`. In [the notebook launcher](../support/src/notebook.rs), the function `engine` appends the ending Rust supplies for the current system. The terminal script and notebook kernel use the same absolute path.
2. **Jupyter connection.** A **kernel specification** is a small file telling Jupyter how to start a kernel. Compare the [Mac file](https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0/blob/f656982a9eed262f5d99a7dba1753f3f19171f87/jupyter/kernelspec/kernel.json) and [Linux file](https://github.com/once-ere/rustSolveIt_linux_SUNDIALS_7_8_0/blob/c5eb83d9e27a7b3c7fc98823a87686e001121b2c/jupyter/kernelspec/kernel.json). Both select `python3 -m posim_kernel`. The launcher starts Jupyter with the active environment's `python3`. It writes the local specification in `target/jupyter/kernels/posim`. It supplies `PYTHONPATH` for the downloaded module and `POSIM_BIN` for the calculator. The launcher keeps the upstream interpreter and the connection file. It runs the same posim module with a short [Python wrapper](../support/src/notebook.rs). When that module returns, the wrapper calls the kernel’s normal socket cleanup before Python begins shutting down. This is also how Windows handles cleanup. Mac and Linux keep the upstream message interrupt mode. Only Windows changes the interrupt mode to a signal.
3. **Pictures and text.** [The renderer](../support/src/draw.rs) reads a local font and registers its actual family name. Arial works on a Mac with the font installed. Ubuntu uses Liberation Sans. [The publication tests](../support/tests/publication.rs) check for ink in each title and both axis label areas. This detects blank regions. Check wording and clipping by eye too.
4. **Verification.** Keep the six physics models, lesson scripts, headings, units and initial conditions unchanged. Test the published files before generating replacements. [The checks](../support/src/lib.rs) recompute the tables and verify the file fingerprints. A **fingerprint** is a value calculated from file contents. The notebook comparison standardizes how Jupyter stores lines and execution numbers while retaining the code and displayed results. [The map test](../support/src/draw/audit.rs) and the [two-panel comparison test](../support/src/draw/profiles.rs) check both graphs and samples in all 192 frames per lesson against the model. This also checks for missing, extra or repeated frames.

## Regenerate a lesson safely

**Use a spare clone.** The last word `build` in `cargo run --release --locked -- build` tells the lesson program to replace its notebook, tables, pictures, checksums and movie. The different command `cargo build --release --locked` only compiles the program.

In a fresh Terminal repeat [steps 3–5](README.md#3-install-rust) with a new directory name, for example `git clone https://github.com/once-ere/kelvin-wave.git kelvin-publish` followed by `cd kelvin-publish`. The font is needed only for publishing. For a file in a different location, set `KELVIN_FONT` to its full path before publishing. For example, if you have a readable regular font at that exact location, use `export KELVIN_FONT="$HOME/Library/Fonts/Arial.ttf"`. The same setting accepts a path to Liberation Sans Regular. Do not distribute the font with the project.

```sh
cd 01-shallow-water/rust
cargo run --release --locked -- build
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
cd ../..
cargo test --manifest-path support/Cargo.toml --release --locked
```

Repeat with each folder in the [expected results table](README.md#expected-results-for-all-six-lessons). Font shapes, compression and rounding can change individual bytes. Compare a rebuilt image with the original for units, label placement and readable text. Preserve the original records when reporting a new result.

## Repeat the native tests

The [GitHub Actions workflow](../.github/workflows/native-ports.yml) runs on the project's public repository. A **runner** is a computer GitHub starts to carry out these commands. A maintainer can choose **Actions → Native Kelvin lessons → Run workflow**, select the revision and start the test. Each machine downloads the correct engine, checks the published lessons, tests the JupyterLab servers and regenerates the lessons in its temporary copy. The workflow has read access to the repository. It does not publish the rebuilt files. See [GitHub's machine descriptions](https://docs.github.com/en/actions/reference/runners/github-hosted-runners) and the [native test record](../PROVENANCE.md#native-runs-on-18-december-2026) with [per-lesson measurements](verification/2026-12-18.csv).

The [server test](test-server.sh) checks a local connection to each JupyterLab server, reads its kernel specification and notebook, requests the Lab page and shuts down the server. The separate `execute` command runs every code cell through Jupyter.

To exercise the user interface, run [Native JupyterLab browser tests](../.github/workflows/native-browser.yml) on the same revision. Playwright operates a visible Chromium window and selects the same JupyterLab menus a user would. The [desktop driver](browser/windows-projects.cjs) runs the [native test](browser/native.cjs) for each combination of operating system and edition. It works on disposable copies of the actual folders. It clears existing answers, saves, runs every code cell, inspects all seven visuals, and shuts down the server. It reopens the notebook, checks the last reply and runs the keyboard and restart exercises on another copy. The [frame decoder](browser/frames.cjs) records every decoded picture. The [user guide](README.md) gives commands to open the published editions without browser automation.

The program in each Rust project now accepts `lab`, `check`, `execute` and `media` while the current directory is its sibling `c3` or `wolframscript` folder. To avoid overwriting the publications it rejects `build` there. The [reader](../support/src/lib.rs) checks all 18 registered files, normalizes only the saved Jupyter representation, and verifies the script, notebook and model calculations. Each edition keeps its own images and register. These operations run published notebook cells on the platform's compiled posim engine. They do not run the Windows publishers on macOS or Linux.

Follow [step 6](README.md#6-open-and-run-a-lesson) to repeat the interactions yourself. See the [tests of all 18 notebooks](verification/native-9dce15e/README.md) for the measurements, browser captures, corrections and test limits. The [earlier six-notebook test](verification/native-2026-12-19/README.md) covers the Rust editions.
