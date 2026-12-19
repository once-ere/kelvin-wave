# Run a Kelvin wave notebook

**Six lessons in rustSolveIt and JupyterLab**

**Choose the project language.** The original lessons use Rust with Python for JupyterLab. For the other twelve projects, open the [C3 and WolframScript table](#windows-11-lessons-built-with-c3-or-wolframscript). All three versions use the posim kernel for notebook calculations.

Start with a web browser and this manual. You can read it before installing anything. Choose one lesson and one operating system. Each procedure includes its own installation, build commands, browser steps, expected results, verification and instructions for returning later.

| Lesson | Windows 11 | Apple silicon macOS | Ubuntu Linux | Windows Sandbox |
| --- | --- | --- | --- | --- |
| 01 Shallow water | [Start 01 on Windows 11](#01-shallow-water-on-windows-11) | [Start 01 on Apple silicon macOS](#01-shallow-water-on-apple-silicon-macos) | [Start 01 on Ubuntu Linux](#01-shallow-water-on-ubuntu-linux) | [Start 01 on Windows Sandbox](#01-shallow-water-on-windows-sandbox) |
| 02 Two ocean layers | [Start 02 on Windows 11](#02-two-ocean-layers-on-windows-11) | [Start 02 on Apple silicon macOS](#02-two-ocean-layers-on-apple-silicon-macos) | [Start 02 on Ubuntu Linux](#02-two-ocean-layers-on-ubuntu-linux) | [Start 02 on Windows Sandbox](#02-two-ocean-layers-on-windows-sandbox) |
| 03 A rotating channel | [Start 03 on Windows 11](#03-a-rotating-channel-on-windows-11) | [Start 03 on Apple silicon macOS](#03-a-rotating-channel-on-apple-silicon-macos) | [Start 03 on Ubuntu Linux](#03-a-rotating-channel-on-ubuntu-linux) | [Start 03 on Windows Sandbox](#03-a-rotating-channel-on-windows-sandbox) |
| 04 Equatorial waves | [Start 04 on Windows 11](#04-equatorial-waves-on-windows-11) | [Start 04 on Apple silicon macOS](#04-equatorial-waves-on-apple-silicon-macos) | [Start 04 on Ubuntu Linux](#04-equatorial-waves-on-ubuntu-linux) | [Start 04 on Windows Sandbox](#04-equatorial-waves-on-windows-sandbox) |
| 05 Warming and rainfall | [Start 05 on Windows 11](#05-warming-and-rainfall-on-windows-11) | [Start 05 on Apple silicon macOS](#05-warming-and-rainfall-on-apple-silicon-macos) | [Start 05 on Ubuntu Linux](#05-warming-and-rainfall-on-ubuntu-linux) | [Start 05 on Windows Sandbox](#05-warming-and-rainfall-on-windows-sandbox) |
| 06 Fjords and lakes | [Start 06 on Windows 11](#06-fjords-and-lakes-on-windows-11) | [Start 06 on Apple silicon macOS](#06-fjords-and-lakes-on-apple-silicon-macos) | [Start 06 on Ubuntu Linux](#06-fjords-and-lakes-on-ubuntu-linux) | [Start 06 on Windows Sandbox](#06-fjords-and-lakes-on-windows-sandbox) |

**Choose the right Windows column**  For temporary testing on a clean Windows 11 guest without Microsoft Store, use Windows Sandbox. For a regular desktop with App Installer, use Windows 11.

**Before you start**  The instructions create a separate project folder for each lesson. Each folder includes the complete project. You can keep earlier work untouched. Use the same operating system and account from the first command to the final check.

**Where to type**  Each procedure tells you how to open the command window. Run each command on its own line. Keep punctuation, spaces and quotation marks. In the PDF a vertical line at the left of a command block marks its border. Only type the characters to its right. Use the browser to run the lesson.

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

---

## 01 Shallow water on Windows Sandbox

### 1 of 11 | Start with an empty Windows desktop

**Pressure, mass conservation and a coastal Kelvin wave.**  How do water depth and distance from shore affect the speed and height of a coastal wave?

**Your file**  `01-shallow-water/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Prepare the physical computer

**Windows Sandbox** creates a temporary Windows computer called the **guest**. The actual computer is the **host**. Closing Sandbox discards the guest, including the installations, notebook and saved results. Use this procedure for a trial. Keep this manual open on the host.

Use 64-bit Windows 11 Pro, Enterprise or Education on an Intel or AMD x64 processor. Open **Settings > System > About** to check. Allow an internet connection and space for several gigabytes of downloads and builds. For this example we recommend 32 GB of memory on the host so the guest can use 16 GB.

Press **Ctrl+Shift+Esc**. In Task Manager select **Performance > CPU**. Check **Virtualization** is enabled. This processor feature lets a guest run. If disabled, ask the computer administrator to enable it. Save work before changing Windows features.

On the host, search Start for **Turn Windows features on or off**. If **Windows Sandbox** is unchecked, select it, click **OK**, approve installation and restart if prompted. A missing option or a restriction set by your organization requires the administrator's help.

#### Create the launch file on the host

Open Notepad. Enter these lines in a new document. They select software graphics, 16 GB of memory and no microphone or camera. Networking stays on. No host folder is shared. Only copy the commands you intend to run.

```text
<Configuration>
  <VGpu>Disable</VGpu>
  <MemoryInMB>16384</MemoryInMB>
  <AudioInput>Disable</AudioInput>
  <VideoInput>Disable</VideoInput>
</Configuration>
```

Select **File > Save As**, select Desktop and **All files**, name it `Kelvin01.wsb` and save. Double-click that file on the host. Approve the Sandbox launch if asked. Wait for the second desktop. If you see text in Notepad instead, check that the file name ends in `.wsb` without `.txt`.

> **Inside the guest**  Open Start there, type **Windows PowerShell** and select **Run as administrator**. Approve if asked. This is the built-in command window. You do not need PowerShell 7. Keep this window open. Enter one command per line and wait for each prompt. Stop on errors. All remaining work takes place inside Sandbox.

### 2 of 11 | Install Git and the Microsoft build tools

#### 2. Check the guest and download Git

The account name must be **WDAGUtilityAccount**. If a different name appears, stop and check which desktop you are using. Create an empty folder in the guest. The command `curl.exe` downloads files. A **digital signature** lets Windows check their publisher and whether the signed contents have changed.

```powershell
whoami
```

Look for the account name after the backslash. Continue only in the guest.

```powershell
New-Item -ItemType Directory C:\tools
Set-Location C:\tools
$base = 'https://github.com/git-for-windows/git/releases/download/v2.56.1.windows.2'
curl.exe -fL --retry 3 -o gitsetup.exe "$base/Git-2.56.1.2-64-bit.exe"
$sig = Get-AuthenticodeSignature .\gitsetup.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Require **Valid** and **Johannes Schindelin** before running the installer. Git downloads projects with their revision histories. These settings select the default installation without a series of dialogs.

```powershell
$opt = '/VERYSILENT /NORESTART /SP- /SUPPRESSMSGBOXES'
$p = Start-Process .\gitsetup.exe -ArgumentList $opt -Wait -PassThru
$p.ExitCode
$env:Path = "C:\Program Files\Git\cmd;$env:Path"
git --version
```

Expect exit code **0**, meaning success, and Git version **2.56.1.windows.2**. The **Path** setting lists the folders where this command window looks for programs.

#### Install the x64 Microsoft Visual C++ tools

A **compiler** translates program text to machine instructions. A **linker** joins compiled parts into a program. Microsoft Visual C++ (MSVC) supplies the linker and libraries here. The next commands download Microsoft's Build Tools installer. Require **Valid** and **Microsoft Corporation**.

```powershell
$base = 'https://download.visualstudio.microsoft.com/download/pr'
$id = '9c7f87fc-cb71-46b9-8031-d25fdb20ff5a'
$key = 'dea6ceb162acfebec31d8e3b64f9e6b03dd7383cc43352061ea8d55217a71129'
curl.exe -fL --retry 3 -o vs_BuildTools.exe "$base/$id/$key/vs_BuildTools.exe"
$sig = Get-AuthenticodeSignature .\vs_BuildTools.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Read the Build Tools license at the following address. Proceed only if you accept the applicable terms.

<https://visualstudio.microsoft.com/license-terms/>

```powershell
$opt = '--quiet --wait --norestart --installPath C:\VS'
$opt += ' --add Microsoft.VisualStudio.Component.VC.Tools.x86.x64'
$p = Start-Process .\vs_BuildTools.exe -ArgumentList $opt -Wait -PassThru
$p.ExitCode
```

> Allow tens of minutes. A quiet installer can spend several minutes on one file. Wait for **0**. If a restart is required, stop. Closing and relaunching Sandbox loses the installation.

### 3 of 11 | Supply the Windows libraries

#### Install the Windows software development kit (SDK) files

A **library** supplies routines for other programs. **Headers** describe how to use them. **NuGet** downloads Microsoft packages containing the SDK libraries and headers. Check the NuGet program first. Require **Valid** and **Microsoft Corporation**.

```powershell
Set-Location C:\tools
$url = 'https://dist.nuget.org/win-x86-commandline/latest/nuget.exe'
curl.exe -fL --retry 3 -o nuget.exe $url
$sig = Get-AuthenticodeSignature .\nuget.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Install both matching packages. Expect a count of **2**. Each signature check must succeed. After either check, `$LASTEXITCODE` should be **0**.

```powershell
$name = 'Microsoft.Windows.SDK.CPP.x64'
$feed = 'https://api.nuget.org/v3/index.json'
.\nuget.exe install $name -Version 10.0.26100.9457 -Source $feed -OutputDirectory sdk
$pkg = Get-ChildItem .\sdk -Recurse -Filter *.nupkg
$pkg.Count
.\nuget.exe verify -Signatures $pkg[0].FullName
$LASTEXITCODE
.\nuget.exe verify -Signatures $pkg[1].FullName
$LASTEXITCODE
```

#### Tell this window where to find the linker and libraries

These settings select the installed MSVC version, the x64 tools and the two SDK packages. The final setting tells the Rust build program exactly which linker to use.

```powershell
$tools = 'C:\VS\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt'
$ver = (Get-Content $tools -Raw).Trim()
$vc = "C:\VS\VC\Tools\MSVC\$ver"
$bin = "$vc\bin\Hostx64\x64"
$kit = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.x64.10.0.26100.9457\c'
$inc = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.10.0.26100.9457\c\Include\10.0.26100.0'
$env:Path = "$bin;$env:Path"
$env:LIB = "$vc\lib\x64;$kit\ucrt\x64;$kit\um\x64"
$env:INCLUDE = "$vc\include;$inc\ucrt;$inc\shared;$inc\um;$inc\winrt"
$env:VCINSTALLDIR = 'C:\VS\VC\'
$env:VCToolsInstallDir = "$vc\"
$env:VSCMD_ARG_TGT_ARCH = 'x64'
$env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = "$bin\link.exe"
$link = "$bin\link.exe"
(Get-AuthenticodeSignature $link).Status
Test-Path "$kit\um\x64\kernel32.lib"
Test-Path "$kit\ucrt\x64\ucrt.lib"
Test-Path "$vc\lib\x64\libcmt.lib"
```

> Require **Valid** and three **True** results. Keep this PowerShell window open so it retains the settings.

### 4 of 11 | Install Python and Rust

#### Check that the installer finished

The program **vswhere** lists installed Microsoft build tools. Expect `C:\VS`. An empty response means the installation is unavailable. Stop in that case.

```powershell
$vs = 'C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe'
$need = 'Microsoft.VisualStudio.Component.VC.Tools.x86.x64'
& $vs -products '*' -requires $need -property installationPath
```

#### 3. Install Python without Microsoft Store

Stay in the same guest PowerShell window. The **Python install manager** installs versions of Python. Windows can register its downloaded application package, an **MSIX** file, directly. A double-click may fail in a clean guest because App Installer is missing.

A **SHA-256 hash** is a 64-character fingerprint computed from the bytes in a file. Compare each printed fingerprint with the line below it. Ignore letter case. If any character differs, stop before running that installer.

```powershell
Set-Location C:\tools
$url = 'https://www.python.org/ftp/python/pymanager/python-manager-26.5.msix'
curl.exe -fL --retry 3 -o python-manager.msix $url
(Get-FileHash .\python-manager.msix).Hash
```

```text
D2C237955A362FE6176680F577D0E8BC11FCA75D55CF7905DA6BEA2393139418
```

Register the package for this guest account. Add the folder containing its commands to the search path. Install Python 3.14 and require a version beginning with **Python 3.14**.

```powershell
Add-AppxPackage -Path C:\tools\python-manager.msix
$env:Path = "$env:LOCALAPPDATA\Microsoft\WindowsApps;$env:Path"
py install 3.14
py -3.14 --version
```

#### Install the Microsoft target for Rust

**Rust** is the language used for the calculator and lesson program. A **target** specifies the processor and operating system for the built program and the tools used to link it. **rustup** manages Rust installations. **Cargo** builds and tests Rust programs.

```powershell
$site = 'https://static.rust-lang.org/rustup/archive/1.29.4/x86_64-pc-windows-msvc'
curl.exe -fL --retry 3 -o rustup-init.exe "$site/rustup-init.exe"
(Get-FileHash .\rustup-init.exe).Hash
```

```text
0DC87B5146CAE6CC2F7DD73BA0C44D5937CDBB50B3937D6A5BB3B9A8F303876B
```

After the fingerprint matches, install the stable Rust tools for 64-bit Windows with the MSVC linker. The option `-y` uses the supplied settings without a dialog.

```powershell
.\rustup-init.exe -y --default-host x86_64-pc-windows-msvc --default-toolchain stable-msvc
$env:Path = "$HOME\.cargo\bin;$env:Path"
```

> The Rust installer may warn about missing prerequisites when the Windows libraries were installed separately. Require a successful installation. The test program below must compile, link and run in this same window before you build the calculator.

### 5 of 11 | Install the two movie tools

#### 4. Choose exactly one method in the guest

**FFmpeg** reads and decodes video frames. **ffprobe** reports file details. The full Windows package contains both. Use method A for a fresh Sandbox with no Windows package manager. Use method B if you prefer to install that manager.

#### A. Download the full ZIP archive

A **ZIP archive** is a file containing compressed files. The address `https://gyan.dev` returns a web page. Saving that page as `ffmpeg.zip` gives an invalid archive. Use the file address below. In a new guest the temporary file and destination folder must both be absent. Stop if either test says **True**.

```powershell
$zip = "$env:TEMP\ffmpeg.zip"
$dest = "$env:LOCALAPPDATA\Programs\ffmpeg"
Test-Path $zip
Test-Path $dest
$ProgressPreference = 'SilentlyContinue'
$base = 'https://github.com/GyanD/codexffmpeg/releases/download/9.1'
$url = "$base/ffmpeg-9.1-full_build.zip"
Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $zip
(Get-FileHash -LiteralPath $zip).Hash
```

Require this SHA-256 fingerprint before extracting. Wait for extraction to finish without an error before removing the temporary copy. The last line selects the extracted programs for this window.

```text
F9A83BE8F97B8989A223A15E4AF234ACCD0842BACF7C126AF5A3AAE759785E48
```

```powershell
Expand-Archive -Path $zip -DestinationPath $dest -Force
Remove-Item -LiteralPath $zip
$binFF = "$env:LOCALAPPDATA\Programs\ffmpeg\ffmpeg-9.1-full_build\bin"
$env:Path = "$binFF;$env:Path"
```

Method A is complete. Skip method B. Continue with the tool checks on the next page.

#### B. Alternative using WinGet

**WinGet** is Microsoft's package manager. In the guest administrator window, these lines allow locally installed PowerShell modules for this process, install Microsoft's WinGet module from PowerShell Gallery and repair App Installer for the guest. Require `RemoteSigned` and a WinGet version. If policy blocks this, use method A.

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned -Force
Get-ExecutionPolicy
$ProgressPreference = 'SilentlyContinue'
Install-PackageProvider -Name NuGet -Force
$module = 'Microsoft.WinGet.Client'
Install-Module $module -Repository PSGallery -Scope CurrentUser -Force
Repair-WinGetPackageManager -AllUsers
$env:Path = "$env:LOCALAPPDATA\Microsoft\WindowsApps;$env:Path"
winget --version
winget install --id Gyan.FFmpeg -e --source winget
$env:Path = "$env:LOCALAPPDATA\Microsoft\WinGet\Links;$env:Path"
```

> The option `-e` means an exact package name or identifier match, like `--exact`. Selecting the `winget` source avoids a separate Microsoft Store agreement prompt. Require successful installation.

### 6 of 11 | Verify the tools and obtain the lesson

#### Check both movie programs and the Rust installation

Continue after either movie installation method. Expect version information from both movie programs. For method A both should identify the full build of version 9.1. A later WinGet release may report a different version. Stop if either program is missing.

```powershell
ffmpeg -version
ffprobe -version
rustup toolchain install stable-x86_64-pc-windows-msvc
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
rustc -vV
cargo --version
```

Require `host: x86_64-pc-windows-msvc` from the Rust compiler and a version number for Cargo. The tool selection applies to this window.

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

> Keep the guest running and use this same PowerShell window. The compiler must find Microsoft's linker and all three libraries. A message about `link.exe` or a missing `.lib` file is a build failure even if Rust installed successfully.

### 7 of 11 | Build the calculator and the lesson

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

### 8 of 11 | Open JupyterLab and run every cell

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

### 9 of 11 | Check the answers and the illustrations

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

### 10 of 11 | Save and verify the experiment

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

#### If a check fails

**Incorrect output.** Compare the selected kernel with **posim (physical_object)**. Restart that kernel, run all cells, wait for Idle, save and shut down before checking again. To experiment with changed inputs first use **File > Save Notebook As** and choose a new name. The supplied graphics and comparisons use the original data.

**Missing files.** Check that this PowerShell window is in the numbered folder with `Cargo.toml`. Make sure the calculator was built at the printed Git revision. Check that `ffmpeg -version` and `ffprobe -version` still work here. Restoring the window settings is necessary if you started a new PowerShell.

#### Keep a record before closing Sandbox

Saving in JupyterLab writes only to the temporary guest. To keep a record, write down the two Git identifiers, versions, parameters, results, test counts and any discrepancies on the host. You can also use the host's Snipping Tool to capture the guest window and save the picture on the host.

> **Do not close Sandbox yet if you want to reopen this experiment.** A new PowerShell window inside the same guest keeps your files. Launching a new Sandbox creates a new computer with none of this work.

### 11 of 11 | Reopen within this Sandbox session

#### 17. Restore the search paths in a new command window

After the server has stopped, open Start inside the same guest, type **Windows PowerShell** and open it under the same account. Each window has its own search paths. Enter these lines one at a time. They make Git, Python, Rust, the movie programs and Microsoft's build tools available again.

```powershell
$apps = "$env:LOCALAPPDATA\Microsoft"
$env:Path = "$apps\WindowsApps;$apps\WinGet\Links;C:\Program Files\Git\cmd;$env:Path"
$env:Path = "$HOME\.cargo\bin;$env:Path"
$binFF = "$env:LOCALAPPDATA\Programs\ffmpeg\ffmpeg-9.1-full_build\bin"
if (Test-Path $binFF) { $env:Path = "$binFF;$env:Path" }
$tools = 'C:\VS\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt'
$ver = (Get-Content $tools -Raw).Trim()
$vc = "C:\VS\VC\Tools\MSVC\$ver"
$bin = "$vc\bin\Hostx64\x64"
$kit = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.x64.10.0.26100.9457\c'
$inc = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.10.0.26100.9457\c\Include\10.0.26100.0'
$env:Path = "$bin;$env:Path"
$env:LIB = "$vc\lib\x64;$kit\ucrt\x64;$kit\um\x64"
$env:INCLUDE = "$vc\include;$inc\ucrt;$inc\shared;$inc\um;$inc\winrt"
$env:VCINSTALLDIR = 'C:\VS\VC\'
$env:VCToolsInstallDir = "$vc\"
$env:VSCMD_ARG_TGT_ARCH = 'x64'
$env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = "$bin\link.exe"
$link = "$bin\link.exe"
(Get-AuthenticodeSignature $link).Status
Test-Path "$kit\um\x64\kernel32.lib"
Test-Path "$kit\ucrt\x64\ucrt.lib"
Test-Path "$vc\lib\x64\libcmt.lib"
```

Require **Valid** and three **True** values. If any check fails, verify that you are still inside the original Sandbox and that the paths refer to the installed tools. A fresh Sandbox requires a fresh installation.

#### Select the private Python packages and open the lesson

```powershell
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
Set-Location "$HOME\Kelvin01"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
Set-Location 01-shallow-water
cargo run --release --locked -- lab
```

In Edge open the local address printed by the server if necessary. Open `lesson.ipynb` inside `01-shallow-water`. Confirm **posim (physical_object)** and **Idle**. Check the saved answers. When finished, use **File > Shut Down**, confirm and wait for PowerShell to return.

#### End the experiment

Confirm you have recorded everything you need outside the guest. Close the Windows Sandbox window and confirm that you wish to discard its contents. The launch file on the host can start another empty guest.

> **cargo build** compiles the program. Passing **build** after a separate `--` instead regenerates the notebook and its media. Avoid regenerating files when checking the published lesson.

---

## 02 Two ocean layers on Windows Sandbox

### 1 of 11 | Start with an empty Windows desktop

**An internal Kelvin wave in a two-layer ocean.**  Why do the upper and lower layers of the ocean move in opposite directions as an internal wave passes?

**Your file**  `02-baroclinic-ocean/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Prepare the physical computer

**Windows Sandbox** creates a temporary Windows computer called the **guest**. The actual computer is the **host**. Closing Sandbox discards the guest, including the installations, notebook and saved results. Use this procedure for a trial. Keep this manual open on the host.

Use 64-bit Windows 11 Pro, Enterprise or Education on an Intel or AMD x64 processor. Open **Settings > System > About** to check. Allow an internet connection and space for several gigabytes of downloads and builds. For this example we recommend 32 GB of memory on the host so the guest can use 16 GB.

Press **Ctrl+Shift+Esc**. In Task Manager select **Performance > CPU**. Check **Virtualization** is enabled. This processor feature lets a guest run. If disabled, ask the computer administrator to enable it. Save work before changing Windows features.

On the host, search Start for **Turn Windows features on or off**. If **Windows Sandbox** is unchecked, select it, click **OK**, approve installation and restart if prompted. A missing option or a restriction set by your organization requires the administrator's help.

#### Create the launch file on the host

Open Notepad. Enter these lines in a new document. They select software graphics, 16 GB of memory and no microphone or camera. Networking stays on. No host folder is shared. Only copy the commands you intend to run.

```text
<Configuration>
  <VGpu>Disable</VGpu>
  <MemoryInMB>16384</MemoryInMB>
  <AudioInput>Disable</AudioInput>
  <VideoInput>Disable</VideoInput>
</Configuration>
```

Select **File > Save As**, select Desktop and **All files**, name it `Kelvin02.wsb` and save. Double-click that file on the host. Approve the Sandbox launch if asked. Wait for the second desktop. If you see text in Notepad instead, check that the file name ends in `.wsb` without `.txt`.

> **Inside the guest**  Open Start there, type **Windows PowerShell** and select **Run as administrator**. Approve if asked. This is the built-in command window. You do not need PowerShell 7. Keep this window open. Enter one command per line and wait for each prompt. Stop on errors. All remaining work takes place inside Sandbox.

### 2 of 11 | Install Git and the Microsoft build tools

#### 2. Check the guest and download Git

The account name must be **WDAGUtilityAccount**. If a different name appears, stop and check which desktop you are using. Create an empty folder in the guest. The command `curl.exe` downloads files. A **digital signature** lets Windows check their publisher and whether the signed contents have changed.

```powershell
whoami
```

Look for the account name after the backslash. Continue only in the guest.

```powershell
New-Item -ItemType Directory C:\tools
Set-Location C:\tools
$base = 'https://github.com/git-for-windows/git/releases/download/v2.56.1.windows.2'
curl.exe -fL --retry 3 -o gitsetup.exe "$base/Git-2.56.1.2-64-bit.exe"
$sig = Get-AuthenticodeSignature .\gitsetup.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Require **Valid** and **Johannes Schindelin** before running the installer. Git downloads projects with their revision histories. These settings select the default installation without a series of dialogs.

```powershell
$opt = '/VERYSILENT /NORESTART /SP- /SUPPRESSMSGBOXES'
$p = Start-Process .\gitsetup.exe -ArgumentList $opt -Wait -PassThru
$p.ExitCode
$env:Path = "C:\Program Files\Git\cmd;$env:Path"
git --version
```

Expect exit code **0**, meaning success, and Git version **2.56.1.windows.2**. The **Path** setting lists the folders where this command window looks for programs.

#### Install the x64 Microsoft Visual C++ tools

A **compiler** translates program text to machine instructions. A **linker** joins compiled parts into a program. Microsoft Visual C++ (MSVC) supplies the linker and libraries here. The next commands download Microsoft's Build Tools installer. Require **Valid** and **Microsoft Corporation**.

```powershell
$base = 'https://download.visualstudio.microsoft.com/download/pr'
$id = '9c7f87fc-cb71-46b9-8031-d25fdb20ff5a'
$key = 'dea6ceb162acfebec31d8e3b64f9e6b03dd7383cc43352061ea8d55217a71129'
curl.exe -fL --retry 3 -o vs_BuildTools.exe "$base/$id/$key/vs_BuildTools.exe"
$sig = Get-AuthenticodeSignature .\vs_BuildTools.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Read the Build Tools license at the following address. Proceed only if you accept the applicable terms.

<https://visualstudio.microsoft.com/license-terms/>

```powershell
$opt = '--quiet --wait --norestart --installPath C:\VS'
$opt += ' --add Microsoft.VisualStudio.Component.VC.Tools.x86.x64'
$p = Start-Process .\vs_BuildTools.exe -ArgumentList $opt -Wait -PassThru
$p.ExitCode
```

> Allow tens of minutes. A quiet installer can spend several minutes on one file. Wait for **0**. If a restart is required, stop. Closing and relaunching Sandbox loses the installation.

### 3 of 11 | Supply the Windows libraries

#### Install the Windows software development kit (SDK) files

A **library** supplies routines for other programs. **Headers** describe how to use them. **NuGet** downloads Microsoft packages containing the SDK libraries and headers. Check the NuGet program first. Require **Valid** and **Microsoft Corporation**.

```powershell
Set-Location C:\tools
$url = 'https://dist.nuget.org/win-x86-commandline/latest/nuget.exe'
curl.exe -fL --retry 3 -o nuget.exe $url
$sig = Get-AuthenticodeSignature .\nuget.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Install both matching packages. Expect a count of **2**. Each signature check must succeed. After either check, `$LASTEXITCODE` should be **0**.

```powershell
$name = 'Microsoft.Windows.SDK.CPP.x64'
$feed = 'https://api.nuget.org/v3/index.json'
.\nuget.exe install $name -Version 10.0.26100.9457 -Source $feed -OutputDirectory sdk
$pkg = Get-ChildItem .\sdk -Recurse -Filter *.nupkg
$pkg.Count
.\nuget.exe verify -Signatures $pkg[0].FullName
$LASTEXITCODE
.\nuget.exe verify -Signatures $pkg[1].FullName
$LASTEXITCODE
```

#### Tell this window where to find the linker and libraries

These settings select the installed MSVC version, the x64 tools and the two SDK packages. The final setting tells the Rust build program exactly which linker to use.

```powershell
$tools = 'C:\VS\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt'
$ver = (Get-Content $tools -Raw).Trim()
$vc = "C:\VS\VC\Tools\MSVC\$ver"
$bin = "$vc\bin\Hostx64\x64"
$kit = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.x64.10.0.26100.9457\c'
$inc = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.10.0.26100.9457\c\Include\10.0.26100.0'
$env:Path = "$bin;$env:Path"
$env:LIB = "$vc\lib\x64;$kit\ucrt\x64;$kit\um\x64"
$env:INCLUDE = "$vc\include;$inc\ucrt;$inc\shared;$inc\um;$inc\winrt"
$env:VCINSTALLDIR = 'C:\VS\VC\'
$env:VCToolsInstallDir = "$vc\"
$env:VSCMD_ARG_TGT_ARCH = 'x64'
$env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = "$bin\link.exe"
$link = "$bin\link.exe"
(Get-AuthenticodeSignature $link).Status
Test-Path "$kit\um\x64\kernel32.lib"
Test-Path "$kit\ucrt\x64\ucrt.lib"
Test-Path "$vc\lib\x64\libcmt.lib"
```

> Require **Valid** and three **True** results. Keep this PowerShell window open so it retains the settings.

### 4 of 11 | Install Python and Rust

#### Check that the installer finished

The program **vswhere** lists installed Microsoft build tools. Expect `C:\VS`. An empty response means the installation is unavailable. Stop in that case.

```powershell
$vs = 'C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe'
$need = 'Microsoft.VisualStudio.Component.VC.Tools.x86.x64'
& $vs -products '*' -requires $need -property installationPath
```

#### 3. Install Python without Microsoft Store

Stay in the same guest PowerShell window. The **Python install manager** installs versions of Python. Windows can register its downloaded application package, an **MSIX** file, directly. A double-click may fail in a clean guest because App Installer is missing.

A **SHA-256 hash** is a 64-character fingerprint computed from the bytes in a file. Compare each printed fingerprint with the line below it. Ignore letter case. If any character differs, stop before running that installer.

```powershell
Set-Location C:\tools
$url = 'https://www.python.org/ftp/python/pymanager/python-manager-26.5.msix'
curl.exe -fL --retry 3 -o python-manager.msix $url
(Get-FileHash .\python-manager.msix).Hash
```

```text
D2C237955A362FE6176680F577D0E8BC11FCA75D55CF7905DA6BEA2393139418
```

Register the package for this guest account. Add the folder containing its commands to the search path. Install Python 3.14 and require a version beginning with **Python 3.14**.

```powershell
Add-AppxPackage -Path C:\tools\python-manager.msix
$env:Path = "$env:LOCALAPPDATA\Microsoft\WindowsApps;$env:Path"
py install 3.14
py -3.14 --version
```

#### Install the Microsoft target for Rust

**Rust** is the language used for the calculator and lesson program. A **target** specifies the processor and operating system for the built program and the tools used to link it. **rustup** manages Rust installations. **Cargo** builds and tests Rust programs.

```powershell
$site = 'https://static.rust-lang.org/rustup/archive/1.29.4/x86_64-pc-windows-msvc'
curl.exe -fL --retry 3 -o rustup-init.exe "$site/rustup-init.exe"
(Get-FileHash .\rustup-init.exe).Hash
```

```text
0DC87B5146CAE6CC2F7DD73BA0C44D5937CDBB50B3937D6A5BB3B9A8F303876B
```

After the fingerprint matches, install the stable Rust tools for 64-bit Windows with the MSVC linker. The option `-y` uses the supplied settings without a dialog.

```powershell
.\rustup-init.exe -y --default-host x86_64-pc-windows-msvc --default-toolchain stable-msvc
$env:Path = "$HOME\.cargo\bin;$env:Path"
```

> The Rust installer may warn about missing prerequisites when the Windows libraries were installed separately. Require a successful installation. The test program below must compile, link and run in this same window before you build the calculator.

### 5 of 11 | Install the two movie tools

#### 4. Choose exactly one method in the guest

**FFmpeg** reads and decodes video frames. **ffprobe** reports file details. The full Windows package contains both. Use method A for a fresh Sandbox with no Windows package manager. Use method B if you prefer to install that manager.

#### A. Download the full ZIP archive

A **ZIP archive** is a file containing compressed files. The address `https://gyan.dev` returns a web page. Saving that page as `ffmpeg.zip` gives an invalid archive. Use the file address below. In a new guest the temporary file and destination folder must both be absent. Stop if either test says **True**.

```powershell
$zip = "$env:TEMP\ffmpeg.zip"
$dest = "$env:LOCALAPPDATA\Programs\ffmpeg"
Test-Path $zip
Test-Path $dest
$ProgressPreference = 'SilentlyContinue'
$base = 'https://github.com/GyanD/codexffmpeg/releases/download/9.1'
$url = "$base/ffmpeg-9.1-full_build.zip"
Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $zip
(Get-FileHash -LiteralPath $zip).Hash
```

Require this SHA-256 fingerprint before extracting. Wait for extraction to finish without an error before removing the temporary copy. The last line selects the extracted programs for this window.

```text
F9A83BE8F97B8989A223A15E4AF234ACCD0842BACF7C126AF5A3AAE759785E48
```

```powershell
Expand-Archive -Path $zip -DestinationPath $dest -Force
Remove-Item -LiteralPath $zip
$binFF = "$env:LOCALAPPDATA\Programs\ffmpeg\ffmpeg-9.1-full_build\bin"
$env:Path = "$binFF;$env:Path"
```

Method A is complete. Skip method B. Continue with the tool checks on the next page.

#### B. Alternative using WinGet

**WinGet** is Microsoft's package manager. In the guest administrator window, these lines allow locally installed PowerShell modules for this process, install Microsoft's WinGet module from PowerShell Gallery and repair App Installer for the guest. Require `RemoteSigned` and a WinGet version. If policy blocks this, use method A.

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned -Force
Get-ExecutionPolicy
$ProgressPreference = 'SilentlyContinue'
Install-PackageProvider -Name NuGet -Force
$module = 'Microsoft.WinGet.Client'
Install-Module $module -Repository PSGallery -Scope CurrentUser -Force
Repair-WinGetPackageManager -AllUsers
$env:Path = "$env:LOCALAPPDATA\Microsoft\WindowsApps;$env:Path"
winget --version
winget install --id Gyan.FFmpeg -e --source winget
$env:Path = "$env:LOCALAPPDATA\Microsoft\WinGet\Links;$env:Path"
```

> The option `-e` means an exact package name or identifier match, like `--exact`. Selecting the `winget` source avoids a separate Microsoft Store agreement prompt. Require successful installation.

### 6 of 11 | Verify the tools and obtain the lesson

#### Check both movie programs and the Rust installation

Continue after either movie installation method. Expect version information from both movie programs. For method A both should identify the full build of version 9.1. A later WinGet release may report a different version. Stop if either program is missing.

```powershell
ffmpeg -version
ffprobe -version
rustup toolchain install stable-x86_64-pc-windows-msvc
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
rustc -vV
cargo --version
```

Require `host: x86_64-pc-windows-msvc` from the Rust compiler and a version number for Cargo. The tool selection applies to this window.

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

> Keep the guest running and use this same PowerShell window. The compiler must find Microsoft's linker and all three libraries. A message about `link.exe` or a missing `.lib` file is a build failure even if Rust installed successfully.

### 7 of 11 | Build the calculator and the lesson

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

### 8 of 11 | Open JupyterLab and run every cell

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

### 9 of 11 | Check the answers and the illustrations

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

### 10 of 11 | Save and verify the experiment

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

#### If a check fails

**Incorrect output.** Compare the selected kernel with **posim (physical_object)**. Restart that kernel, run all cells, wait for Idle, save and shut down before checking again. To experiment with changed inputs first use **File > Save Notebook As** and choose a new name. The supplied graphics and comparisons use the original data.

**Missing files.** Check that this PowerShell window is in the numbered folder with `Cargo.toml`. Make sure the calculator was built at the printed Git revision. Check that `ffmpeg -version` and `ffprobe -version` still work here. Restoring the window settings is necessary if you started a new PowerShell.

#### Keep a record before closing Sandbox

Saving in JupyterLab writes only to the temporary guest. To keep a record, write down the two Git identifiers, versions, parameters, results, test counts and any discrepancies on the host. You can also use the host's Snipping Tool to capture the guest window and save the picture on the host.

> **Do not close Sandbox yet if you want to reopen this experiment.** A new PowerShell window inside the same guest keeps your files. Launching a new Sandbox creates a new computer with none of this work.

### 11 of 11 | Reopen within this Sandbox session

#### 17. Restore the search paths in a new command window

After the server has stopped, open Start inside the same guest, type **Windows PowerShell** and open it under the same account. Each window has its own search paths. Enter these lines one at a time. They make Git, Python, Rust, the movie programs and Microsoft's build tools available again.

```powershell
$apps = "$env:LOCALAPPDATA\Microsoft"
$env:Path = "$apps\WindowsApps;$apps\WinGet\Links;C:\Program Files\Git\cmd;$env:Path"
$env:Path = "$HOME\.cargo\bin;$env:Path"
$binFF = "$env:LOCALAPPDATA\Programs\ffmpeg\ffmpeg-9.1-full_build\bin"
if (Test-Path $binFF) { $env:Path = "$binFF;$env:Path" }
$tools = 'C:\VS\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt'
$ver = (Get-Content $tools -Raw).Trim()
$vc = "C:\VS\VC\Tools\MSVC\$ver"
$bin = "$vc\bin\Hostx64\x64"
$kit = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.x64.10.0.26100.9457\c'
$inc = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.10.0.26100.9457\c\Include\10.0.26100.0'
$env:Path = "$bin;$env:Path"
$env:LIB = "$vc\lib\x64;$kit\ucrt\x64;$kit\um\x64"
$env:INCLUDE = "$vc\include;$inc\ucrt;$inc\shared;$inc\um;$inc\winrt"
$env:VCINSTALLDIR = 'C:\VS\VC\'
$env:VCToolsInstallDir = "$vc\"
$env:VSCMD_ARG_TGT_ARCH = 'x64'
$env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = "$bin\link.exe"
$link = "$bin\link.exe"
(Get-AuthenticodeSignature $link).Status
Test-Path "$kit\um\x64\kernel32.lib"
Test-Path "$kit\ucrt\x64\ucrt.lib"
Test-Path "$vc\lib\x64\libcmt.lib"
```

Require **Valid** and three **True** values. If any check fails, verify that you are still inside the original Sandbox and that the paths refer to the installed tools. A fresh Sandbox requires a fresh installation.

#### Select the private Python packages and open the lesson

```powershell
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
Set-Location "$HOME\Kelvin02"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
Set-Location 02-baroclinic-ocean
cargo run --release --locked -- lab
```

In Edge open the local address printed by the server if necessary. Open `lesson.ipynb` inside `02-baroclinic-ocean`. Confirm **posim (physical_object)** and **Idle**. Check the saved answers. When finished, use **File > Shut Down**, confirm and wait for PowerShell to return.

#### End the experiment

Confirm you have recorded everything you need outside the guest. Close the Windows Sandbox window and confirm that you wish to discard its contents. The launch file on the host can start another empty guest.

> **cargo build** compiles the program. Passing **build** after a separate `--` instead regenerates the notebook and its media. Avoid regenerating files when checking the published lesson.

---

## 03 A rotating channel on Windows Sandbox

### 1 of 11 | Start with an empty Windows desktop

**Nonlinear steepening and solitary Kelvin waves in a rotating channel.**  When does the front of a channel wave steepen, and how fast does a solitary crest travel?

**Your file**  `03-rotating-channel/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Prepare the physical computer

**Windows Sandbox** creates a temporary Windows computer called the **guest**. The actual computer is the **host**. Closing Sandbox discards the guest, including the installations, notebook and saved results. Use this procedure for a trial. Keep this manual open on the host.

Use 64-bit Windows 11 Pro, Enterprise or Education on an Intel or AMD x64 processor. Open **Settings > System > About** to check. Allow an internet connection and space for several gigabytes of downloads and builds. For this example we recommend 32 GB of memory on the host so the guest can use 16 GB.

Press **Ctrl+Shift+Esc**. In Task Manager select **Performance > CPU**. Check **Virtualization** is enabled. This processor feature lets a guest run. If disabled, ask the computer administrator to enable it. Save work before changing Windows features.

On the host, search Start for **Turn Windows features on or off**. If **Windows Sandbox** is unchecked, select it, click **OK**, approve installation and restart if prompted. A missing option or a restriction set by your organization requires the administrator's help.

#### Create the launch file on the host

Open Notepad. Enter these lines in a new document. They select software graphics, 16 GB of memory and no microphone or camera. Networking stays on. No host folder is shared. Only copy the commands you intend to run.

```text
<Configuration>
  <VGpu>Disable</VGpu>
  <MemoryInMB>16384</MemoryInMB>
  <AudioInput>Disable</AudioInput>
  <VideoInput>Disable</VideoInput>
</Configuration>
```

Select **File > Save As**, select Desktop and **All files**, name it `Kelvin03.wsb` and save. Double-click that file on the host. Approve the Sandbox launch if asked. Wait for the second desktop. If you see text in Notepad instead, check that the file name ends in `.wsb` without `.txt`.

> **Inside the guest**  Open Start there, type **Windows PowerShell** and select **Run as administrator**. Approve if asked. This is the built-in command window. You do not need PowerShell 7. Keep this window open. Enter one command per line and wait for each prompt. Stop on errors. All remaining work takes place inside Sandbox.

### 2 of 11 | Install Git and the Microsoft build tools

#### 2. Check the guest and download Git

The account name must be **WDAGUtilityAccount**. If a different name appears, stop and check which desktop you are using. Create an empty folder in the guest. The command `curl.exe` downloads files. A **digital signature** lets Windows check their publisher and whether the signed contents have changed.

```powershell
whoami
```

Look for the account name after the backslash. Continue only in the guest.

```powershell
New-Item -ItemType Directory C:\tools
Set-Location C:\tools
$base = 'https://github.com/git-for-windows/git/releases/download/v2.56.1.windows.2'
curl.exe -fL --retry 3 -o gitsetup.exe "$base/Git-2.56.1.2-64-bit.exe"
$sig = Get-AuthenticodeSignature .\gitsetup.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Require **Valid** and **Johannes Schindelin** before running the installer. Git downloads projects with their revision histories. These settings select the default installation without a series of dialogs.

```powershell
$opt = '/VERYSILENT /NORESTART /SP- /SUPPRESSMSGBOXES'
$p = Start-Process .\gitsetup.exe -ArgumentList $opt -Wait -PassThru
$p.ExitCode
$env:Path = "C:\Program Files\Git\cmd;$env:Path"
git --version
```

Expect exit code **0**, meaning success, and Git version **2.56.1.windows.2**. The **Path** setting lists the folders where this command window looks for programs.

#### Install the x64 Microsoft Visual C++ tools

A **compiler** translates program text to machine instructions. A **linker** joins compiled parts into a program. Microsoft Visual C++ (MSVC) supplies the linker and libraries here. The next commands download Microsoft's Build Tools installer. Require **Valid** and **Microsoft Corporation**.

```powershell
$base = 'https://download.visualstudio.microsoft.com/download/pr'
$id = '9c7f87fc-cb71-46b9-8031-d25fdb20ff5a'
$key = 'dea6ceb162acfebec31d8e3b64f9e6b03dd7383cc43352061ea8d55217a71129'
curl.exe -fL --retry 3 -o vs_BuildTools.exe "$base/$id/$key/vs_BuildTools.exe"
$sig = Get-AuthenticodeSignature .\vs_BuildTools.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Read the Build Tools license at the following address. Proceed only if you accept the applicable terms.

<https://visualstudio.microsoft.com/license-terms/>

```powershell
$opt = '--quiet --wait --norestart --installPath C:\VS'
$opt += ' --add Microsoft.VisualStudio.Component.VC.Tools.x86.x64'
$p = Start-Process .\vs_BuildTools.exe -ArgumentList $opt -Wait -PassThru
$p.ExitCode
```

> Allow tens of minutes. A quiet installer can spend several minutes on one file. Wait for **0**. If a restart is required, stop. Closing and relaunching Sandbox loses the installation.

### 3 of 11 | Supply the Windows libraries

#### Install the Windows software development kit (SDK) files

A **library** supplies routines for other programs. **Headers** describe how to use them. **NuGet** downloads Microsoft packages containing the SDK libraries and headers. Check the NuGet program first. Require **Valid** and **Microsoft Corporation**.

```powershell
Set-Location C:\tools
$url = 'https://dist.nuget.org/win-x86-commandline/latest/nuget.exe'
curl.exe -fL --retry 3 -o nuget.exe $url
$sig = Get-AuthenticodeSignature .\nuget.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Install both matching packages. Expect a count of **2**. Each signature check must succeed. After either check, `$LASTEXITCODE` should be **0**.

```powershell
$name = 'Microsoft.Windows.SDK.CPP.x64'
$feed = 'https://api.nuget.org/v3/index.json'
.\nuget.exe install $name -Version 10.0.26100.9457 -Source $feed -OutputDirectory sdk
$pkg = Get-ChildItem .\sdk -Recurse -Filter *.nupkg
$pkg.Count
.\nuget.exe verify -Signatures $pkg[0].FullName
$LASTEXITCODE
.\nuget.exe verify -Signatures $pkg[1].FullName
$LASTEXITCODE
```

#### Tell this window where to find the linker and libraries

These settings select the installed MSVC version, the x64 tools and the two SDK packages. The final setting tells the Rust build program exactly which linker to use.

```powershell
$tools = 'C:\VS\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt'
$ver = (Get-Content $tools -Raw).Trim()
$vc = "C:\VS\VC\Tools\MSVC\$ver"
$bin = "$vc\bin\Hostx64\x64"
$kit = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.x64.10.0.26100.9457\c'
$inc = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.10.0.26100.9457\c\Include\10.0.26100.0'
$env:Path = "$bin;$env:Path"
$env:LIB = "$vc\lib\x64;$kit\ucrt\x64;$kit\um\x64"
$env:INCLUDE = "$vc\include;$inc\ucrt;$inc\shared;$inc\um;$inc\winrt"
$env:VCINSTALLDIR = 'C:\VS\VC\'
$env:VCToolsInstallDir = "$vc\"
$env:VSCMD_ARG_TGT_ARCH = 'x64'
$env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = "$bin\link.exe"
$link = "$bin\link.exe"
(Get-AuthenticodeSignature $link).Status
Test-Path "$kit\um\x64\kernel32.lib"
Test-Path "$kit\ucrt\x64\ucrt.lib"
Test-Path "$vc\lib\x64\libcmt.lib"
```

> Require **Valid** and three **True** results. Keep this PowerShell window open so it retains the settings.

### 4 of 11 | Install Python and Rust

#### Check that the installer finished

The program **vswhere** lists installed Microsoft build tools. Expect `C:\VS`. An empty response means the installation is unavailable. Stop in that case.

```powershell
$vs = 'C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe'
$need = 'Microsoft.VisualStudio.Component.VC.Tools.x86.x64'
& $vs -products '*' -requires $need -property installationPath
```

#### 3. Install Python without Microsoft Store

Stay in the same guest PowerShell window. The **Python install manager** installs versions of Python. Windows can register its downloaded application package, an **MSIX** file, directly. A double-click may fail in a clean guest because App Installer is missing.

A **SHA-256 hash** is a 64-character fingerprint computed from the bytes in a file. Compare each printed fingerprint with the line below it. Ignore letter case. If any character differs, stop before running that installer.

```powershell
Set-Location C:\tools
$url = 'https://www.python.org/ftp/python/pymanager/python-manager-26.5.msix'
curl.exe -fL --retry 3 -o python-manager.msix $url
(Get-FileHash .\python-manager.msix).Hash
```

```text
D2C237955A362FE6176680F577D0E8BC11FCA75D55CF7905DA6BEA2393139418
```

Register the package for this guest account. Add the folder containing its commands to the search path. Install Python 3.14 and require a version beginning with **Python 3.14**.

```powershell
Add-AppxPackage -Path C:\tools\python-manager.msix
$env:Path = "$env:LOCALAPPDATA\Microsoft\WindowsApps;$env:Path"
py install 3.14
py -3.14 --version
```

#### Install the Microsoft target for Rust

**Rust** is the language used for the calculator and lesson program. A **target** specifies the processor and operating system for the built program and the tools used to link it. **rustup** manages Rust installations. **Cargo** builds and tests Rust programs.

```powershell
$site = 'https://static.rust-lang.org/rustup/archive/1.29.4/x86_64-pc-windows-msvc'
curl.exe -fL --retry 3 -o rustup-init.exe "$site/rustup-init.exe"
(Get-FileHash .\rustup-init.exe).Hash
```

```text
0DC87B5146CAE6CC2F7DD73BA0C44D5937CDBB50B3937D6A5BB3B9A8F303876B
```

After the fingerprint matches, install the stable Rust tools for 64-bit Windows with the MSVC linker. The option `-y` uses the supplied settings without a dialog.

```powershell
.\rustup-init.exe -y --default-host x86_64-pc-windows-msvc --default-toolchain stable-msvc
$env:Path = "$HOME\.cargo\bin;$env:Path"
```

> The Rust installer may warn about missing prerequisites when the Windows libraries were installed separately. Require a successful installation. The test program below must compile, link and run in this same window before you build the calculator.

### 5 of 11 | Install the two movie tools

#### 4. Choose exactly one method in the guest

**FFmpeg** reads and decodes video frames. **ffprobe** reports file details. The full Windows package contains both. Use method A for a fresh Sandbox with no Windows package manager. Use method B if you prefer to install that manager.

#### A. Download the full ZIP archive

A **ZIP archive** is a file containing compressed files. The address `https://gyan.dev` returns a web page. Saving that page as `ffmpeg.zip` gives an invalid archive. Use the file address below. In a new guest the temporary file and destination folder must both be absent. Stop if either test says **True**.

```powershell
$zip = "$env:TEMP\ffmpeg.zip"
$dest = "$env:LOCALAPPDATA\Programs\ffmpeg"
Test-Path $zip
Test-Path $dest
$ProgressPreference = 'SilentlyContinue'
$base = 'https://github.com/GyanD/codexffmpeg/releases/download/9.1'
$url = "$base/ffmpeg-9.1-full_build.zip"
Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $zip
(Get-FileHash -LiteralPath $zip).Hash
```

Require this SHA-256 fingerprint before extracting. Wait for extraction to finish without an error before removing the temporary copy. The last line selects the extracted programs for this window.

```text
F9A83BE8F97B8989A223A15E4AF234ACCD0842BACF7C126AF5A3AAE759785E48
```

```powershell
Expand-Archive -Path $zip -DestinationPath $dest -Force
Remove-Item -LiteralPath $zip
$binFF = "$env:LOCALAPPDATA\Programs\ffmpeg\ffmpeg-9.1-full_build\bin"
$env:Path = "$binFF;$env:Path"
```

Method A is complete. Skip method B. Continue with the tool checks on the next page.

#### B. Alternative using WinGet

**WinGet** is Microsoft's package manager. In the guest administrator window, these lines allow locally installed PowerShell modules for this process, install Microsoft's WinGet module from PowerShell Gallery and repair App Installer for the guest. Require `RemoteSigned` and a WinGet version. If policy blocks this, use method A.

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned -Force
Get-ExecutionPolicy
$ProgressPreference = 'SilentlyContinue'
Install-PackageProvider -Name NuGet -Force
$module = 'Microsoft.WinGet.Client'
Install-Module $module -Repository PSGallery -Scope CurrentUser -Force
Repair-WinGetPackageManager -AllUsers
$env:Path = "$env:LOCALAPPDATA\Microsoft\WindowsApps;$env:Path"
winget --version
winget install --id Gyan.FFmpeg -e --source winget
$env:Path = "$env:LOCALAPPDATA\Microsoft\WinGet\Links;$env:Path"
```

> The option `-e` means an exact package name or identifier match, like `--exact`. Selecting the `winget` source avoids a separate Microsoft Store agreement prompt. Require successful installation.

### 6 of 11 | Verify the tools and obtain the lesson

#### Check both movie programs and the Rust installation

Continue after either movie installation method. Expect version information from both movie programs. For method A both should identify the full build of version 9.1. A later WinGet release may report a different version. Stop if either program is missing.

```powershell
ffmpeg -version
ffprobe -version
rustup toolchain install stable-x86_64-pc-windows-msvc
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
rustc -vV
cargo --version
```

Require `host: x86_64-pc-windows-msvc` from the Rust compiler and a version number for Cargo. The tool selection applies to this window.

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

> Keep the guest running and use this same PowerShell window. The compiler must find Microsoft's linker and all three libraries. A message about `link.exe` or a missing `.lib` file is a build failure even if Rust installed successfully.

### 7 of 11 | Build the calculator and the lesson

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

### 8 of 11 | Open JupyterLab and run every cell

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

### 9 of 11 | Check the answers and the illustrations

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

### 10 of 11 | Save and verify the experiment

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

#### If a check fails

**Incorrect output.** Compare the selected kernel with **posim (physical_object)**. Restart that kernel, run all cells, wait for Idle, save and shut down before checking again. To experiment with changed inputs first use **File > Save Notebook As** and choose a new name. The supplied graphics and comparisons use the original data.

**Missing files.** Check that this PowerShell window is in the numbered folder with `Cargo.toml`. Make sure the calculator was built at the printed Git revision. Check that `ffmpeg -version` and `ffprobe -version` still work here. Restoring the window settings is necessary if you started a new PowerShell.

#### Keep a record before closing Sandbox

Saving in JupyterLab writes only to the temporary guest. To keep a record, write down the two Git identifiers, versions, parameters, results, test counts and any discrepancies on the host. You can also use the host's Snipping Tool to capture the guest window and save the picture on the host.

> **Do not close Sandbox yet if you want to reopen this experiment.** A new PowerShell window inside the same guest keeps your files. Launching a new Sandbox creates a new computer with none of this work.

### 11 of 11 | Reopen within this Sandbox session

#### 17. Restore the search paths in a new command window

After the server has stopped, open Start inside the same guest, type **Windows PowerShell** and open it under the same account. Each window has its own search paths. Enter these lines one at a time. They make Git, Python, Rust, the movie programs and Microsoft's build tools available again.

```powershell
$apps = "$env:LOCALAPPDATA\Microsoft"
$env:Path = "$apps\WindowsApps;$apps\WinGet\Links;C:\Program Files\Git\cmd;$env:Path"
$env:Path = "$HOME\.cargo\bin;$env:Path"
$binFF = "$env:LOCALAPPDATA\Programs\ffmpeg\ffmpeg-9.1-full_build\bin"
if (Test-Path $binFF) { $env:Path = "$binFF;$env:Path" }
$tools = 'C:\VS\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt'
$ver = (Get-Content $tools -Raw).Trim()
$vc = "C:\VS\VC\Tools\MSVC\$ver"
$bin = "$vc\bin\Hostx64\x64"
$kit = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.x64.10.0.26100.9457\c'
$inc = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.10.0.26100.9457\c\Include\10.0.26100.0'
$env:Path = "$bin;$env:Path"
$env:LIB = "$vc\lib\x64;$kit\ucrt\x64;$kit\um\x64"
$env:INCLUDE = "$vc\include;$inc\ucrt;$inc\shared;$inc\um;$inc\winrt"
$env:VCINSTALLDIR = 'C:\VS\VC\'
$env:VCToolsInstallDir = "$vc\"
$env:VSCMD_ARG_TGT_ARCH = 'x64'
$env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = "$bin\link.exe"
$link = "$bin\link.exe"
(Get-AuthenticodeSignature $link).Status
Test-Path "$kit\um\x64\kernel32.lib"
Test-Path "$kit\ucrt\x64\ucrt.lib"
Test-Path "$vc\lib\x64\libcmt.lib"
```

Require **Valid** and three **True** values. If any check fails, verify that you are still inside the original Sandbox and that the paths refer to the installed tools. A fresh Sandbox requires a fresh installation.

#### Select the private Python packages and open the lesson

```powershell
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
Set-Location "$HOME\Kelvin03"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
Set-Location 03-rotating-channel
cargo run --release --locked -- lab
```

In Edge open the local address printed by the server if necessary. Open `lesson.ipynb` inside `03-rotating-channel`. Confirm **posim (physical_object)** and **Idle**. Check the saved answers. When finished, use **File > Shut Down**, confirm and wait for PowerShell to return.

#### End the experiment

Confirm you have recorded everything you need outside the guest. Close the Windows Sandbox window and confirm that you wish to discard its contents. The launch file on the host can start another empty guest.

> **cargo build** compiles the program. Passing **build** after a separate `--` instead regenerates the notebook and its media. Avoid regenerating files when checking the published lesson.

---

## 04 Equatorial waves on Windows Sandbox

### 1 of 11 | Start with an empty Windows desktop

**Topologically protected equatorial waves.**  How can the crests of a wave move west while a group of waves travels east?

**Your file**  `04-equatorial-topology/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Prepare the physical computer

**Windows Sandbox** creates a temporary Windows computer called the **guest**. The actual computer is the **host**. Closing Sandbox discards the guest, including the installations, notebook and saved results. Use this procedure for a trial. Keep this manual open on the host.

Use 64-bit Windows 11 Pro, Enterprise or Education on an Intel or AMD x64 processor. Open **Settings > System > About** to check. Allow an internet connection and space for several gigabytes of downloads and builds. For this example we recommend 32 GB of memory on the host so the guest can use 16 GB.

Press **Ctrl+Shift+Esc**. In Task Manager select **Performance > CPU**. Check **Virtualization** is enabled. This processor feature lets a guest run. If disabled, ask the computer administrator to enable it. Save work before changing Windows features.

On the host, search Start for **Turn Windows features on or off**. If **Windows Sandbox** is unchecked, select it, click **OK**, approve installation and restart if prompted. A missing option or a restriction set by your organization requires the administrator's help.

#### Create the launch file on the host

Open Notepad. Enter these lines in a new document. They select software graphics, 16 GB of memory and no microphone or camera. Networking stays on. No host folder is shared. Only copy the commands you intend to run.

```text
<Configuration>
  <VGpu>Disable</VGpu>
  <MemoryInMB>16384</MemoryInMB>
  <AudioInput>Disable</AudioInput>
  <VideoInput>Disable</VideoInput>
</Configuration>
```

Select **File > Save As**, select Desktop and **All files**, name it `Kelvin04.wsb` and save. Double-click that file on the host. Approve the Sandbox launch if asked. Wait for the second desktop. If you see text in Notepad instead, check that the file name ends in `.wsb` without `.txt`.

> **Inside the guest**  Open Start there, type **Windows PowerShell** and select **Run as administrator**. Approve if asked. This is the built-in command window. You do not need PowerShell 7. Keep this window open. Enter one command per line and wait for each prompt. Stop on errors. All remaining work takes place inside Sandbox.

### 2 of 11 | Install Git and the Microsoft build tools

#### 2. Check the guest and download Git

The account name must be **WDAGUtilityAccount**. If a different name appears, stop and check which desktop you are using. Create an empty folder in the guest. The command `curl.exe` downloads files. A **digital signature** lets Windows check their publisher and whether the signed contents have changed.

```powershell
whoami
```

Look for the account name after the backslash. Continue only in the guest.

```powershell
New-Item -ItemType Directory C:\tools
Set-Location C:\tools
$base = 'https://github.com/git-for-windows/git/releases/download/v2.56.1.windows.2'
curl.exe -fL --retry 3 -o gitsetup.exe "$base/Git-2.56.1.2-64-bit.exe"
$sig = Get-AuthenticodeSignature .\gitsetup.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Require **Valid** and **Johannes Schindelin** before running the installer. Git downloads projects with their revision histories. These settings select the default installation without a series of dialogs.

```powershell
$opt = '/VERYSILENT /NORESTART /SP- /SUPPRESSMSGBOXES'
$p = Start-Process .\gitsetup.exe -ArgumentList $opt -Wait -PassThru
$p.ExitCode
$env:Path = "C:\Program Files\Git\cmd;$env:Path"
git --version
```

Expect exit code **0**, meaning success, and Git version **2.56.1.windows.2**. The **Path** setting lists the folders where this command window looks for programs.

#### Install the x64 Microsoft Visual C++ tools

A **compiler** translates program text to machine instructions. A **linker** joins compiled parts into a program. Microsoft Visual C++ (MSVC) supplies the linker and libraries here. The next commands download Microsoft's Build Tools installer. Require **Valid** and **Microsoft Corporation**.

```powershell
$base = 'https://download.visualstudio.microsoft.com/download/pr'
$id = '9c7f87fc-cb71-46b9-8031-d25fdb20ff5a'
$key = 'dea6ceb162acfebec31d8e3b64f9e6b03dd7383cc43352061ea8d55217a71129'
curl.exe -fL --retry 3 -o vs_BuildTools.exe "$base/$id/$key/vs_BuildTools.exe"
$sig = Get-AuthenticodeSignature .\vs_BuildTools.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Read the Build Tools license at the following address. Proceed only if you accept the applicable terms.

<https://visualstudio.microsoft.com/license-terms/>

```powershell
$opt = '--quiet --wait --norestart --installPath C:\VS'
$opt += ' --add Microsoft.VisualStudio.Component.VC.Tools.x86.x64'
$p = Start-Process .\vs_BuildTools.exe -ArgumentList $opt -Wait -PassThru
$p.ExitCode
```

> Allow tens of minutes. A quiet installer can spend several minutes on one file. Wait for **0**. If a restart is required, stop. Closing and relaunching Sandbox loses the installation.

### 3 of 11 | Supply the Windows libraries

#### Install the Windows software development kit (SDK) files

A **library** supplies routines for other programs. **Headers** describe how to use them. **NuGet** downloads Microsoft packages containing the SDK libraries and headers. Check the NuGet program first. Require **Valid** and **Microsoft Corporation**.

```powershell
Set-Location C:\tools
$url = 'https://dist.nuget.org/win-x86-commandline/latest/nuget.exe'
curl.exe -fL --retry 3 -o nuget.exe $url
$sig = Get-AuthenticodeSignature .\nuget.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Install both matching packages. Expect a count of **2**. Each signature check must succeed. After either check, `$LASTEXITCODE` should be **0**.

```powershell
$name = 'Microsoft.Windows.SDK.CPP.x64'
$feed = 'https://api.nuget.org/v3/index.json'
.\nuget.exe install $name -Version 10.0.26100.9457 -Source $feed -OutputDirectory sdk
$pkg = Get-ChildItem .\sdk -Recurse -Filter *.nupkg
$pkg.Count
.\nuget.exe verify -Signatures $pkg[0].FullName
$LASTEXITCODE
.\nuget.exe verify -Signatures $pkg[1].FullName
$LASTEXITCODE
```

#### Tell this window where to find the linker and libraries

These settings select the installed MSVC version, the x64 tools and the two SDK packages. The final setting tells the Rust build program exactly which linker to use.

```powershell
$tools = 'C:\VS\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt'
$ver = (Get-Content $tools -Raw).Trim()
$vc = "C:\VS\VC\Tools\MSVC\$ver"
$bin = "$vc\bin\Hostx64\x64"
$kit = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.x64.10.0.26100.9457\c'
$inc = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.10.0.26100.9457\c\Include\10.0.26100.0'
$env:Path = "$bin;$env:Path"
$env:LIB = "$vc\lib\x64;$kit\ucrt\x64;$kit\um\x64"
$env:INCLUDE = "$vc\include;$inc\ucrt;$inc\shared;$inc\um;$inc\winrt"
$env:VCINSTALLDIR = 'C:\VS\VC\'
$env:VCToolsInstallDir = "$vc\"
$env:VSCMD_ARG_TGT_ARCH = 'x64'
$env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = "$bin\link.exe"
$link = "$bin\link.exe"
(Get-AuthenticodeSignature $link).Status
Test-Path "$kit\um\x64\kernel32.lib"
Test-Path "$kit\ucrt\x64\ucrt.lib"
Test-Path "$vc\lib\x64\libcmt.lib"
```

> Require **Valid** and three **True** results. Keep this PowerShell window open so it retains the settings.

### 4 of 11 | Install Python and Rust

#### Check that the installer finished

The program **vswhere** lists installed Microsoft build tools. Expect `C:\VS`. An empty response means the installation is unavailable. Stop in that case.

```powershell
$vs = 'C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe'
$need = 'Microsoft.VisualStudio.Component.VC.Tools.x86.x64'
& $vs -products '*' -requires $need -property installationPath
```

#### 3. Install Python without Microsoft Store

Stay in the same guest PowerShell window. The **Python install manager** installs versions of Python. Windows can register its downloaded application package, an **MSIX** file, directly. A double-click may fail in a clean guest because App Installer is missing.

A **SHA-256 hash** is a 64-character fingerprint computed from the bytes in a file. Compare each printed fingerprint with the line below it. Ignore letter case. If any character differs, stop before running that installer.

```powershell
Set-Location C:\tools
$url = 'https://www.python.org/ftp/python/pymanager/python-manager-26.5.msix'
curl.exe -fL --retry 3 -o python-manager.msix $url
(Get-FileHash .\python-manager.msix).Hash
```

```text
D2C237955A362FE6176680F577D0E8BC11FCA75D55CF7905DA6BEA2393139418
```

Register the package for this guest account. Add the folder containing its commands to the search path. Install Python 3.14 and require a version beginning with **Python 3.14**.

```powershell
Add-AppxPackage -Path C:\tools\python-manager.msix
$env:Path = "$env:LOCALAPPDATA\Microsoft\WindowsApps;$env:Path"
py install 3.14
py -3.14 --version
```

#### Install the Microsoft target for Rust

**Rust** is the language used for the calculator and lesson program. A **target** specifies the processor and operating system for the built program and the tools used to link it. **rustup** manages Rust installations. **Cargo** builds and tests Rust programs.

```powershell
$site = 'https://static.rust-lang.org/rustup/archive/1.29.4/x86_64-pc-windows-msvc'
curl.exe -fL --retry 3 -o rustup-init.exe "$site/rustup-init.exe"
(Get-FileHash .\rustup-init.exe).Hash
```

```text
0DC87B5146CAE6CC2F7DD73BA0C44D5937CDBB50B3937D6A5BB3B9A8F303876B
```

After the fingerprint matches, install the stable Rust tools for 64-bit Windows with the MSVC linker. The option `-y` uses the supplied settings without a dialog.

```powershell
.\rustup-init.exe -y --default-host x86_64-pc-windows-msvc --default-toolchain stable-msvc
$env:Path = "$HOME\.cargo\bin;$env:Path"
```

> The Rust installer may warn about missing prerequisites when the Windows libraries were installed separately. Require a successful installation. The test program below must compile, link and run in this same window before you build the calculator.

### 5 of 11 | Install the two movie tools

#### 4. Choose exactly one method in the guest

**FFmpeg** reads and decodes video frames. **ffprobe** reports file details. The full Windows package contains both. Use method A for a fresh Sandbox with no Windows package manager. Use method B if you prefer to install that manager.

#### A. Download the full ZIP archive

A **ZIP archive** is a file containing compressed files. The address `https://gyan.dev` returns a web page. Saving that page as `ffmpeg.zip` gives an invalid archive. Use the file address below. In a new guest the temporary file and destination folder must both be absent. Stop if either test says **True**.

```powershell
$zip = "$env:TEMP\ffmpeg.zip"
$dest = "$env:LOCALAPPDATA\Programs\ffmpeg"
Test-Path $zip
Test-Path $dest
$ProgressPreference = 'SilentlyContinue'
$base = 'https://github.com/GyanD/codexffmpeg/releases/download/9.1'
$url = "$base/ffmpeg-9.1-full_build.zip"
Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $zip
(Get-FileHash -LiteralPath $zip).Hash
```

Require this SHA-256 fingerprint before extracting. Wait for extraction to finish without an error before removing the temporary copy. The last line selects the extracted programs for this window.

```text
F9A83BE8F97B8989A223A15E4AF234ACCD0842BACF7C126AF5A3AAE759785E48
```

```powershell
Expand-Archive -Path $zip -DestinationPath $dest -Force
Remove-Item -LiteralPath $zip
$binFF = "$env:LOCALAPPDATA\Programs\ffmpeg\ffmpeg-9.1-full_build\bin"
$env:Path = "$binFF;$env:Path"
```

Method A is complete. Skip method B. Continue with the tool checks on the next page.

#### B. Alternative using WinGet

**WinGet** is Microsoft's package manager. In the guest administrator window, these lines allow locally installed PowerShell modules for this process, install Microsoft's WinGet module from PowerShell Gallery and repair App Installer for the guest. Require `RemoteSigned` and a WinGet version. If policy blocks this, use method A.

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned -Force
Get-ExecutionPolicy
$ProgressPreference = 'SilentlyContinue'
Install-PackageProvider -Name NuGet -Force
$module = 'Microsoft.WinGet.Client'
Install-Module $module -Repository PSGallery -Scope CurrentUser -Force
Repair-WinGetPackageManager -AllUsers
$env:Path = "$env:LOCALAPPDATA\Microsoft\WindowsApps;$env:Path"
winget --version
winget install --id Gyan.FFmpeg -e --source winget
$env:Path = "$env:LOCALAPPDATA\Microsoft\WinGet\Links;$env:Path"
```

> The option `-e` means an exact package name or identifier match, like `--exact`. Selecting the `winget` source avoids a separate Microsoft Store agreement prompt. Require successful installation.

### 6 of 11 | Verify the tools and obtain the lesson

#### Check both movie programs and the Rust installation

Continue after either movie installation method. Expect version information from both movie programs. For method A both should identify the full build of version 9.1. A later WinGet release may report a different version. Stop if either program is missing.

```powershell
ffmpeg -version
ffprobe -version
rustup toolchain install stable-x86_64-pc-windows-msvc
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
rustc -vV
cargo --version
```

Require `host: x86_64-pc-windows-msvc` from the Rust compiler and a version number for Cargo. The tool selection applies to this window.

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

> Keep the guest running and use this same PowerShell window. The compiler must find Microsoft's linker and all three libraries. A message about `link.exe` or a missing `.lib` file is a build failure even if Rust installed successfully.

### 7 of 11 | Build the calculator and the lesson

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

### 8 of 11 | Open JupyterLab and run every cell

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

### 9 of 11 | Check the answers and the illustrations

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

### 10 of 11 | Save and verify the experiment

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

#### If a check fails

**Incorrect output.** Compare the selected kernel with **posim (physical_object)**. Restart that kernel, run all cells, wait for Idle, save and shut down before checking again. To experiment with changed inputs first use **File > Save Notebook As** and choose a new name. The supplied graphics and comparisons use the original data.

**Missing files.** Check that this PowerShell window is in the numbered folder with `Cargo.toml`. Make sure the calculator was built at the printed Git revision. Check that `ffmpeg -version` and `ffprobe -version` still work here. Restoring the window settings is necessary if you started a new PowerShell.

#### Keep a record before closing Sandbox

Saving in JupyterLab writes only to the temporary guest. To keep a record, write down the two Git identifiers, versions, parameters, results, test counts and any discrepancies on the host. You can also use the host's Snipping Tool to capture the guest window and save the picture on the host.

> **Do not close Sandbox yet if you want to reopen this experiment.** A new PowerShell window inside the same guest keeps your files. Launching a new Sandbox creates a new computer with none of this work.

### 11 of 11 | Reopen within this Sandbox session

#### 17. Restore the search paths in a new command window

After the server has stopped, open Start inside the same guest, type **Windows PowerShell** and open it under the same account. Each window has its own search paths. Enter these lines one at a time. They make Git, Python, Rust, the movie programs and Microsoft's build tools available again.

```powershell
$apps = "$env:LOCALAPPDATA\Microsoft"
$env:Path = "$apps\WindowsApps;$apps\WinGet\Links;C:\Program Files\Git\cmd;$env:Path"
$env:Path = "$HOME\.cargo\bin;$env:Path"
$binFF = "$env:LOCALAPPDATA\Programs\ffmpeg\ffmpeg-9.1-full_build\bin"
if (Test-Path $binFF) { $env:Path = "$binFF;$env:Path" }
$tools = 'C:\VS\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt'
$ver = (Get-Content $tools -Raw).Trim()
$vc = "C:\VS\VC\Tools\MSVC\$ver"
$bin = "$vc\bin\Hostx64\x64"
$kit = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.x64.10.0.26100.9457\c'
$inc = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.10.0.26100.9457\c\Include\10.0.26100.0'
$env:Path = "$bin;$env:Path"
$env:LIB = "$vc\lib\x64;$kit\ucrt\x64;$kit\um\x64"
$env:INCLUDE = "$vc\include;$inc\ucrt;$inc\shared;$inc\um;$inc\winrt"
$env:VCINSTALLDIR = 'C:\VS\VC\'
$env:VCToolsInstallDir = "$vc\"
$env:VSCMD_ARG_TGT_ARCH = 'x64'
$env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = "$bin\link.exe"
$link = "$bin\link.exe"
(Get-AuthenticodeSignature $link).Status
Test-Path "$kit\um\x64\kernel32.lib"
Test-Path "$kit\ucrt\x64\ucrt.lib"
Test-Path "$vc\lib\x64\libcmt.lib"
```

Require **Valid** and three **True** values. If any check fails, verify that you are still inside the original Sandbox and that the paths refer to the installed tools. A fresh Sandbox requires a fresh installation.

#### Select the private Python packages and open the lesson

```powershell
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
Set-Location "$HOME\Kelvin04"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
Set-Location 04-equatorial-topology
cargo run --release --locked -- lab
```

In Edge open the local address printed by the server if necessary. Open `lesson.ipynb` inside `04-equatorial-topology`. Confirm **posim (physical_object)** and **Idle**. Check the saved answers. When finished, use **File > Shut Down**, confirm and wait for PowerShell to return.

#### End the experiment

Confirm you have recorded everything you need outside the guest. Close the Windows Sandbox window and confirm that you wish to discard its contents. The launch file on the host can start another empty guest.

> **cargo build** compiles the program. Passing **build** after a separate `--` instead regenerates the notebook and its media. Avoid regenerating files when checking the published lesson.

---

## 05 Warming and rainfall on Windows Sandbox

### 1 of 11 | Start with an empty Windows desktop

**Convectively coupled equatorial Kelvin waves in a warming climate.**  How do different assumptions about atmospheric warming change wave speed and rainfall?

**Your file**  `05-warming-climate/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Prepare the physical computer

**Windows Sandbox** creates a temporary Windows computer called the **guest**. The actual computer is the **host**. Closing Sandbox discards the guest, including the installations, notebook and saved results. Use this procedure for a trial. Keep this manual open on the host.

Use 64-bit Windows 11 Pro, Enterprise or Education on an Intel or AMD x64 processor. Open **Settings > System > About** to check. Allow an internet connection and space for several gigabytes of downloads and builds. For this example we recommend 32 GB of memory on the host so the guest can use 16 GB.

Press **Ctrl+Shift+Esc**. In Task Manager select **Performance > CPU**. Check **Virtualization** is enabled. This processor feature lets a guest run. If disabled, ask the computer administrator to enable it. Save work before changing Windows features.

On the host, search Start for **Turn Windows features on or off**. If **Windows Sandbox** is unchecked, select it, click **OK**, approve installation and restart if prompted. A missing option or a restriction set by your organization requires the administrator's help.

#### Create the launch file on the host

Open Notepad. Enter these lines in a new document. They select software graphics, 16 GB of memory and no microphone or camera. Networking stays on. No host folder is shared. Only copy the commands you intend to run.

```text
<Configuration>
  <VGpu>Disable</VGpu>
  <MemoryInMB>16384</MemoryInMB>
  <AudioInput>Disable</AudioInput>
  <VideoInput>Disable</VideoInput>
</Configuration>
```

Select **File > Save As**, select Desktop and **All files**, name it `Kelvin05.wsb` and save. Double-click that file on the host. Approve the Sandbox launch if asked. Wait for the second desktop. If you see text in Notepad instead, check that the file name ends in `.wsb` without `.txt`.

> **Inside the guest**  Open Start there, type **Windows PowerShell** and select **Run as administrator**. Approve if asked. This is the built-in command window. You do not need PowerShell 7. Keep this window open. Enter one command per line and wait for each prompt. Stop on errors. All remaining work takes place inside Sandbox.

### 2 of 11 | Install Git and the Microsoft build tools

#### 2. Check the guest and download Git

The account name must be **WDAGUtilityAccount**. If a different name appears, stop and check which desktop you are using. Create an empty folder in the guest. The command `curl.exe` downloads files. A **digital signature** lets Windows check their publisher and whether the signed contents have changed.

```powershell
whoami
```

Look for the account name after the backslash. Continue only in the guest.

```powershell
New-Item -ItemType Directory C:\tools
Set-Location C:\tools
$base = 'https://github.com/git-for-windows/git/releases/download/v2.56.1.windows.2'
curl.exe -fL --retry 3 -o gitsetup.exe "$base/Git-2.56.1.2-64-bit.exe"
$sig = Get-AuthenticodeSignature .\gitsetup.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Require **Valid** and **Johannes Schindelin** before running the installer. Git downloads projects with their revision histories. These settings select the default installation without a series of dialogs.

```powershell
$opt = '/VERYSILENT /NORESTART /SP- /SUPPRESSMSGBOXES'
$p = Start-Process .\gitsetup.exe -ArgumentList $opt -Wait -PassThru
$p.ExitCode
$env:Path = "C:\Program Files\Git\cmd;$env:Path"
git --version
```

Expect exit code **0**, meaning success, and Git version **2.56.1.windows.2**. The **Path** setting lists the folders where this command window looks for programs.

#### Install the x64 Microsoft Visual C++ tools

A **compiler** translates program text to machine instructions. A **linker** joins compiled parts into a program. Microsoft Visual C++ (MSVC) supplies the linker and libraries here. The next commands download Microsoft's Build Tools installer. Require **Valid** and **Microsoft Corporation**.

```powershell
$base = 'https://download.visualstudio.microsoft.com/download/pr'
$id = '9c7f87fc-cb71-46b9-8031-d25fdb20ff5a'
$key = 'dea6ceb162acfebec31d8e3b64f9e6b03dd7383cc43352061ea8d55217a71129'
curl.exe -fL --retry 3 -o vs_BuildTools.exe "$base/$id/$key/vs_BuildTools.exe"
$sig = Get-AuthenticodeSignature .\vs_BuildTools.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Read the Build Tools license at the following address. Proceed only if you accept the applicable terms.

<https://visualstudio.microsoft.com/license-terms/>

```powershell
$opt = '--quiet --wait --norestart --installPath C:\VS'
$opt += ' --add Microsoft.VisualStudio.Component.VC.Tools.x86.x64'
$p = Start-Process .\vs_BuildTools.exe -ArgumentList $opt -Wait -PassThru
$p.ExitCode
```

> Allow tens of minutes. A quiet installer can spend several minutes on one file. Wait for **0**. If a restart is required, stop. Closing and relaunching Sandbox loses the installation.

### 3 of 11 | Supply the Windows libraries

#### Install the Windows software development kit (SDK) files

A **library** supplies routines for other programs. **Headers** describe how to use them. **NuGet** downloads Microsoft packages containing the SDK libraries and headers. Check the NuGet program first. Require **Valid** and **Microsoft Corporation**.

```powershell
Set-Location C:\tools
$url = 'https://dist.nuget.org/win-x86-commandline/latest/nuget.exe'
curl.exe -fL --retry 3 -o nuget.exe $url
$sig = Get-AuthenticodeSignature .\nuget.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Install both matching packages. Expect a count of **2**. Each signature check must succeed. After either check, `$LASTEXITCODE` should be **0**.

```powershell
$name = 'Microsoft.Windows.SDK.CPP.x64'
$feed = 'https://api.nuget.org/v3/index.json'
.\nuget.exe install $name -Version 10.0.26100.9457 -Source $feed -OutputDirectory sdk
$pkg = Get-ChildItem .\sdk -Recurse -Filter *.nupkg
$pkg.Count
.\nuget.exe verify -Signatures $pkg[0].FullName
$LASTEXITCODE
.\nuget.exe verify -Signatures $pkg[1].FullName
$LASTEXITCODE
```

#### Tell this window where to find the linker and libraries

These settings select the installed MSVC version, the x64 tools and the two SDK packages. The final setting tells the Rust build program exactly which linker to use.

```powershell
$tools = 'C:\VS\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt'
$ver = (Get-Content $tools -Raw).Trim()
$vc = "C:\VS\VC\Tools\MSVC\$ver"
$bin = "$vc\bin\Hostx64\x64"
$kit = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.x64.10.0.26100.9457\c'
$inc = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.10.0.26100.9457\c\Include\10.0.26100.0'
$env:Path = "$bin;$env:Path"
$env:LIB = "$vc\lib\x64;$kit\ucrt\x64;$kit\um\x64"
$env:INCLUDE = "$vc\include;$inc\ucrt;$inc\shared;$inc\um;$inc\winrt"
$env:VCINSTALLDIR = 'C:\VS\VC\'
$env:VCToolsInstallDir = "$vc\"
$env:VSCMD_ARG_TGT_ARCH = 'x64'
$env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = "$bin\link.exe"
$link = "$bin\link.exe"
(Get-AuthenticodeSignature $link).Status
Test-Path "$kit\um\x64\kernel32.lib"
Test-Path "$kit\ucrt\x64\ucrt.lib"
Test-Path "$vc\lib\x64\libcmt.lib"
```

> Require **Valid** and three **True** results. Keep this PowerShell window open so it retains the settings.

### 4 of 11 | Install Python and Rust

#### Check that the installer finished

The program **vswhere** lists installed Microsoft build tools. Expect `C:\VS`. An empty response means the installation is unavailable. Stop in that case.

```powershell
$vs = 'C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe'
$need = 'Microsoft.VisualStudio.Component.VC.Tools.x86.x64'
& $vs -products '*' -requires $need -property installationPath
```

#### 3. Install Python without Microsoft Store

Stay in the same guest PowerShell window. The **Python install manager** installs versions of Python. Windows can register its downloaded application package, an **MSIX** file, directly. A double-click may fail in a clean guest because App Installer is missing.

A **SHA-256 hash** is a 64-character fingerprint computed from the bytes in a file. Compare each printed fingerprint with the line below it. Ignore letter case. If any character differs, stop before running that installer.

```powershell
Set-Location C:\tools
$url = 'https://www.python.org/ftp/python/pymanager/python-manager-26.5.msix'
curl.exe -fL --retry 3 -o python-manager.msix $url
(Get-FileHash .\python-manager.msix).Hash
```

```text
D2C237955A362FE6176680F577D0E8BC11FCA75D55CF7905DA6BEA2393139418
```

Register the package for this guest account. Add the folder containing its commands to the search path. Install Python 3.14 and require a version beginning with **Python 3.14**.

```powershell
Add-AppxPackage -Path C:\tools\python-manager.msix
$env:Path = "$env:LOCALAPPDATA\Microsoft\WindowsApps;$env:Path"
py install 3.14
py -3.14 --version
```

#### Install the Microsoft target for Rust

**Rust** is the language used for the calculator and lesson program. A **target** specifies the processor and operating system for the built program and the tools used to link it. **rustup** manages Rust installations. **Cargo** builds and tests Rust programs.

```powershell
$site = 'https://static.rust-lang.org/rustup/archive/1.29.4/x86_64-pc-windows-msvc'
curl.exe -fL --retry 3 -o rustup-init.exe "$site/rustup-init.exe"
(Get-FileHash .\rustup-init.exe).Hash
```

```text
0DC87B5146CAE6CC2F7DD73BA0C44D5937CDBB50B3937D6A5BB3B9A8F303876B
```

After the fingerprint matches, install the stable Rust tools for 64-bit Windows with the MSVC linker. The option `-y` uses the supplied settings without a dialog.

```powershell
.\rustup-init.exe -y --default-host x86_64-pc-windows-msvc --default-toolchain stable-msvc
$env:Path = "$HOME\.cargo\bin;$env:Path"
```

> The Rust installer may warn about missing prerequisites when the Windows libraries were installed separately. Require a successful installation. The test program below must compile, link and run in this same window before you build the calculator.

### 5 of 11 | Install the two movie tools

#### 4. Choose exactly one method in the guest

**FFmpeg** reads and decodes video frames. **ffprobe** reports file details. The full Windows package contains both. Use method A for a fresh Sandbox with no Windows package manager. Use method B if you prefer to install that manager.

#### A. Download the full ZIP archive

A **ZIP archive** is a file containing compressed files. The address `https://gyan.dev` returns a web page. Saving that page as `ffmpeg.zip` gives an invalid archive. Use the file address below. In a new guest the temporary file and destination folder must both be absent. Stop if either test says **True**.

```powershell
$zip = "$env:TEMP\ffmpeg.zip"
$dest = "$env:LOCALAPPDATA\Programs\ffmpeg"
Test-Path $zip
Test-Path $dest
$ProgressPreference = 'SilentlyContinue'
$base = 'https://github.com/GyanD/codexffmpeg/releases/download/9.1'
$url = "$base/ffmpeg-9.1-full_build.zip"
Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $zip
(Get-FileHash -LiteralPath $zip).Hash
```

Require this SHA-256 fingerprint before extracting. Wait for extraction to finish without an error before removing the temporary copy. The last line selects the extracted programs for this window.

```text
F9A83BE8F97B8989A223A15E4AF234ACCD0842BACF7C126AF5A3AAE759785E48
```

```powershell
Expand-Archive -Path $zip -DestinationPath $dest -Force
Remove-Item -LiteralPath $zip
$binFF = "$env:LOCALAPPDATA\Programs\ffmpeg\ffmpeg-9.1-full_build\bin"
$env:Path = "$binFF;$env:Path"
```

Method A is complete. Skip method B. Continue with the tool checks on the next page.

#### B. Alternative using WinGet

**WinGet** is Microsoft's package manager. In the guest administrator window, these lines allow locally installed PowerShell modules for this process, install Microsoft's WinGet module from PowerShell Gallery and repair App Installer for the guest. Require `RemoteSigned` and a WinGet version. If policy blocks this, use method A.

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned -Force
Get-ExecutionPolicy
$ProgressPreference = 'SilentlyContinue'
Install-PackageProvider -Name NuGet -Force
$module = 'Microsoft.WinGet.Client'
Install-Module $module -Repository PSGallery -Scope CurrentUser -Force
Repair-WinGetPackageManager -AllUsers
$env:Path = "$env:LOCALAPPDATA\Microsoft\WindowsApps;$env:Path"
winget --version
winget install --id Gyan.FFmpeg -e --source winget
$env:Path = "$env:LOCALAPPDATA\Microsoft\WinGet\Links;$env:Path"
```

> The option `-e` means an exact package name or identifier match, like `--exact`. Selecting the `winget` source avoids a separate Microsoft Store agreement prompt. Require successful installation.

### 6 of 11 | Verify the tools and obtain the lesson

#### Check both movie programs and the Rust installation

Continue after either movie installation method. Expect version information from both movie programs. For method A both should identify the full build of version 9.1. A later WinGet release may report a different version. Stop if either program is missing.

```powershell
ffmpeg -version
ffprobe -version
rustup toolchain install stable-x86_64-pc-windows-msvc
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
rustc -vV
cargo --version
```

Require `host: x86_64-pc-windows-msvc` from the Rust compiler and a version number for Cargo. The tool selection applies to this window.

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

> Keep the guest running and use this same PowerShell window. The compiler must find Microsoft's linker and all three libraries. A message about `link.exe` or a missing `.lib` file is a build failure even if Rust installed successfully.

### 7 of 11 | Build the calculator and the lesson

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

### 8 of 11 | Open JupyterLab and run every cell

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

### 9 of 11 | Check the answers and the illustrations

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

### 10 of 11 | Save and verify the experiment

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

#### If a check fails

**Incorrect output.** Compare the selected kernel with **posim (physical_object)**. Restart that kernel, run all cells, wait for Idle, save and shut down before checking again. To experiment with changed inputs first use **File > Save Notebook As** and choose a new name. The supplied graphics and comparisons use the original data.

**Missing files.** Check that this PowerShell window is in the numbered folder with `Cargo.toml`. Make sure the calculator was built at the printed Git revision. Check that `ffmpeg -version` and `ffprobe -version` still work here. Restoring the window settings is necessary if you started a new PowerShell.

#### Keep a record before closing Sandbox

Saving in JupyterLab writes only to the temporary guest. To keep a record, write down the two Git identifiers, versions, parameters, results, test counts and any discrepancies on the host. You can also use the host's Snipping Tool to capture the guest window and save the picture on the host.

> **Do not close Sandbox yet if you want to reopen this experiment.** A new PowerShell window inside the same guest keeps your files. Launching a new Sandbox creates a new computer with none of this work.

### 11 of 11 | Reopen within this Sandbox session

#### 17. Restore the search paths in a new command window

After the server has stopped, open Start inside the same guest, type **Windows PowerShell** and open it under the same account. Each window has its own search paths. Enter these lines one at a time. They make Git, Python, Rust, the movie programs and Microsoft's build tools available again.

```powershell
$apps = "$env:LOCALAPPDATA\Microsoft"
$env:Path = "$apps\WindowsApps;$apps\WinGet\Links;C:\Program Files\Git\cmd;$env:Path"
$env:Path = "$HOME\.cargo\bin;$env:Path"
$binFF = "$env:LOCALAPPDATA\Programs\ffmpeg\ffmpeg-9.1-full_build\bin"
if (Test-Path $binFF) { $env:Path = "$binFF;$env:Path" }
$tools = 'C:\VS\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt'
$ver = (Get-Content $tools -Raw).Trim()
$vc = "C:\VS\VC\Tools\MSVC\$ver"
$bin = "$vc\bin\Hostx64\x64"
$kit = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.x64.10.0.26100.9457\c'
$inc = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.10.0.26100.9457\c\Include\10.0.26100.0'
$env:Path = "$bin;$env:Path"
$env:LIB = "$vc\lib\x64;$kit\ucrt\x64;$kit\um\x64"
$env:INCLUDE = "$vc\include;$inc\ucrt;$inc\shared;$inc\um;$inc\winrt"
$env:VCINSTALLDIR = 'C:\VS\VC\'
$env:VCToolsInstallDir = "$vc\"
$env:VSCMD_ARG_TGT_ARCH = 'x64'
$env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = "$bin\link.exe"
$link = "$bin\link.exe"
(Get-AuthenticodeSignature $link).Status
Test-Path "$kit\um\x64\kernel32.lib"
Test-Path "$kit\ucrt\x64\ucrt.lib"
Test-Path "$vc\lib\x64\libcmt.lib"
```

Require **Valid** and three **True** values. If any check fails, verify that you are still inside the original Sandbox and that the paths refer to the installed tools. A fresh Sandbox requires a fresh installation.

#### Select the private Python packages and open the lesson

```powershell
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
Set-Location "$HOME\Kelvin05"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
Set-Location 05-warming-climate
cargo run --release --locked -- lab
```

In Edge open the local address printed by the server if necessary. Open `lesson.ipynb` inside `05-warming-climate`. Confirm **posim (physical_object)** and **Idle**. Check the saved answers. When finished, use **File > Shut Down**, confirm and wait for PowerShell to return.

#### End the experiment

Confirm you have recorded everything you need outside the guest. Close the Windows Sandbox window and confirm that you wish to discard its contents. The launch file on the host can start another empty guest.

> **cargo build** compiles the program. Passing **build** after a separate `--` instead regenerates the notebook and its media. Avoid regenerating files when checking the published lesson.

---

## 06 Fjords and lakes on Windows Sandbox

### 1 of 11 | Start with an empty Windows desktop

**Internal Kelvin waves, mean currents and mixing in fjords and lakes.**  How much of a wave's energy is lost along a shore, and what can that imply for currents and mixing?

**Your file**  `06-fjords-lakes/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Prepare the physical computer

**Windows Sandbox** creates a temporary Windows computer called the **guest**. The actual computer is the **host**. Closing Sandbox discards the guest, including the installations, notebook and saved results. Use this procedure for a trial. Keep this manual open on the host.

Use 64-bit Windows 11 Pro, Enterprise or Education on an Intel or AMD x64 processor. Open **Settings > System > About** to check. Allow an internet connection and space for several gigabytes of downloads and builds. For this example we recommend 32 GB of memory on the host so the guest can use 16 GB.

Press **Ctrl+Shift+Esc**. In Task Manager select **Performance > CPU**. Check **Virtualization** is enabled. This processor feature lets a guest run. If disabled, ask the computer administrator to enable it. Save work before changing Windows features.

On the host, search Start for **Turn Windows features on or off**. If **Windows Sandbox** is unchecked, select it, click **OK**, approve installation and restart if prompted. A missing option or a restriction set by your organization requires the administrator's help.

#### Create the launch file on the host

Open Notepad. Enter these lines in a new document. They select software graphics, 16 GB of memory and no microphone or camera. Networking stays on. No host folder is shared. Only copy the commands you intend to run.

```text
<Configuration>
  <VGpu>Disable</VGpu>
  <MemoryInMB>16384</MemoryInMB>
  <AudioInput>Disable</AudioInput>
  <VideoInput>Disable</VideoInput>
</Configuration>
```

Select **File > Save As**, select Desktop and **All files**, name it `Kelvin06.wsb` and save. Double-click that file on the host. Approve the Sandbox launch if asked. Wait for the second desktop. If you see text in Notepad instead, check that the file name ends in `.wsb` without `.txt`.

> **Inside the guest**  Open Start there, type **Windows PowerShell** and select **Run as administrator**. Approve if asked. This is the built-in command window. You do not need PowerShell 7. Keep this window open. Enter one command per line and wait for each prompt. Stop on errors. All remaining work takes place inside Sandbox.

### 2 of 11 | Install Git and the Microsoft build tools

#### 2. Check the guest and download Git

The account name must be **WDAGUtilityAccount**. If a different name appears, stop and check which desktop you are using. Create an empty folder in the guest. The command `curl.exe` downloads files. A **digital signature** lets Windows check their publisher and whether the signed contents have changed.

```powershell
whoami
```

Look for the account name after the backslash. Continue only in the guest.

```powershell
New-Item -ItemType Directory C:\tools
Set-Location C:\tools
$base = 'https://github.com/git-for-windows/git/releases/download/v2.56.1.windows.2'
curl.exe -fL --retry 3 -o gitsetup.exe "$base/Git-2.56.1.2-64-bit.exe"
$sig = Get-AuthenticodeSignature .\gitsetup.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Require **Valid** and **Johannes Schindelin** before running the installer. Git downloads projects with their revision histories. These settings select the default installation without a series of dialogs.

```powershell
$opt = '/VERYSILENT /NORESTART /SP- /SUPPRESSMSGBOXES'
$p = Start-Process .\gitsetup.exe -ArgumentList $opt -Wait -PassThru
$p.ExitCode
$env:Path = "C:\Program Files\Git\cmd;$env:Path"
git --version
```

Expect exit code **0**, meaning success, and Git version **2.56.1.windows.2**. The **Path** setting lists the folders where this command window looks for programs.

#### Install the x64 Microsoft Visual C++ tools

A **compiler** translates program text to machine instructions. A **linker** joins compiled parts into a program. Microsoft Visual C++ (MSVC) supplies the linker and libraries here. The next commands download Microsoft's Build Tools installer. Require **Valid** and **Microsoft Corporation**.

```powershell
$base = 'https://download.visualstudio.microsoft.com/download/pr'
$id = '9c7f87fc-cb71-46b9-8031-d25fdb20ff5a'
$key = 'dea6ceb162acfebec31d8e3b64f9e6b03dd7383cc43352061ea8d55217a71129'
curl.exe -fL --retry 3 -o vs_BuildTools.exe "$base/$id/$key/vs_BuildTools.exe"
$sig = Get-AuthenticodeSignature .\vs_BuildTools.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Read the Build Tools license at the following address. Proceed only if you accept the applicable terms.

<https://visualstudio.microsoft.com/license-terms/>

```powershell
$opt = '--quiet --wait --norestart --installPath C:\VS'
$opt += ' --add Microsoft.VisualStudio.Component.VC.Tools.x86.x64'
$p = Start-Process .\vs_BuildTools.exe -ArgumentList $opt -Wait -PassThru
$p.ExitCode
```

> Allow tens of minutes. A quiet installer can spend several minutes on one file. Wait for **0**. If a restart is required, stop. Closing and relaunching Sandbox loses the installation.

### 3 of 11 | Supply the Windows libraries

#### Install the Windows software development kit (SDK) files

A **library** supplies routines for other programs. **Headers** describe how to use them. **NuGet** downloads Microsoft packages containing the SDK libraries and headers. Check the NuGet program first. Require **Valid** and **Microsoft Corporation**.

```powershell
Set-Location C:\tools
$url = 'https://dist.nuget.org/win-x86-commandline/latest/nuget.exe'
curl.exe -fL --retry 3 -o nuget.exe $url
$sig = Get-AuthenticodeSignature .\nuget.exe
$sig.Status
$sig.SignerCertificate.Subject
```

Install both matching packages. Expect a count of **2**. Each signature check must succeed. After either check, `$LASTEXITCODE` should be **0**.

```powershell
$name = 'Microsoft.Windows.SDK.CPP.x64'
$feed = 'https://api.nuget.org/v3/index.json'
.\nuget.exe install $name -Version 10.0.26100.9457 -Source $feed -OutputDirectory sdk
$pkg = Get-ChildItem .\sdk -Recurse -Filter *.nupkg
$pkg.Count
.\nuget.exe verify -Signatures $pkg[0].FullName
$LASTEXITCODE
.\nuget.exe verify -Signatures $pkg[1].FullName
$LASTEXITCODE
```

#### Tell this window where to find the linker and libraries

These settings select the installed MSVC version, the x64 tools and the two SDK packages. The final setting tells the Rust build program exactly which linker to use.

```powershell
$tools = 'C:\VS\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt'
$ver = (Get-Content $tools -Raw).Trim()
$vc = "C:\VS\VC\Tools\MSVC\$ver"
$bin = "$vc\bin\Hostx64\x64"
$kit = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.x64.10.0.26100.9457\c'
$inc = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.10.0.26100.9457\c\Include\10.0.26100.0'
$env:Path = "$bin;$env:Path"
$env:LIB = "$vc\lib\x64;$kit\ucrt\x64;$kit\um\x64"
$env:INCLUDE = "$vc\include;$inc\ucrt;$inc\shared;$inc\um;$inc\winrt"
$env:VCINSTALLDIR = 'C:\VS\VC\'
$env:VCToolsInstallDir = "$vc\"
$env:VSCMD_ARG_TGT_ARCH = 'x64'
$env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = "$bin\link.exe"
$link = "$bin\link.exe"
(Get-AuthenticodeSignature $link).Status
Test-Path "$kit\um\x64\kernel32.lib"
Test-Path "$kit\ucrt\x64\ucrt.lib"
Test-Path "$vc\lib\x64\libcmt.lib"
```

> Require **Valid** and three **True** results. Keep this PowerShell window open so it retains the settings.

### 4 of 11 | Install Python and Rust

#### Check that the installer finished

The program **vswhere** lists installed Microsoft build tools. Expect `C:\VS`. An empty response means the installation is unavailable. Stop in that case.

```powershell
$vs = 'C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe'
$need = 'Microsoft.VisualStudio.Component.VC.Tools.x86.x64'
& $vs -products '*' -requires $need -property installationPath
```

#### 3. Install Python without Microsoft Store

Stay in the same guest PowerShell window. The **Python install manager** installs versions of Python. Windows can register its downloaded application package, an **MSIX** file, directly. A double-click may fail in a clean guest because App Installer is missing.

A **SHA-256 hash** is a 64-character fingerprint computed from the bytes in a file. Compare each printed fingerprint with the line below it. Ignore letter case. If any character differs, stop before running that installer.

```powershell
Set-Location C:\tools
$url = 'https://www.python.org/ftp/python/pymanager/python-manager-26.5.msix'
curl.exe -fL --retry 3 -o python-manager.msix $url
(Get-FileHash .\python-manager.msix).Hash
```

```text
D2C237955A362FE6176680F577D0E8BC11FCA75D55CF7905DA6BEA2393139418
```

Register the package for this guest account. Add the folder containing its commands to the search path. Install Python 3.14 and require a version beginning with **Python 3.14**.

```powershell
Add-AppxPackage -Path C:\tools\python-manager.msix
$env:Path = "$env:LOCALAPPDATA\Microsoft\WindowsApps;$env:Path"
py install 3.14
py -3.14 --version
```

#### Install the Microsoft target for Rust

**Rust** is the language used for the calculator and lesson program. A **target** specifies the processor and operating system for the built program and the tools used to link it. **rustup** manages Rust installations. **Cargo** builds and tests Rust programs.

```powershell
$site = 'https://static.rust-lang.org/rustup/archive/1.29.4/x86_64-pc-windows-msvc'
curl.exe -fL --retry 3 -o rustup-init.exe "$site/rustup-init.exe"
(Get-FileHash .\rustup-init.exe).Hash
```

```text
0DC87B5146CAE6CC2F7DD73BA0C44D5937CDBB50B3937D6A5BB3B9A8F303876B
```

After the fingerprint matches, install the stable Rust tools for 64-bit Windows with the MSVC linker. The option `-y` uses the supplied settings without a dialog.

```powershell
.\rustup-init.exe -y --default-host x86_64-pc-windows-msvc --default-toolchain stable-msvc
$env:Path = "$HOME\.cargo\bin;$env:Path"
```

> The Rust installer may warn about missing prerequisites when the Windows libraries were installed separately. Require a successful installation. The test program below must compile, link and run in this same window before you build the calculator.

### 5 of 11 | Install the two movie tools

#### 4. Choose exactly one method in the guest

**FFmpeg** reads and decodes video frames. **ffprobe** reports file details. The full Windows package contains both. Use method A for a fresh Sandbox with no Windows package manager. Use method B if you prefer to install that manager.

#### A. Download the full ZIP archive

A **ZIP archive** is a file containing compressed files. The address `https://gyan.dev` returns a web page. Saving that page as `ffmpeg.zip` gives an invalid archive. Use the file address below. In a new guest the temporary file and destination folder must both be absent. Stop if either test says **True**.

```powershell
$zip = "$env:TEMP\ffmpeg.zip"
$dest = "$env:LOCALAPPDATA\Programs\ffmpeg"
Test-Path $zip
Test-Path $dest
$ProgressPreference = 'SilentlyContinue'
$base = 'https://github.com/GyanD/codexffmpeg/releases/download/9.1'
$url = "$base/ffmpeg-9.1-full_build.zip"
Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $zip
(Get-FileHash -LiteralPath $zip).Hash
```

Require this SHA-256 fingerprint before extracting. Wait for extraction to finish without an error before removing the temporary copy. The last line selects the extracted programs for this window.

```text
F9A83BE8F97B8989A223A15E4AF234ACCD0842BACF7C126AF5A3AAE759785E48
```

```powershell
Expand-Archive -Path $zip -DestinationPath $dest -Force
Remove-Item -LiteralPath $zip
$binFF = "$env:LOCALAPPDATA\Programs\ffmpeg\ffmpeg-9.1-full_build\bin"
$env:Path = "$binFF;$env:Path"
```

Method A is complete. Skip method B. Continue with the tool checks on the next page.

#### B. Alternative using WinGet

**WinGet** is Microsoft's package manager. In the guest administrator window, these lines allow locally installed PowerShell modules for this process, install Microsoft's WinGet module from PowerShell Gallery and repair App Installer for the guest. Require `RemoteSigned` and a WinGet version. If policy blocks this, use method A.

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned -Force
Get-ExecutionPolicy
$ProgressPreference = 'SilentlyContinue'
Install-PackageProvider -Name NuGet -Force
$module = 'Microsoft.WinGet.Client'
Install-Module $module -Repository PSGallery -Scope CurrentUser -Force
Repair-WinGetPackageManager -AllUsers
$env:Path = "$env:LOCALAPPDATA\Microsoft\WindowsApps;$env:Path"
winget --version
winget install --id Gyan.FFmpeg -e --source winget
$env:Path = "$env:LOCALAPPDATA\Microsoft\WinGet\Links;$env:Path"
```

> The option `-e` means an exact package name or identifier match, like `--exact`. Selecting the `winget` source avoids a separate Microsoft Store agreement prompt. Require successful installation.

### 6 of 11 | Verify the tools and obtain the lesson

#### Check both movie programs and the Rust installation

Continue after either movie installation method. Expect version information from both movie programs. For method A both should identify the full build of version 9.1. A later WinGet release may report a different version. Stop if either program is missing.

```powershell
ffmpeg -version
ffprobe -version
rustup toolchain install stable-x86_64-pc-windows-msvc
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
rustc -vV
cargo --version
```

Require `host: x86_64-pc-windows-msvc` from the Rust compiler and a version number for Cargo. The tool selection applies to this window.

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

> Keep the guest running and use this same PowerShell window. The compiler must find Microsoft's linker and all three libraries. A message about `link.exe` or a missing `.lib` file is a build failure even if Rust installed successfully.

### 7 of 11 | Build the calculator and the lesson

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

### 8 of 11 | Open JupyterLab and run every cell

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

### 9 of 11 | Check the answers and the illustrations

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

### 10 of 11 | Save and verify the experiment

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

#### If a check fails

**Incorrect output.** Compare the selected kernel with **posim (physical_object)**. Restart that kernel, run all cells, wait for Idle, save and shut down before checking again. To experiment with changed inputs first use **File > Save Notebook As** and choose a new name. The supplied graphics and comparisons use the original data.

**Missing files.** Check that this PowerShell window is in the numbered folder with `Cargo.toml`. Make sure the calculator was built at the printed Git revision. Check that `ffmpeg -version` and `ffprobe -version` still work here. Restoring the window settings is necessary if you started a new PowerShell.

#### Keep a record before closing Sandbox

Saving in JupyterLab writes only to the temporary guest. To keep a record, write down the two Git identifiers, versions, parameters, results, test counts and any discrepancies on the host. You can also use the host's Snipping Tool to capture the guest window and save the picture on the host.

> **Do not close Sandbox yet if you want to reopen this experiment.** A new PowerShell window inside the same guest keeps your files. Launching a new Sandbox creates a new computer with none of this work.

### 11 of 11 | Reopen within this Sandbox session

#### 17. Restore the search paths in a new command window

After the server has stopped, open Start inside the same guest, type **Windows PowerShell** and open it under the same account. Each window has its own search paths. Enter these lines one at a time. They make Git, Python, Rust, the movie programs and Microsoft's build tools available again.

```powershell
$apps = "$env:LOCALAPPDATA\Microsoft"
$env:Path = "$apps\WindowsApps;$apps\WinGet\Links;C:\Program Files\Git\cmd;$env:Path"
$env:Path = "$HOME\.cargo\bin;$env:Path"
$binFF = "$env:LOCALAPPDATA\Programs\ffmpeg\ffmpeg-9.1-full_build\bin"
if (Test-Path $binFF) { $env:Path = "$binFF;$env:Path" }
$tools = 'C:\VS\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt'
$ver = (Get-Content $tools -Raw).Trim()
$vc = "C:\VS\VC\Tools\MSVC\$ver"
$bin = "$vc\bin\Hostx64\x64"
$kit = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.x64.10.0.26100.9457\c'
$inc = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.10.0.26100.9457\c\Include\10.0.26100.0'
$env:Path = "$bin;$env:Path"
$env:LIB = "$vc\lib\x64;$kit\ucrt\x64;$kit\um\x64"
$env:INCLUDE = "$vc\include;$inc\ucrt;$inc\shared;$inc\um;$inc\winrt"
$env:VCINSTALLDIR = 'C:\VS\VC\'
$env:VCToolsInstallDir = "$vc\"
$env:VSCMD_ARG_TGT_ARCH = 'x64'
$env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = "$bin\link.exe"
$link = "$bin\link.exe"
(Get-AuthenticodeSignature $link).Status
Test-Path "$kit\um\x64\kernel32.lib"
Test-Path "$kit\ucrt\x64\ucrt.lib"
Test-Path "$vc\lib\x64\libcmt.lib"
```

Require **Valid** and three **True** values. If any check fails, verify that you are still inside the original Sandbox and that the paths refer to the installed tools. A fresh Sandbox requires a fresh installation.

#### Select the private Python packages and open the lesson

```powershell
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
Set-Location "$HOME\Kelvin06"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
Set-Location 06-fjords-lakes
cargo run --release --locked -- lab
```

In Edge open the local address printed by the server if necessary. Open `lesson.ipynb` inside `06-fjords-lakes`. Confirm **posim (physical_object)** and **Idle**. Check the saved answers. When finished, use **File > Shut Down**, confirm and wait for PowerShell to return.

#### End the experiment

Confirm you have recorded everything you need outside the guest. Close the Windows Sandbox window and confirm that you wish to discard its contents. The launch file on the host can start another empty guest.

> **cargo build** compiles the program. Passing **build** after a separate `--` instead regenerates the notebook and its media. Avoid regenerating files when checking the published lesson.

---

## Windows 11 lessons built with C3 or WolframScript

Choose one column and one lesson. Each seven-page procedure starts from installation, uses a separate project folder and ends with the expected answers, media checks and instructions for reopening. Use the Rust and Python procedures in the first table for the original projects.

| Lesson | C3 with CMake | WolframScript |
|---|---|---|
| 01 Shallow water | [C3 01](#01-shallow-water-with-c3) | [WolframScript 01](#01-shallow-water-with-wolframscript) |
| 02 Two ocean layers | [C3 02](#02-two-ocean-layers-with-c3) | [WolframScript 02](#02-two-ocean-layers-with-wolframscript) |
| 03 A rotating channel | [C3 03](#03-a-rotating-channel-with-c3) | [WolframScript 03](#03-a-rotating-channel-with-wolframscript) |
| 04 Equatorial waves | [C3 04](#04-equatorial-waves-with-c3) | [WolframScript 04](#04-equatorial-waves-with-wolframscript) |
| 05 Warming and rainfall | [C3 05](#05-warming-and-rainfall-with-c3) | [WolframScript 05](#05-warming-and-rainfall-with-wolframscript) |
| 06 Fjords and lakes | [C3 06](#06-fjords-and-lakes-with-c3) | [WolframScript 06](#06-fjords-and-lakes-with-wolframscript) |

A publisher creates the notebook and its media. C3 and Wolfram Language are alternative ways to create them. Both versions send the calculations to the posim kernel. A kernel is the program that receives an instruction from a notebook cell and returns its result. Keep the generated notebook with its own figures, graphs and videos.

---

## 01 Shallow water with C3

### 1 of 7 | Install the required programs

**Pressure, mass conservation and a coastal Kelvin wave.**  How do water depth and distance from shore affect the speed and height of a coastal wave?

**Your file**  `c3-01-shallow-water/build/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust builds the posim calculator. C3 prepares this lesson. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 7 | Prepare a private project copy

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

`$HOME` is your personal folder. Use a new folder named `KelvinC01` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git KelvinC01
Set-Location KelvinC01
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 7 | Prepare JupyterLab and the calculator

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `KelvinC01\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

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

#### 9. Install the project tools

Install the Windows x64 edition of **CMake** in `C:\Program Files\CMake`. CMake follows written rules to build or check files. This procedure used version 4.1.2.

<https://cmake.org/download/>

Use the Windows x64 release of **C3**, the programming language for this project. Extract the complete compiler package into `.c3` under your Windows home folder. The tested version is 0.8.7. Keep `c3c.exe`, `lib` and `c3c_rt` directly inside `.c3`.

<https://github.com/c3lang/c3c/releases>

### 4 of 7 | Compile and link the C3 project

#### 10. Confirm the working folder and the tools

Stay in PowerShell. A variable starting with `$` stores a value for this window. The `&` sign starts the program named by the following path. Run one line at a time. Stop if a command reports an error.

```powershell
Set-Location "$HOME\KelvinC01"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\c3-01-shallow-water'
& $cm --version
& "$HOME\.c3\c3c.exe" --version
Get-Item "$HOME\.c3\lib","$HOME\.c3\c3c_rt"
Get-Item .\.upstream\target\release\posim.exe, .\.venv\Scripts\python.exe
```

Expect the CMake and C3 versions and the listed files or directories. Here `-P` runs a CMake script. The compiler uses its installed library and built-in linker. The following command only builds the program. It requires no Ninja installation.

```powershell
& $cm -P "$project\CMakeLists.txt"
if ($LASTEXITCODE) { throw 'CMake build failed' }
Get-Item "$project\build\kelvin.exe"
```

Expect `kelvin.exe`. The option `-DRUN=` followed by an action instructs CMake to run that action after linking. Put the option before `-P`. A missing option builds only. An empty value starts the program with no arguments.

#### 11. Check the model and create the notebook

`tables` compares five calculated tables. `check` verifies the original saved results. `execute` runs new calculations. `media` checks the original artwork and movies. Require 14 replies and 6 numerical comparisons in the execution report.

```powershell
& $cm '-DRUN=tables' -P "$project\CMakeLists.txt"
& $cm '-DRUN=check' -P "$project\CMakeLists.txt"
& $cm '-DRUN=execute' -P "$project\CMakeLists.txt"
& $cm '-DRUN=media' -P "$project\CMakeLists.txt"
```

The `build` action replaces the generated notebook and media. Save any existing work separately first. `media-built` checks the new plots and every frame in the new movies.

```powershell
& $cm '-DRUN=build' -P "$project\CMakeLists.txt"
& $cm '-DRUN=media-built' -P "$project\CMakeLists.txt"
Get-Item "$project\build\lesson.ipynb"
```

> Expect two 96-frame reports and a notebook in this project’s `build` folder. A failed comparison or a missing file must be resolved before opening JupyterLab.

### 5 of 7 | Open JupyterLab and run every cell

#### 12. Start the server

A **server** sends the notebook to your browser. Start it from the same PowerShell window and keep the window open. The launcher connects the local calculator to this particular JupyterLab session.

```powershell
& $cm '-DRUN=lab' -P "$project\CMakeLists.txt"
```

Wait for a browser tab. The launcher may hide the address. If no tab opens, press Windows+E for File Explorer. Paste this folder path into its address bar and press Enter.

`%USERPROFILE%\KelvinC01\c3-01-shallow-water\build\jupyter\runtime`

Open the newest file starting with `jpserver-file-to-run-` in Edge. Windows may hide the `.html` ending. This file grants access to the running server. Keep it private.

Open `lesson.ipynb` from the file list if it did not open automatically. This session starts inside the generated `build` folder. Skip `input.ipynb` and `fresh.ipynb`, which the publisher used while preparing the lesson.

The heading should end in `01-shallow-water`. Its opening instructions describe the original Rust project. For this copy keep using the C3 commands printed here.

#### 13. Confirm the calculation language

Look for **posim (physical_object)** at the upper right. If necessary, click the name, choose that kernel and wait for **Idle**. If it is missing, shut down this session and start again with the command above. The source uses posim instructions even though C3 produced the document.

> Python runs JupyterLab. A Python kernel will reject posim instructions such as `let`. Saved numbers can remain visible even when the wrong kernel is selected.

#### 14. Produce new answers

Use the fresh copy just built for this test. Click inside the notebook. Select **Edit > Clear Outputs of All Cells** and then **File > Save Notebook**. Confirm the old answers disappear. Preserve your own work separately before clearing any results.

Choose **Run > Run All Cells**. A star indicates pending work. Wait until the status returns to **Idle**. On the first run, look for 3 code cells numbered 1 through 3 and 14 replies. Select **File > Save Notebook** and wait for saving to finish.

To run one cell at a time, select it and press **Shift+Enter**. Work in order. To recover from an interruption, choose **Kernel > Restart Kernel and Run All Cells**. Save again.

### 6 of 7 | Check the answers and the illustrations

#### 15. Read the results in order

Look for **14 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 6 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 9 replies**  Speed in metres per second, offshore decay distance in kilometres and period in hours.

`19.8091     198.091     5.6091`

**Cell 2 / 4 replies**  Crest height one decay distance offshore in metres, then alongshore velocity at the coastal crest in metres per second.

`0.0735759     0.0990454`

**Cell 3 / 1 reply**  Fraction of the energy inside one decay distance from shore. Multiply by 100 for a percentage.

`0.864665`

> One decay distance is where crest height has fallen to about 37 percent of its coastal value. About 86.47 percent of the total energy lies between the coast and that distance.

#### 16. Inspect five pictures and play two videos

**Diagrams**  Compare two water columns at the same elevation. Then identify the pressure forces on a small volume of water and its weight.

**First graph and colour map**  Energy per unit area decreases more rapidly offshore than crest height when both are divided by their coastal values. In the map, locate the crest 400 kilometres along the coast.

**Map video**  Follow the crest towards 800 kilometres over 5.609 simulated hours.

**Second graph and comparison video**  Compare heights 100 kilometres offshore. A depth of 40 metres gives twice the speed obtained at 10 metres.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the generated build folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 7 of 7 | Check the saved file and return later

#### 17. Save and shut down

Choose **File > Save Notebook**. Wait for the unsaved indicator to disappear. Select **File > Shut Down** and confirm. Wait for the PowerShell prompt. Closing the browser tab alone leaves the server running.

#### 18. Verify your saved notebook

Run this command at the repository root in the same window. It checks the file you saved, the other 17 generated files and the properties of both videos. It leaves the saved copy unchanged.

```powershell
$check = '.\support\verification\c3-wolfram\Verify.cmake'
& $cm "-DPROJECT=c3-01-shallow-water" -P $check
if ($LASTEXITCODE) { throw 'Saved lesson check failed' }
```

Expect **PASS c3 01-shallow-water including the canonical notebook and 192 frames**. Here **canonical** means a consistent way of storing the same notebook content for comparison. Jupyter can split a paragraph into lines or change execution numbers. The lesson text, calculation instructions, answers and kernel must still agree.

Repeat the scientific checks on the generated media if necessary. They test both curves and decode every frame in each eight-second video.

```powershell
& $cm '-DRUN=media-built' -P "$project\CMakeLists.txt"
```

#### 19. Open this same saved copy again

In a new ordinary PowerShell window, enter each line. This starts the existing lesson. Repeating the `build` action would replace it.

```powershell
Set-Location "$HOME\KelvinC01"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\c3-01-shallow-water'
& $cm '-DRUN=lab' -P "$project\CMakeLists.txt"
```

#### If a check fails

Confirm the current folder contains the whole repository. If linking fails, use Visual Studio Installer to check the C++ tools and Windows SDK. If a video is missing, verify that `ffmpeg -version` and `ffprobe -version` work. Keep figures, graphs and videos beside the notebook in their folders.

> If answers differ, preserve a copy with **File > Save Notebook As**. Check the kernel, run all cells in order with the original inputs and save. For a research record keep the two Git revisions, program versions, inputs, outputs and the comparison report. Edited inputs do not redraw the published illustrations.

---

## 01 Shallow water with WolframScript

### 1 of 7 | Install the required programs

**Pressure, mass conservation and a coastal Kelvin wave.**  How do water depth and distance from shore affect the speed and height of a coastal wave?

**Your file**  `wolfram-01-shallow-water/build/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust builds the posim calculator. WolframScript prepares this lesson. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 7 | Prepare a private project copy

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

`$HOME` is your personal folder. Use a new folder named `KelvinW01` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git KelvinW01
Set-Location KelvinW01
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 7 | Prepare JupyterLab and the calculator

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `KelvinW01\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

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

#### 9. Install the project tools

Install the Windows x64 edition of **CMake** in `C:\Program Files\CMake`. CMake follows written rules to build or check files. This procedure used version 4.1.2.

<https://cmake.org/download/>

Install **Wolfram** for Windows with the local engine and WolframScript. Use the installer from your licensed Wolfram account. Start the desktop program and complete activation. This procedure used version 15.0.1. WolframScript runs the project locally.

<https://account.wolfram.com/>

### 4 of 7 | Run the Wolfram Language project

#### 10. Confirm the working folder and the tools

Stay in PowerShell. A variable starting with `$` stores a value for this window. The `&` sign starts the program named by the following path. Run one line at a time. Stop if a command reports an error.

```powershell
Set-Location "$HOME\KelvinW01"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\wolfram-01-shallow-water'
& $cm --version
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
& $ws -local -code '$Version'
Get-Item .\.upstream\target\release\posim.exe, .\.venv\Scripts\python.exe
```

Expect the CMake and Windows Wolfram versions and both files. If Wolfram requests activation, finish it before continuing. The `-script` option starts the local program in `main.wls`. Its next argument selects the action. Keep the relative script path shown below. An absolute script path containing a space can make WolframScript print Get::noopen and still return zero. Stop if that message appears. The script needs no separate compilation. CMake checks the saved notebook.

#### 11. Check the model and create the notebook

`tables` compares five calculated tables. `check` verifies the original saved results. `execute` runs new calculations. `media` checks the original artwork and movies. Require 14 replies and 6 numerical comparisons in the execution report.

```powershell
& $ws -script "$project\main.wls" tables
& $ws -script "$project\main.wls" check
& $ws -script "$project\main.wls" execute
& $ws -script "$project\main.wls" media
```

The `build` action replaces the generated notebook and media. Save any existing work separately first. `media-built` checks the new plots and every frame in the new movies.

```powershell
& $ws -script "$project\main.wls" build
& $ws -script "$project\main.wls" media-built
Get-Item "$project\build\lesson.ipynb"
```

> Expect two 96-frame reports and a notebook in this project’s `build` folder. A failed comparison or a missing file must be resolved before opening JupyterLab.

### 5 of 7 | Open JupyterLab and run every cell

#### 12. Start the server

A **server** sends the notebook to your browser. Start it from the same PowerShell window and keep the window open. The launcher connects the local calculator to this particular JupyterLab session.

```powershell
& $ws -script "$project\main.wls" lab
```

Wait for a browser tab. The launcher may hide the address. If no tab opens, press Windows+E for File Explorer. Paste this folder path into its address bar and press Enter.

`%USERPROFILE%\KelvinW01\wolfram-01-shallow-water\build\jupyter\runtime`

Open the newest file starting with `jpserver-file-to-run-` in Edge. Windows may hide the `.html` ending. This file grants access to the running server. Keep it private.

Open `lesson.ipynb` from the file list if it did not open automatically. This session starts inside the generated `build` folder. Skip `input.ipynb` and `fresh.ipynb`, which the publisher used while preparing the lesson.

The heading should end in `01-shallow-water`. Its opening instructions describe the original Rust project. For this copy keep using the WolframScript commands printed here.

#### 13. Confirm the calculation language

Look for **posim (physical_object)** at the upper right. If necessary, click the name, choose that kernel and wait for **Idle**. If it is missing, shut down this session and start again with the command above. The source uses posim instructions even though WolframScript produced the document.

> Python runs JupyterLab. A Python kernel will reject posim instructions such as `let`. Saved numbers can remain visible even when the wrong kernel is selected.

#### 14. Produce new answers

Use the fresh copy just built for this test. Click inside the notebook. Select **Edit > Clear Outputs of All Cells** and then **File > Save Notebook**. Confirm the old answers disappear. Preserve your own work separately before clearing any results.

Choose **Run > Run All Cells**. A star indicates pending work. Wait until the status returns to **Idle**. On the first run, look for 3 code cells numbered 1 through 3 and 14 replies. Select **File > Save Notebook** and wait for saving to finish.

To run one cell at a time, select it and press **Shift+Enter**. Work in order. To recover from an interruption, choose **Kernel > Restart Kernel and Run All Cells**. Save again.

### 6 of 7 | Check the answers and the illustrations

#### 15. Read the results in order

Look for **14 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 6 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 9 replies**  Speed in metres per second, offshore decay distance in kilometres and period in hours.

`19.8091     198.091     5.6091`

**Cell 2 / 4 replies**  Crest height one decay distance offshore in metres, then alongshore velocity at the coastal crest in metres per second.

`0.0735759     0.0990454`

**Cell 3 / 1 reply**  Fraction of the energy inside one decay distance from shore. Multiply by 100 for a percentage.

`0.864665`

> One decay distance is where crest height has fallen to about 37 percent of its coastal value. About 86.47 percent of the total energy lies between the coast and that distance.

#### 16. Inspect five pictures and play two videos

**Diagrams**  Compare two water columns at the same elevation. Then identify the pressure forces on a small volume of water and its weight.

**First graph and colour map**  Energy per unit area decreases more rapidly offshore than crest height when both are divided by their coastal values. In the map, locate the crest 400 kilometres along the coast.

**Map video**  Follow the crest towards 800 kilometres over 5.609 simulated hours.

**Second graph and comparison video**  Compare heights 100 kilometres offshore. A depth of 40 metres gives twice the speed obtained at 10 metres.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the generated build folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 7 of 7 | Check the saved file and return later

#### 17. Save and shut down

Choose **File > Save Notebook**. Wait for the unsaved indicator to disappear. Select **File > Shut Down** and confirm. Wait for the PowerShell prompt. Closing the browser tab alone leaves the server running.

#### 18. Verify your saved notebook

Run this command at the repository root in the same window. It checks the file you saved, the other 17 generated files and the properties of both videos. It leaves the saved copy unchanged.

```powershell
$check = '.\support\verification\c3-wolfram\Verify.cmake'
& $cm "-DPROJECT=wolfram-01-shallow-water" -P $check
if ($LASTEXITCODE) { throw 'Saved lesson check failed' }
```

Expect **PASS wolfram 01-shallow-water including the canonical notebook and 192 frames**. Here **canonical** means a consistent way of storing the same notebook content for comparison. Jupyter can split a paragraph into lines or change execution numbers. The lesson text, calculation instructions, answers and kernel must still agree.

Repeat the scientific checks on the generated media if necessary. They test both curves and decode every frame in each eight-second video.

```powershell
& $ws -script "$project\main.wls" media-built
```

#### 19. Open this same saved copy again

In a new ordinary PowerShell window, enter each line. This starts the existing lesson. Repeating the `build` action would replace it.

```powershell
Set-Location "$HOME\KelvinW01"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
$project = '.\wolfram-01-shallow-water'
& $ws -script "$project\main.wls" lab
```

#### If a check fails

Confirm the current folder contains the whole repository. If linking fails, use Visual Studio Installer to check the C++ tools and Windows SDK. If a video is missing, verify that `ffmpeg -version` and `ffprobe -version` work. Keep figures, graphs and videos beside the notebook in their folders.

> If answers differ, preserve a copy with **File > Save Notebook As**. Check the kernel, run all cells in order with the original inputs and save. For a research record keep the two Git revisions, program versions, inputs, outputs and the comparison report. Edited inputs do not redraw the published illustrations.

---

## 02 Two ocean layers with C3

### 1 of 7 | Install the required programs

**An internal Kelvin wave in a two-layer ocean.**  Why do the upper and lower layers of the ocean move in opposite directions as an internal wave passes?

**Your file**  `c3-02-baroclinic-ocean/build/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust builds the posim calculator. C3 prepares this lesson. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 7 | Prepare a private project copy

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

`$HOME` is your personal folder. Use a new folder named `KelvinC02` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git KelvinC02
Set-Location KelvinC02
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 7 | Prepare JupyterLab and the calculator

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `KelvinC02\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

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

#### 9. Install the project tools

Install the Windows x64 edition of **CMake** in `C:\Program Files\CMake`. CMake follows written rules to build or check files. This procedure used version 4.1.2.

<https://cmake.org/download/>

Use the Windows x64 release of **C3**, the programming language for this project. Extract the complete compiler package into `.c3` under your Windows home folder. The tested version is 0.8.7. Keep `c3c.exe`, `lib` and `c3c_rt` directly inside `.c3`.

<https://github.com/c3lang/c3c/releases>

### 4 of 7 | Compile and link the C3 project

#### 10. Confirm the working folder and the tools

Stay in PowerShell. A variable starting with `$` stores a value for this window. The `&` sign starts the program named by the following path. Run one line at a time. Stop if a command reports an error.

```powershell
Set-Location "$HOME\KelvinC02"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\c3-02-baroclinic-ocean'
& $cm --version
& "$HOME\.c3\c3c.exe" --version
Get-Item "$HOME\.c3\lib","$HOME\.c3\c3c_rt"
Get-Item .\.upstream\target\release\posim.exe, .\.venv\Scripts\python.exe
```

Expect the CMake and C3 versions and the listed files or directories. Here `-P` runs a CMake script. The compiler uses its installed library and built-in linker. The following command only builds the program. It requires no Ninja installation.

```powershell
& $cm -P "$project\CMakeLists.txt"
if ($LASTEXITCODE) { throw 'CMake build failed' }
Get-Item "$project\build\kelvin.exe"
```

Expect `kelvin.exe`. The option `-DRUN=` followed by an action instructs CMake to run that action after linking. Put the option before `-P`. A missing option builds only. An empty value starts the program with no arguments.

#### 11. Check the model and create the notebook

`tables` compares five calculated tables. `check` verifies the original saved results. `execute` runs new calculations. `media` checks the original artwork and movies. Require 19 replies and 9 numerical comparisons in the execution report.

```powershell
& $cm '-DRUN=tables' -P "$project\CMakeLists.txt"
& $cm '-DRUN=check' -P "$project\CMakeLists.txt"
& $cm '-DRUN=execute' -P "$project\CMakeLists.txt"
& $cm '-DRUN=media' -P "$project\CMakeLists.txt"
```

The `build` action replaces the generated notebook and media. Save any existing work separately first. `media-built` checks the new plots and every frame in the new movies.

```powershell
& $cm '-DRUN=build' -P "$project\CMakeLists.txt"
& $cm '-DRUN=media-built' -P "$project\CMakeLists.txt"
Get-Item "$project\build\lesson.ipynb"
```

> Expect two 96-frame reports and a notebook in this project’s `build` folder. A failed comparison or a missing file must be resolved before opening JupyterLab.

### 5 of 7 | Open JupyterLab and run every cell

#### 12. Start the server

A **server** sends the notebook to your browser. Start it from the same PowerShell window and keep the window open. The launcher connects the local calculator to this particular JupyterLab session.

```powershell
& $cm '-DRUN=lab' -P "$project\CMakeLists.txt"
```

Wait for a browser tab. The launcher may hide the address. If no tab opens, press Windows+E for File Explorer. Paste this folder path into its address bar and press Enter.

`%USERPROFILE%\KelvinC02\c3-02-baroclinic-ocean\build\jupyter\runtime`

Open the newest file starting with `jpserver-file-to-run-` in Edge. Windows may hide the `.html` ending. This file grants access to the running server. Keep it private.

Open `lesson.ipynb` from the file list if it did not open automatically. This session starts inside the generated `build` folder. Skip `input.ipynb` and `fresh.ipynb`, which the publisher used while preparing the lesson.

The heading should end in `02-baroclinic-ocean`. Its opening instructions describe the original Rust project. For this copy keep using the C3 commands printed here.

#### 13. Confirm the calculation language

Look for **posim (physical_object)** at the upper right. If necessary, click the name, choose that kernel and wait for **Idle**. If it is missing, shut down this session and start again with the command above. The source uses posim instructions even though C3 produced the document.

> Python runs JupyterLab. A Python kernel will reject posim instructions such as `let`. Saved numbers can remain visible even when the wrong kernel is selected.

#### 14. Produce new answers

Use the fresh copy just built for this test. Click inside the notebook. Select **Edit > Clear Outputs of All Cells** and then **File > Save Notebook**. Confirm the old answers disappear. Preserve your own work separately before clearing any results.

Choose **Run > Run All Cells**. A star indicates pending work. Wait until the status returns to **Idle**. On the first run, look for 3 code cells numbered 1 through 3 and 19 replies. Select **File > Save Notebook** and wait for saving to finish.

To run one cell at a time, select it and press **Shift+Enter**. Work in order. To recover from an interruption, choose **Kernel > Restart Kernel and Run All Cells**. Save again.

### 6 of 7 | Check the answers and the illustrations

#### 15. Read the results in order

Look for **19 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 9 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 7 replies**  Reduced gravity in metres per second squared, then speeds in metres per second for a finite and an infinitely deep lower layer.

`0.0287122     2.33566     2.39634`

**Cell 2 / 6 replies**  Upper and lower velocities in metres per second. Adding the velocities weighted by their layer depths gives zero net volume flow per unit width.

`0.0934265     -0.00491718     0`

**Cell 3 / 6 replies**  Equatorial width in kilometres, displacement at that width in metres and travel time across 10,000 kilometres in days.

`318.67     4.85225     49.5537`

> The zero in cell 2 describes a cancellation between two moving layers. Neither layer is at rest.

#### 16. Inspect five pictures and play two videos

**Diagrams**  Locate the interface separating the layers. Compare the arrows showing the effects of rotation north and south of the equator.

**First graph and colour map**  Look for velocities of opposite signs above and below the interface. Locate the blue centre in the map.

**Map video**  The centre changes from blue to red and back to blue over about 49.554 simulated days.

**Second graph and comparison video**  Compare the downward displacement of the interface for upper layers 200 and 2,000 metres thick. The total depth stays fixed.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the generated build folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 7 of 7 | Check the saved file and return later

#### 17. Save and shut down

Choose **File > Save Notebook**. Wait for the unsaved indicator to disappear. Select **File > Shut Down** and confirm. Wait for the PowerShell prompt. Closing the browser tab alone leaves the server running.

#### 18. Verify your saved notebook

Run this command at the repository root in the same window. It checks the file you saved, the other 17 generated files and the properties of both videos. It leaves the saved copy unchanged.

```powershell
$check = '.\support\verification\c3-wolfram\Verify.cmake'
& $cm "-DPROJECT=c3-02-baroclinic-ocean" -P $check
if ($LASTEXITCODE) { throw 'Saved lesson check failed' }
```

Expect **PASS c3 02-baroclinic-ocean including the canonical notebook and 192 frames**. Here **canonical** means a consistent way of storing the same notebook content for comparison. Jupyter can split a paragraph into lines or change execution numbers. The lesson text, calculation instructions, answers and kernel must still agree.

Repeat the scientific checks on the generated media if necessary. They test both curves and decode every frame in each eight-second video.

```powershell
& $cm '-DRUN=media-built' -P "$project\CMakeLists.txt"
```

#### 19. Open this same saved copy again

In a new ordinary PowerShell window, enter each line. This starts the existing lesson. Repeating the `build` action would replace it.

```powershell
Set-Location "$HOME\KelvinC02"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\c3-02-baroclinic-ocean'
& $cm '-DRUN=lab' -P "$project\CMakeLists.txt"
```

#### If a check fails

Confirm the current folder contains the whole repository. If linking fails, use Visual Studio Installer to check the C++ tools and Windows SDK. If a video is missing, verify that `ffmpeg -version` and `ffprobe -version` work. Keep figures, graphs and videos beside the notebook in their folders.

> If answers differ, preserve a copy with **File > Save Notebook As**. Check the kernel, run all cells in order with the original inputs and save. For a research record keep the two Git revisions, program versions, inputs, outputs and the comparison report. Edited inputs do not redraw the published illustrations.

---

## 02 Two ocean layers with WolframScript

### 1 of 7 | Install the required programs

**An internal Kelvin wave in a two-layer ocean.**  Why do the upper and lower layers of the ocean move in opposite directions as an internal wave passes?

**Your file**  `wolfram-02-baroclinic-ocean/build/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust builds the posim calculator. WolframScript prepares this lesson. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 7 | Prepare a private project copy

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

`$HOME` is your personal folder. Use a new folder named `KelvinW02` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git KelvinW02
Set-Location KelvinW02
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 7 | Prepare JupyterLab and the calculator

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `KelvinW02\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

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

#### 9. Install the project tools

Install the Windows x64 edition of **CMake** in `C:\Program Files\CMake`. CMake follows written rules to build or check files. This procedure used version 4.1.2.

<https://cmake.org/download/>

Install **Wolfram** for Windows with the local engine and WolframScript. Use the installer from your licensed Wolfram account. Start the desktop program and complete activation. This procedure used version 15.0.1. WolframScript runs the project locally.

<https://account.wolfram.com/>

### 4 of 7 | Run the Wolfram Language project

#### 10. Confirm the working folder and the tools

Stay in PowerShell. A variable starting with `$` stores a value for this window. The `&` sign starts the program named by the following path. Run one line at a time. Stop if a command reports an error.

```powershell
Set-Location "$HOME\KelvinW02"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\wolfram-02-baroclinic-ocean'
& $cm --version
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
& $ws -local -code '$Version'
Get-Item .\.upstream\target\release\posim.exe, .\.venv\Scripts\python.exe
```

Expect the CMake and Windows Wolfram versions and both files. If Wolfram requests activation, finish it before continuing. The `-script` option starts the local program in `main.wls`. Its next argument selects the action. Keep the relative script path shown below. An absolute script path containing a space can make WolframScript print Get::noopen and still return zero. Stop if that message appears. The script needs no separate compilation. CMake checks the saved notebook.

#### 11. Check the model and create the notebook

`tables` compares five calculated tables. `check` verifies the original saved results. `execute` runs new calculations. `media` checks the original artwork and movies. Require 19 replies and 9 numerical comparisons in the execution report.

```powershell
& $ws -script "$project\main.wls" tables
& $ws -script "$project\main.wls" check
& $ws -script "$project\main.wls" execute
& $ws -script "$project\main.wls" media
```

The `build` action replaces the generated notebook and media. Save any existing work separately first. `media-built` checks the new plots and every frame in the new movies.

```powershell
& $ws -script "$project\main.wls" build
& $ws -script "$project\main.wls" media-built
Get-Item "$project\build\lesson.ipynb"
```

> Expect two 96-frame reports and a notebook in this project’s `build` folder. A failed comparison or a missing file must be resolved before opening JupyterLab.

### 5 of 7 | Open JupyterLab and run every cell

#### 12. Start the server

A **server** sends the notebook to your browser. Start it from the same PowerShell window and keep the window open. The launcher connects the local calculator to this particular JupyterLab session.

```powershell
& $ws -script "$project\main.wls" lab
```

Wait for a browser tab. The launcher may hide the address. If no tab opens, press Windows+E for File Explorer. Paste this folder path into its address bar and press Enter.

`%USERPROFILE%\KelvinW02\wolfram-02-baroclinic-ocean\build\jupyter\runtime`

Open the newest file starting with `jpserver-file-to-run-` in Edge. Windows may hide the `.html` ending. This file grants access to the running server. Keep it private.

Open `lesson.ipynb` from the file list if it did not open automatically. This session starts inside the generated `build` folder. Skip `input.ipynb` and `fresh.ipynb`, which the publisher used while preparing the lesson.

The heading should end in `02-baroclinic-ocean`. Its opening instructions describe the original Rust project. For this copy keep using the WolframScript commands printed here.

#### 13. Confirm the calculation language

Look for **posim (physical_object)** at the upper right. If necessary, click the name, choose that kernel and wait for **Idle**. If it is missing, shut down this session and start again with the command above. The source uses posim instructions even though WolframScript produced the document.

> Python runs JupyterLab. A Python kernel will reject posim instructions such as `let`. Saved numbers can remain visible even when the wrong kernel is selected.

#### 14. Produce new answers

Use the fresh copy just built for this test. Click inside the notebook. Select **Edit > Clear Outputs of All Cells** and then **File > Save Notebook**. Confirm the old answers disappear. Preserve your own work separately before clearing any results.

Choose **Run > Run All Cells**. A star indicates pending work. Wait until the status returns to **Idle**. On the first run, look for 3 code cells numbered 1 through 3 and 19 replies. Select **File > Save Notebook** and wait for saving to finish.

To run one cell at a time, select it and press **Shift+Enter**. Work in order. To recover from an interruption, choose **Kernel > Restart Kernel and Run All Cells**. Save again.

### 6 of 7 | Check the answers and the illustrations

#### 15. Read the results in order

Look for **19 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 9 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 7 replies**  Reduced gravity in metres per second squared, then speeds in metres per second for a finite and an infinitely deep lower layer.

`0.0287122     2.33566     2.39634`

**Cell 2 / 6 replies**  Upper and lower velocities in metres per second. Adding the velocities weighted by their layer depths gives zero net volume flow per unit width.

`0.0934265     -0.00491718     0`

**Cell 3 / 6 replies**  Equatorial width in kilometres, displacement at that width in metres and travel time across 10,000 kilometres in days.

`318.67     4.85225     49.5537`

> The zero in cell 2 describes a cancellation between two moving layers. Neither layer is at rest.

#### 16. Inspect five pictures and play two videos

**Diagrams**  Locate the interface separating the layers. Compare the arrows showing the effects of rotation north and south of the equator.

**First graph and colour map**  Look for velocities of opposite signs above and below the interface. Locate the blue centre in the map.

**Map video**  The centre changes from blue to red and back to blue over about 49.554 simulated days.

**Second graph and comparison video**  Compare the downward displacement of the interface for upper layers 200 and 2,000 metres thick. The total depth stays fixed.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the generated build folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 7 of 7 | Check the saved file and return later

#### 17. Save and shut down

Choose **File > Save Notebook**. Wait for the unsaved indicator to disappear. Select **File > Shut Down** and confirm. Wait for the PowerShell prompt. Closing the browser tab alone leaves the server running.

#### 18. Verify your saved notebook

Run this command at the repository root in the same window. It checks the file you saved, the other 17 generated files and the properties of both videos. It leaves the saved copy unchanged.

```powershell
$check = '.\support\verification\c3-wolfram\Verify.cmake'
& $cm "-DPROJECT=wolfram-02-baroclinic-ocean" -P $check
if ($LASTEXITCODE) { throw 'Saved lesson check failed' }
```

Expect **PASS wolfram 02-baroclinic-ocean including the canonical notebook and 192 frames**. Here **canonical** means a consistent way of storing the same notebook content for comparison. Jupyter can split a paragraph into lines or change execution numbers. The lesson text, calculation instructions, answers and kernel must still agree.

Repeat the scientific checks on the generated media if necessary. They test both curves and decode every frame in each eight-second video.

```powershell
& $ws -script "$project\main.wls" media-built
```

#### 19. Open this same saved copy again

In a new ordinary PowerShell window, enter each line. This starts the existing lesson. Repeating the `build` action would replace it.

```powershell
Set-Location "$HOME\KelvinW02"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
$project = '.\wolfram-02-baroclinic-ocean'
& $ws -script "$project\main.wls" lab
```

#### If a check fails

Confirm the current folder contains the whole repository. If linking fails, use Visual Studio Installer to check the C++ tools and Windows SDK. If a video is missing, verify that `ffmpeg -version` and `ffprobe -version` work. Keep figures, graphs and videos beside the notebook in their folders.

> If answers differ, preserve a copy with **File > Save Notebook As**. Check the kernel, run all cells in order with the original inputs and save. For a research record keep the two Git revisions, program versions, inputs, outputs and the comparison report. Edited inputs do not redraw the published illustrations.

---

## 03 A rotating channel with C3

### 1 of 7 | Install the required programs

**Nonlinear steepening and solitary Kelvin waves in a rotating channel.**  When does the front of a channel wave steepen, and how fast does a solitary crest travel?

**Your file**  `c3-03-rotating-channel/build/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust builds the posim calculator. C3 prepares this lesson. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 7 | Prepare a private project copy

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

`$HOME` is your personal folder. Use a new folder named `KelvinC03` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git KelvinC03
Set-Location KelvinC03
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 7 | Prepare JupyterLab and the calculator

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `KelvinC03\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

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

#### 9. Install the project tools

Install the Windows x64 edition of **CMake** in `C:\Program Files\CMake`. CMake follows written rules to build or check files. This procedure used version 4.1.2.

<https://cmake.org/download/>

Use the Windows x64 release of **C3**, the programming language for this project. Extract the complete compiler package into `.c3` under your Windows home folder. The tested version is 0.8.7. Keep `c3c.exe`, `lib` and `c3c_rt` directly inside `.c3`.

<https://github.com/c3lang/c3c/releases>

### 4 of 7 | Compile and link the C3 project

#### 10. Confirm the working folder and the tools

Stay in PowerShell. A variable starting with `$` stores a value for this window. The `&` sign starts the program named by the following path. Run one line at a time. Stop if a command reports an error.

```powershell
Set-Location "$HOME\KelvinC03"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\c3-03-rotating-channel'
& $cm --version
& "$HOME\.c3\c3c.exe" --version
Get-Item "$HOME\.c3\lib","$HOME\.c3\c3c_rt"
Get-Item .\.upstream\target\release\posim.exe, .\.venv\Scripts\python.exe
```

Expect the CMake and C3 versions and the listed files or directories. Here `-P` runs a CMake script. The compiler uses its installed library and built-in linker. The following command only builds the program. It requires no Ninja installation.

```powershell
& $cm -P "$project\CMakeLists.txt"
if ($LASTEXITCODE) { throw 'CMake build failed' }
Get-Item "$project\build\kelvin.exe"
```

Expect `kelvin.exe`. The option `-DRUN=` followed by an action instructs CMake to run that action after linking. Put the option before `-P`. A missing option builds only. An empty value starts the program with no arguments.

#### 11. Check the model and create the notebook

`tables` compares five calculated tables. `check` verifies the original saved results. `execute` runs new calculations. `media` checks the original artwork and movies. Require 21 replies and 9 numerical comparisons in the execution report.

```powershell
& $cm '-DRUN=tables' -P "$project\CMakeLists.txt"
& $cm '-DRUN=check' -P "$project\CMakeLists.txt"
& $cm '-DRUN=execute' -P "$project\CMakeLists.txt"
& $cm '-DRUN=media' -P "$project\CMakeLists.txt"
```

The `build` action replaces the generated notebook and media. Save any existing work separately first. `media-built` checks the new plots and every frame in the new movies.

```powershell
& $cm '-DRUN=build' -P "$project\CMakeLists.txt"
& $cm '-DRUN=media-built' -P "$project\CMakeLists.txt"
Get-Item "$project\build\lesson.ipynb"
```

> Expect two 96-frame reports and a notebook in this project’s `build` folder. A failed comparison or a missing file must be resolved before opening JupyterLab.

### 5 of 7 | Open JupyterLab and run every cell

#### 12. Start the server

A **server** sends the notebook to your browser. Start it from the same PowerShell window and keep the window open. The launcher connects the local calculator to this particular JupyterLab session.

```powershell
& $cm '-DRUN=lab' -P "$project\CMakeLists.txt"
```

Wait for a browser tab. The launcher may hide the address. If no tab opens, press Windows+E for File Explorer. Paste this folder path into its address bar and press Enter.

`%USERPROFILE%\KelvinC03\c3-03-rotating-channel\build\jupyter\runtime`

Open the newest file starting with `jpserver-file-to-run-` in Edge. Windows may hide the `.html` ending. This file grants access to the running server. Keep it private.

Open `lesson.ipynb` from the file list if it did not open automatically. This session starts inside the generated `build` folder. Skip `input.ipynb` and `fresh.ipynb`, which the publisher used while preparing the lesson.

The heading should end in `03-rotating-channel`. Its opening instructions describe the original Rust project. For this copy keep using the C3 commands printed here.

#### 13. Confirm the calculation language

Look for **posim (physical_object)** at the upper right. If necessary, click the name, choose that kernel and wait for **Idle**. If it is missing, shut down this session and start again with the command above. The source uses posim instructions even though C3 produced the document.

> Python runs JupyterLab. A Python kernel will reject posim instructions such as `let`. Saved numbers can remain visible even when the wrong kernel is selected.

#### 14. Produce new answers

Use the fresh copy just built for this test. Click inside the notebook. Select **Edit > Clear Outputs of All Cells** and then **File > Save Notebook**. Confirm the old answers disappear. Preserve your own work separately before clearing any results.

Choose **Run > Run All Cells**. A star indicates pending work. Wait until the status returns to **Idle**. On the first run, look for 3 code cells numbered 1 through 3 and 21 replies. Select **File > Save Notebook** and wait for saving to finish.

To run one cell at a time, select it and press **Shift+Enter**. Work in order. To recover from an interruption, choose **Kernel > Restart Kernel and Run All Cells**. Save again.

### 6 of 7 | Check the answers and the illustrations

#### 15. Read the results in order

Look for **21 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 9 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 9 replies**  Small-wave speed in metres per second, decay distance in metres and the coefficient of nonlinear steepening per second.

`0.990454     3.96182     12.1549`

**Cell 2 / 5 replies**  Predicted time in seconds until the idealized slope becomes infinite, then the factor by which the slope has grown at 85 percent of that time.

`26.1877     6.66667`

**Cell 3 / 7 replies**  Dispersion coefficient in cubic metres per second, pulse speed in metres per second, length scale in metres and far-wall height in millimetres.

`0.00165076     1.00666     0.638302     2.41446`

> The predicted slope singularity belongs to the steepening calculation. The movie of a solitary pulse includes dispersion.

#### 16. Inspect five pictures and play two videos

**Diagrams**  Identify the two channel walls. Then follow the paths of points with equal surface elevation and see where their spacing narrows.

**First graph and colour map**  Compare the dashed, steeper front with the original curve. Locate the solitary crest in the map.

**Map video**  The solitary crest moves from 2 to 10 metres over 7.947 simulated seconds.

**Second graph and comparison video**  Compare wall heights for initial peaks of 4 and 2 millimetres. The position axis moves with a very small wave.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the generated build folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 7 of 7 | Check the saved file and return later

#### 17. Save and shut down

Choose **File > Save Notebook**. Wait for the unsaved indicator to disappear. Select **File > Shut Down** and confirm. Wait for the PowerShell prompt. Closing the browser tab alone leaves the server running.

#### 18. Verify your saved notebook

Run this command at the repository root in the same window. It checks the file you saved, the other 17 generated files and the properties of both videos. It leaves the saved copy unchanged.

```powershell
$check = '.\support\verification\c3-wolfram\Verify.cmake'
& $cm "-DPROJECT=c3-03-rotating-channel" -P $check
if ($LASTEXITCODE) { throw 'Saved lesson check failed' }
```

Expect **PASS c3 03-rotating-channel including the canonical notebook and 192 frames**. Here **canonical** means a consistent way of storing the same notebook content for comparison. Jupyter can split a paragraph into lines or change execution numbers. The lesson text, calculation instructions, answers and kernel must still agree.

Repeat the scientific checks on the generated media if necessary. They test both curves and decode every frame in each eight-second video.

```powershell
& $cm '-DRUN=media-built' -P "$project\CMakeLists.txt"
```

#### 19. Open this same saved copy again

In a new ordinary PowerShell window, enter each line. This starts the existing lesson. Repeating the `build` action would replace it.

```powershell
Set-Location "$HOME\KelvinC03"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\c3-03-rotating-channel'
& $cm '-DRUN=lab' -P "$project\CMakeLists.txt"
```

#### If a check fails

Confirm the current folder contains the whole repository. If linking fails, use Visual Studio Installer to check the C++ tools and Windows SDK. If a video is missing, verify that `ffmpeg -version` and `ffprobe -version` work. Keep figures, graphs and videos beside the notebook in their folders.

> If answers differ, preserve a copy with **File > Save Notebook As**. Check the kernel, run all cells in order with the original inputs and save. For a research record keep the two Git revisions, program versions, inputs, outputs and the comparison report. Edited inputs do not redraw the published illustrations.

---

## 03 A rotating channel with WolframScript

### 1 of 7 | Install the required programs

**Nonlinear steepening and solitary Kelvin waves in a rotating channel.**  When does the front of a channel wave steepen, and how fast does a solitary crest travel?

**Your file**  `wolfram-03-rotating-channel/build/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust builds the posim calculator. WolframScript prepares this lesson. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 7 | Prepare a private project copy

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

`$HOME` is your personal folder. Use a new folder named `KelvinW03` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git KelvinW03
Set-Location KelvinW03
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 7 | Prepare JupyterLab and the calculator

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `KelvinW03\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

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

#### 9. Install the project tools

Install the Windows x64 edition of **CMake** in `C:\Program Files\CMake`. CMake follows written rules to build or check files. This procedure used version 4.1.2.

<https://cmake.org/download/>

Install **Wolfram** for Windows with the local engine and WolframScript. Use the installer from your licensed Wolfram account. Start the desktop program and complete activation. This procedure used version 15.0.1. WolframScript runs the project locally.

<https://account.wolfram.com/>

### 4 of 7 | Run the Wolfram Language project

#### 10. Confirm the working folder and the tools

Stay in PowerShell. A variable starting with `$` stores a value for this window. The `&` sign starts the program named by the following path. Run one line at a time. Stop if a command reports an error.

```powershell
Set-Location "$HOME\KelvinW03"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\wolfram-03-rotating-channel'
& $cm --version
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
& $ws -local -code '$Version'
Get-Item .\.upstream\target\release\posim.exe, .\.venv\Scripts\python.exe
```

Expect the CMake and Windows Wolfram versions and both files. If Wolfram requests activation, finish it before continuing. The `-script` option starts the local program in `main.wls`. Its next argument selects the action. Keep the relative script path shown below. An absolute script path containing a space can make WolframScript print Get::noopen and still return zero. Stop if that message appears. The script needs no separate compilation. CMake checks the saved notebook.

#### 11. Check the model and create the notebook

`tables` compares five calculated tables. `check` verifies the original saved results. `execute` runs new calculations. `media` checks the original artwork and movies. Require 21 replies and 9 numerical comparisons in the execution report.

```powershell
& $ws -script "$project\main.wls" tables
& $ws -script "$project\main.wls" check
& $ws -script "$project\main.wls" execute
& $ws -script "$project\main.wls" media
```

The `build` action replaces the generated notebook and media. Save any existing work separately first. `media-built` checks the new plots and every frame in the new movies.

```powershell
& $ws -script "$project\main.wls" build
& $ws -script "$project\main.wls" media-built
Get-Item "$project\build\lesson.ipynb"
```

> Expect two 96-frame reports and a notebook in this project’s `build` folder. A failed comparison or a missing file must be resolved before opening JupyterLab.

### 5 of 7 | Open JupyterLab and run every cell

#### 12. Start the server

A **server** sends the notebook to your browser. Start it from the same PowerShell window and keep the window open. The launcher connects the local calculator to this particular JupyterLab session.

```powershell
& $ws -script "$project\main.wls" lab
```

Wait for a browser tab. The launcher may hide the address. If no tab opens, press Windows+E for File Explorer. Paste this folder path into its address bar and press Enter.

`%USERPROFILE%\KelvinW03\wolfram-03-rotating-channel\build\jupyter\runtime`

Open the newest file starting with `jpserver-file-to-run-` in Edge. Windows may hide the `.html` ending. This file grants access to the running server. Keep it private.

Open `lesson.ipynb` from the file list if it did not open automatically. This session starts inside the generated `build` folder. Skip `input.ipynb` and `fresh.ipynb`, which the publisher used while preparing the lesson.

The heading should end in `03-rotating-channel`. Its opening instructions describe the original Rust project. For this copy keep using the WolframScript commands printed here.

#### 13. Confirm the calculation language

Look for **posim (physical_object)** at the upper right. If necessary, click the name, choose that kernel and wait for **Idle**. If it is missing, shut down this session and start again with the command above. The source uses posim instructions even though WolframScript produced the document.

> Python runs JupyterLab. A Python kernel will reject posim instructions such as `let`. Saved numbers can remain visible even when the wrong kernel is selected.

#### 14. Produce new answers

Use the fresh copy just built for this test. Click inside the notebook. Select **Edit > Clear Outputs of All Cells** and then **File > Save Notebook**. Confirm the old answers disappear. Preserve your own work separately before clearing any results.

Choose **Run > Run All Cells**. A star indicates pending work. Wait until the status returns to **Idle**. On the first run, look for 3 code cells numbered 1 through 3 and 21 replies. Select **File > Save Notebook** and wait for saving to finish.

To run one cell at a time, select it and press **Shift+Enter**. Work in order. To recover from an interruption, choose **Kernel > Restart Kernel and Run All Cells**. Save again.

### 6 of 7 | Check the answers and the illustrations

#### 15. Read the results in order

Look for **21 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 9 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 9 replies**  Small-wave speed in metres per second, decay distance in metres and the coefficient of nonlinear steepening per second.

`0.990454     3.96182     12.1549`

**Cell 2 / 5 replies**  Predicted time in seconds until the idealized slope becomes infinite, then the factor by which the slope has grown at 85 percent of that time.

`26.1877     6.66667`

**Cell 3 / 7 replies**  Dispersion coefficient in cubic metres per second, pulse speed in metres per second, length scale in metres and far-wall height in millimetres.

`0.00165076     1.00666     0.638302     2.41446`

> The predicted slope singularity belongs to the steepening calculation. The movie of a solitary pulse includes dispersion.

#### 16. Inspect five pictures and play two videos

**Diagrams**  Identify the two channel walls. Then follow the paths of points with equal surface elevation and see where their spacing narrows.

**First graph and colour map**  Compare the dashed, steeper front with the original curve. Locate the solitary crest in the map.

**Map video**  The solitary crest moves from 2 to 10 metres over 7.947 simulated seconds.

**Second graph and comparison video**  Compare wall heights for initial peaks of 4 and 2 millimetres. The position axis moves with a very small wave.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the generated build folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 7 of 7 | Check the saved file and return later

#### 17. Save and shut down

Choose **File > Save Notebook**. Wait for the unsaved indicator to disappear. Select **File > Shut Down** and confirm. Wait for the PowerShell prompt. Closing the browser tab alone leaves the server running.

#### 18. Verify your saved notebook

Run this command at the repository root in the same window. It checks the file you saved, the other 17 generated files and the properties of both videos. It leaves the saved copy unchanged.

```powershell
$check = '.\support\verification\c3-wolfram\Verify.cmake'
& $cm "-DPROJECT=wolfram-03-rotating-channel" -P $check
if ($LASTEXITCODE) { throw 'Saved lesson check failed' }
```

Expect **PASS wolfram 03-rotating-channel including the canonical notebook and 192 frames**. Here **canonical** means a consistent way of storing the same notebook content for comparison. Jupyter can split a paragraph into lines or change execution numbers. The lesson text, calculation instructions, answers and kernel must still agree.

Repeat the scientific checks on the generated media if necessary. They test both curves and decode every frame in each eight-second video.

```powershell
& $ws -script "$project\main.wls" media-built
```

#### 19. Open this same saved copy again

In a new ordinary PowerShell window, enter each line. This starts the existing lesson. Repeating the `build` action would replace it.

```powershell
Set-Location "$HOME\KelvinW03"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
$project = '.\wolfram-03-rotating-channel'
& $ws -script "$project\main.wls" lab
```

#### If a check fails

Confirm the current folder contains the whole repository. If linking fails, use Visual Studio Installer to check the C++ tools and Windows SDK. If a video is missing, verify that `ffmpeg -version` and `ffprobe -version` work. Keep figures, graphs and videos beside the notebook in their folders.

> If answers differ, preserve a copy with **File > Save Notebook As**. Check the kernel, run all cells in order with the original inputs and save. For a research record keep the two Git revisions, program versions, inputs, outputs and the comparison report. Edited inputs do not redraw the published illustrations.

---

## 04 Equatorial waves with C3

### 1 of 7 | Install the required programs

**Topologically protected equatorial waves.**  How can the crests of a wave move west while a group of waves travels east?

**Your file**  `c3-04-equatorial-topology/build/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust builds the posim calculator. C3 prepares this lesson. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 7 | Prepare a private project copy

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

`$HOME` is your personal folder. Use a new folder named `KelvinC04` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git KelvinC04
Set-Location KelvinC04
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 7 | Prepare JupyterLab and the calculator

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `KelvinC04\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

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

#### 9. Install the project tools

Install the Windows x64 edition of **CMake** in `C:\Program Files\CMake`. CMake follows written rules to build or check files. This procedure used version 4.1.2.

<https://cmake.org/download/>

Use the Windows x64 release of **C3**, the programming language for this project. Extract the complete compiler package into `.c3` under your Windows home folder. The tested version is 0.8.7. Keep `c3c.exe`, `lib` and `c3c_rt` directly inside `.c3`.

<https://github.com/c3lang/c3c/releases>

### 4 of 7 | Compile and link the C3 project

#### 10. Confirm the working folder and the tools

Stay in PowerShell. A variable starting with `$` stores a value for this window. The `&` sign starts the program named by the following path. Run one line at a time. Stop if a command reports an error.

```powershell
Set-Location "$HOME\KelvinC04"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\c3-04-equatorial-topology'
& $cm --version
& "$HOME\.c3\c3c.exe" --version
Get-Item "$HOME\.c3\lib","$HOME\.c3\c3c_rt"
Get-Item .\.upstream\target\release\posim.exe, .\.venv\Scripts\python.exe
```

Expect the CMake and C3 versions and the listed files or directories. Here `-P` runs a CMake script. The compiler uses its installed library and built-in linker. The following command only builds the program. It requires no Ninja installation.

```powershell
& $cm -P "$project\CMakeLists.txt"
if ($LASTEXITCODE) { throw 'CMake build failed' }
Get-Item "$project\build\kelvin.exe"
```

Expect `kelvin.exe`. The option `-DRUN=` followed by an action instructs CMake to run that action after linking. Put the option before `-P`. A missing option builds only. An empty value starts the program with no arguments.

#### 11. Check the model and create the notebook

`tables` compares five calculated tables. `check` verifies the original saved results. `execute` runs new calculations. `media` checks the original artwork and movies. Require 14 replies and 9 numerical comparisons in the execution report.

```powershell
& $cm '-DRUN=tables' -P "$project\CMakeLists.txt"
& $cm '-DRUN=check' -P "$project\CMakeLists.txt"
& $cm '-DRUN=execute' -P "$project\CMakeLists.txt"
& $cm '-DRUN=media' -P "$project\CMakeLists.txt"
```

The `build` action replaces the generated notebook and media. Save any existing work separately first. `media-built` checks the new plots and every frame in the new movies.

```powershell
& $cm '-DRUN=build' -P "$project\CMakeLists.txt"
& $cm '-DRUN=media-built' -P "$project\CMakeLists.txt"
Get-Item "$project\build\lesson.ipynb"
```

> Expect two 96-frame reports and a notebook in this project’s `build` folder. A failed comparison or a missing file must be resolved before opening JupyterLab.

### 5 of 7 | Open JupyterLab and run every cell

#### 12. Start the server

A **server** sends the notebook to your browser. Start it from the same PowerShell window and keep the window open. The launcher connects the local calculator to this particular JupyterLab session.

```powershell
& $cm '-DRUN=lab' -P "$project\CMakeLists.txt"
```

Wait for a browser tab. The launcher may hide the address. If no tab opens, press Windows+E for File Explorer. Paste this folder path into its address bar and press Enter.

`%USERPROFILE%\KelvinC04\c3-04-equatorial-topology\build\jupyter\runtime`

Open the newest file starting with `jpserver-file-to-run-` in Edge. Windows may hide the `.html` ending. This file grants access to the running server. Keep it private.

Open `lesson.ipynb` from the file list if it did not open automatically. This session starts inside the generated `build` folder. Skip `input.ipynb` and `fresh.ipynb`, which the publisher used while preparing the lesson.

The heading should end in `04-equatorial-topology`. Its opening instructions describe the original Rust project. For this copy keep using the C3 commands printed here.

#### 13. Confirm the calculation language

Look for **posim (physical_object)** at the upper right. If necessary, click the name, choose that kernel and wait for **Idle**. If it is missing, shut down this session and start again with the command above. The source uses posim instructions even though C3 produced the document.

> Python runs JupyterLab. A Python kernel will reject posim instructions such as `let`. Saved numbers can remain visible even when the wrong kernel is selected.

#### 14. Produce new answers

Use the fresh copy just built for this test. Click inside the notebook. Select **Edit > Clear Outputs of All Cells** and then **File > Save Notebook**. Confirm the old answers disappear. Preserve your own work separately before clearing any results.

Choose **Run > Run All Cells**. A star indicates pending work. Wait until the status returns to **Idle**. On the first run, look for 4 code cells numbered 1 through 4 and 14 replies. Select **File > Save Notebook** and wait for saving to finish.

To run one cell at a time, select it and press **Shift+Enter**. Work in order. To recover from an interruption, choose **Kernel > Restart Kernel and Run All Cells**. Save again.

### 6 of 7 | Check the answers and the illustrations

#### 15. Read the results in order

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

#### 16. Inspect five pictures and play two videos

**Diagrams**  Find the sphere of parameters and its poles. In the second diagram locate both crossings of the horizontal frequency line.

**First graph and colour map**  Find the straight Kelvin branch and the curved Yanai branch. In the map locate the central crest at position 4.

**Map video**  The central Kelvin crest travels east from 4 to 8 in four model time units.

**Second graph and comparison video**  The panels compare Kelvin and Yanai crests at the same frequency. Follow individual crests and compare their directions.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the generated build folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 7 of 7 | Check the saved file and return later

#### 17. Save and shut down

Choose **File > Save Notebook**. Wait for the unsaved indicator to disappear. Select **File > Shut Down** and confirm. Wait for the PowerShell prompt. Closing the browser tab alone leaves the server running.

#### 18. Verify your saved notebook

Run this command at the repository root in the same window. It checks the file you saved, the other 17 generated files and the properties of both videos. It leaves the saved copy unchanged.

```powershell
$check = '.\support\verification\c3-wolfram\Verify.cmake'
& $cm "-DPROJECT=c3-04-equatorial-topology" -P $check
if ($LASTEXITCODE) { throw 'Saved lesson check failed' }
```

Expect **PASS c3 04-equatorial-topology including the canonical notebook and 192 frames**. Here **canonical** means a consistent way of storing the same notebook content for comparison. Jupyter can split a paragraph into lines or change execution numbers. The lesson text, calculation instructions, answers and kernel must still agree.

Repeat the scientific checks on the generated media if necessary. They test both curves and decode every frame in each eight-second video.

```powershell
& $cm '-DRUN=media-built' -P "$project\CMakeLists.txt"
```

#### 19. Open this same saved copy again

In a new ordinary PowerShell window, enter each line. This starts the existing lesson. Repeating the `build` action would replace it.

```powershell
Set-Location "$HOME\KelvinC04"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\c3-04-equatorial-topology'
& $cm '-DRUN=lab' -P "$project\CMakeLists.txt"
```

#### If a check fails

Confirm the current folder contains the whole repository. If linking fails, use Visual Studio Installer to check the C++ tools and Windows SDK. If a video is missing, verify that `ffmpeg -version` and `ffprobe -version` work. Keep figures, graphs and videos beside the notebook in their folders.

> If answers differ, preserve a copy with **File > Save Notebook As**. Check the kernel, run all cells in order with the original inputs and save. For a research record keep the two Git revisions, program versions, inputs, outputs and the comparison report. Edited inputs do not redraw the published illustrations.

---

## 04 Equatorial waves with WolframScript

### 1 of 7 | Install the required programs

**Topologically protected equatorial waves.**  How can the crests of a wave move west while a group of waves travels east?

**Your file**  `wolfram-04-equatorial-topology/build/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust builds the posim calculator. WolframScript prepares this lesson. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 7 | Prepare a private project copy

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

`$HOME` is your personal folder. Use a new folder named `KelvinW04` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git KelvinW04
Set-Location KelvinW04
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 7 | Prepare JupyterLab and the calculator

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `KelvinW04\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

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

#### 9. Install the project tools

Install the Windows x64 edition of **CMake** in `C:\Program Files\CMake`. CMake follows written rules to build or check files. This procedure used version 4.1.2.

<https://cmake.org/download/>

Install **Wolfram** for Windows with the local engine and WolframScript. Use the installer from your licensed Wolfram account. Start the desktop program and complete activation. This procedure used version 15.0.1. WolframScript runs the project locally.

<https://account.wolfram.com/>

### 4 of 7 | Run the Wolfram Language project

#### 10. Confirm the working folder and the tools

Stay in PowerShell. A variable starting with `$` stores a value for this window. The `&` sign starts the program named by the following path. Run one line at a time. Stop if a command reports an error.

```powershell
Set-Location "$HOME\KelvinW04"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\wolfram-04-equatorial-topology'
& $cm --version
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
& $ws -local -code '$Version'
Get-Item .\.upstream\target\release\posim.exe, .\.venv\Scripts\python.exe
```

Expect the CMake and Windows Wolfram versions and both files. If Wolfram requests activation, finish it before continuing. The `-script` option starts the local program in `main.wls`. Its next argument selects the action. Keep the relative script path shown below. An absolute script path containing a space can make WolframScript print Get::noopen and still return zero. Stop if that message appears. The script needs no separate compilation. CMake checks the saved notebook.

#### 11. Check the model and create the notebook

`tables` compares five calculated tables. `check` verifies the original saved results. `execute` runs new calculations. `media` checks the original artwork and movies. Require 14 replies and 9 numerical comparisons in the execution report.

```powershell
& $ws -script "$project\main.wls" tables
& $ws -script "$project\main.wls" check
& $ws -script "$project\main.wls" execute
& $ws -script "$project\main.wls" media
```

The `build` action replaces the generated notebook and media. Save any existing work separately first. `media-built` checks the new plots and every frame in the new movies.

```powershell
& $ws -script "$project\main.wls" build
& $ws -script "$project\main.wls" media-built
Get-Item "$project\build\lesson.ipynb"
```

> Expect two 96-frame reports and a notebook in this project’s `build` folder. A failed comparison or a missing file must be resolved before opening JupyterLab.

### 5 of 7 | Open JupyterLab and run every cell

#### 12. Start the server

A **server** sends the notebook to your browser. Start it from the same PowerShell window and keep the window open. The launcher connects the local calculator to this particular JupyterLab session.

```powershell
& $ws -script "$project\main.wls" lab
```

Wait for a browser tab. The launcher may hide the address. If no tab opens, press Windows+E for File Explorer. Paste this folder path into its address bar and press Enter.

`%USERPROFILE%\KelvinW04\wolfram-04-equatorial-topology\build\jupyter\runtime`

Open the newest file starting with `jpserver-file-to-run-` in Edge. Windows may hide the `.html` ending. This file grants access to the running server. Keep it private.

Open `lesson.ipynb` from the file list if it did not open automatically. This session starts inside the generated `build` folder. Skip `input.ipynb` and `fresh.ipynb`, which the publisher used while preparing the lesson.

The heading should end in `04-equatorial-topology`. Its opening instructions describe the original Rust project. For this copy keep using the WolframScript commands printed here.

#### 13. Confirm the calculation language

Look for **posim (physical_object)** at the upper right. If necessary, click the name, choose that kernel and wait for **Idle**. If it is missing, shut down this session and start again with the command above. The source uses posim instructions even though WolframScript produced the document.

> Python runs JupyterLab. A Python kernel will reject posim instructions such as `let`. Saved numbers can remain visible even when the wrong kernel is selected.

#### 14. Produce new answers

Use the fresh copy just built for this test. Click inside the notebook. Select **Edit > Clear Outputs of All Cells** and then **File > Save Notebook**. Confirm the old answers disappear. Preserve your own work separately before clearing any results.

Choose **Run > Run All Cells**. A star indicates pending work. Wait until the status returns to **Idle**. On the first run, look for 4 code cells numbered 1 through 4 and 14 replies. Select **File > Save Notebook** and wait for saving to finish.

To run one cell at a time, select it and press **Shift+Enter**. Work in order. To recover from an interruption, choose **Kernel > Restart Kernel and Run All Cells**. Save again.

### 6 of 7 | Check the answers and the illustrations

#### 15. Read the results in order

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

#### 16. Inspect five pictures and play two videos

**Diagrams**  Find the sphere of parameters and its poles. In the second diagram locate both crossings of the horizontal frequency line.

**First graph and colour map**  Find the straight Kelvin branch and the curved Yanai branch. In the map locate the central crest at position 4.

**Map video**  The central Kelvin crest travels east from 4 to 8 in four model time units.

**Second graph and comparison video**  The panels compare Kelvin and Yanai crests at the same frequency. Follow individual crests and compare their directions.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the generated build folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 7 of 7 | Check the saved file and return later

#### 17. Save and shut down

Choose **File > Save Notebook**. Wait for the unsaved indicator to disappear. Select **File > Shut Down** and confirm. Wait for the PowerShell prompt. Closing the browser tab alone leaves the server running.

#### 18. Verify your saved notebook

Run this command at the repository root in the same window. It checks the file you saved, the other 17 generated files and the properties of both videos. It leaves the saved copy unchanged.

```powershell
$check = '.\support\verification\c3-wolfram\Verify.cmake'
& $cm "-DPROJECT=wolfram-04-equatorial-topology" -P $check
if ($LASTEXITCODE) { throw 'Saved lesson check failed' }
```

Expect **PASS wolfram 04-equatorial-topology including the canonical notebook and 192 frames**. Here **canonical** means a consistent way of storing the same notebook content for comparison. Jupyter can split a paragraph into lines or change execution numbers. The lesson text, calculation instructions, answers and kernel must still agree.

Repeat the scientific checks on the generated media if necessary. They test both curves and decode every frame in each eight-second video.

```powershell
& $ws -script "$project\main.wls" media-built
```

#### 19. Open this same saved copy again

In a new ordinary PowerShell window, enter each line. This starts the existing lesson. Repeating the `build` action would replace it.

```powershell
Set-Location "$HOME\KelvinW04"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
$project = '.\wolfram-04-equatorial-topology'
& $ws -script "$project\main.wls" lab
```

#### If a check fails

Confirm the current folder contains the whole repository. If linking fails, use Visual Studio Installer to check the C++ tools and Windows SDK. If a video is missing, verify that `ffmpeg -version` and `ffprobe -version` work. Keep figures, graphs and videos beside the notebook in their folders.

> If answers differ, preserve a copy with **File > Save Notebook As**. Check the kernel, run all cells in order with the original inputs and save. For a research record keep the two Git revisions, program versions, inputs, outputs and the comparison report. Edited inputs do not redraw the published illustrations.

---

## 05 Warming and rainfall with C3

### 1 of 7 | Install the required programs

**Convectively coupled equatorial Kelvin waves in a warming climate.**  How do different assumptions about atmospheric warming change wave speed and rainfall?

**Your file**  `c3-05-warming-climate/build/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust builds the posim calculator. C3 prepares this lesson. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 7 | Prepare a private project copy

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

`$HOME` is your personal folder. Use a new folder named `KelvinC05` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git KelvinC05
Set-Location KelvinC05
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 7 | Prepare JupyterLab and the calculator

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `KelvinC05\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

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

#### 9. Install the project tools

Install the Windows x64 edition of **CMake** in `C:\Program Files\CMake`. CMake follows written rules to build or check files. This procedure used version 4.1.2.

<https://cmake.org/download/>

Use the Windows x64 release of **C3**, the programming language for this project. Extract the complete compiler package into `.c3` under your Windows home folder. The tested version is 0.8.7. Keep `c3c.exe`, `lib` and `c3c_rt` directly inside `.c3`.

<https://github.com/c3lang/c3c/releases>

### 4 of 7 | Compile and link the C3 project

#### 10. Confirm the working folder and the tools

Stay in PowerShell. A variable starting with `$` stores a value for this window. The `&` sign starts the program named by the following path. Run one line at a time. Stop if a command reports an error.

```powershell
Set-Location "$HOME\KelvinC05"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\c3-05-warming-climate'
& $cm --version
& "$HOME\.c3\c3c.exe" --version
Get-Item "$HOME\.c3\lib","$HOME\.c3\c3c_rt"
Get-Item .\.upstream\target\release\posim.exe, .\.venv\Scripts\python.exe
```

Expect the CMake and C3 versions and the listed files or directories. Here `-P` runs a CMake script. The compiler uses its installed library and built-in linker. The following command only builds the program. It requires no Ninja installation.

```powershell
& $cm -P "$project\CMakeLists.txt"
if ($LASTEXITCODE) { throw 'CMake build failed' }
Get-Item "$project\build\kelvin.exe"
```

Expect `kelvin.exe`. The option `-DRUN=` followed by an action instructs CMake to run that action after linking. Put the option before `-P`. A missing option builds only. An empty value starts the program with no arguments.

#### 11. Check the model and create the notebook

`tables` compares five calculated tables. `check` verifies the original saved results. `execute` runs new calculations. `media` checks the original artwork and movies. Require 21 replies and 10 numerical comparisons in the execution report.

```powershell
& $cm '-DRUN=tables' -P "$project\CMakeLists.txt"
& $cm '-DRUN=check' -P "$project\CMakeLists.txt"
& $cm '-DRUN=execute' -P "$project\CMakeLists.txt"
& $cm '-DRUN=media' -P "$project\CMakeLists.txt"
```

The `build` action replaces the generated notebook and media. Save any existing work separately first. `media-built` checks the new plots and every frame in the new movies.

```powershell
& $cm '-DRUN=build' -P "$project\CMakeLists.txt"
& $cm '-DRUN=media-built' -P "$project\CMakeLists.txt"
Get-Item "$project\build\lesson.ipynb"
```

> Expect two 96-frame reports and a notebook in this project’s `build` folder. A failed comparison or a missing file must be resolved before opening JupyterLab.

### 5 of 7 | Open JupyterLab and run every cell

#### 12. Start the server

A **server** sends the notebook to your browser. Start it from the same PowerShell window and keep the window open. The launcher connects the local calculator to this particular JupyterLab session.

```powershell
& $cm '-DRUN=lab' -P "$project\CMakeLists.txt"
```

Wait for a browser tab. The launcher may hide the address. If no tab opens, press Windows+E for File Explorer. Paste this folder path into its address bar and press Enter.

`%USERPROFILE%\KelvinC05\c3-05-warming-climate\build\jupyter\runtime`

Open the newest file starting with `jpserver-file-to-run-` in Edge. Windows may hide the `.html` ending. This file grants access to the running server. Keep it private.

Open `lesson.ipynb` from the file list if it did not open automatically. This session starts inside the generated `build` folder. Skip `input.ipynb` and `fresh.ipynb`, which the publisher used while preparing the lesson.

The heading should end in `05-warming-climate`. Its opening instructions describe the original Rust project. For this copy keep using the C3 commands printed here.

#### 13. Confirm the calculation language

Look for **posim (physical_object)** at the upper right. If necessary, click the name, choose that kernel and wait for **Idle**. If it is missing, shut down this session and start again with the command above. The source uses posim instructions even though C3 produced the document.

> Python runs JupyterLab. A Python kernel will reject posim instructions such as `let`. Saved numbers can remain visible even when the wrong kernel is selected.

#### 14. Produce new answers

Use the fresh copy just built for this test. Click inside the notebook. Select **Edit > Clear Outputs of All Cells** and then **File > Save Notebook**. Confirm the old answers disappear. Preserve your own work separately before clearing any results.

Choose **Run > Run All Cells**. A star indicates pending work. Wait until the status returns to **Idle**. On the first run, look for 3 code cells numbered 1 through 3 and 21 replies. Select **File > Save Notebook** and wait for saving to finish.

To run one cell at a time, select it and press **Shift+Enter**. Work in order. To recover from an interruption, choose **Kernel > Restart Kernel and Run All Cells**. Save again.

### 6 of 7 | Check the answers and the illustrations

#### 15. Read the results in order

Look for **21 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 10 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 5 replies**  Ratio of warm to initial water content under the assumed moisture relation.

`1.26852`

**Cell 2 / 9 replies**  Initial speed and two warm-case speeds in metres per second, then the threshold fractional change in squared dry speed per kelvin.

`15     6.61432     16.1167     0.0503474`

**Cell 3 / 7 replies**  Three peak rainfall departures in millimetres per day, the faster warm-case period in days and the equatorial width in kilometres.

`3.61911     4.59092     3.21364     4.30884     837.095`

> The two warm speeds describe alternative assumptions. Neither is a forecast for a particular year.

#### 16. Inspect five pictures and play two videos

**Diagrams**  Locate winds converging into a region. Then follow the subtraction of the heating contribution from the squared dry speed.

**First graph and colour map**  Two calculated speeds begin together and separate as warming increases. Identify the wetter regions on the map.

**Map video**  The two wet regions travel east. The pattern repeats after 4.309 simulated days.

**Second graph and comparison video**  Compare rainfall departures for two dry-speed assumptions, with wind amplitude and moisture held equal between panels.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the generated build folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 7 of 7 | Check the saved file and return later

#### 17. Save and shut down

Choose **File > Save Notebook**. Wait for the unsaved indicator to disappear. Select **File > Shut Down** and confirm. Wait for the PowerShell prompt. Closing the browser tab alone leaves the server running.

#### 18. Verify your saved notebook

Run this command at the repository root in the same window. It checks the file you saved, the other 17 generated files and the properties of both videos. It leaves the saved copy unchanged.

```powershell
$check = '.\support\verification\c3-wolfram\Verify.cmake'
& $cm "-DPROJECT=c3-05-warming-climate" -P $check
if ($LASTEXITCODE) { throw 'Saved lesson check failed' }
```

Expect **PASS c3 05-warming-climate including the canonical notebook and 192 frames**. Here **canonical** means a consistent way of storing the same notebook content for comparison. Jupyter can split a paragraph into lines or change execution numbers. The lesson text, calculation instructions, answers and kernel must still agree.

Repeat the scientific checks on the generated media if necessary. They test both curves and decode every frame in each eight-second video.

```powershell
& $cm '-DRUN=media-built' -P "$project\CMakeLists.txt"
```

#### 19. Open this same saved copy again

In a new ordinary PowerShell window, enter each line. This starts the existing lesson. Repeating the `build` action would replace it.

```powershell
Set-Location "$HOME\KelvinC05"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\c3-05-warming-climate'
& $cm '-DRUN=lab' -P "$project\CMakeLists.txt"
```

#### If a check fails

Confirm the current folder contains the whole repository. If linking fails, use Visual Studio Installer to check the C++ tools and Windows SDK. If a video is missing, verify that `ffmpeg -version` and `ffprobe -version` work. Keep figures, graphs and videos beside the notebook in their folders.

> If answers differ, preserve a copy with **File > Save Notebook As**. Check the kernel, run all cells in order with the original inputs and save. For a research record keep the two Git revisions, program versions, inputs, outputs and the comparison report. Edited inputs do not redraw the published illustrations.

---

## 05 Warming and rainfall with WolframScript

### 1 of 7 | Install the required programs

**Convectively coupled equatorial Kelvin waves in a warming climate.**  How do different assumptions about atmospheric warming change wave speed and rainfall?

**Your file**  `wolfram-05-warming-climate/build/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust builds the posim calculator. WolframScript prepares this lesson. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 7 | Prepare a private project copy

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

`$HOME` is your personal folder. Use a new folder named `KelvinW05` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git KelvinW05
Set-Location KelvinW05
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 7 | Prepare JupyterLab and the calculator

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `KelvinW05\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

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

#### 9. Install the project tools

Install the Windows x64 edition of **CMake** in `C:\Program Files\CMake`. CMake follows written rules to build or check files. This procedure used version 4.1.2.

<https://cmake.org/download/>

Install **Wolfram** for Windows with the local engine and WolframScript. Use the installer from your licensed Wolfram account. Start the desktop program and complete activation. This procedure used version 15.0.1. WolframScript runs the project locally.

<https://account.wolfram.com/>

### 4 of 7 | Run the Wolfram Language project

#### 10. Confirm the working folder and the tools

Stay in PowerShell. A variable starting with `$` stores a value for this window. The `&` sign starts the program named by the following path. Run one line at a time. Stop if a command reports an error.

```powershell
Set-Location "$HOME\KelvinW05"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\wolfram-05-warming-climate'
& $cm --version
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
& $ws -local -code '$Version'
Get-Item .\.upstream\target\release\posim.exe, .\.venv\Scripts\python.exe
```

Expect the CMake and Windows Wolfram versions and both files. If Wolfram requests activation, finish it before continuing. The `-script` option starts the local program in `main.wls`. Its next argument selects the action. Keep the relative script path shown below. An absolute script path containing a space can make WolframScript print Get::noopen and still return zero. Stop if that message appears. The script needs no separate compilation. CMake checks the saved notebook.

#### 11. Check the model and create the notebook

`tables` compares five calculated tables. `check` verifies the original saved results. `execute` runs new calculations. `media` checks the original artwork and movies. Require 21 replies and 10 numerical comparisons in the execution report.

```powershell
& $ws -script "$project\main.wls" tables
& $ws -script "$project\main.wls" check
& $ws -script "$project\main.wls" execute
& $ws -script "$project\main.wls" media
```

The `build` action replaces the generated notebook and media. Save any existing work separately first. `media-built` checks the new plots and every frame in the new movies.

```powershell
& $ws -script "$project\main.wls" build
& $ws -script "$project\main.wls" media-built
Get-Item "$project\build\lesson.ipynb"
```

> Expect two 96-frame reports and a notebook in this project’s `build` folder. A failed comparison or a missing file must be resolved before opening JupyterLab.

### 5 of 7 | Open JupyterLab and run every cell

#### 12. Start the server

A **server** sends the notebook to your browser. Start it from the same PowerShell window and keep the window open. The launcher connects the local calculator to this particular JupyterLab session.

```powershell
& $ws -script "$project\main.wls" lab
```

Wait for a browser tab. The launcher may hide the address. If no tab opens, press Windows+E for File Explorer. Paste this folder path into its address bar and press Enter.

`%USERPROFILE%\KelvinW05\wolfram-05-warming-climate\build\jupyter\runtime`

Open the newest file starting with `jpserver-file-to-run-` in Edge. Windows may hide the `.html` ending. This file grants access to the running server. Keep it private.

Open `lesson.ipynb` from the file list if it did not open automatically. This session starts inside the generated `build` folder. Skip `input.ipynb` and `fresh.ipynb`, which the publisher used while preparing the lesson.

The heading should end in `05-warming-climate`. Its opening instructions describe the original Rust project. For this copy keep using the WolframScript commands printed here.

#### 13. Confirm the calculation language

Look for **posim (physical_object)** at the upper right. If necessary, click the name, choose that kernel and wait for **Idle**. If it is missing, shut down this session and start again with the command above. The source uses posim instructions even though WolframScript produced the document.

> Python runs JupyterLab. A Python kernel will reject posim instructions such as `let`. Saved numbers can remain visible even when the wrong kernel is selected.

#### 14. Produce new answers

Use the fresh copy just built for this test. Click inside the notebook. Select **Edit > Clear Outputs of All Cells** and then **File > Save Notebook**. Confirm the old answers disappear. Preserve your own work separately before clearing any results.

Choose **Run > Run All Cells**. A star indicates pending work. Wait until the status returns to **Idle**. On the first run, look for 3 code cells numbered 1 through 3 and 21 replies. Select **File > Save Notebook** and wait for saving to finish.

To run one cell at a time, select it and press **Shift+Enter**. Work in order. To recover from an interruption, choose **Kernel > Restart Kernel and Run All Cells**. Save again.

### 6 of 7 | Check the answers and the illustrations

#### 15. Read the results in order

Look for **21 replies** across 3 code cells. `let` stores a value and `def` defines a function. Messages ending in `set` or containing `defined` confirm these operations. They count as replies. The 10 numbers below omit those messages and are rounded to six significant digits. For example, the ending `e-05` means multiply by 0.00001.

**Cell 1 / 5 replies**  Ratio of warm to initial water content under the assumed moisture relation.

`1.26852`

**Cell 2 / 9 replies**  Initial speed and two warm-case speeds in metres per second, then the threshold fractional change in squared dry speed per kelvin.

`15     6.61432     16.1167     0.0503474`

**Cell 3 / 7 replies**  Three peak rainfall departures in millimetres per day, the faster warm-case period in days and the equatorial width in kilometres.

`3.61911     4.59092     3.21364     4.30884     837.095`

> The two warm speeds describe alternative assumptions. Neither is a forecast for a particular year.

#### 16. Inspect five pictures and play two videos

**Diagrams**  Locate winds converging into a region. Then follow the subtraction of the heating contribution from the squared dry speed.

**First graph and colour map**  Two calculated speeds begin together and separate as warming increases. Identify the wetter regions on the map.

**Map video**  The two wet regions travel east. The pattern repeats after 4.309 simulated days.

**Second graph and comparison video**  Compare rainfall departures for two dry-speed assumptions, with wind amplitude and moisture held equal between panels.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the generated build folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 7 of 7 | Check the saved file and return later

#### 17. Save and shut down

Choose **File > Save Notebook**. Wait for the unsaved indicator to disappear. Select **File > Shut Down** and confirm. Wait for the PowerShell prompt. Closing the browser tab alone leaves the server running.

#### 18. Verify your saved notebook

Run this command at the repository root in the same window. It checks the file you saved, the other 17 generated files and the properties of both videos. It leaves the saved copy unchanged.

```powershell
$check = '.\support\verification\c3-wolfram\Verify.cmake'
& $cm "-DPROJECT=wolfram-05-warming-climate" -P $check
if ($LASTEXITCODE) { throw 'Saved lesson check failed' }
```

Expect **PASS wolfram 05-warming-climate including the canonical notebook and 192 frames**. Here **canonical** means a consistent way of storing the same notebook content for comparison. Jupyter can split a paragraph into lines or change execution numbers. The lesson text, calculation instructions, answers and kernel must still agree.

Repeat the scientific checks on the generated media if necessary. They test both curves and decode every frame in each eight-second video.

```powershell
& $ws -script "$project\main.wls" media-built
```

#### 19. Open this same saved copy again

In a new ordinary PowerShell window, enter each line. This starts the existing lesson. Repeating the `build` action would replace it.

```powershell
Set-Location "$HOME\KelvinW05"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
$project = '.\wolfram-05-warming-climate'
& $ws -script "$project\main.wls" lab
```

#### If a check fails

Confirm the current folder contains the whole repository. If linking fails, use Visual Studio Installer to check the C++ tools and Windows SDK. If a video is missing, verify that `ffmpeg -version` and `ffprobe -version` work. Keep figures, graphs and videos beside the notebook in their folders.

> If answers differ, preserve a copy with **File > Save Notebook As**. Check the kernel, run all cells in order with the original inputs and save. For a research record keep the two Git revisions, program versions, inputs, outputs and the comparison report. Edited inputs do not redraw the published illustrations.

---

## 06 Fjords and lakes with C3

### 1 of 7 | Install the required programs

**Internal Kelvin waves, mean currents and mixing in fjords and lakes.**  How much of a wave's energy is lost along a shore, and what can that imply for currents and mixing?

**Your file**  `c3-06-fjords-lakes/build/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust builds the posim calculator. C3 prepares this lesson. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 7 | Prepare a private project copy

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

`$HOME` is your personal folder. Use a new folder named `KelvinC06` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git KelvinC06
Set-Location KelvinC06
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 7 | Prepare JupyterLab and the calculator

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `KelvinC06\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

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

#### 9. Install the project tools

Install the Windows x64 edition of **CMake** in `C:\Program Files\CMake`. CMake follows written rules to build or check files. This procedure used version 4.1.2.

<https://cmake.org/download/>

Use the Windows x64 release of **C3**, the programming language for this project. Extract the complete compiler package into `.c3` under your Windows home folder. The tested version is 0.8.7. Keep `c3c.exe`, `lib` and `c3c_rt` directly inside `.c3`.

<https://github.com/c3lang/c3c/releases>

### 4 of 7 | Compile and link the C3 project

#### 10. Confirm the working folder and the tools

Stay in PowerShell. A variable starting with `$` stores a value for this window. The `&` sign starts the program named by the following path. Run one line at a time. Stop if a command reports an error.

```powershell
Set-Location "$HOME\KelvinC06"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\c3-06-fjords-lakes'
& $cm --version
& "$HOME\.c3\c3c.exe" --version
Get-Item "$HOME\.c3\lib","$HOME\.c3\c3c_rt"
Get-Item .\.upstream\target\release\posim.exe, .\.venv\Scripts\python.exe
```

Expect the CMake and C3 versions and the listed files or directories. Here `-P` runs a CMake script. The compiler uses its installed library and built-in linker. The following command only builds the program. It requires no Ninja installation.

```powershell
& $cm -P "$project\CMakeLists.txt"
if ($LASTEXITCODE) { throw 'CMake build failed' }
Get-Item "$project\build\kelvin.exe"
```

Expect `kelvin.exe`. The option `-DRUN=` followed by an action instructs CMake to run that action after linking. Put the option before `-P`. A missing option builds only. An empty value starts the program with no arguments.

#### 11. Check the model and create the notebook

`tables` compares five calculated tables. `check` verifies the original saved results. `execute` runs new calculations. `media` checks the original artwork and movies. Require 33 replies and 16 numerical comparisons in the execution report.

```powershell
& $cm '-DRUN=tables' -P "$project\CMakeLists.txt"
& $cm '-DRUN=check' -P "$project\CMakeLists.txt"
& $cm '-DRUN=execute' -P "$project\CMakeLists.txt"
& $cm '-DRUN=media' -P "$project\CMakeLists.txt"
```

The `build` action replaces the generated notebook and media. Save any existing work separately first. `media-built` checks the new plots and every frame in the new movies.

```powershell
& $cm '-DRUN=build' -P "$project\CMakeLists.txt"
& $cm '-DRUN=media-built' -P "$project\CMakeLists.txt"
Get-Item "$project\build\lesson.ipynb"
```

> Expect two 96-frame reports and a notebook in this project’s `build` folder. A failed comparison or a missing file must be resolved before opening JupyterLab.

### 5 of 7 | Open JupyterLab and run every cell

#### 12. Start the server

A **server** sends the notebook to your browser. Start it from the same PowerShell window and keep the window open. The launcher connects the local calculator to this particular JupyterLab session.

```powershell
& $cm '-DRUN=lab' -P "$project\CMakeLists.txt"
```

Wait for a browser tab. The launcher may hide the address. If no tab opens, press Windows+E for File Explorer. Paste this folder path into its address bar and press Enter.

`%USERPROFILE%\KelvinC06\c3-06-fjords-lakes\build\jupyter\runtime`

Open the newest file starting with `jpserver-file-to-run-` in Edge. Windows may hide the `.html` ending. This file grants access to the running server. Keep it private.

Open `lesson.ipynb` from the file list if it did not open automatically. This session starts inside the generated `build` folder. Skip `input.ipynb` and `fresh.ipynb`, which the publisher used while preparing the lesson.

The heading should end in `06-fjords-lakes`. Its opening instructions describe the original Rust project. For this copy keep using the C3 commands printed here.

#### 13. Confirm the calculation language

Look for **posim (physical_object)** at the upper right. If necessary, click the name, choose that kernel and wait for **Idle**. If it is missing, shut down this session and start again with the command above. The source uses posim instructions even though C3 produced the document.

> Python runs JupyterLab. A Python kernel will reject posim instructions such as `let`. Saved numbers can remain visible even when the wrong kernel is selected.

#### 14. Produce new answers

Use the fresh copy just built for this test. Click inside the notebook. Select **Edit > Clear Outputs of All Cells** and then **File > Save Notebook**. Confirm the old answers disappear. Preserve your own work separately before clearing any results.

Choose **Run > Run All Cells**. A star indicates pending work. Wait until the status returns to **Idle**. On the first run, look for 4 code cells numbered 1 through 4 and 33 replies. Select **File > Save Notebook** and wait for saving to finish.

To run one cell at a time, select it and press **Shift+Enter**. Work in order. To recover from an interruption, choose **Kernel > Restart Kernel and Run All Cells**. Save again.

### 6 of 7 | Check the answers and the illustrations

#### 15. Read the results in order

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

#### 16. Inspect five pictures and play two videos

**Diagrams**  Identify the shorelines in both basins. Trace the division of incoming wave power between the current and other losses.

**First graph and colour map**  Both currents decrease along the shore. Identify the stronger fjord current and the red band in the map.

**Map video**  The red band travels inland and weakens over a simulated 12-hour cycle.

**Second graph and comparison video**  Compare the downward displacement relative to its source value. Watch the lake wave approach the source again.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the generated build folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 7 of 7 | Check the saved file and return later

#### 17. Save and shut down

Choose **File > Save Notebook**. Wait for the unsaved indicator to disappear. Select **File > Shut Down** and confirm. Wait for the PowerShell prompt. Closing the browser tab alone leaves the server running.

#### 18. Verify your saved notebook

Run this command at the repository root in the same window. It checks the file you saved, the other 17 generated files and the properties of both videos. It leaves the saved copy unchanged.

```powershell
$check = '.\support\verification\c3-wolfram\Verify.cmake'
& $cm "-DPROJECT=c3-06-fjords-lakes" -P $check
if ($LASTEXITCODE) { throw 'Saved lesson check failed' }
```

Expect **PASS c3 06-fjords-lakes including the canonical notebook and 192 frames**. Here **canonical** means a consistent way of storing the same notebook content for comparison. Jupyter can split a paragraph into lines or change execution numbers. The lesson text, calculation instructions, answers and kernel must still agree.

Repeat the scientific checks on the generated media if necessary. They test both curves and decode every frame in each eight-second video.

```powershell
& $cm '-DRUN=media-built' -P "$project\CMakeLists.txt"
```

#### 19. Open this same saved copy again

In a new ordinary PowerShell window, enter each line. This starts the existing lesson. Repeating the `build` action would replace it.

```powershell
Set-Location "$HOME\KelvinC06"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\c3-06-fjords-lakes'
& $cm '-DRUN=lab' -P "$project\CMakeLists.txt"
```

#### If a check fails

Confirm the current folder contains the whole repository. If linking fails, use Visual Studio Installer to check the C++ tools and Windows SDK. If a video is missing, verify that `ffmpeg -version` and `ffprobe -version` work. Keep figures, graphs and videos beside the notebook in their folders.

> If answers differ, preserve a copy with **File > Save Notebook As**. Check the kernel, run all cells in order with the original inputs and save. For a research record keep the two Git revisions, program versions, inputs, outputs and the comparison report. Edited inputs do not redraw the published illustrations.

---

## 06 Fjords and lakes with WolframScript

### 1 of 7 | Install the required programs

**Internal Kelvin waves, mean currents and mixing in fjords and lakes.**  How much of a wave's energy is lost along a shore, and what can that imply for currents and mixing?

**Your file**  `wolfram-06-fjords-lakes/build/lesson.ipynb`. A notebook is a document divided into blocks called **cells**. JupyterLab shows the notebook in a browser. A **kernel** sends the instructions in a code cell to a calculator. Here the calculator is **posim**, part of rustSolveIt. Python runs JupyterLab and the connection to posim.

#### 1. Check the computer

Use an internet connection and an account allowed to install software. Open **Start > Settings > System > About**. Under **System type** require 64-bit Windows 11 on an x64 processor from Intel or AMD. Keep Microsoft Edge available to play the videos.

#### 2. Install Git and the Microsoft build tools

Git downloads projects and their revision history. Open the address below in Edge. Download Git for Windows, x64 Setup. Run the installer. Confirm the publisher and keep the defaults, including Git from the command line. Wait for Finish before closing it.

<https://git-scm.com/download/win>

A **compiler** translates program text into machine instructions. A **linker** combines the compiled parts into a runnable program. Use the address below, select **Download Build Tools**, open the installer and allow it to start. Choose **Desktop development with C++**. Keep the recommended components, including Microsoft Visual C++ (MSVC) tools for x64/x86 and a Windows software development kit (SDK). These supply the linker and files needed to build Windows programs. Select **Install**, wait for completion and restart if requested.

<https://visualstudio.microsoft.com/visual-cpp-build-tools/>

#### 3. Install Rust and Python

Rust builds the posim calculator. WolframScript prepares this lesson. From the first address below download the x64 Windows installer **rustup-init.exe**. Run it as your ordinary user. Choose the default installation. If it reports missing Microsoft tools, finish their installation before continuing. **rustup** manages Rust versions. **Cargo** builds and tests Rust programs.

<https://rustup.rs/>

At the next address choose **Python install manager** for Windows. Open the downloaded installer file ending in `.msix`, choose **Install** and finish the prompts. If Windows cannot open the package, install or update Microsoft's **App Installer** in Microsoft Store and try again.

<https://www.python.org/downloads/windows/>

> If an installer says a product is installed, keep it and check its version below. You do not need to remove a working installation.

### 2 of 7 | Prepare a private project copy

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

`$HOME` is your personal folder. Use a new folder named `KelvinW06` so that your other notebooks stay separate. If it already exists, choose a fresh name and substitute it everywhere in this procedure. Git calls this download a **clone**.

```powershell
Set-Location "$HOME"
git clone --branch main https://github.com/once-ere/kelvin-wave.git KelvinW06
Set-Location KelvinW06
git rev-parse HEAD
```

Record the long identifier. It identifies the exact project revision for your experiment. Keep all numbered folders and the shared `support` folder together.

#### 6. Check the processor before using the calculator

The Windows calculator needs fused multiply-add, a processor operation that multiplies and adds with one rounding. The first line compiles a small Rust test. The second runs it. Stop if it prints `false`. Use a processor that prints `true`.

```powershell
'fn main(){println!("{}",std::is_x86_feature_detected!("fma"))}' | rustc - -o fma.exe
.\fma.exe
```

### 3 of 7 | Prepare JupyterLab and the calculator

#### 7. Install JupyterLab for this copy

A **virtual environment** keeps Python packages in a private folder named `.venv`. The second command selects it for this window. Keep it open until shutdown. Check that the printed Python location includes `KelvinW06\.venv`. The package installer, pip, adds JupyterLab, the kernel support package and the notebook execution tool.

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

#### 9. Install the project tools

Install the Windows x64 edition of **CMake** in `C:\Program Files\CMake`. CMake follows written rules to build or check files. This procedure used version 4.1.2.

<https://cmake.org/download/>

Install **Wolfram** for Windows with the local engine and WolframScript. Use the installer from your licensed Wolfram account. Start the desktop program and complete activation. This procedure used version 15.0.1. WolframScript runs the project locally.

<https://account.wolfram.com/>

### 4 of 7 | Run the Wolfram Language project

#### 10. Confirm the working folder and the tools

Stay in PowerShell. A variable starting with `$` stores a value for this window. The `&` sign starts the program named by the following path. Run one line at a time. Stop if a command reports an error.

```powershell
Set-Location "$HOME\KelvinW06"
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '.\wolfram-06-fjords-lakes'
& $cm --version
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
& $ws -local -code '$Version'
Get-Item .\.upstream\target\release\posim.exe, .\.venv\Scripts\python.exe
```

Expect the CMake and Windows Wolfram versions and both files. If Wolfram requests activation, finish it before continuing. The `-script` option starts the local program in `main.wls`. Its next argument selects the action. Keep the relative script path shown below. An absolute script path containing a space can make WolframScript print Get::noopen and still return zero. Stop if that message appears. The script needs no separate compilation. CMake checks the saved notebook.

#### 11. Check the model and create the notebook

`tables` compares five calculated tables. `check` verifies the original saved results. `execute` runs new calculations. `media` checks the original artwork and movies. Require 33 replies and 16 numerical comparisons in the execution report.

```powershell
& $ws -script "$project\main.wls" tables
& $ws -script "$project\main.wls" check
& $ws -script "$project\main.wls" execute
& $ws -script "$project\main.wls" media
```

The `build` action replaces the generated notebook and media. Save any existing work separately first. `media-built` checks the new plots and every frame in the new movies.

```powershell
& $ws -script "$project\main.wls" build
& $ws -script "$project\main.wls" media-built
Get-Item "$project\build\lesson.ipynb"
```

> Expect two 96-frame reports and a notebook in this project’s `build` folder. A failed comparison or a missing file must be resolved before opening JupyterLab.

### 5 of 7 | Open JupyterLab and run every cell

#### 12. Start the server

A **server** sends the notebook to your browser. Start it from the same PowerShell window and keep the window open. The launcher connects the local calculator to this particular JupyterLab session.

```powershell
& $ws -script "$project\main.wls" lab
```

Wait for a browser tab. The launcher may hide the address. If no tab opens, press Windows+E for File Explorer. Paste this folder path into its address bar and press Enter.

`%USERPROFILE%\KelvinW06\wolfram-06-fjords-lakes\build\jupyter\runtime`

Open the newest file starting with `jpserver-file-to-run-` in Edge. Windows may hide the `.html` ending. This file grants access to the running server. Keep it private.

Open `lesson.ipynb` from the file list if it did not open automatically. This session starts inside the generated `build` folder. Skip `input.ipynb` and `fresh.ipynb`, which the publisher used while preparing the lesson.

The heading should end in `06-fjords-lakes`. Its opening instructions describe the original Rust project. For this copy keep using the WolframScript commands printed here.

#### 13. Confirm the calculation language

Look for **posim (physical_object)** at the upper right. If necessary, click the name, choose that kernel and wait for **Idle**. If it is missing, shut down this session and start again with the command above. The source uses posim instructions even though WolframScript produced the document.

> Python runs JupyterLab. A Python kernel will reject posim instructions such as `let`. Saved numbers can remain visible even when the wrong kernel is selected.

#### 14. Produce new answers

Use the fresh copy just built for this test. Click inside the notebook. Select **Edit > Clear Outputs of All Cells** and then **File > Save Notebook**. Confirm the old answers disappear. Preserve your own work separately before clearing any results.

Choose **Run > Run All Cells**. A star indicates pending work. Wait until the status returns to **Idle**. On the first run, look for 4 code cells numbered 1 through 4 and 33 replies. Select **File > Save Notebook** and wait for saving to finish.

To run one cell at a time, select it and press **Shift+Enter**. Work in order. To recover from an interruption, choose **Kernel > Restart Kernel and Run All Cells**. Save again.

### 6 of 7 | Check the answers and the illustrations

#### 15. Read the results in order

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

#### 16. Inspect five pictures and play two videos

**Diagrams**  Identify the shorelines in both basins. Trace the division of incoming wave power between the current and other losses.

**First graph and colour map**  Both currents decrease along the shore. Identify the stronger fjord current and the red band in the map.

**Map video**  The red band travels inland and weakens over a simulated 12-hour cycle.

**Second graph and comparison video**  Compare the downward displacement relative to its source value. Watch the lake wave approach the source again.

Press the triangle on each player. Let each run from 0:00 to 0:08. The time printed inside each picture belongs to the model. If a player is blank, open the two files below directly in Edge from File Explorer. The paths start in the generated build folder.

```text
videos/wave.webm
videos/profiles.webm
```

For a missing image, look in `figures` for `geometry.png`, `balance.png` and `field.png` and in `graphs` for `comparison.png` and `profiles.png`. Moving just the notebook breaks the paths to these files.

Students can start with **High-school treatment**. For the mathematical assumptions, derivations and limits, read **Expert treatment**. Both lead to the same **Worked calculations**.

### 7 of 7 | Check the saved file and return later

#### 17. Save and shut down

Choose **File > Save Notebook**. Wait for the unsaved indicator to disappear. Select **File > Shut Down** and confirm. Wait for the PowerShell prompt. Closing the browser tab alone leaves the server running.

#### 18. Verify your saved notebook

Run this command at the repository root in the same window. It checks the file you saved, the other 17 generated files and the properties of both videos. It leaves the saved copy unchanged.

```powershell
$check = '.\support\verification\c3-wolfram\Verify.cmake'
& $cm "-DPROJECT=wolfram-06-fjords-lakes" -P $check
if ($LASTEXITCODE) { throw 'Saved lesson check failed' }
```

Expect **PASS wolfram 06-fjords-lakes including the canonical notebook and 192 frames**. Here **canonical** means a consistent way of storing the same notebook content for comparison. Jupyter can split a paragraph into lines or change execution numbers. The lesson text, calculation instructions, answers and kernel must still agree.

Repeat the scientific checks on the generated media if necessary. They test both curves and decode every frame in each eight-second video.

```powershell
& $ws -script "$project\main.wls" media-built
```

#### 19. Open this same saved copy again

In a new ordinary PowerShell window, enter each line. This starts the existing lesson. Repeating the `build` action would replace it.

```powershell
Set-Location "$HOME\KelvinW06"
$env:Path = "$PWD\.venv\Scripts;$env:Path"
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
$project = '.\wolfram-06-fjords-lakes'
& $ws -script "$project\main.wls" lab
```

#### If a check fails

Confirm the current folder contains the whole repository. If linking fails, use Visual Studio Installer to check the C++ tools and Windows SDK. If a video is missing, verify that `ffmpeg -version` and `ffprobe -version` work. Keep figures, graphs and videos beside the notebook in their folders.

> If answers differ, preserve a copy with **File > Save Notebook As**. Check the kernel, run all cells in order with the original inputs and save. For a research record keep the two Git revisions, program versions, inputs, outputs and the comparison report. Edited inputs do not redraw the published illustrations.
