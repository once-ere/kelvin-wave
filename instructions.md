# Run a Kelvin wave notebook

**Six lessons in rustSolveIt and JupyterLab**

Start with a web browser and this manual. You can read it before installing anything. Choose one lesson and one operating system. Each procedure includes its own installation, build commands, browser steps, expected results, verification and instructions for returning later.

| Lesson | Windows 11 | Apple silicon macOS | Ubuntu Linux |
| --- | --- | --- | --- |
| 01 Shallow water | [Start 01 on Windows 11](#01-shallow-water-on-windows-11) | [Start 01 on Apple silicon macOS](#01-shallow-water-on-apple-silicon-macos) | [Start 01 on Ubuntu Linux](#01-shallow-water-on-ubuntu-linux) |
| 02 Two ocean layers | [Start 02 on Windows 11](#02-two-ocean-layers-on-windows-11) | [Start 02 on Apple silicon macOS](#02-two-ocean-layers-on-apple-silicon-macos) | [Start 02 on Ubuntu Linux](#02-two-ocean-layers-on-ubuntu-linux) |
| 03 A rotating channel | [Start 03 on Windows 11](#03-a-rotating-channel-on-windows-11) | [Start 03 on Apple silicon macOS](#03-a-rotating-channel-on-apple-silicon-macos) | [Start 03 on Ubuntu Linux](#03-a-rotating-channel-on-ubuntu-linux) |
| 04 Equatorial waves | [Start 04 on Windows 11](#04-equatorial-waves-on-windows-11) | [Start 04 on Apple silicon macOS](#04-equatorial-waves-on-apple-silicon-macos) | [Start 04 on Ubuntu Linux](#04-equatorial-waves-on-ubuntu-linux) |
| 05 Warming and rainfall | [Start 05 on Windows 11](#05-warming-and-rainfall-on-windows-11) | [Start 05 on Apple silicon macOS](#05-warming-and-rainfall-on-apple-silicon-macos) | [Start 05 on Ubuntu Linux](#05-warming-and-rainfall-on-ubuntu-linux) |
| 06 Fjords and lakes | [Start 06 on Windows 11](#06-fjords-and-lakes-on-windows-11) | [Start 06 on Apple silicon macOS](#06-fjords-and-lakes-on-apple-silicon-macos) | [Start 06 on Ubuntu Linux](#06-fjords-and-lakes-on-ubuntu-linux) |

**Before you start**  The instructions create a separate project folder for each lesson. Each folder includes the complete project. You can keep earlier work untouched. Use the same operating system and account from the first command to the final check.

**Where to type**  Each procedure tells you how to open the command window. Run each command on its own line. Keep punctuation, spaces and quotation marks. In the PDF a vertical line at the left of a command block marks its border. Only type the characters to its right. Use the browser to download installers and later to run the lesson.

**Reading the science**  The student explanation and the research derivation lead to the same calculations. The checks use the supplied inputs. Work in your own copy so that your original notebooks stay intact.

**For a printed copy**  All addresses required for installation appear in full. Installation needs internet access. A local copy of the lesson includes the two videos and the five pictures.

**Optional typesetting**  The PDF is ready to read without JupyterLab. To reproduce it from `instructions.tex`, install MiKTeX from `https://miktex.org/download`. Open the source in TeXworks, choose pdfLaTeX and press the green Typeset button. Allow required packages to install, wait for completion and typeset once more. The resulting file is `instructions.pdf`.

---

## 01 Shallow water on Windows 11

### 1 of 6 | Install the required programs

**Pressure, mass conservation and a coastal Kelvin wave.**  How do water depth and distance from shore affect the speed and height of a coastal wave?

**Your file**  `01-shallow-water/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust is the language of the calculator and the lesson program. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 6 | Prepare a private project copy

#### 4. Open PowerShell and check the tools

Open **Start**, type **PowerShell** and open Windows PowerShell as your regular user. Paste one complete line at a time, press Enter and wait for the prompt to return. Stop on errors. If Python 3.14 is already available to `py -3.14`, omit only the installation line.

```powershell
git --version
py install 3.14
py -3.14 --version
```

If an older Python launcher rejects `py install`, use `pymanager install 3.14` from the Python install manager. **WinGet** is the Windows package installer supplied by App Installer. It installs FFmpeg to decode the movies and ffprobe to inspect the files. If both are present, omit this installation command.

```powershell
winget install --id Gyan.FFmpeg --exact --source winget
```

Review any prompts. After installation, close PowerShell and open a new ordinary PowerShell. The Rust target identifies the processor, system and build tools. The next settings select the Microsoft target for this window.

```powershell
ffmpeg -version
ffprobe -version
rustup toolchain install stable-x86_64-pc-windows-msvc
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
rustc -vV
cargo --version
```

Require `host: x86_64-pc-windows-msvc`. If a program is missing, finish its installer and reopen PowerShell. Repeat the tool selection after reopening.

#### 5. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin01` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin01
Set-Location Kelvin01
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 6 | Build the calculator and the lesson

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin01\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```powershell
py -3.14 -m venv .venv
$env:Path = "$PWD\.venv\Scripts;$env:Path"
python -c "import sys; print(sys.executable)"
python -m pip install jupyterlab ipykernel nbconvert
python -m pip check
python -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 8. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory so it reads the required Windows processor settings.

```powershell
$repo = 'https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
Set-Location .upstream
git sparse-checkout set .cargo posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach 266393f94aeae2f2bdc30c1062e0d3b69052a5ae
git rev-parse HEAD
cargo build --release --locked -p posim
Set-Location ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 9. Compile, link and test this lesson

```powershell
Set-Location 01-shallow-water
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 4 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 14 matching outputs and **PASS** for 6 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME\Kelvin01\01-shallow-water`. Keep the same PowerShell window with the private Python environment selected. Type the following line here, outside the notebook.

```powershell
cargo run --release --locked -- lab
```

#### 10. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Edge. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `01-shallow-water`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 11. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 12. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **3 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
let depth = 40
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 13. Read the results in order

Look for **14 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 6 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 9 replies**  Speed in metres per second, offshore decay distance in kilometres and period in hours.

`19.8091     198.091     5.6091`

**Cell 2 / 4 replies**  Crest height one decay distance offshore in metres, then alongshore velocity at the coastal crest in metres per second.

`0.0735759     0.0990454`

**Cell 3 / 1 reply**  Fraction of the energy inside one decay distance from shore. Multiply by 100 for a percentage.

`0.864665`

> One decay distance is where crest height has fallen to about 37 percent of its coastal value. About 86.47 percent of the total energy lies between the coast and that distance.

#### 14. Inspect five pictures and play two videos

**Diagrams**  Compare two water columns at the same elevation. Then identify the pressure forces on a small volume of water and its weight.

**First graph and colour map**  Energy per unit area decreases more rapidly offshore than crest height when both are divided by their coastal values. In the map, locate the crest 400 kilometres along the coast.

**Map video**  Follow the crest towards 800 kilometres over 5.609 simulated hours.

**Second graph and comparison video**  Compare heights 100 kilometres offshore. A depth of 40 metres gives twice the speed obtained at 10 metres.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 15. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 16. Check the saved experiment

Stay in `01-shallow-water`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```powershell
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
..\.upstream\target\release\posim.exe --script lesson.posim
```

Expect **14 posim outputs match** and **PASS** for 6 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[14]` near `0.864665`.

#### 17. Reopen this installation

Open a new PowerShell window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```powershell
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
Set-Location "$HOME\Kelvin01"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
Set-Location 01-shallow-water
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, use Visual Studio Installer > Modify and finish the C++ workload. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 01 Shallow water on Apple silicon macOS

### 1 of 6 | Install the required programs

**Pressure, mass conservation and a coastal Kelvin wave.**  How do water depth and distance from shore affect the speed and height of a coastal wave?

**Your file**  `01-shallow-water/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

A **compiler** translates program text into machine instructions. A **linker** combines compiled parts into a working program. **Git** downloads a project and its revision history. Use a desktop with a browser, internet access and permission to install software.

#### 1. Confirm an Apple silicon Mac

Press **Command+Space**, type **Terminal** and press Return. Terminal accepts commands. Paste one line at a time, press Return and wait for the prompt to return. Stop on errors. Keep the same window open.

```bash
uname -sm
```

Require `Darwin arm64`. On an M-series Mac reporting `x86_64`, quit Terminal. In Finder open Applications > Utilities. Select Terminal, press Command+I and clear **Open using Rosetta** if present. Reopen Terminal and check again. An Intel Mac needs a different build.

#### 2. Install Apple's Command Line Tools

```bash
xcode-select --install
```

Choose **Install** in the dialog. Review the terms and accept if you agree. Wait for **Done**. A request message alone does not mean the tools have finished installing. If already installed, check them directly.

```bash
xcode-select -p
xcrun --find clang
xcrun --find ld
git --version
```

Expect the selected developer folder, paths to the compiler and linker, then a Git version. A working full Xcode installation also qualifies.

#### 3. Install a browser and Homebrew

For video playback, open the address below in Safari, download Chrome for Apple silicon, open the disk image and drag Chrome to Applications. Open Chrome. An existing current Chrome is fine.

<https://www.google.com/chrome/>

**Homebrew** installs Mac software. If `/opt/homebrew/bin/brew` already exists, keep it. Otherwise this command downloads and runs the official installer. Confirm when prompted. Type the administrator password and press Return even though the password is invisible.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

> Use an account with administrator privileges. Keep the default Apple silicon Homebrew location. The next commands set the search path in this window.

### 2 of 6 | Prepare a private project copy

#### 4. Install Python and the movie tools

The first command makes Homebrew available to Terminal. FFmpeg reads the video frames and ffprobe inspects the files. Check for Python 3.13 and two video tool versions.

```bash
eval "$(/opt/homebrew/bin/brew shellenv)"
brew install python@3.13 ffmpeg
python3.13 --version
ffmpeg -version
ffprobe -version
```

#### 5. Install Rust

Rust is the language of the lesson program and calculator. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs. If `rustup --version` already works, omit the installer line. Otherwise run the official installer below as your regular account and choose the default installation.

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
rustup toolchain install stable --profile minimal
export RUSTUP_TOOLCHAIN=stable
rustc -vV
cargo --version
```

The dot followed by a space loads settings into this window. Require `host: aarch64-apple-darwin` from the Rust compiler and a Cargo version.

#### 6. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin01` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```bash
cd "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin01
cd Kelvin01
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

> Use the same Terminal window for the installation. Keep the leading dot and space when loading settings. The selections end when you close this window.

### 3 of 6 | Build the calculator and the lesson

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin01/.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```bash
python3.13 -m venv .venv
. .venv/bin/activate
python3 -c "import sys; print(sys.executable)"
python3 -m pip install jupyterlab ipykernel nbconvert
python3 -m pip check
python3 -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 8. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory.

```bash
repo='https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
cd .upstream
git sparse-checkout set posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach f656982a9eed262f5d99a7dba1753f3f19171f87
git rev-parse HEAD
cargo build --release --locked -p posim
cd ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 9. Compile, link and test this lesson

```bash
cd 01-shallow-water
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 4 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 14 matching outputs and **PASS** for 6 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME/Kelvin01/01-shallow-water`. Keep the same Terminal window with the private Python environment selected. Type the following line here, outside the notebook.

```bash
cargo run --release --locked -- lab
```

#### 10. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Chrome. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `01-shallow-water`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 11. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 12. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **3 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
let depth = 40
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 13. Read the results in order

Look for **14 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 6 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 9 replies**  Speed in metres per second, offshore decay distance in kilometres and period in hours.

`19.8091     198.091     5.6091`

**Cell 2 / 4 replies**  Crest height one decay distance offshore in metres, then alongshore velocity at the coastal crest in metres per second.

`0.0735759     0.0990454`

**Cell 3 / 1 reply**  Fraction of the energy inside one decay distance from shore. Multiply by 100 for a percentage.

`0.864665`

> One decay distance is where crest height has fallen to about 37 percent of its coastal value. About 86.47 percent of the total energy lies between the coast and that distance.

#### 14. Inspect five pictures and play two videos

**Diagrams**  Compare two water columns at the same elevation. Then identify the pressure forces on a small volume of water and its weight.

**First graph and colour map**  Energy per unit area decreases more rapidly offshore than crest height when both are divided by their coastal values. In the map, locate the crest 400 kilometres along the coast.

**Map video**  Follow the crest towards 800 kilometres over 5.609 simulated hours.

**Second graph and comparison video**  Compare heights 100 kilometres offshore. A depth of 40 metres gives twice the speed obtained at 10 metres.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Chrome from Finder. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 15. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 16. Check the saved experiment

Stay in `01-shallow-water`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```bash
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
../.upstream/target/release/posim --script lesson.posim
```

Expect **14 posim outputs match** and **PASS** for 6 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[14]` near `0.864665`.

#### 17. Reopen this installation

Open a new Terminal window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```bash
eval "$(/opt/homebrew/bin/brew shellenv)"
. "$HOME/.cargo/env"
export RUSTUP_TOOLCHAIN=stable
cd "$HOME/Kelvin01"
. .venv/bin/activate
cd 01-shallow-water
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, confirm that `xcrun --find ld` prints a path. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 01 Shallow water on Ubuntu Linux

### 1 of 6 | Install the required programs

**Pressure, mass conservation and a coastal Kelvin wave.**  How do water depth and distance from shore affect the speed and height of a coastal wave?

**Your file**  `01-shallow-water/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

A **compiler** translates program text into machine instructions. A **linker** combines compiled parts into a working program. **Git** downloads a project and its revision history. Use a desktop with a browser, internet access and permission to install software.

#### 1. Confirm Ubuntu Desktop and the processor

Use Ubuntu Desktop 24.04 or 26.04 on 64-bit Intel or AMD hardware. Open Firefox from **Show Applications**. Press **Ctrl+Alt+T** to open Terminal, the application for typing commands. Paste one line at a time with **Ctrl+Shift+V**, press Enter and wait for the prompt to return. Stop on errors.

```bash
uname -sm
cat /etc/os-release
```

Require `Linux x86_64` and Ubuntu with `VERSION_ID` equal to `24.04` or `26.04`. This build does not cover Linux on an Arm processor.

#### 2. Install the operating system packages

A **package** is a collection of files installed together. Ubuntu's **apt** program downloads and installs packages. **sudo** requests permission for one administrator command. Enter your own password if asked. No characters appear as you type. Review each package list. Confirm installation with **Y** and Enter.

```bash
sudo apt update
sudo apt install build-essential ca-certificates curl git
sudo apt install python3 python3-venv python3-pip
sudo apt install ffmpeg fonts-liberation
```

The first installation supplies the compiler, linker, Git and secure download tools. The second supplies Python and tools for a private set of packages. FFmpeg reads video frames. The last package supplies fonts. If Firefox is missing, open **App Center**, search for **Firefox**, choose **Install** and launch it.

#### 3. Check the programs

```bash
cc --version
ld --version
git --version
curl --version
python3 --version
ffmpeg -version
ffprobe -version
```

> Each program should report its version. ffprobe inspects video files. If apt reports a lock while system updates are running, let those updates finish and repeat the failed command.

### 2 of 6 | Prepare a private project copy

#### 4. Install Rust

Rust is the language of the lesson program and calculator. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs. If `rustup --version` already works, omit the installer line. Otherwise run the official installer below as your regular account and choose the default installation.

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
rustup toolchain install stable --profile minimal
export RUSTUP_TOOLCHAIN=stable
rustc -vV
cargo --version
```

The dot followed by a space loads settings into this window. Require `host: x86_64-unknown-linux-gnu` from the Rust compiler and a Cargo version.

#### 5. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin01` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```bash
cd "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin01
cd Kelvin01
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

> Use the same Terminal window for the installation. Keep the leading dot and space when loading settings. The selections end when you close this window.

### 3 of 6 | Build the calculator and the lesson

#### 6. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin01/.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```bash
python3 -m venv .venv
. .venv/bin/activate
python3 -c "import sys; print(sys.executable)"
python3 -m pip install jupyterlab ipykernel nbconvert
python3 -m pip check
python3 -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 7. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory.

```bash
repo='https://github.com/once-ere/rustSolveIt_linux_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
cd .upstream
git sparse-checkout set posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach c5eb83d9e27a7b3c7fc98823a87686e001121b2c
git rev-parse HEAD
cargo build --release --locked -p posim
cd ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 8. Compile, link and test this lesson

```bash
cd 01-shallow-water
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 4 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 14 matching outputs and **PASS** for 6 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME/Kelvin01/01-shallow-water`. Keep the same Terminal window with the private Python environment selected. Type the following line here, outside the notebook.

```bash
cargo run --release --locked -- lab
```

#### 9. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Firefox. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `01-shallow-water`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 10. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 11. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **3 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
let depth = 40
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 12. Read the results in order

Look for **14 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 6 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 9 replies**  Speed in metres per second, offshore decay distance in kilometres and period in hours.

`19.8091     198.091     5.6091`

**Cell 2 / 4 replies**  Crest height one decay distance offshore in metres, then alongshore velocity at the coastal crest in metres per second.

`0.0735759     0.0990454`

**Cell 3 / 1 reply**  Fraction of the energy inside one decay distance from shore. Multiply by 100 for a percentage.

`0.864665`

> One decay distance is where crest height has fallen to about 37 percent of its coastal value. About 86.47 percent of the total energy lies between the coast and that distance.

#### 13. Inspect five pictures and play two videos

**Diagrams**  Compare two water columns at the same elevation. Then identify the pressure forces on a small volume of water and its weight.

**First graph and colour map**  Energy per unit area decreases more rapidly offshore than crest height when both are divided by their coastal values. In the map, locate the crest 400 kilometres along the coast.

**Map video**  Follow the crest towards 800 kilometres over 5.609 simulated hours.

**Second graph and comparison video**  Compare heights 100 kilometres offshore. A depth of 40 metres gives twice the speed obtained at 10 metres.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Firefox from Files. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 14. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 15. Check the saved experiment

Stay in `01-shallow-water`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```bash
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
../.upstream/target/release/posim --script lesson.posim
```

Expect **14 posim outputs match** and **PASS** for 6 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[14]` near `0.864665`.

#### 16. Reopen this installation

Open a new Terminal window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```bash
. "$HOME/.cargo/env"
export RUSTUP_TOOLCHAIN=stable
cd "$HOME/Kelvin01"
. .venv/bin/activate
cd 01-shallow-water
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, install `build-essential` and verify `ld --version`. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 02 Two ocean layers on Windows 11

### 1 of 6 | Install the required programs

**An internal Kelvin wave in a two-layer ocean.**  Why do the upper and lower layers of the ocean move in opposite directions as an internal wave passes?

**Your file**  `02-baroclinic-ocean/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust is the language of the calculator and the lesson program. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 6 | Prepare a private project copy

#### 4. Open PowerShell and check the tools

Open **Start**, type **PowerShell** and open Windows PowerShell as your regular user. Paste one complete line at a time, press Enter and wait for the prompt to return. Stop on errors. If Python 3.14 is already available to `py -3.14`, omit only the installation line.

```powershell
git --version
py install 3.14
py -3.14 --version
```

If an older Python launcher rejects `py install`, use `pymanager install 3.14` from the Python install manager. **WinGet** is the Windows package installer supplied by App Installer. It installs FFmpeg to decode the movies and ffprobe to inspect the files. If both are present, omit this installation command.

```powershell
winget install --id Gyan.FFmpeg --exact --source winget
```

Review any prompts. After installation, close PowerShell and open a new ordinary PowerShell. The Rust target identifies the processor, system and build tools. The next settings select the Microsoft target for this window.

```powershell
ffmpeg -version
ffprobe -version
rustup toolchain install stable-x86_64-pc-windows-msvc
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
rustc -vV
cargo --version
```

Require `host: x86_64-pc-windows-msvc`. If a program is missing, finish its installer and reopen PowerShell. Repeat the tool selection after reopening.

#### 5. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin02` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin02
Set-Location Kelvin02
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 6 | Build the calculator and the lesson

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin02\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```powershell
py -3.14 -m venv .venv
$env:Path = "$PWD\.venv\Scripts;$env:Path"
python -c "import sys; print(sys.executable)"
python -m pip install jupyterlab ipykernel nbconvert
python -m pip check
python -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 8. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory so it reads the required Windows processor settings.

```powershell
$repo = 'https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
Set-Location .upstream
git sparse-checkout set .cargo posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach 266393f94aeae2f2bdc30c1062e0d3b69052a5ae
git rev-parse HEAD
cargo build --release --locked -p posim
Set-Location ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 9. Compile, link and test this lesson

```powershell
Set-Location 02-baroclinic-ocean
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 4 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 19 matching outputs and **PASS** for 9 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME\Kelvin02\02-baroclinic-ocean`. Keep the same PowerShell window with the private Python environment selected. Type the following line here, outside the notebook.

```powershell
cargo run --release --locked -- lab
```

#### 10. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Edge. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `02-baroclinic-ocean`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 11. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 12. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **3 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
let upper = 200
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 13. Read the results in order

Look for **19 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 9 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 7 replies**  Reduced gravity in metres per second squared, then speeds in metres per second for a finite and an infinitely deep lower layer.

`0.0287122     2.33566     2.39634`

**Cell 2 / 6 replies**  Upper and lower velocities in metres per second. Adding the velocities weighted by their layer depths gives zero net volume flow per unit width.

`0.0934265     -0.00491718     0`

**Cell 3 / 6 replies**  Equatorial width in kilometres, displacement at that width in metres and travel time across 10,000 kilometres in days.

`318.67     4.85225     49.5537`

> The zero in cell 2 describes a cancellation between two moving layers. Neither layer is at rest.

#### 14. Inspect five pictures and play two videos

**Diagrams**  Locate the interface separating the layers. Compare the arrows showing the effects of rotation north and south of the equator.

**First graph and colour map**  Look for velocities of opposite signs above and below the interface. Locate the blue centre in the map.

**Map video**  The centre changes from blue to red and back to blue over about 49.554 simulated days.

**Second graph and comparison video**  Compare the downward displacement of the interface for upper layers 200 and 2,000 metres thick. The total depth stays fixed.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 15. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 16. Check the saved experiment

Stay in `02-baroclinic-ocean`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```powershell
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
..\.upstream\target\release\posim.exe --script lesson.posim
```

Expect **19 posim outputs match** and **PASS** for 9 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[19]` near `49.5537`.

#### 17. Reopen this installation

Open a new PowerShell window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```powershell
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
Set-Location "$HOME\Kelvin02"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
Set-Location 02-baroclinic-ocean
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, use Visual Studio Installer > Modify and finish the C++ workload. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 02 Two ocean layers on Apple silicon macOS

### 1 of 6 | Install the required programs

**An internal Kelvin wave in a two-layer ocean.**  Why do the upper and lower layers of the ocean move in opposite directions as an internal wave passes?

**Your file**  `02-baroclinic-ocean/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

A **compiler** translates program text into machine instructions. A **linker** combines compiled parts into a working program. **Git** downloads a project and its revision history. Use a desktop with a browser, internet access and permission to install software.

#### 1. Confirm an Apple silicon Mac

Press **Command+Space**, type **Terminal** and press Return. Terminal accepts commands. Paste one line at a time, press Return and wait for the prompt to return. Stop on errors. Keep the same window open.

```bash
uname -sm
```

Require `Darwin arm64`. On an M-series Mac reporting `x86_64`, quit Terminal. In Finder open Applications > Utilities. Select Terminal, press Command+I and clear **Open using Rosetta** if present. Reopen Terminal and check again. An Intel Mac needs a different build.

#### 2. Install Apple's Command Line Tools

```bash
xcode-select --install
```

Choose **Install** in the dialog. Review the terms and accept if you agree. Wait for **Done**. A request message alone does not mean the tools have finished installing. If already installed, check them directly.

```bash
xcode-select -p
xcrun --find clang
xcrun --find ld
git --version
```

Expect the selected developer folder, paths to the compiler and linker, then a Git version. A working full Xcode installation also qualifies.

#### 3. Install a browser and Homebrew

For video playback, open the address below in Safari, download Chrome for Apple silicon, open the disk image and drag Chrome to Applications. Open Chrome. An existing current Chrome is fine.

<https://www.google.com/chrome/>

**Homebrew** installs Mac software. If `/opt/homebrew/bin/brew` already exists, keep it. Otherwise this command downloads and runs the official installer. Confirm when prompted. Type the administrator password and press Return even though the password is invisible.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

> Use an account with administrator privileges. Keep the default Apple silicon Homebrew location. The next commands set the search path in this window.

### 2 of 6 | Prepare a private project copy

#### 4. Install Python and the movie tools

The first command makes Homebrew available to Terminal. FFmpeg reads the video frames and ffprobe inspects the files. Check for Python 3.13 and two video tool versions.

```bash
eval "$(/opt/homebrew/bin/brew shellenv)"
brew install python@3.13 ffmpeg
python3.13 --version
ffmpeg -version
ffprobe -version
```

#### 5. Install Rust

Rust is the language of the lesson program and calculator. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs. If `rustup --version` already works, omit the installer line. Otherwise run the official installer below as your regular account and choose the default installation.

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
rustup toolchain install stable --profile minimal
export RUSTUP_TOOLCHAIN=stable
rustc -vV
cargo --version
```

The dot followed by a space loads settings into this window. Require `host: aarch64-apple-darwin` from the Rust compiler and a Cargo version.

#### 6. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin02` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```bash
cd "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin02
cd Kelvin02
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

> Use the same Terminal window for the installation. Keep the leading dot and space when loading settings. The selections end when you close this window.

### 3 of 6 | Build the calculator and the lesson

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin02/.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```bash
python3.13 -m venv .venv
. .venv/bin/activate
python3 -c "import sys; print(sys.executable)"
python3 -m pip install jupyterlab ipykernel nbconvert
python3 -m pip check
python3 -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 8. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory.

```bash
repo='https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
cd .upstream
git sparse-checkout set posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach f656982a9eed262f5d99a7dba1753f3f19171f87
git rev-parse HEAD
cargo build --release --locked -p posim
cd ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 9. Compile, link and test this lesson

```bash
cd 02-baroclinic-ocean
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 4 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 19 matching outputs and **PASS** for 9 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME/Kelvin02/02-baroclinic-ocean`. Keep the same Terminal window with the private Python environment selected. Type the following line here, outside the notebook.

```bash
cargo run --release --locked -- lab
```

#### 10. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Chrome. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `02-baroclinic-ocean`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 11. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 12. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **3 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
let upper = 200
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 13. Read the results in order

Look for **19 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 9 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 7 replies**  Reduced gravity in metres per second squared, then speeds in metres per second for a finite and an infinitely deep lower layer.

`0.0287122     2.33566     2.39634`

**Cell 2 / 6 replies**  Upper and lower velocities in metres per second. Adding the velocities weighted by their layer depths gives zero net volume flow per unit width.

`0.0934265     -0.00491718     0`

**Cell 3 / 6 replies**  Equatorial width in kilometres, displacement at that width in metres and travel time across 10,000 kilometres in days.

`318.67     4.85225     49.5537`

> The zero in cell 2 describes a cancellation between two moving layers. Neither layer is at rest.

#### 14. Inspect five pictures and play two videos

**Diagrams**  Locate the interface separating the layers. Compare the arrows showing the effects of rotation north and south of the equator.

**First graph and colour map**  Look for velocities of opposite signs above and below the interface. Locate the blue centre in the map.

**Map video**  The centre changes from blue to red and back to blue over about 49.554 simulated days.

**Second graph and comparison video**  Compare the downward displacement of the interface for upper layers 200 and 2,000 metres thick. The total depth stays fixed.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Chrome from Finder. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 15. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 16. Check the saved experiment

Stay in `02-baroclinic-ocean`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```bash
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
../.upstream/target/release/posim --script lesson.posim
```

Expect **19 posim outputs match** and **PASS** for 9 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[19]` near `49.5537`.

#### 17. Reopen this installation

Open a new Terminal window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```bash
eval "$(/opt/homebrew/bin/brew shellenv)"
. "$HOME/.cargo/env"
export RUSTUP_TOOLCHAIN=stable
cd "$HOME/Kelvin02"
. .venv/bin/activate
cd 02-baroclinic-ocean
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, confirm that `xcrun --find ld` prints a path. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 02 Two ocean layers on Ubuntu Linux

### 1 of 6 | Install the required programs

**An internal Kelvin wave in a two-layer ocean.**  Why do the upper and lower layers of the ocean move in opposite directions as an internal wave passes?

**Your file**  `02-baroclinic-ocean/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

A **compiler** translates program text into machine instructions. A **linker** combines compiled parts into a working program. **Git** downloads a project and its revision history. Use a desktop with a browser, internet access and permission to install software.

#### 1. Confirm Ubuntu Desktop and the processor

Use Ubuntu Desktop 24.04 or 26.04 on 64-bit Intel or AMD hardware. Open Firefox from **Show Applications**. Press **Ctrl+Alt+T** to open Terminal, the application for typing commands. Paste one line at a time with **Ctrl+Shift+V**, press Enter and wait for the prompt to return. Stop on errors.

```bash
uname -sm
cat /etc/os-release
```

Require `Linux x86_64` and Ubuntu with `VERSION_ID` equal to `24.04` or `26.04`. This build does not cover Linux on an Arm processor.

#### 2. Install the operating system packages

A **package** is a collection of files installed together. Ubuntu's **apt** program downloads and installs packages. **sudo** requests permission for one administrator command. Enter your own password if asked. No characters appear as you type. Review each package list. Confirm installation with **Y** and Enter.

```bash
sudo apt update
sudo apt install build-essential ca-certificates curl git
sudo apt install python3 python3-venv python3-pip
sudo apt install ffmpeg fonts-liberation
```

The first installation supplies the compiler, linker, Git and secure download tools. The second supplies Python and tools for a private set of packages. FFmpeg reads video frames. The last package supplies fonts. If Firefox is missing, open **App Center**, search for **Firefox**, choose **Install** and launch it.

#### 3. Check the programs

```bash
cc --version
ld --version
git --version
curl --version
python3 --version
ffmpeg -version
ffprobe -version
```

> Each program should report its version. ffprobe inspects video files. If apt reports a lock while system updates are running, let those updates finish and repeat the failed command.

### 2 of 6 | Prepare a private project copy

#### 4. Install Rust

Rust is the language of the lesson program and calculator. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs. If `rustup --version` already works, omit the installer line. Otherwise run the official installer below as your regular account and choose the default installation.

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
rustup toolchain install stable --profile minimal
export RUSTUP_TOOLCHAIN=stable
rustc -vV
cargo --version
```

The dot followed by a space loads settings into this window. Require `host: x86_64-unknown-linux-gnu` from the Rust compiler and a Cargo version.

#### 5. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin02` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```bash
cd "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin02
cd Kelvin02
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

> Use the same Terminal window for the installation. Keep the leading dot and space when loading settings. The selections end when you close this window.

### 3 of 6 | Build the calculator and the lesson

#### 6. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin02/.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```bash
python3 -m venv .venv
. .venv/bin/activate
python3 -c "import sys; print(sys.executable)"
python3 -m pip install jupyterlab ipykernel nbconvert
python3 -m pip check
python3 -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 7. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory.

```bash
repo='https://github.com/once-ere/rustSolveIt_linux_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
cd .upstream
git sparse-checkout set posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach c5eb83d9e27a7b3c7fc98823a87686e001121b2c
git rev-parse HEAD
cargo build --release --locked -p posim
cd ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 8. Compile, link and test this lesson

```bash
cd 02-baroclinic-ocean
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 4 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 19 matching outputs and **PASS** for 9 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME/Kelvin02/02-baroclinic-ocean`. Keep the same Terminal window with the private Python environment selected. Type the following line here, outside the notebook.

```bash
cargo run --release --locked -- lab
```

#### 9. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Firefox. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `02-baroclinic-ocean`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 10. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 11. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **3 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
let upper = 200
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 12. Read the results in order

Look for **19 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 9 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 7 replies**  Reduced gravity in metres per second squared, then speeds in metres per second for a finite and an infinitely deep lower layer.

`0.0287122     2.33566     2.39634`

**Cell 2 / 6 replies**  Upper and lower velocities in metres per second. Adding the velocities weighted by their layer depths gives zero net volume flow per unit width.

`0.0934265     -0.00491718     0`

**Cell 3 / 6 replies**  Equatorial width in kilometres, displacement at that width in metres and travel time across 10,000 kilometres in days.

`318.67     4.85225     49.5537`

> The zero in cell 2 describes a cancellation between two moving layers. Neither layer is at rest.

#### 13. Inspect five pictures and play two videos

**Diagrams**  Locate the interface separating the layers. Compare the arrows showing the effects of rotation north and south of the equator.

**First graph and colour map**  Look for velocities of opposite signs above and below the interface. Locate the blue centre in the map.

**Map video**  The centre changes from blue to red and back to blue over about 49.554 simulated days.

**Second graph and comparison video**  Compare the downward displacement of the interface for upper layers 200 and 2,000 metres thick. The total depth stays fixed.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Firefox from Files. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 14. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 15. Check the saved experiment

Stay in `02-baroclinic-ocean`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```bash
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
../.upstream/target/release/posim --script lesson.posim
```

Expect **19 posim outputs match** and **PASS** for 9 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[19]` near `49.5537`.

#### 16. Reopen this installation

Open a new Terminal window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```bash
. "$HOME/.cargo/env"
export RUSTUP_TOOLCHAIN=stable
cd "$HOME/Kelvin02"
. .venv/bin/activate
cd 02-baroclinic-ocean
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, install `build-essential` and verify `ld --version`. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 03 A rotating channel on Windows 11

### 1 of 6 | Install the required programs

**Nonlinear steepening and solitary Kelvin waves in a rotating channel.**  When does the front of a channel wave steepen, and how fast does a solitary crest travel?

**Your file**  `03-rotating-channel/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust is the language of the calculator and the lesson program. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 6 | Prepare a private project copy

#### 4. Open PowerShell and check the tools

Open **Start**, type **PowerShell** and open Windows PowerShell as your regular user. Paste one complete line at a time, press Enter and wait for the prompt to return. Stop on errors. If Python 3.14 is already available to `py -3.14`, omit only the installation line.

```powershell
git --version
py install 3.14
py -3.14 --version
```

If an older Python launcher rejects `py install`, use `pymanager install 3.14` from the Python install manager. **WinGet** is the Windows package installer supplied by App Installer. It installs FFmpeg to decode the movies and ffprobe to inspect the files. If both are present, omit this installation command.

```powershell
winget install --id Gyan.FFmpeg --exact --source winget
```

Review any prompts. After installation, close PowerShell and open a new ordinary PowerShell. The Rust target identifies the processor, system and build tools. The next settings select the Microsoft target for this window.

```powershell
ffmpeg -version
ffprobe -version
rustup toolchain install stable-x86_64-pc-windows-msvc
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
rustc -vV
cargo --version
```

Require `host: x86_64-pc-windows-msvc`. If a program is missing, finish its installer and reopen PowerShell. Repeat the tool selection after reopening.

#### 5. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin03` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin03
Set-Location Kelvin03
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 6 | Build the calculator and the lesson

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin03\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```powershell
py -3.14 -m venv .venv
$env:Path = "$PWD\.venv\Scripts;$env:Path"
python -c "import sys; print(sys.executable)"
python -m pip install jupyterlab ipykernel nbconvert
python -m pip check
python -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 8. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory so it reads the required Windows processor settings.

```powershell
$repo = 'https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
Set-Location .upstream
git sparse-checkout set .cargo posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach 266393f94aeae2f2bdc30c1062e0d3b69052a5ae
git rev-parse HEAD
cargo build --release --locked -p posim
Set-Location ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 9. Compile, link and test this lesson

```powershell
Set-Location 03-rotating-channel
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 5 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 21 matching outputs and **PASS** for 9 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME\Kelvin03\03-rotating-channel`. Keep the same PowerShell window with the private Python environment selected. Type the following line here, outside the notebook.

```powershell
cargo run --release --locked -- lab
```

#### 10. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Edge. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `03-rotating-channel`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 11. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 12. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **3 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
let depth = 0.1
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 13. Read the results in order

Look for **21 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 9 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 9 replies**  Small-wave speed in metres per second, decay distance in metres and the coefficient of nonlinear steepening per second.

`0.990454     3.96182     12.1549`

**Cell 2 / 5 replies**  Predicted time in seconds until the idealized slope becomes infinite, then the factor by which the slope has grown at 85 percent of that time.

`26.1877     6.66667`

**Cell 3 / 7 replies**  Dispersion coefficient in cubic metres per second, pulse speed in metres per second, length scale in metres and far-wall height in millimetres.

`0.00165076     1.00666     0.638302     2.41446`

> The predicted slope singularity belongs to the steepening calculation. The movie of a solitary pulse includes dispersion.

#### 14. Inspect five pictures and play two videos

**Diagrams**  Identify the two channel walls. Then follow the paths of points with equal surface elevation and see where their spacing narrows.

**First graph and colour map**  Compare the dashed, steeper front with the original curve. Locate the solitary crest in the map.

**Map video**  The solitary crest moves from 2 to 10 metres over 7.947 simulated seconds.

**Second graph and comparison video**  Compare wall heights for initial peaks of 4 and 2 millimetres. The position axis moves with a very small wave.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 15. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 16. Check the saved experiment

Stay in `03-rotating-channel`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```powershell
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
..\.upstream\target\release\posim.exe --script lesson.posim
```

Expect **21 posim outputs match** and **PASS** for 9 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[21]` near `2.41446`.

#### 17. Reopen this installation

Open a new PowerShell window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```powershell
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
Set-Location "$HOME\Kelvin03"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
Set-Location 03-rotating-channel
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, use Visual Studio Installer > Modify and finish the C++ workload. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 03 A rotating channel on Apple silicon macOS

### 1 of 6 | Install the required programs

**Nonlinear steepening and solitary Kelvin waves in a rotating channel.**  When does the front of a channel wave steepen, and how fast does a solitary crest travel?

**Your file**  `03-rotating-channel/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

A **compiler** translates program text into machine instructions. A **linker** combines compiled parts into a working program. **Git** downloads a project and its revision history. Use a desktop with a browser, internet access and permission to install software.

#### 1. Confirm an Apple silicon Mac

Press **Command+Space**, type **Terminal** and press Return. Terminal accepts commands. Paste one line at a time, press Return and wait for the prompt to return. Stop on errors. Keep the same window open.

```bash
uname -sm
```

Require `Darwin arm64`. On an M-series Mac reporting `x86_64`, quit Terminal. In Finder open Applications > Utilities. Select Terminal, press Command+I and clear **Open using Rosetta** if present. Reopen Terminal and check again. An Intel Mac needs a different build.

#### 2. Install Apple's Command Line Tools

```bash
xcode-select --install
```

Choose **Install** in the dialog. Review the terms and accept if you agree. Wait for **Done**. A request message alone does not mean the tools have finished installing. If already installed, check them directly.

```bash
xcode-select -p
xcrun --find clang
xcrun --find ld
git --version
```

Expect the selected developer folder, paths to the compiler and linker, then a Git version. A working full Xcode installation also qualifies.

#### 3. Install a browser and Homebrew

For video playback, open the address below in Safari, download Chrome for Apple silicon, open the disk image and drag Chrome to Applications. Open Chrome. An existing current Chrome is fine.

<https://www.google.com/chrome/>

**Homebrew** installs Mac software. If `/opt/homebrew/bin/brew` already exists, keep it. Otherwise this command downloads and runs the official installer. Confirm when prompted. Type the administrator password and press Return even though the password is invisible.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

> Use an account with administrator privileges. Keep the default Apple silicon Homebrew location. The next commands set the search path in this window.

### 2 of 6 | Prepare a private project copy

#### 4. Install Python and the movie tools

The first command makes Homebrew available to Terminal. FFmpeg reads the video frames and ffprobe inspects the files. Check for Python 3.13 and two video tool versions.

```bash
eval "$(/opt/homebrew/bin/brew shellenv)"
brew install python@3.13 ffmpeg
python3.13 --version
ffmpeg -version
ffprobe -version
```

#### 5. Install Rust

Rust is the language of the lesson program and calculator. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs. If `rustup --version` already works, omit the installer line. Otherwise run the official installer below as your regular account and choose the default installation.

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
rustup toolchain install stable --profile minimal
export RUSTUP_TOOLCHAIN=stable
rustc -vV
cargo --version
```

The dot followed by a space loads settings into this window. Require `host: aarch64-apple-darwin` from the Rust compiler and a Cargo version.

#### 6. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin03` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```bash
cd "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin03
cd Kelvin03
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

> Use the same Terminal window for the installation. Keep the leading dot and space when loading settings. The selections end when you close this window.

### 3 of 6 | Build the calculator and the lesson

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin03/.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```bash
python3.13 -m venv .venv
. .venv/bin/activate
python3 -c "import sys; print(sys.executable)"
python3 -m pip install jupyterlab ipykernel nbconvert
python3 -m pip check
python3 -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 8. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory.

```bash
repo='https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
cd .upstream
git sparse-checkout set posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach f656982a9eed262f5d99a7dba1753f3f19171f87
git rev-parse HEAD
cargo build --release --locked -p posim
cd ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 9. Compile, link and test this lesson

```bash
cd 03-rotating-channel
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 5 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 21 matching outputs and **PASS** for 9 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME/Kelvin03/03-rotating-channel`. Keep the same Terminal window with the private Python environment selected. Type the following line here, outside the notebook.

```bash
cargo run --release --locked -- lab
```

#### 10. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Chrome. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `03-rotating-channel`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 11. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 12. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **3 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
let depth = 0.1
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 13. Read the results in order

Look for **21 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 9 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 9 replies**  Small-wave speed in metres per second, decay distance in metres and the coefficient of nonlinear steepening per second.

`0.990454     3.96182     12.1549`

**Cell 2 / 5 replies**  Predicted time in seconds until the idealized slope becomes infinite, then the factor by which the slope has grown at 85 percent of that time.

`26.1877     6.66667`

**Cell 3 / 7 replies**  Dispersion coefficient in cubic metres per second, pulse speed in metres per second, length scale in metres and far-wall height in millimetres.

`0.00165076     1.00666     0.638302     2.41446`

> The predicted slope singularity belongs to the steepening calculation. The movie of a solitary pulse includes dispersion.

#### 14. Inspect five pictures and play two videos

**Diagrams**  Identify the two channel walls. Then follow the paths of points with equal surface elevation and see where their spacing narrows.

**First graph and colour map**  Compare the dashed, steeper front with the original curve. Locate the solitary crest in the map.

**Map video**  The solitary crest moves from 2 to 10 metres over 7.947 simulated seconds.

**Second graph and comparison video**  Compare wall heights for initial peaks of 4 and 2 millimetres. The position axis moves with a very small wave.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Chrome from Finder. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 15. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 16. Check the saved experiment

Stay in `03-rotating-channel`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```bash
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
../.upstream/target/release/posim --script lesson.posim
```

Expect **21 posim outputs match** and **PASS** for 9 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[21]` near `2.41446`.

#### 17. Reopen this installation

Open a new Terminal window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```bash
eval "$(/opt/homebrew/bin/brew shellenv)"
. "$HOME/.cargo/env"
export RUSTUP_TOOLCHAIN=stable
cd "$HOME/Kelvin03"
. .venv/bin/activate
cd 03-rotating-channel
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, confirm that `xcrun --find ld` prints a path. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 03 A rotating channel on Ubuntu Linux

### 1 of 6 | Install the required programs

**Nonlinear steepening and solitary Kelvin waves in a rotating channel.**  When does the front of a channel wave steepen, and how fast does a solitary crest travel?

**Your file**  `03-rotating-channel/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

A **compiler** translates program text into machine instructions. A **linker** combines compiled parts into a working program. **Git** downloads a project and its revision history. Use a desktop with a browser, internet access and permission to install software.

#### 1. Confirm Ubuntu Desktop and the processor

Use Ubuntu Desktop 24.04 or 26.04 on 64-bit Intel or AMD hardware. Open Firefox from **Show Applications**. Press **Ctrl+Alt+T** to open Terminal, the application for typing commands. Paste one line at a time with **Ctrl+Shift+V**, press Enter and wait for the prompt to return. Stop on errors.

```bash
uname -sm
cat /etc/os-release
```

Require `Linux x86_64` and Ubuntu with `VERSION_ID` equal to `24.04` or `26.04`. This build does not cover Linux on an Arm processor.

#### 2. Install the operating system packages

A **package** is a collection of files installed together. Ubuntu's **apt** program downloads and installs packages. **sudo** requests permission for one administrator command. Enter your own password if asked. No characters appear as you type. Review each package list. Confirm installation with **Y** and Enter.

```bash
sudo apt update
sudo apt install build-essential ca-certificates curl git
sudo apt install python3 python3-venv python3-pip
sudo apt install ffmpeg fonts-liberation
```

The first installation supplies the compiler, linker, Git and secure download tools. The second supplies Python and tools for a private set of packages. FFmpeg reads video frames. The last package supplies fonts. If Firefox is missing, open **App Center**, search for **Firefox**, choose **Install** and launch it.

#### 3. Check the programs

```bash
cc --version
ld --version
git --version
curl --version
python3 --version
ffmpeg -version
ffprobe -version
```

> Each program should report its version. ffprobe inspects video files. If apt reports a lock while system updates are running, let those updates finish and repeat the failed command.

### 2 of 6 | Prepare a private project copy

#### 4. Install Rust

Rust is the language of the lesson program and calculator. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs. If `rustup --version` already works, omit the installer line. Otherwise run the official installer below as your regular account and choose the default installation.

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
rustup toolchain install stable --profile minimal
export RUSTUP_TOOLCHAIN=stable
rustc -vV
cargo --version
```

The dot followed by a space loads settings into this window. Require `host: x86_64-unknown-linux-gnu` from the Rust compiler and a Cargo version.

#### 5. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin03` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```bash
cd "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin03
cd Kelvin03
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

> Use the same Terminal window for the installation. Keep the leading dot and space when loading settings. The selections end when you close this window.

### 3 of 6 | Build the calculator and the lesson

#### 6. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin03/.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```bash
python3 -m venv .venv
. .venv/bin/activate
python3 -c "import sys; print(sys.executable)"
python3 -m pip install jupyterlab ipykernel nbconvert
python3 -m pip check
python3 -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 7. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory.

```bash
repo='https://github.com/once-ere/rustSolveIt_linux_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
cd .upstream
git sparse-checkout set posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach c5eb83d9e27a7b3c7fc98823a87686e001121b2c
git rev-parse HEAD
cargo build --release --locked -p posim
cd ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 8. Compile, link and test this lesson

```bash
cd 03-rotating-channel
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 5 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 21 matching outputs and **PASS** for 9 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME/Kelvin03/03-rotating-channel`. Keep the same Terminal window with the private Python environment selected. Type the following line here, outside the notebook.

```bash
cargo run --release --locked -- lab
```

#### 9. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Firefox. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `03-rotating-channel`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 10. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 11. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **3 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
let depth = 0.1
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 12. Read the results in order

Look for **21 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 9 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 9 replies**  Small-wave speed in metres per second, decay distance in metres and the coefficient of nonlinear steepening per second.

`0.990454     3.96182     12.1549`

**Cell 2 / 5 replies**  Predicted time in seconds until the idealized slope becomes infinite, then the factor by which the slope has grown at 85 percent of that time.

`26.1877     6.66667`

**Cell 3 / 7 replies**  Dispersion coefficient in cubic metres per second, pulse speed in metres per second, length scale in metres and far-wall height in millimetres.

`0.00165076     1.00666     0.638302     2.41446`

> The predicted slope singularity belongs to the steepening calculation. The movie of a solitary pulse includes dispersion.

#### 13. Inspect five pictures and play two videos

**Diagrams**  Identify the two channel walls. Then follow the paths of points with equal surface elevation and see where their spacing narrows.

**First graph and colour map**  Compare the dashed, steeper front with the original curve. Locate the solitary crest in the map.

**Map video**  The solitary crest moves from 2 to 10 metres over 7.947 simulated seconds.

**Second graph and comparison video**  Compare wall heights for initial peaks of 4 and 2 millimetres. The position axis moves with a very small wave.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Firefox from Files. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 14. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 15. Check the saved experiment

Stay in `03-rotating-channel`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```bash
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
../.upstream/target/release/posim --script lesson.posim
```

Expect **21 posim outputs match** and **PASS** for 9 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[21]` near `2.41446`.

#### 16. Reopen this installation

Open a new Terminal window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```bash
. "$HOME/.cargo/env"
export RUSTUP_TOOLCHAIN=stable
cd "$HOME/Kelvin03"
. .venv/bin/activate
cd 03-rotating-channel
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, install `build-essential` and verify `ld --version`. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 04 Equatorial waves on Windows 11

### 1 of 6 | Install the required programs

**Topologically protected equatorial waves.**  How can the crests of a wave move west while a group of waves travels east?

**Your file**  `04-equatorial-topology/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust is the language of the calculator and the lesson program. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 6 | Prepare a private project copy

#### 4. Open PowerShell and check the tools

Open **Start**, type **PowerShell** and open Windows PowerShell as your regular user. Paste one complete line at a time, press Enter and wait for the prompt to return. Stop on errors. If Python 3.14 is already available to `py -3.14`, omit only the installation line.

```powershell
git --version
py install 3.14
py -3.14 --version
```

If an older Python launcher rejects `py install`, use `pymanager install 3.14` from the Python install manager. **WinGet** is the Windows package installer supplied by App Installer. It installs FFmpeg to decode the movies and ffprobe to inspect the files. If both are present, omit this installation command.

```powershell
winget install --id Gyan.FFmpeg --exact --source winget
```

Review any prompts. After installation, close PowerShell and open a new ordinary PowerShell. The Rust target identifies the processor, system and build tools. The next settings select the Microsoft target for this window.

```powershell
ffmpeg -version
ffprobe -version
rustup toolchain install stable-x86_64-pc-windows-msvc
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
rustc -vV
cargo --version
```

Require `host: x86_64-pc-windows-msvc`. If a program is missing, finish its installer and reopen PowerShell. Repeat the tool selection after reopening.

#### 5. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin04` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin04
Set-Location Kelvin04
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 6 | Build the calculator and the lesson

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin04\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```powershell
py -3.14 -m venv .venv
$env:Path = "$PWD\.venv\Scripts;$env:Path"
python -c "import sys; print(sys.executable)"
python -m pip install jupyterlab ipykernel nbconvert
python -m pip check
python -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 8. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory so it reads the required Windows processor settings.

```powershell
$repo = 'https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
Set-Location .upstream
git sparse-checkout set .cargo posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach 266393f94aeae2f2bdc30c1062e0d3b69052a5ae
git rev-parse HEAD
cargo build --release --locked -p posim
Set-Location ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 9. Compile, link and test this lesson

```powershell
Set-Location 04-equatorial-topology
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 4 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 14 matching outputs and **PASS** for 9 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME\Kelvin04\04-equatorial-topology`. Keep the same PowerShell window with the private Python environment selected. Type the following line here, outside the notebook.

```powershell
cargo run --release --locked -- lab
```

#### 10. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Edge. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `04-equatorial-topology`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 11. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 12. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **4 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
def frequency(east,north,rotation) { sqrt(east*east+north*north+rotation*rotation) }
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 13. Read the results in order

Look for **14 replies** across 4 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 9 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 2 replies**  Positive frequency at the specified point in parameter space, in the chosen frequency units.

`1.73205`

**Cell 2 / 3 replies**  Normalized curvature integral over one hemisphere, then over the entire sphere. The results are approximately one and two.

`1     2`

**Cell 3 / 5 replies**  Kelvin and Yanai angular frequencies, then the Yanai group velocity. The chapter uses scaled quantities without units.

`1     1.61803     0.723607`

**Cell 4 / 4 replies**  Two signed wave numbers at frequency 0.5, then the fraction of Kelvin height remaining one length unit north.

`0.5     -1.5     0.606531`

> The negative second wave number in cell 4 is intentional. It describes westward phase motion at a positive frequency.

#### 14. Inspect five pictures and play two videos

**Diagrams**  Find the sphere of parameters and its poles. In the second diagram locate both crossings of the horizontal frequency line.

**First graph and colour map**  Find the straight Kelvin branch and the curved Yanai branch. In the map locate the central crest at position 4.

**Map video**  The central Kelvin crest travels east from 4 to 8 in four model time units.

**Second graph and comparison video**  The panels compare Kelvin and Yanai crests at the same frequency. Follow individual crests and compare their directions.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 15. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 16. Check the saved experiment

Stay in `04-equatorial-topology`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```powershell
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
..\.upstream\target\release\posim.exe --script lesson.posim
```

Expect **14 posim outputs match** and **PASS** for 9 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[14]` near `0.606531`.

#### 17. Reopen this installation

Open a new PowerShell window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```powershell
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
Set-Location "$HOME\Kelvin04"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
Set-Location 04-equatorial-topology
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, use Visual Studio Installer > Modify and finish the C++ workload. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 04 Equatorial waves on Apple silicon macOS

### 1 of 6 | Install the required programs

**Topologically protected equatorial waves.**  How can the crests of a wave move west while a group of waves travels east?

**Your file**  `04-equatorial-topology/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

A **compiler** translates program text into machine instructions. A **linker** combines compiled parts into a working program. **Git** downloads a project and its revision history. Use a desktop with a browser, internet access and permission to install software.

#### 1. Confirm an Apple silicon Mac

Press **Command+Space**, type **Terminal** and press Return. Terminal accepts commands. Paste one line at a time, press Return and wait for the prompt to return. Stop on errors. Keep the same window open.

```bash
uname -sm
```

Require `Darwin arm64`. On an M-series Mac reporting `x86_64`, quit Terminal. In Finder open Applications > Utilities. Select Terminal, press Command+I and clear **Open using Rosetta** if present. Reopen Terminal and check again. An Intel Mac needs a different build.

#### 2. Install Apple's Command Line Tools

```bash
xcode-select --install
```

Choose **Install** in the dialog. Review the terms and accept if you agree. Wait for **Done**. A request message alone does not mean the tools have finished installing. If already installed, check them directly.

```bash
xcode-select -p
xcrun --find clang
xcrun --find ld
git --version
```

Expect the selected developer folder, paths to the compiler and linker, then a Git version. A working full Xcode installation also qualifies.

#### 3. Install a browser and Homebrew

For video playback, open the address below in Safari, download Chrome for Apple silicon, open the disk image and drag Chrome to Applications. Open Chrome. An existing current Chrome is fine.

<https://www.google.com/chrome/>

**Homebrew** installs Mac software. If `/opt/homebrew/bin/brew` already exists, keep it. Otherwise this command downloads and runs the official installer. Confirm when prompted. Type the administrator password and press Return even though the password is invisible.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

> Use an account with administrator privileges. Keep the default Apple silicon Homebrew location. The next commands set the search path in this window.

### 2 of 6 | Prepare a private project copy

#### 4. Install Python and the movie tools

The first command makes Homebrew available to Terminal. FFmpeg reads the video frames and ffprobe inspects the files. Check for Python 3.13 and two video tool versions.

```bash
eval "$(/opt/homebrew/bin/brew shellenv)"
brew install python@3.13 ffmpeg
python3.13 --version
ffmpeg -version
ffprobe -version
```

#### 5. Install Rust

Rust is the language of the lesson program and calculator. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs. If `rustup --version` already works, omit the installer line. Otherwise run the official installer below as your regular account and choose the default installation.

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
rustup toolchain install stable --profile minimal
export RUSTUP_TOOLCHAIN=stable
rustc -vV
cargo --version
```

The dot followed by a space loads settings into this window. Require `host: aarch64-apple-darwin` from the Rust compiler and a Cargo version.

#### 6. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin04` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```bash
cd "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin04
cd Kelvin04
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

> Use the same Terminal window for the installation. Keep the leading dot and space when loading settings. The selections end when you close this window.

### 3 of 6 | Build the calculator and the lesson

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin04/.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```bash
python3.13 -m venv .venv
. .venv/bin/activate
python3 -c "import sys; print(sys.executable)"
python3 -m pip install jupyterlab ipykernel nbconvert
python3 -m pip check
python3 -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 8. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory.

```bash
repo='https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
cd .upstream
git sparse-checkout set posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach f656982a9eed262f5d99a7dba1753f3f19171f87
git rev-parse HEAD
cargo build --release --locked -p posim
cd ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 9. Compile, link and test this lesson

```bash
cd 04-equatorial-topology
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 4 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 14 matching outputs and **PASS** for 9 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME/Kelvin04/04-equatorial-topology`. Keep the same Terminal window with the private Python environment selected. Type the following line here, outside the notebook.

```bash
cargo run --release --locked -- lab
```

#### 10. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Chrome. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `04-equatorial-topology`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 11. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 12. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **4 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
def frequency(east,north,rotation) { sqrt(east*east+north*north+rotation*rotation) }
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 13. Read the results in order

Look for **14 replies** across 4 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 9 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 2 replies**  Positive frequency at the specified point in parameter space, in the chosen frequency units.

`1.73205`

**Cell 2 / 3 replies**  Normalized curvature integral over one hemisphere, then over the entire sphere. The results are approximately one and two.

`1     2`

**Cell 3 / 5 replies**  Kelvin and Yanai angular frequencies, then the Yanai group velocity. The chapter uses scaled quantities without units.

`1     1.61803     0.723607`

**Cell 4 / 4 replies**  Two signed wave numbers at frequency 0.5, then the fraction of Kelvin height remaining one length unit north.

`0.5     -1.5     0.606531`

> The negative second wave number in cell 4 is intentional. It describes westward phase motion at a positive frequency.

#### 14. Inspect five pictures and play two videos

**Diagrams**  Find the sphere of parameters and its poles. In the second diagram locate both crossings of the horizontal frequency line.

**First graph and colour map**  Find the straight Kelvin branch and the curved Yanai branch. In the map locate the central crest at position 4.

**Map video**  The central Kelvin crest travels east from 4 to 8 in four model time units.

**Second graph and comparison video**  The panels compare Kelvin and Yanai crests at the same frequency. Follow individual crests and compare their directions.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Chrome from Finder. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 15. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 16. Check the saved experiment

Stay in `04-equatorial-topology`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```bash
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
../.upstream/target/release/posim --script lesson.posim
```

Expect **14 posim outputs match** and **PASS** for 9 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[14]` near `0.606531`.

#### 17. Reopen this installation

Open a new Terminal window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```bash
eval "$(/opt/homebrew/bin/brew shellenv)"
. "$HOME/.cargo/env"
export RUSTUP_TOOLCHAIN=stable
cd "$HOME/Kelvin04"
. .venv/bin/activate
cd 04-equatorial-topology
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, confirm that `xcrun --find ld` prints a path. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 04 Equatorial waves on Ubuntu Linux

### 1 of 6 | Install the required programs

**Topologically protected equatorial waves.**  How can the crests of a wave move west while a group of waves travels east?

**Your file**  `04-equatorial-topology/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

A **compiler** translates program text into machine instructions. A **linker** combines compiled parts into a working program. **Git** downloads a project and its revision history. Use a desktop with a browser, internet access and permission to install software.

#### 1. Confirm Ubuntu Desktop and the processor

Use Ubuntu Desktop 24.04 or 26.04 on 64-bit Intel or AMD hardware. Open Firefox from **Show Applications**. Press **Ctrl+Alt+T** to open Terminal, the application for typing commands. Paste one line at a time with **Ctrl+Shift+V**, press Enter and wait for the prompt to return. Stop on errors.

```bash
uname -sm
cat /etc/os-release
```

Require `Linux x86_64` and Ubuntu with `VERSION_ID` equal to `24.04` or `26.04`. This build does not cover Linux on an Arm processor.

#### 2. Install the operating system packages

A **package** is a collection of files installed together. Ubuntu's **apt** program downloads and installs packages. **sudo** requests permission for one administrator command. Enter your own password if asked. No characters appear as you type. Review each package list. Confirm installation with **Y** and Enter.

```bash
sudo apt update
sudo apt install build-essential ca-certificates curl git
sudo apt install python3 python3-venv python3-pip
sudo apt install ffmpeg fonts-liberation
```

The first installation supplies the compiler, linker, Git and secure download tools. The second supplies Python and tools for a private set of packages. FFmpeg reads video frames. The last package supplies fonts. If Firefox is missing, open **App Center**, search for **Firefox**, choose **Install** and launch it.

#### 3. Check the programs

```bash
cc --version
ld --version
git --version
curl --version
python3 --version
ffmpeg -version
ffprobe -version
```

> Each program should report its version. ffprobe inspects video files. If apt reports a lock while system updates are running, let those updates finish and repeat the failed command.

### 2 of 6 | Prepare a private project copy

#### 4. Install Rust

Rust is the language of the lesson program and calculator. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs. If `rustup --version` already works, omit the installer line. Otherwise run the official installer below as your regular account and choose the default installation.

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
rustup toolchain install stable --profile minimal
export RUSTUP_TOOLCHAIN=stable
rustc -vV
cargo --version
```

The dot followed by a space loads settings into this window. Require `host: x86_64-unknown-linux-gnu` from the Rust compiler and a Cargo version.

#### 5. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin04` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```bash
cd "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin04
cd Kelvin04
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

> Use the same Terminal window for the installation. Keep the leading dot and space when loading settings. The selections end when you close this window.

### 3 of 6 | Build the calculator and the lesson

#### 6. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin04/.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```bash
python3 -m venv .venv
. .venv/bin/activate
python3 -c "import sys; print(sys.executable)"
python3 -m pip install jupyterlab ipykernel nbconvert
python3 -m pip check
python3 -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 7. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory.

```bash
repo='https://github.com/once-ere/rustSolveIt_linux_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
cd .upstream
git sparse-checkout set posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach c5eb83d9e27a7b3c7fc98823a87686e001121b2c
git rev-parse HEAD
cargo build --release --locked -p posim
cd ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 8. Compile, link and test this lesson

```bash
cd 04-equatorial-topology
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 4 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 14 matching outputs and **PASS** for 9 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME/Kelvin04/04-equatorial-topology`. Keep the same Terminal window with the private Python environment selected. Type the following line here, outside the notebook.

```bash
cargo run --release --locked -- lab
```

#### 9. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Firefox. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `04-equatorial-topology`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 10. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 11. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **4 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
def frequency(east,north,rotation) { sqrt(east*east+north*north+rotation*rotation) }
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 12. Read the results in order

Look for **14 replies** across 4 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 9 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 2 replies**  Positive frequency at the specified point in parameter space, in the chosen frequency units.

`1.73205`

**Cell 2 / 3 replies**  Normalized curvature integral over one hemisphere, then over the entire sphere. The results are approximately one and two.

`1     2`

**Cell 3 / 5 replies**  Kelvin and Yanai angular frequencies, then the Yanai group velocity. The chapter uses scaled quantities without units.

`1     1.61803     0.723607`

**Cell 4 / 4 replies**  Two signed wave numbers at frequency 0.5, then the fraction of Kelvin height remaining one length unit north.

`0.5     -1.5     0.606531`

> The negative second wave number in cell 4 is intentional. It describes westward phase motion at a positive frequency.

#### 13. Inspect five pictures and play two videos

**Diagrams**  Find the sphere of parameters and its poles. In the second diagram locate both crossings of the horizontal frequency line.

**First graph and colour map**  Find the straight Kelvin branch and the curved Yanai branch. In the map locate the central crest at position 4.

**Map video**  The central Kelvin crest travels east from 4 to 8 in four model time units.

**Second graph and comparison video**  The panels compare Kelvin and Yanai crests at the same frequency. Follow individual crests and compare their directions.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Firefox from Files. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 14. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 15. Check the saved experiment

Stay in `04-equatorial-topology`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```bash
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
../.upstream/target/release/posim --script lesson.posim
```

Expect **14 posim outputs match** and **PASS** for 9 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[14]` near `0.606531`.

#### 16. Reopen this installation

Open a new Terminal window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```bash
. "$HOME/.cargo/env"
export RUSTUP_TOOLCHAIN=stable
cd "$HOME/Kelvin04"
. .venv/bin/activate
cd 04-equatorial-topology
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, install `build-essential` and verify `ld --version`. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 05 Warming and rainfall on Windows 11

### 1 of 6 | Install the required programs

**Convectively coupled equatorial Kelvin waves in a warming climate.**  How do different assumptions about atmospheric warming change wave speed and rainfall?

**Your file**  `05-warming-climate/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust is the language of the calculator and the lesson program. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 6 | Prepare a private project copy

#### 4. Open PowerShell and check the tools

Open **Start**, type **PowerShell** and open Windows PowerShell as your regular user. Paste one complete line at a time, press Enter and wait for the prompt to return. Stop on errors. If Python 3.14 is already available to `py -3.14`, omit only the installation line.

```powershell
git --version
py install 3.14
py -3.14 --version
```

If an older Python launcher rejects `py install`, use `pymanager install 3.14` from the Python install manager. **WinGet** is the Windows package installer supplied by App Installer. It installs FFmpeg to decode the movies and ffprobe to inspect the files. If both are present, omit this installation command.

```powershell
winget install --id Gyan.FFmpeg --exact --source winget
```

Review any prompts. After installation, close PowerShell and open a new ordinary PowerShell. The Rust target identifies the processor, system and build tools. The next settings select the Microsoft target for this window.

```powershell
ffmpeg -version
ffprobe -version
rustup toolchain install stable-x86_64-pc-windows-msvc
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
rustc -vV
cargo --version
```

Require `host: x86_64-pc-windows-msvc`. If a program is missing, finish its installer and reopen PowerShell. Repeat the tool selection after reopening.

#### 5. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin05` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin05
Set-Location Kelvin05
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 6 | Build the calculator and the lesson

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin05\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```powershell
py -3.14 -m venv .venv
$env:Path = "$PWD\.venv\Scripts;$env:Path"
python -c "import sys; print(sys.executable)"
python -m pip install jupyterlab ipykernel nbconvert
python -m pip check
python -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 8. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory so it reads the required Windows processor settings.

```powershell
$repo = 'https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
Set-Location .upstream
git sparse-checkout set .cargo posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach 266393f94aeae2f2bdc30c1062e0d3b69052a5ae
git rev-parse HEAD
cargo build --release --locked -p posim
Set-Location ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 9. Compile, link and test this lesson

```powershell
Set-Location 05-warming-climate
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 4 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 21 matching outputs and **PASS** for 10 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME\Kelvin05\05-warming-climate`. Keep the same PowerShell window with the private Python environment selected. Type the following line here, outside the notebook.

```powershell
cargo run --release --locked -- lab
```

#### 10. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Edge. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `05-warming-climate`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 11. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 12. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **3 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
let initial = 300
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 13. Read the results in order

Look for **21 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 10 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 5 replies**  Ratio of warm to initial water content under the assumed moisture relation.

`1.26852`

**Cell 2 / 9 replies**  Initial speed and two warm-case speeds in metres per second, then the threshold fractional change in squared dry speed per kelvin.

`15     6.61432     16.1167     0.0503474`

**Cell 3 / 7 replies**  Three peak rainfall departures in millimetres per day, the faster warm-case period in days and the equatorial width in kilometres.

`3.61911     4.59092     3.21364     4.30884     837.095`

> The two warm speeds describe alternative assumptions. Neither is a forecast for a particular year.

#### 14. Inspect five pictures and play two videos

**Diagrams**  Locate winds converging into a region. Then follow the subtraction of the heating contribution from the squared dry speed.

**First graph and colour map**  Two calculated speeds begin together and separate as warming increases. Identify the wetter regions on the map.

**Map video**  The two wet regions travel east. The pattern repeats after 4.309 simulated days.

**Second graph and comparison video**  Compare rainfall departures for two dry-speed assumptions, with wind amplitude and moisture held equal between panels.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 15. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 16. Check the saved experiment

Stay in `05-warming-climate`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```powershell
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
..\.upstream\target\release\posim.exe --script lesson.posim
```

Expect **21 posim outputs match** and **PASS** for 10 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[21]` near `837.095`.

#### 17. Reopen this installation

Open a new PowerShell window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```powershell
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
Set-Location "$HOME\Kelvin05"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
Set-Location 05-warming-climate
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, use Visual Studio Installer > Modify and finish the C++ workload. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 05 Warming and rainfall on Apple silicon macOS

### 1 of 6 | Install the required programs

**Convectively coupled equatorial Kelvin waves in a warming climate.**  How do different assumptions about atmospheric warming change wave speed and rainfall?

**Your file**  `05-warming-climate/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

A **compiler** translates program text into machine instructions. A **linker** combines compiled parts into a working program. **Git** downloads a project and its revision history. Use a desktop with a browser, internet access and permission to install software.

#### 1. Confirm an Apple silicon Mac

Press **Command+Space**, type **Terminal** and press Return. Terminal accepts commands. Paste one line at a time, press Return and wait for the prompt to return. Stop on errors. Keep the same window open.

```bash
uname -sm
```

Require `Darwin arm64`. On an M-series Mac reporting `x86_64`, quit Terminal. In Finder open Applications > Utilities. Select Terminal, press Command+I and clear **Open using Rosetta** if present. Reopen Terminal and check again. An Intel Mac needs a different build.

#### 2. Install Apple's Command Line Tools

```bash
xcode-select --install
```

Choose **Install** in the dialog. Review the terms and accept if you agree. Wait for **Done**. A request message alone does not mean the tools have finished installing. If already installed, check them directly.

```bash
xcode-select -p
xcrun --find clang
xcrun --find ld
git --version
```

Expect the selected developer folder, paths to the compiler and linker, then a Git version. A working full Xcode installation also qualifies.

#### 3. Install a browser and Homebrew

For video playback, open the address below in Safari, download Chrome for Apple silicon, open the disk image and drag Chrome to Applications. Open Chrome. An existing current Chrome is fine.

<https://www.google.com/chrome/>

**Homebrew** installs Mac software. If `/opt/homebrew/bin/brew` already exists, keep it. Otherwise this command downloads and runs the official installer. Confirm when prompted. Type the administrator password and press Return even though the password is invisible.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

> Use an account with administrator privileges. Keep the default Apple silicon Homebrew location. The next commands set the search path in this window.

### 2 of 6 | Prepare a private project copy

#### 4. Install Python and the movie tools

The first command makes Homebrew available to Terminal. FFmpeg reads the video frames and ffprobe inspects the files. Check for Python 3.13 and two video tool versions.

```bash
eval "$(/opt/homebrew/bin/brew shellenv)"
brew install python@3.13 ffmpeg
python3.13 --version
ffmpeg -version
ffprobe -version
```

#### 5. Install Rust

Rust is the language of the lesson program and calculator. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs. If `rustup --version` already works, omit the installer line. Otherwise run the official installer below as your regular account and choose the default installation.

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
rustup toolchain install stable --profile minimal
export RUSTUP_TOOLCHAIN=stable
rustc -vV
cargo --version
```

The dot followed by a space loads settings into this window. Require `host: aarch64-apple-darwin` from the Rust compiler and a Cargo version.

#### 6. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin05` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```bash
cd "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin05
cd Kelvin05
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

> Use the same Terminal window for the installation. Keep the leading dot and space when loading settings. The selections end when you close this window.

### 3 of 6 | Build the calculator and the lesson

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin05/.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```bash
python3.13 -m venv .venv
. .venv/bin/activate
python3 -c "import sys; print(sys.executable)"
python3 -m pip install jupyterlab ipykernel nbconvert
python3 -m pip check
python3 -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 8. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory.

```bash
repo='https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
cd .upstream
git sparse-checkout set posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach f656982a9eed262f5d99a7dba1753f3f19171f87
git rev-parse HEAD
cargo build --release --locked -p posim
cd ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 9. Compile, link and test this lesson

```bash
cd 05-warming-climate
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 4 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 21 matching outputs and **PASS** for 10 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME/Kelvin05/05-warming-climate`. Keep the same Terminal window with the private Python environment selected. Type the following line here, outside the notebook.

```bash
cargo run --release --locked -- lab
```

#### 10. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Chrome. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `05-warming-climate`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 11. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 12. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **3 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
let initial = 300
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 13. Read the results in order

Look for **21 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 10 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 5 replies**  Ratio of warm to initial water content under the assumed moisture relation.

`1.26852`

**Cell 2 / 9 replies**  Initial speed and two warm-case speeds in metres per second, then the threshold fractional change in squared dry speed per kelvin.

`15     6.61432     16.1167     0.0503474`

**Cell 3 / 7 replies**  Three peak rainfall departures in millimetres per day, the faster warm-case period in days and the equatorial width in kilometres.

`3.61911     4.59092     3.21364     4.30884     837.095`

> The two warm speeds describe alternative assumptions. Neither is a forecast for a particular year.

#### 14. Inspect five pictures and play two videos

**Diagrams**  Locate winds converging into a region. Then follow the subtraction of the heating contribution from the squared dry speed.

**First graph and colour map**  Two calculated speeds begin together and separate as warming increases. Identify the wetter regions on the map.

**Map video**  The two wet regions travel east. The pattern repeats after 4.309 simulated days.

**Second graph and comparison video**  Compare rainfall departures for two dry-speed assumptions, with wind amplitude and moisture held equal between panels.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Chrome from Finder. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 15. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 16. Check the saved experiment

Stay in `05-warming-climate`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```bash
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
../.upstream/target/release/posim --script lesson.posim
```

Expect **21 posim outputs match** and **PASS** for 10 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[21]` near `837.095`.

#### 17. Reopen this installation

Open a new Terminal window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```bash
eval "$(/opt/homebrew/bin/brew shellenv)"
. "$HOME/.cargo/env"
export RUSTUP_TOOLCHAIN=stable
cd "$HOME/Kelvin05"
. .venv/bin/activate
cd 05-warming-climate
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, confirm that `xcrun --find ld` prints a path. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 05 Warming and rainfall on Ubuntu Linux

### 1 of 6 | Install the required programs

**Convectively coupled equatorial Kelvin waves in a warming climate.**  How do different assumptions about atmospheric warming change wave speed and rainfall?

**Your file**  `05-warming-climate/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

A **compiler** translates program text into machine instructions. A **linker** combines compiled parts into a working program. **Git** downloads a project and its revision history. Use a desktop with a browser, internet access and permission to install software.

#### 1. Confirm Ubuntu Desktop and the processor

Use Ubuntu Desktop 24.04 or 26.04 on 64-bit Intel or AMD hardware. Open Firefox from **Show Applications**. Press **Ctrl+Alt+T** to open Terminal, the application for typing commands. Paste one line at a time with **Ctrl+Shift+V**, press Enter and wait for the prompt to return. Stop on errors.

```bash
uname -sm
cat /etc/os-release
```

Require `Linux x86_64` and Ubuntu with `VERSION_ID` equal to `24.04` or `26.04`. This build does not cover Linux on an Arm processor.

#### 2. Install the operating system packages

A **package** is a collection of files installed together. Ubuntu's **apt** program downloads and installs packages. **sudo** requests permission for one administrator command. Enter your own password if asked. No characters appear as you type. Review each package list. Confirm installation with **Y** and Enter.

```bash
sudo apt update
sudo apt install build-essential ca-certificates curl git
sudo apt install python3 python3-venv python3-pip
sudo apt install ffmpeg fonts-liberation
```

The first installation supplies the compiler, linker, Git and secure download tools. The second supplies Python and tools for a private set of packages. FFmpeg reads video frames. The last package supplies fonts. If Firefox is missing, open **App Center**, search for **Firefox**, choose **Install** and launch it.

#### 3. Check the programs

```bash
cc --version
ld --version
git --version
curl --version
python3 --version
ffmpeg -version
ffprobe -version
```

> Each program should report its version. ffprobe inspects video files. If apt reports a lock while system updates are running, let those updates finish and repeat the failed command.

### 2 of 6 | Prepare a private project copy

#### 4. Install Rust

Rust is the language of the lesson program and calculator. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs. If `rustup --version` already works, omit the installer line. Otherwise run the official installer below as your regular account and choose the default installation.

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
rustup toolchain install stable --profile minimal
export RUSTUP_TOOLCHAIN=stable
rustc -vV
cargo --version
```

The dot followed by a space loads settings into this window. Require `host: x86_64-unknown-linux-gnu` from the Rust compiler and a Cargo version.

#### 5. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin05` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```bash
cd "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin05
cd Kelvin05
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

> Use the same Terminal window for the installation. Keep the leading dot and space when loading settings. The selections end when you close this window.

### 3 of 6 | Build the calculator and the lesson

#### 6. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin05/.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```bash
python3 -m venv .venv
. .venv/bin/activate
python3 -c "import sys; print(sys.executable)"
python3 -m pip install jupyterlab ipykernel nbconvert
python3 -m pip check
python3 -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 7. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory.

```bash
repo='https://github.com/once-ere/rustSolveIt_linux_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
cd .upstream
git sparse-checkout set posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach c5eb83d9e27a7b3c7fc98823a87686e001121b2c
git rev-parse HEAD
cargo build --release --locked -p posim
cd ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 8. Compile, link and test this lesson

```bash
cd 05-warming-climate
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 4 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 21 matching outputs and **PASS** for 10 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME/Kelvin05/05-warming-climate`. Keep the same Terminal window with the private Python environment selected. Type the following line here, outside the notebook.

```bash
cargo run --release --locked -- lab
```

#### 9. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Firefox. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `05-warming-climate`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 10. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 11. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **3 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
let initial = 300
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 12. Read the results in order

Look for **21 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 10 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 5 replies**  Ratio of warm to initial water content under the assumed moisture relation.

`1.26852`

**Cell 2 / 9 replies**  Initial speed and two warm-case speeds in metres per second, then the threshold fractional change in squared dry speed per kelvin.

`15     6.61432     16.1167     0.0503474`

**Cell 3 / 7 replies**  Three peak rainfall departures in millimetres per day, the faster warm-case period in days and the equatorial width in kilometres.

`3.61911     4.59092     3.21364     4.30884     837.095`

> The two warm speeds describe alternative assumptions. Neither is a forecast for a particular year.

#### 13. Inspect five pictures and play two videos

**Diagrams**  Locate winds converging into a region. Then follow the subtraction of the heating contribution from the squared dry speed.

**First graph and colour map**  Two calculated speeds begin together and separate as warming increases. Identify the wetter regions on the map.

**Map video**  The two wet regions travel east. The pattern repeats after 4.309 simulated days.

**Second graph and comparison video**  Compare rainfall departures for two dry-speed assumptions, with wind amplitude and moisture held equal between panels.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Firefox from Files. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 14. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 15. Check the saved experiment

Stay in `05-warming-climate`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```bash
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
../.upstream/target/release/posim --script lesson.posim
```

Expect **21 posim outputs match** and **PASS** for 10 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[21]` near `837.095`.

#### 16. Reopen this installation

Open a new Terminal window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```bash
. "$HOME/.cargo/env"
export RUSTUP_TOOLCHAIN=stable
cd "$HOME/Kelvin05"
. .venv/bin/activate
cd 05-warming-climate
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, install `build-essential` and verify `ld --version`. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 06 Fjords and lakes on Windows 11

### 1 of 6 | Install the required programs

**Internal Kelvin waves, mean currents and mixing in fjords and lakes.**  How much of a wave's energy is lost along a shore, and what can that imply for currents and mixing?

**Your file**  `06-fjords-lakes/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust is the language of the calculator and the lesson program. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 6 | Prepare a private project copy

#### 4. Open PowerShell and check the tools

Open **Start**, type **PowerShell** and open Windows PowerShell as your regular user. Paste one complete line at a time, press Enter and wait for the prompt to return. Stop on errors. If Python 3.14 is already available to `py -3.14`, omit only the installation line.

```powershell
git --version
py install 3.14
py -3.14 --version
```

If an older Python launcher rejects `py install`, use `pymanager install 3.14` from the Python install manager. **WinGet** is the Windows package installer supplied by App Installer. It installs FFmpeg to decode the movies and ffprobe to inspect the files. If both are present, omit this installation command.

```powershell
winget install --id Gyan.FFmpeg --exact --source winget
```

Review any prompts. After installation, close PowerShell and open a new ordinary PowerShell. The Rust target identifies the processor, system and build tools. The next settings select the Microsoft target for this window.

```powershell
ffmpeg -version
ffprobe -version
rustup toolchain install stable-x86_64-pc-windows-msvc
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
rustc -vV
cargo --version
```

Require `host: x86_64-pc-windows-msvc`. If a program is missing, finish its installer and reopen PowerShell. Repeat the tool selection after reopening.

#### 5. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin06` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin06
Set-Location Kelvin06
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 6 | Build the calculator and the lesson

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin06\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```powershell
py -3.14 -m venv .venv
$env:Path = "$PWD\.venv\Scripts;$env:Path"
python -c "import sys; print(sys.executable)"
python -m pip install jupyterlab ipykernel nbconvert
python -m pip check
python -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 8. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory so it reads the required Windows processor settings.

```powershell
$repo = 'https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
Set-Location .upstream
git sparse-checkout set .cargo posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach 266393f94aeae2f2bdc30c1062e0d3b69052a5ae
git rev-parse HEAD
cargo build --release --locked -p posim
Set-Location ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 9. Compile, link and test this lesson

```powershell
Set-Location 06-fjords-lakes
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 4 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 33 matching outputs and **PASS** for 16 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME\Kelvin06\06-fjords-lakes`. Keep the same PowerShell window with the private Python environment selected. Type the following line here, outside the notebook.

```powershell
cargo run --release --locked -- lab
```

#### 10. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Edge. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `06-fjords-lakes`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 11. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 12. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **4 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
def internal(reduced,top,bottom) { sqrt(reduced*top*bottom/(top+bottom)) }
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 13. Read the results in order

Look for **33 replies** across 4 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 16 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 7 replies**  Fjord and lake speeds in metres per second, then their respective offshore decay distances in kilometres.

`0.6     0.282843     5     2.82843`

**Cell 2 / 9 replies**  Two source energies in joules per square metre followed by two local loss rates in watts per square metre.

`23.0625     1.8     0.000691875     1.69706e-05`

**Cell 3 / 8 replies**  Mean source currents in millimetres per second, first in the fjord and then in the lake.

`6.075     0.648`

**Cell 4 / 9 replies**  Two dissipation rates in watts per kilogram, two diffusivities in square metres per second and two fractions of energy flux lost over 40 kilometres.

`6.99565e-08     3.53148e-09     5.59652e-06     2.82519e-07     0.864665     0.736403`

> The last two numbers are the fractions lost in the fjord and lake, respectively. The final value is about 73.64 percent.

#### 14. Inspect five pictures and play two videos

**Diagrams**  Identify the shorelines in both basins. Trace the division of incoming wave power between the current and other losses.

**First graph and colour map**  Both currents decrease along the shore. Identify the stronger fjord current and the red band in the map.

**Map video**  The red band travels inland and weakens over a simulated 12-hour cycle.

**Second graph and comparison video**  Compare the downward displacement relative to its source value. Watch the lake wave approach the source again.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 15. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 16. Check the saved experiment

Stay in `06-fjords-lakes`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```powershell
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
..\.upstream\target\release\posim.exe --script lesson.posim
```

Expect **33 posim outputs match** and **PASS** for 16 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[33]` near `0.736403`.

#### 17. Reopen this installation

Open a new PowerShell window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```powershell
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
Set-Location "$HOME\Kelvin06"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
Set-Location 06-fjords-lakes
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, use Visual Studio Installer > Modify and finish the C++ workload. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 06 Fjords and lakes on Apple silicon macOS

### 1 of 6 | Install the required programs

**Internal Kelvin waves, mean currents and mixing in fjords and lakes.**  How much of a wave's energy is lost along a shore, and what can that imply for currents and mixing?

**Your file**  `06-fjords-lakes/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

A **compiler** translates program text into machine instructions. A **linker** combines compiled parts into a working program. **Git** downloads a project and its revision history. Use a desktop with a browser, internet access and permission to install software.

#### 1. Confirm an Apple silicon Mac

Press **Command+Space**, type **Terminal** and press Return. Terminal accepts commands. Paste one line at a time, press Return and wait for the prompt to return. Stop on errors. Keep the same window open.

```bash
uname -sm
```

Require `Darwin arm64`. On an M-series Mac reporting `x86_64`, quit Terminal. In Finder open Applications > Utilities. Select Terminal, press Command+I and clear **Open using Rosetta** if present. Reopen Terminal and check again. An Intel Mac needs a different build.

#### 2. Install Apple's Command Line Tools

```bash
xcode-select --install
```

Choose **Install** in the dialog. Review the terms and accept if you agree. Wait for **Done**. A request message alone does not mean the tools have finished installing. If already installed, check them directly.

```bash
xcode-select -p
xcrun --find clang
xcrun --find ld
git --version
```

Expect the selected developer folder, paths to the compiler and linker, then a Git version. A working full Xcode installation also qualifies.

#### 3. Install a browser and Homebrew

For video playback, open the address below in Safari, download Chrome for Apple silicon, open the disk image and drag Chrome to Applications. Open Chrome. An existing current Chrome is fine.

<https://www.google.com/chrome/>

**Homebrew** installs Mac software. If `/opt/homebrew/bin/brew` already exists, keep it. Otherwise this command downloads and runs the official installer. Confirm when prompted. Type the administrator password and press Return even though the password is invisible.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

> Use an account with administrator privileges. Keep the default Apple silicon Homebrew location. The next commands set the search path in this window.

### 2 of 6 | Prepare a private project copy

#### 4. Install Python and the movie tools

The first command makes Homebrew available to Terminal. FFmpeg reads the video frames and ffprobe inspects the files. Check for Python 3.13 and two video tool versions.

```bash
eval "$(/opt/homebrew/bin/brew shellenv)"
brew install python@3.13 ffmpeg
python3.13 --version
ffmpeg -version
ffprobe -version
```

#### 5. Install Rust

Rust is the language of the lesson program and calculator. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs. If `rustup --version` already works, omit the installer line. Otherwise run the official installer below as your regular account and choose the default installation.

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
rustup toolchain install stable --profile minimal
export RUSTUP_TOOLCHAIN=stable
rustc -vV
cargo --version
```

The dot followed by a space loads settings into this window. Require `host: aarch64-apple-darwin` from the Rust compiler and a Cargo version.

#### 6. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin06` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```bash
cd "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin06
cd Kelvin06
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

> Use the same Terminal window for the installation. Keep the leading dot and space when loading settings. The selections end when you close this window.

### 3 of 6 | Build the calculator and the lesson

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin06/.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```bash
python3.13 -m venv .venv
. .venv/bin/activate
python3 -c "import sys; print(sys.executable)"
python3 -m pip install jupyterlab ipykernel nbconvert
python3 -m pip check
python3 -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 8. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory.

```bash
repo='https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
cd .upstream
git sparse-checkout set posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach f656982a9eed262f5d99a7dba1753f3f19171f87
git rev-parse HEAD
cargo build --release --locked -p posim
cd ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 9. Compile, link and test this lesson

```bash
cd 06-fjords-lakes
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 4 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 33 matching outputs and **PASS** for 16 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME/Kelvin06/06-fjords-lakes`. Keep the same Terminal window with the private Python environment selected. Type the following line here, outside the notebook.

```bash
cargo run --release --locked -- lab
```

#### 10. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Chrome. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `06-fjords-lakes`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 11. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 12. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **4 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
def internal(reduced,top,bottom) { sqrt(reduced*top*bottom/(top+bottom)) }
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 13. Read the results in order

Look for **33 replies** across 4 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 16 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 7 replies**  Fjord and lake speeds in metres per second, then their respective offshore decay distances in kilometres.

`0.6     0.282843     5     2.82843`

**Cell 2 / 9 replies**  Two source energies in joules per square metre followed by two local loss rates in watts per square metre.

`23.0625     1.8     0.000691875     1.69706e-05`

**Cell 3 / 8 replies**  Mean source currents in millimetres per second, first in the fjord and then in the lake.

`6.075     0.648`

**Cell 4 / 9 replies**  Two dissipation rates in watts per kilogram, two diffusivities in square metres per second and two fractions of energy flux lost over 40 kilometres.

`6.99565e-08     3.53148e-09     5.59652e-06     2.82519e-07     0.864665     0.736403`

> The last two numbers are the fractions lost in the fjord and lake, respectively. The final value is about 73.64 percent.

#### 14. Inspect five pictures and play two videos

**Diagrams**  Identify the shorelines in both basins. Trace the division of incoming wave power between the current and other losses.

**First graph and colour map**  Both currents decrease along the shore. Identify the stronger fjord current and the red band in the map.

**Map video**  The red band travels inland and weakens over a simulated 12-hour cycle.

**Second graph and comparison video**  Compare the downward displacement relative to its source value. Watch the lake wave approach the source again.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Chrome from Finder. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 15. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 16. Check the saved experiment

Stay in `06-fjords-lakes`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```bash
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
../.upstream/target/release/posim --script lesson.posim
```

Expect **33 posim outputs match** and **PASS** for 16 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[33]` near `0.736403`.

#### 17. Reopen this installation

Open a new Terminal window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```bash
eval "$(/opt/homebrew/bin/brew shellenv)"
. "$HOME/.cargo/env"
export RUSTUP_TOOLCHAIN=stable
cd "$HOME/Kelvin06"
. .venv/bin/activate
cd 06-fjords-lakes
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, confirm that `xcrun --find ld` prints a path. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.

---

## 06 Fjords and lakes on Ubuntu Linux

### 1 of 6 | Install the required programs

**Internal Kelvin waves, mean currents and mixing in fjords and lakes.**  How much of a wave's energy is lost along a shore, and what can that imply for currents and mixing?

**Your file**  `06-fjords-lakes/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

A **compiler** translates program text into machine instructions. A **linker** combines compiled parts into a working program. **Git** downloads a project and its revision history. Use a desktop with a browser, internet access and permission to install software.

#### 1. Confirm Ubuntu Desktop and the processor

Use Ubuntu Desktop 24.04 or 26.04 on 64-bit Intel or AMD hardware. Open Firefox from **Show Applications**. Press **Ctrl+Alt+T** to open Terminal, the application for typing commands. Paste one line at a time with **Ctrl+Shift+V**, press Enter and wait for the prompt to return. Stop on errors.

```bash
uname -sm
cat /etc/os-release
```

Require `Linux x86_64` and Ubuntu with `VERSION_ID` equal to `24.04` or `26.04`. This build does not cover Linux on an Arm processor.

#### 2. Install the operating system packages

A **package** is a collection of files installed together. Ubuntu's **apt** program downloads and installs packages. **sudo** requests permission for one administrator command. Enter your own password if asked. No characters appear as you type. Review each package list. Confirm installation with **Y** and Enter.

```bash
sudo apt update
sudo apt install build-essential ca-certificates curl git
sudo apt install python3 python3-venv python3-pip
sudo apt install ffmpeg fonts-liberation
```

The first installation supplies the compiler, linker, Git and secure download tools. The second supplies Python and tools for a private set of packages. FFmpeg reads video frames. The last package supplies fonts. If Firefox is missing, open **App Center**, search for **Firefox**, choose **Install** and launch it.

#### 3. Check the programs

```bash
cc --version
ld --version
git --version
curl --version
python3 --version
ffmpeg -version
ffprobe -version
```

> Each program should report its version. ffprobe inspects video files. If apt reports a lock while system updates are running, let those updates finish and repeat the failed command.

### 2 of 6 | Prepare a private project copy

#### 4. Install Rust

Rust is the language of the lesson program and calculator. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs. If `rustup --version` already works, omit the installer line. Otherwise run the official installer below as your regular account and choose the default installation.

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
rustup toolchain install stable --profile minimal
export RUSTUP_TOOLCHAIN=stable
rustc -vV
cargo --version
```

The dot followed by a space loads settings into this window. Require `host: x86_64-unknown-linux-gnu` from the Rust compiler and a Cargo version.

#### 5. Download the project

`$HOME` is your personal folder. Use a new folder named `Kelvin06` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```bash
cd "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git Kelvin06
cd Kelvin06
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

> Use the same Terminal window for the installation. Keep the leading dot and space when loading settings. The selections end when you close this window.

### 3 of 6 | Build the calculator and the lesson

#### 6. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `Kelvin06/.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

```bash
python3 -m venv .venv
. .venv/bin/activate
python3 -c "import sys; print(sys.executable)"
python3 -m pip install jupyterlab ipykernel nbconvert
python3 -m pip check
python3 -m jupyterlab --version
```

Expect **No broken requirements found** and a version number. Python runs these packages directly. There is no separate Python compilation step.

#### 7. Build the correct rustSolveIt version

The first two lines download this computer's calculator source into `.upstream`, a separate folder inside your project. Git selects the required folders and the exact tested revision. Run Cargo inside that directory.

```bash
repo='https://github.com/once-ere/rustSolveIt_linux_SUNDIALS_7_8_0.git'
git clone --filter=blob:none --no-checkout "$repo" .upstream
cd .upstream
git sparse-checkout set posim quantum physical_object
git sparse-checkout add special_functions sundials_rs vendor jupyter
git checkout --detach c5eb83d9e27a7b3c7fc98823a87686e001121b2c
git rev-parse HEAD
cargo build --release --locked -p posim
cd ..
```

Check that Git prints the identifier after `--detach` and Cargo prints **Finished**. This selects a fixed revision. `-p posim` selects the calculator. `--release` requests optimization and `--locked` requires the dependency versions in `Cargo.lock`. The two dots return to the parent folder.

#### 8. Compile, link and test this lesson

```bash
cd 06-fjords-lakes
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- execute
```

Cargo builds the program in `target/release`. Expect 4 tests passed across all groups, zero failed. Some groups have no tests. The separate `--` passes the action to the lesson. **check** verifies saved answers. **execute** repeats the calculations in a fresh kernel. Require 33 matching outputs and **PASS** for 16 numerical comparisons in each run.

### 4 of 6 | Open JupyterLab and run every cell

**Starting folder**  `$HOME/Kelvin06/06-fjords-lakes`. Keep the same Terminal window with the private Python environment selected. Type the following line here, outside the notebook.

```bash
cargo run --release --locked -- lab
```

#### 9. Wait for the lesson window

Cargo starts a **server**, a program that sends the lesson to your browser. The lesson launcher gives this server the posim kernel and the path to your compiled calculator. Leave the command window running. A separate, ordinary JupyterLab session may offer only Python.

Wait for a local browser address to appear in the command window. If the browser does not open or displays a connection error, wait for startup to finish. Copy the complete address beginning `http://localhost:` or `http://127.0.0.1:` into Firefox. Include the entire login token if shown. The token grants access to your session. Keep it private.

In the left file list double-click **lesson.ipynb** if it has not opened. Click its tab. Confirm the first heading contains `06-fjords-lakes`. Skip the setup commands printed inside the notebook. Type no installation commands into any cell.

If a blank page or disabled Run menu persists, select the lesson tab, refresh the browser once and wait for the status bar. Reopen the browser address only while the original server is running. Keep the numbered folder intact so the notebook can find its pictures and movies.

#### 10. Confirm the calculator

Look at the notebook's upper right corner. If asked to select a kernel, choose **posim (physical_object)** and confirm. If **Python** is displayed, click that name and select **posim (physical_object)**. Wait for **Idle**, which means ready for input.

If posim is missing, use **File > Shut Down** and confirm in this lesson's server. Wait for the prompt, then repeat the `lab` command from this lesson folder. If it remains missing, check for `jupyter/kernelspec/kernel.json` in `.upstream` and confirm that you started the project launcher.

**If a previously saved copy selects Python**  Opening a notebook directly can show old answers even with the wrong kernel. If the earlier check says `select the posim kernel`, use the `lab` command here, change the kernel, run every cell, save and shut down. Then repeat both checks. Changing the kernel name alone cannot verify the answers.

#### 11. Replace the displayed answers with a new run

This new copy includes saved answers. Click inside the notebook. In JupyterLab choose **Edit > Clear Outputs of All Cells**. Check that the old results disappear. Choose **Run > Run All Cells**. A star beside a code cell means its calculation is pending. Wait until every code cell has a number and the kernel is **Idle** again.

Expect **4 code cells**. The first begins with the following line. It is already in the notebook. Use it to identify the correct cell.

```text
def internal(reduced,top,bottom) { sqrt(reduced*top*bottom/(top+bottom)) }
```

> For a single step, select a cell and press **Shift+Enter**. Run code cells in order. To recover from an interrupted calculation, choose **Kernel > Restart Kernel and Run All Cells** and confirm.

### 5 of 6 | Check the answers and the illustrations

#### 12. Read the results in order

Look for **33 replies** across 4 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 16 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 7 replies**  Fjord and lake speeds in metres per second, then their respective offshore decay distances in kilometres.

`0.6     0.282843     5     2.82843`

**Cell 2 / 9 replies**  Two source energies in joules per square metre followed by two local loss rates in watts per square metre.

`23.0625     1.8     0.000691875     1.69706e-05`

**Cell 3 / 8 replies**  Mean source currents in millimetres per second, first in the fjord and then in the lake.

`6.075     0.648`

**Cell 4 / 9 replies**  Two dissipation rates in watts per kilogram, two diffusivities in square metres per second and two fractions of energy flux lost over 40 kilometres.

`6.99565e-08     3.53148e-09     5.59652e-06     2.82519e-07     0.864665     0.736403`

> The last two numbers are the fractions lost in the fjord and lake, respectively. The final value is about 73.64 percent.

#### 13. Inspect five pictures and play two videos

**Diagrams**  Identify the shorelines in both basins. Trace the division of incoming wave power between the current and other losses.

**First graph and colour map**  Both currents decrease along the shore. Identify the stronger fjord current and the red band in the map.

**Map video**  The red band travels inland and weakens over a simulated 12-hour cycle.

**Second graph and comparison video**  Compare the downward displacement relative to its source value. Watch the lake wave approach the source again.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Firefox from Files. The paths start in the lesson folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 6 of 6 | Save, verify and return later

#### 14. Save and shut down

Choose **File > Save Notebook** in JupyterLab. Wait for the unsaved indicator on the tab to disappear. Choose **File > Shut Down** and confirm. Wait for the command prompt to return. Closing only the tab can leave the server running. If necessary press **Ctrl+C** in the window that started it and confirm the shutdown.

#### 15. Check the saved experiment

Stay in `06-fjords-lakes`. Run each command separately. The first checks the saved lesson, the second runs a new kernel and the third tests the published graphs, map and decoded movie frames. The final command runs the same calculations from the plain text file `lesson.posim` without the browser.

```bash
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- media
../.upstream/target/release/posim --script lesson.posim
```

Expect **33 posim outputs match** and **PASS** for 16 comparisons from each of the first two commands. A message about normalized Jupyter text is harmless if the check passes. The media command reports graph samples and 96 frames per video. The script should finish with `Out[33]` near `0.736403`.

#### 16. Reopen this installation

Open a new Terminal window under the same account. Run these commands one at a time. They select the tools and private packages you already installed, then open this lesson.

```bash
. "$HOME/.cargo/env"
export RUSTUP_TOOLCHAIN=stable
cd "$HOME/Kelvin06"
. .venv/bin/activate
cd 06-fjords-lakes
cargo run --release --locked -- lab
```

#### If a check fails

**Wrong answers or missing execution numbers.** Confirm posim, restart the kernel, run every cell, save and shut down before checking again. Before changing inputs, use **File > Save Notebook As** and choose another name. The pictures and automatic checks refer to the original inputs.

**Build or file error.** Check the first error, confirm the current folder contains `Cargo.toml` and verify the calculator revision. For a missing linker, install `build-essential` and verify `ld --version`. Keep your changes and use a new copy for comparison.

> For research records, keep the two Git identifiers, software versions, input values and saved output. **cargo build** compiles software. Passing **build** after the separate `--` regenerates the notebook and media. Avoid that action in your working copy.
