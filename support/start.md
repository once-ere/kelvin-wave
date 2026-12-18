# Start here · @project@

This notebook is a document you can run one block at a time. Each block is called a **cell**. The printed answers and images are already saved. **Already in JupyterLab?** Start at **Run the lesson** below. If the file list crowds the page, click the folder at the top left to hide it.

## First setup

1. Use Windows 11 on a 64-bit Intel or AMD processor that supports fused multiply-add, an instruction that multiplies and adds in one operation. Install [Git](https://git-scm.com/download/win) to download the files, [Microsoft C++ Build Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/) with Desktop development with C++ for the Windows linker, [Rust](https://rustup.rs/) with its default Microsoft toolchain and [Python](https://www.python.org/downloads/windows/) with the option to add it to PATH. Rust includes **Cargo**, the program that builds and tests the code. Python runs the JupyterLab notebook interface.
2. Open PowerShell from Start in a folder you can write to. Copy the following lines in order, waiting for each to finish. If you already downloaded this repository, open PowerShell in its top folder and skip the first two lines. Use the upstream download and checkout lines once per copy. Stop if a command reports an error.

```powershell
git clone https://github.com/once-ere/kelvin-wave.git
Set-Location kelvin-wave
git clone --filter=blob:none --no-checkout https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0.git .upstream
git -C .upstream sparse-checkout set .cargo posim quantum physical_object special_functions sundials_rs vendor jupyter
git -C .upstream checkout --detach 266393f94aeae2f2bdc30c1062e0d3b69052a5ae
Push-Location .upstream
cargo build --release -p posim --locked
Pop-Location
python -m pip install jupyterlab ipykernel nbconvert
```

## Open this lesson

Start in the `kelvin-wave` folder. Repeat this block for each fresh session. Leave PowerShell open while JupyterLab runs. Wait for **PASS** from the check and then for the browser tab to appear.

```powershell
Set-Location @project@
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- lab
```

## Run the lesson

1. **posim** is rustSolveIt's calculation engine. Its **kernel**, the program connecting cells to the engine, should appear as **posim (physical_object)** in the browser. Open `lesson.ipynb` from the file list if needed. Choose **Run → Run All Cells**, or select the first cell and press **Shift+Enter** repeatedly. Wait for the numbers beside the code to appear. If the kernel is missing, close the server and restart with the last command from this project folder. A missing executable usually means the build in `.upstream` failed.
2. A line beginning with `let` stores a value. A line beginning with `def` defines a function, a rule for calculating a value from inputs. A bare expression prints its value. The messages “set” and “defined” confirm setup. In code, `*` means multiply, `/` means divide, `sqrt` takes the positive square root, and `1e-4` means 0.0001. Read the predictions before each calculation. The last sections explain the graph, the colour figure and the eight-second video. The first two pictures are still images. Scroll past them to **Video** and press the triangle inside the player. The playback clock should advance from 0:00 to 0:08. The clock inside the picture shows time in the model. If the player is blank, open the project's `videos` folder in Windows File Explorer and drag `wave.webm` onto a new Chrome tab. Opening that file from JupyterLab's file list can give a text encoding error.
3. To experiment, use **File → Save Notebook As** and choose a new name. Change one input and run all cells in order. The images, tables and video show the published inputs. Cell edits affect printed results only. Use **Kernel → Restart Kernel and Run All Cells** on the original to start over. Stop the server with **Ctrl+C** in PowerShell and confirm if prompted.
4. After stopping the server, `cargo run --release --locked -- execute` runs the published cell sources through Jupyter and compares them with the saved lesson. `cargo run --release --locked -- build` regenerates the published files from `chapter.md` and `src/lib.rs`, replacing the notebook and media. Use a spare copy for that command. For a terminal-only run use `..\.upstream\target\release\posim.exe --script lesson.posim`. A successful Cargo check ends with **PASS**. To start another lesson in the same PowerShell window, use `Set-Location ..` to return to `kelvin-wave`.
