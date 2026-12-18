# Start here · @project@

This notebook is a document you can run one block at a time. Each block is called a **cell**. The printed answers and images are already saved. **Already in JupyterLab?** Start at **Run the lesson** below. If the file list crowds the page, click the folder at the top left to hide it.

## Apple silicon Mac or Ubuntu Linux

Follow the [Mac and Linux guide](https://github.com/once-ere/kelvin-wave/blob/main/ports/README.md) through step 5 to install the tools and build the calculator for your computer. In Terminal, start in the `kelvin-wave` folder. Run these lines one at a time. The second line enters this lesson's folder. The last starts JupyterLab.

```sh
. .venv/bin/activate
cd @project@
cargo run --release --locked -- lab
```

Skip the Windows setup and go to **Run the lesson**. On a Mac use **Command+S** to save. Use Finder on a Mac or Files on Ubuntu to locate a video. After shutdown, use Terminal for the checks, `../.upstream/target/release/posim --script lesson.posim` for the calculator alone and `cd ..` to return to the project folder.

## First setup on Windows

1. Use Windows 11 on a 64-bit Intel or AMD processor with fused multiply-add, an instruction that multiplies and adds in one operation. Install [Git for Windows](https://git-scm.com/download/win) with the default choices to download the projects.
2. Install [Microsoft C++ Build Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/). Select **Desktop development with C++** and keep the recommended components. These include the linker, which joins compiled code into a program. Then install [Rust](https://rustup.rs/) with the default choices. Rust includes **Cargo**, the program that builds and tests the code. If Build Tools takes too long in Windows Sandbox, see the optional route below.
3. [Download the Python install manager for Windows](https://www.python.org/downloads/windows/). Open the downloaded `.msix` package and select **Install**. If Windows has no app to open it, open **Downloads** in File Explorer, right-click empty space and choose **Open in Terminal** or open PowerShell there. Run `Add-AppxPackage -Path .\python-manager-26.5.msix` with the actual downloaded file name. Open a new PowerShell window from Start. Run `py install 3.14` to install Python, which runs JupyterLab. If you already installed Python 3.14 using the standalone installer with **Add python.exe to PATH**, skip the manager and the `py install` command.
4. In a new PowerShell window, run `git --version`, `cargo --version` and `python --version` one at a time. Each should print a version number. If Windows cannot find one, check its installation and reopen PowerShell before continuing.

**Optional route for Windows Sandbox.** The Microsoft installer can spend several minutes on each component. To work while it finishes, install Rust first. If asked about missing C++ tools, choose to continue without installing them again. The following two lines install and select Rust's GNU tools, which supply their own linker. Run them before building anything. The second line applies only to this PowerShell window. Repeat it in each new window you use for this route.

```powershell
rustup toolchain install stable-x86_64-pc-windows-gnu --profile minimal --no-self-update
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-gnu'
```

**Download and build once.** Start in a folder you can write to. Copy the following lines in order, waiting for each to finish. If you already have this repository, start in its top folder and skip the first two lines. The folder `.upstream` holds rustSolveIt. Stop if a command reports an error.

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
python -m pip check
```

A warning that Python scripts are outside `PATH`, the list of places Windows searches for programs, is harmless here. These commands start Python directly. The last line should report **No broken requirements found**.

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

1. **posim** is rustSolveIt's calculation engine. Its **kernel**, the program connecting cells to the engine, should appear as **posim (physical_object)** in the browser. Open `lesson.ipynb` from the file list if needed. Wait for **Idle** at the bottom. If the Run menu stays grey, click inside the notebook. Choose **Run → Run All Cells**, or select the first cell and press **Shift+Enter** repeatedly. Wait for the numbers beside the code to appear. If the kernel is missing, close the server and restart with the last command from this project folder. A missing executable usually means the build in `.upstream` failed.
2. A line beginning with `let` stores a value. A line beginning with `def` defines a function, a rule for calculating a value from inputs. A bare expression prints its value. The messages “set” and “defined” confirm setup. In code, `*` means multiply, `/` means divide, `sqrt` takes the positive square root, and `1e-4` means 0.0001. Read the predictions before each calculation. The last sections explain the graph, the colour figure and the eight-second video. If the page jumps to the last answer, scroll up to find the graph. The first two pictures are still images. Scroll past them to **Video** and press the triangle inside the player. The playback clock should advance from 0:00 to 0:08. The clock inside the picture shows time in the model. If the player is blank, open the project's `videos` folder in Windows File Explorer and drag `wave.webm` onto a new browser tab. Opening that file from JupyterLab's file list can give a text encoding error.
3. To experiment, use **File → Save Notebook As** and choose a new name. Change one input and run all cells in order. The images, tables and video show the published inputs. Cell edits affect printed results only. Use **Kernel → Restart Kernel and Run All Cells** on the original to start over. When finished, save any work you want to keep with **Ctrl+S**. In JupyterLab choose **File → Shut Down** and confirm **Shut Down**. The tab may close automatically. If it stays open and shows **Server stopped**, close it. Check the PowerShell window that started this lesson. Wait until you can type a command again. If you closed the tab yourself without using **Shut Down** and the server is still running, press **Ctrl+C** in that window and confirm if prompted.
4. After stopping the server, `cargo run --release --locked -- execute` runs the published cell sources through Jupyter and compares them with the saved lesson. `cargo run --release --locked -- build` regenerates the published files from `chapter.md` and `src/lib.rs`, replacing the notebook and media. Use a spare copy for that command. For a terminal-only run use `..\.upstream\target\release\posim.exe --script lesson.posim`. A successful Cargo check ends with **PASS**. To start another lesson in the same PowerShell window, use `Set-Location ..` to return to `kelvin-wave`.
