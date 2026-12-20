# Using this notebook · @project@

A **notebook** is a document divided into blocks called **cells**. Text cells explain the mathematics. Code cells send calculations to **posim**, the calculator in rustSolveIt. **JupyterLab** is the program that displays the notebook in a web browser. A **kernel** connects the code cells to the calculator. This lesson requires the **posim (physical_object)** kernel. Its expressions are written in the calculator's language. Python runs the connection software.

**Two treatments of the same problem** follow the instructions. The expert treatment gives the assumptions and derivation. The high-school treatment begins again with measurements and arithmetic. Either section leads to the same worked calculations. The small numbered boxes beside code cells record their execution order. Each lesson has two explanatory diagrams, two graphs, a colour map and two eight-second videos. The first movie shows a wave across an area. The second compares two solutions along a line.

If this file is already open in JupyterLab, continue at **Run the lesson**. Otherwise keep the numbered folder and its contents together. **Git** copies a project and its revision history. **Rust** is the language used to calculate and plot the reference results. **Cargo** builds Rust programs and tests them.

## Choose your implementation

This lesson has three folders inside `@project@`. Each has a copy of this notebook and its own calculations, plots and movies. All three use the same posim code cells. The program that calculates independent reference values and draws the media differs.

**C3 and WolframScript on Windows.** For installation from scratch open the matching section in the repository's `instructions.pdf` outside JupyterLab. With the tools installed, start PowerShell in the repository root. Choose **one** command. The first uses CMake to compile and run C3. The second runs the Wolfram Language script using a locally licensed installation. Each opens a working copy in its own build folder. Continue at **Run the lesson**. For the checks after shutdown use the corresponding language's README in place of the Cargo commands.

```powershell
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=lab' -P '@project@/c3/CMakeLists.txt'
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script '@project@/wolframscript/main.wls' lab
```

**Rust.** Use the instructions below for the Rust copy.

## Apple silicon Mac or Ubuntu Linux

Follow the [Mac and Ubuntu instructions](https://github.com/once-ere/kelvin-wave/blob/main/ports/README.md) through step 5. In Terminal, the application for typing commands, start in the `kelvin-wave` folder. Activate the private Python installation, enter the lesson folder and start the server. A server is a program that responds to the browser's requests.

```sh
. .venv/bin/activate
cd @project@/rust
cargo run --release --locked -- lab
```

Continue at **Run the lesson**. After shutdown, the command `../../.upstream/target/release/posim --script lesson.posim` runs the same calculations in Terminal. Use `cd ../..` to return to the project folder.

## Windows 11 installation

Use a 64-bit Intel or AMD processor that supports fused multiply-add, a single instruction that multiplies and adds with one final rounding. Install [Git for Windows](https://git-scm.com/download/win), then [Microsoft C++ Build Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/) with **Desktop development with C++** and its recommended components. These include the linker that combines compiled code into a program. After setup finishes, install [Rust](https://rustup.rs/) with its default options.

Install the [Python install manager](https://www.python.org/downloads/windows/) by opening its downloaded package. If it has no associated application, open PowerShell, the Windows command window, in Downloads. Type `Add-AppxPackage -Path .\python-manager-26.5.msix` using the actual downloaded filename. Open a new PowerShell window and type `py install 3.14`. If Python 3.14 already runs as `python`, you can omit this step. In a new window check `git --version`, `cargo --version` and `python --version`. Each should print a version.

**Optional Windows Sandbox alternative.** For a temporary Windows installation where Build Tools is unavailable, Rust offers a separate GNU toolchain with a different linker. For that alternative only, install Rust, choose to continue if it reports missing Microsoft tools, and run the next two commands. Repeat the second command whenever you open a new window for this alternative.

```powershell
rustup toolchain install stable-x86_64-pc-windows-gnu
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-gnu'
```

**Windows download and build.** Work in a folder you can write to. Type each command separately. Wait for it to finish and stop on any error. If you have already downloaded this project, open PowerShell in its top folder and skip the first two lines. The next three download the specific version of the calculator used for Windows. Skip those three only if that version is already in `.upstream`. The final commands install the notebook tools and check their dependencies. Expect **No broken requirements found**.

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

From the top folder of the project run the next commands. `--release` selects an optimized program. `--locked` requires the recorded dependency versions. The word after the separate `--` selects a lesson action. The tests must report zero failures. The check must print **PASS**. Keep this window open while the browser runs.

```powershell
Set-Location @project@/rust
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- lab
```

## Run the lesson

1. Open **lesson.ipynb** if needed. Check the kernel name at the top right. If it says **Python**, click it and select **posim (physical_object)**. If that choice is absent, stop this server and launch the lesson with the command ending in `lab`. Wait for **Idle**, meaning ready.
2. Click in the notebook. Select **Run → Run All Cells**. Alternatively select the first cell and press **Shift+Enter** repeatedly. Wait for numbered results and **Idle**. In the calculator, `let` stores a value and `def` defines a function. “set” and “defined” confirm these actions. A separate expression displays a number. Multiplication uses `*`, division uses `/`, `sqrt` gives the nonnegative square root and `1e-4` means one ten-thousandth.
3. Compare the results with the values beside the calculations. Scroll through the illustrations and press the triangle in **each** video. The player clock should advance from 0:00 to 0:08. Times printed in the picture describe the simulated process. If a player is blank, drag the corresponding file from the lesson's `videos` folder into a current Chrome or Firefox tab using Windows File Explorer, Finder on Mac or Files on Ubuntu.
4. Use **File → Save Notebook As** before changing inputs. Cell edits change printed numbers. Pictures use the published inputs. **Kernel → Restart Kernel and Run All Cells** starts a fresh calculation. Use **File → Save Notebook** to save your work.
5. Choose **File → Shut Down** and confirm. The tab may close automatically. If **Server stopped** appears, close that tab. Wait for the command window to accept input again. If you closed only the tab and the server continues to run, press **Ctrl+C** in its command window and confirm.
6. From this folder, `cargo run --release --locked -- check` checks a saved lesson and `cargo run --release --locked -- execute` runs the published sources through a fresh kernel. Both should finish with **PASS** on the unedited lesson. For a Windows terminal calculation use `..\..\.upstream\target\release\posim.exe --script lesson.posim`. Use `Set-Location ../..` to return to the repository root in PowerShell. The separate action `build` replaces the notebook and media. Use it only in a spare copy.
