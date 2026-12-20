# Run all 18 Kelvin wave notebooks on a Mac or on Linux

Start here with an **Apple silicon Mac** or an **Intel or AMD computer running 64-bit Ubuntu Linux**. There are six lessons. Each comes in three editions, published with Rust, C3 and WolframScript. You will build seven programs, check the answers and open the edition you choose.

A **notebook** is a page containing explanations, calculations, pictures and two videos. Each block on the page is a **cell**. JupyterLab is the program that shows the notebook in your browser. A **kernel** connects a code cell to the program that evaluates it. Here that program is **posim**, the calculator in rustSolveIt. Python runs JupyterLab and the connection to posim. Rust runs the calculations.

A **port** makes a project work on another operating system. Both ports use the same six lesson folders. Inside each numbered folder the `rust` project has source in `src`, tests in `tests` and compiled files in `target`. The `c3` and `wolframscript` folders each contain a complete published notebook, data and media. A **compiler** translates source code into instructions for your processor. A **linker** joins those instructions and the libraries they need into a program. **Cargo** is the Rust tool that runs these steps and the tests.

The [JupyterLab test report](verification/native-9dce15e/README.md) shows all 18 notebooks on Apple silicon, Ubuntu 24.04 and Ubuntu 26.04. It includes pictures of the diagrams, graphs and video playback for each lesson.

The [first-install report](verification/first-install-66c79bf/README.md) documents two new Ubuntu systems without developer tools. Its Apple silicon results cover a reinstallation on a Mac that came with developer tools.

## 1. Choose your computer

To test a first installation without changing your M5 Mac’s development tools, follow the [self-contained macOS virtual machine guide](m5-mac/README.md) instead of running the commands below on your usual desktop. Inside a new guest the [installer and automatic test](m5-mac/AUTOMATIC.md) can rebuild the six C3 projects with CMake, run six locally activated WolframScript publishers and test all 18 notebooks.

If you are checking what a new computer needs before anything has been installed, use the [first installation checklist](clean-install/README.md) before step 2. You can skip that checklist when you simply want to study the lessons.

Open **Terminal**, the app where you type commands. On a Mac press **Command+Space**, type **Terminal** and press Return. On Ubuntu Desktop press **Ctrl+Alt+T**. Paste one command at a time and press Return. Wait until the prompt, the place where you can type the next command, reappears. Stop on an error. Keep this window open. You need internet access for downloads and a browser for the lessons.

```sh
uname -sm
```

| Result | Where to go | Calculator downloaded by the setup script |
|---|---|---|
| `Darwin arm64` | [Mac](#2a-mac) | [rustSolveIt for Apple silicon](https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0/tree/f656982a9eed262f5d99a7dba1753f3f19171f87) |
| `Linux x86_64` | [Ubuntu](#2b-ubuntu) | [rustSolveIt for Linux](https://github.com/once-ere/rustSolveIt_linux_SUNDIALS_7_8_0/tree/c5eb83d9e27a7b3c7fc98823a87686e001121b2c) |

**Darwin** is the system name macOS reports. The second word describes the processor type. On an M-series Mac showing `x86_64`, quit Terminal, select it in Finder, press **Command+I** and clear **Open using Rosetta** if present. Rosetta runs Intel programs on an Apple chip. Reopen Terminal and check again. Stop if your result is outside the table. This guide covers native Apple silicon and Ubuntu on x86-64. It makes no claim about Intel Macs, Linux on Arm or other Linux distributions.

## 2A. Mac

1. Install Apple's [Command Line Tools](https://developer.apple.com/documentation/xcode/installing-the-command-line-tools). They provide Git, which downloads versioned projects, and the linker. If Terminal says they are already installed, continue. Otherwise finish the installer before the next command.

```sh
xcode-select --install
```

On a new Mac the command opens a window. Select **Install** and read the terms. If you accept them, let the download and installation finish and select **Done**. A message saying that installation was requested only means the request was sent. Wait for completion before proceeding.

2. Check that the first command below prints a directory and the second prints a version.

```sh
xcode-select -p
git --version
```

With only the Command Line Tools installed, the first command should print `/Library/Developer/CommandLineTools`. If you already use the full Xcode application, the path may end in `Xcode.app/Contents/Developer`.

3. **Homebrew** installs programs on your Mac. If you do not have it, follow the [official installation page](https://docs.brew.sh/Installation). The Apple silicon package installer is an option there. Complete its setup and reopen Terminal. The first line below makes the programs in its standard installation directory available in this window. Install [Python 3.13](https://formulae.brew.sh/formula/python@3.13) and [FFmpeg](https://formulae.brew.sh/formula/ffmpeg), which reads the stored movie frames for checking.

```sh
eval "$(/opt/homebrew/bin/brew shellenv)"
brew install python@3.13 ffmpeg
python3.13 --version
ffmpeg -version
```

Go to [step 3](#3-install-rust).

## 2B. Ubuntu

Use Ubuntu 24.04 or 26.04 on x86-64. **APT** is the Ubuntu program that installs packages. **sudo** requests administrator permission for this command. Use your own password if prompted. No characters appear as you type. The first command refreshes the package list. The second installs Git, download tools, a linker, [Python and its environment tools](https://documentation.ubuntu.com/ubuntu-for-developers/howto/python-setup/), the FFmpeg video decoder and a font for drawing labels.

```sh
sudo apt update
sudo apt install build-essential ca-certificates curl git python3 python3-venv python3-pip ffmpeg fonts-liberation
git --version
python3 --version
ffmpeg -version
```

Confirm the package list if asked. Each of the last three commands should print a version. A machine without a desktop can run the automatic tests. Use a desktop and a browser for the visual checks.

## 3. Install Rust

**rustup** installs and selects versions of Rust. If `rustup --version` already prints a version, skip the first command. This is the [Rust project's installer](https://rust-lang.org/tools/install/). It downloads and runs a script. Review the source at the linked site if you wish, then accept the standard installation when prompted. Run these commands as your regular account.

```sh
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
rustup toolchain install stable --profile minimal
export RUSTUP_TOOLCHAIN=stable
rustc -vV
cargo --version
```

The dot followed by a space loads settings into this Terminal window. `$HOME` is your personal folder. `export` makes a setting available to commands you start here. In the output from `rustc`, the compiler, find **host**. Expect `aarch64-apple-darwin` on a Mac or `x86_64-unknown-linux-gnu` on Ubuntu.

## 4. Get the project and set up Python

A **clone** is your local copy of a Git repository. Start in your personal folder. Use a new directory. If `kelvin-wave` already exists, see [Troubleshooting](#troubleshooting) before continuing.

```sh
cd "$HOME"
git clone https://github.com/once-ere/kelvin-wave.git
cd kelvin-wave
pwd
```

`cd` changes folders. `pwd` prints the current location. It should end with `/kelvin-wave`. This is the **project root**, the folder containing all six lesson folders, `support` and `ports`.

A **virtual environment** is a private folder of Python tools for this project. Use just **one** of these commands to make it. A name beginning with a dot is normally hidden.

**Mac**

```sh
python3.13 -m venv .venv
```

**Ubuntu**

```sh
python3 -m venv .venv
```

**Both systems** now activate that folder. **pip** installs Python packages. The [JupyterLab installation guide](https://jupyterlab.readthedocs.io/en/stable/getting_started/installation.html) describes this installation method. `ipykernel` supplies the kernel machinery. `nbconvert` runs a notebook automatically for comparison with the saved answers.

```sh
. .venv/bin/activate
command -v python3
python3 -m pip install jupyterlab ipykernel nbconvert
python3 -m pip check
```

The path should end in `/kelvin-wave/.venv/bin/python3`. The last line should say **No broken requirements found**. Keep the environment active until you finish.

## 5. Build and test

**Bash** is a program that reads a sequence of terminal commands from a file. Run these two files from the project root. You can read [the engine setup](engine.sh) and [the test commands](verify.sh) first.

```sh
bash ports/engine.sh
bash ports/verify.sh rust
bash ports/verify.sh c3
bash ports/verify.sh wolframscript
```

The first script chooses the repository in step 1. It downloads the necessary files into `.upstream`, checks the exact recorded Git revision and compiles the calculator. Look for **Engine ready in .upstream/target/release/posim**. The second script builds each lesson and runs tests. A first build takes longer because all six projects have separate output folders. Let it finish. The three calls to `verify.sh` select one edition at a time. Each call should end with **PASS** and the name of the edition. Without an edition name, the script checks Rust. A line about zero tests can refer to a single program file.

The **publisher** is the program that created the notebook and its pictures. All three editions contain posim code cells. The Mac and Linux commands build a native calculator and a Rust program for each subject. The subject program opens the edition in the current folder and independently checks its results. Running the published C3 and WolframScript editions requires neither a C3 compiler nor a Wolfram license. To regenerate both editions from source, use the [Apple silicon guest installer](m5-mac/AUTOMATIC.md) or the [Windows publishing guide](../C3-WOLFRAM.md).

* `check` compares the calculator's terminal output with the saved lesson and the independent Rust model. It also checks the project files.
* `execute` runs the cells through a new Jupyter kernel and checks the answers.
* `media` checks the original graph and map, the comparison graph and samples from both movies in every frame. The movie is compressed, so small colour differences are expected.

The checks run locally. You can repeat both commands. Neither script replaces your lessons with newly generated answers.

## 6. Open and run a lesson

Begin in the Terminal window where you activated the Python environment. Each row selects one of the 18 notebooks. Copy the command in the **Folder** column first. It starts from the directory in step 4, so you can also use it to switch lessons after shutting down the previous server. Next copy the command in **Program**. It stores the path of the matching subject program in a variable called `reader`. The two dots in the path mean the parent directory. A single program can open three editions because each edition uses posim.

| Lesson | Edition | Folder | Program |
|---|---|---|---|
| 01 | Rust | `cd "$HOME/kelvin-wave/01-shallow-water/rust"` | `reader=../rust/target/release/shallow-water` |
| 01 | C3 | `cd "$HOME/kelvin-wave/01-shallow-water/c3"` | `reader=../rust/target/release/shallow-water` |
| 01 | WolframScript | `cd "$HOME/kelvin-wave/01-shallow-water/wolframscript"` | `reader=../rust/target/release/shallow-water` |
| 02 | Rust | `cd "$HOME/kelvin-wave/02-baroclinic-ocean/rust"` | `reader=../rust/target/release/baroclinic-ocean` |
| 02 | C3 | `cd "$HOME/kelvin-wave/02-baroclinic-ocean/c3"` | `reader=../rust/target/release/baroclinic-ocean` |
| 02 | WolframScript | `cd "$HOME/kelvin-wave/02-baroclinic-ocean/wolframscript"` | `reader=../rust/target/release/baroclinic-ocean` |
| 03 | Rust | `cd "$HOME/kelvin-wave/03-rotating-channel/rust"` | `reader=../rust/target/release/rotating-channel` |
| 03 | C3 | `cd "$HOME/kelvin-wave/03-rotating-channel/c3"` | `reader=../rust/target/release/rotating-channel` |
| 03 | WolframScript | `cd "$HOME/kelvin-wave/03-rotating-channel/wolframscript"` | `reader=../rust/target/release/rotating-channel` |
| 04 | Rust | `cd "$HOME/kelvin-wave/04-equatorial-topology/rust"` | `reader=../rust/target/release/equatorial-topology` |
| 04 | C3 | `cd "$HOME/kelvin-wave/04-equatorial-topology/c3"` | `reader=../rust/target/release/equatorial-topology` |
| 04 | WolframScript | `cd "$HOME/kelvin-wave/04-equatorial-topology/wolframscript"` | `reader=../rust/target/release/equatorial-topology` |
| 05 | Rust | `cd "$HOME/kelvin-wave/05-warming-climate/rust"` | `reader=../rust/target/release/warming-climate` |
| 05 | C3 | `cd "$HOME/kelvin-wave/05-warming-climate/c3"` | `reader=../rust/target/release/warming-climate` |
| 05 | WolframScript | `cd "$HOME/kelvin-wave/05-warming-climate/wolframscript"` | `reader=../rust/target/release/warming-climate` |
| 06 | Rust | `cd "$HOME/kelvin-wave/06-fjords-lakes/rust"` | `reader=../rust/target/release/fjords-lakes` |
| 06 | C3 | `cd "$HOME/kelvin-wave/06-fjords-lakes/c3"` | `reader=../rust/target/release/fjords-lakes` |
| 06 | WolframScript | `cd "$HOME/kelvin-wave/06-fjords-lakes/wolframscript"` | `reader=../rust/target/release/fjords-lakes` |

Now type these lines, one at a time. The printed path should end in the lesson and edition you selected. The last line opens JupyterLab.

```sh
pwd
"$reader" check
"$reader" lab
```

1. Leave Terminal running. A browser tab should open. If it does not, copy the full local address printed by JupyterLab into the browser on this computer. It begins with `http://localhost:` or `http://127.0.0.1:`. The long login code in it is private.
2. Open **lesson.ipynb** in the file list if needed. The ending `.ipynb` identifies a Jupyter notebook. At the bottom wait for **posim (physical_object)** and **Idle**, meaning the kernel is ready. The setup block for Windows can be skipped.
3. Click inside the notebook. Choose **Edit → Clear Outputs of All Cells**, save and confirm that the previous results have disappeared. Choose **Run → Run All Cells**. Wait for **Idle** again. Each code cell should have a number. A red error or a permanent star in place of a number needs attention. The last answer and number of code cells appear in the table below.
4. Scroll up if the page jumps to the last answer. The expert derivation includes two diagrams. The next section explains the same problem with high-school mathematics. After the calculations locate the first graph, the colour map and the first video. Check the second graph against its comparison video. Click the triangle inside each player. Move the pointer away from it to see the axis labels. Both players should advance from **0:00 to 0:08**. The clock inside each picture gives simulated time.
5. Use **File → Save Notebook**. To change an input, first use **File → Save Notebook As** and choose a different name. An edit changes the calculated answers. The saved pictures display the original inputs.
6. Choose **File → Shut Down** and confirm. The tab may close by itself. Wait until Terminal accepts another command. If you closed only the browser tab, press **Ctrl+C** in the Terminal running this server and confirm if prompted.

### Expected results for the six lessons in every edition

The [Mac and Linux test record](verification/native-9dce15e/README.md) shows the results of running all three editions of all six lessons in JupyterLab. It includes checks for every diagram, graph, map and video and explains how to repeat them.

Numbers in the last answer column are rounded. Each row describes the comparison graph and map video. See the [second comparison in each lesson](../support/verification/two-treatments.md) for the new graphs and videos. The lesson explains the axes and units.

| Lesson | Code cells | Last answer | Graph | Picture and motion |
|---|---:|---:|---|---|
| `01-shallow-water` | 3 | 0.864665 | Energy decreases faster than height. | A coastal crest moves from 400 to 800 km in 5.609 model hours. |
| `02-baroclinic-ocean` | 3 | 49.55372 | The two layers move in opposite directions. | The blue centre turns red and back to blue over 49.554 days. |
| `03-rotating-channel` | 3 | 2.41446 | The dashed wave front is steeper. | The separate solitary crest moves from 2 to 10 m in 7.947 seconds. |
| `04-equatorial-topology` | 4 | 0.606531 | One branch is straight and one curves. | Follow the central crest east from 4 to 8 in four model time units. |
| `05-warming-climate` | 3 | 837.09481 | Two speeds start together and separate. | Two wet regions move east. The pattern repeats after 4.309 days. |
| `06-fjords-lakes` | 4 | 0.736403 | The stronger fjord and weaker lake currents both decrease. | The red band moves inland and weakens. The cycle takes 12 hours. |

After shutdown, in the same Terminal window, check the saved notebook, run a fresh calculation and check the pictures and movies. The last line reopens the saved copy.

```sh
"$reader" check
"$reader" execute
"$reader" media
"$reader" lab
```

Scroll to the last answer before running any cells. It should agree with the row for this lesson. For practice, choose **File → Save Notebook As** and save a different name in the same folder. Select the first code cell and press **Shift+Enter**. Do this for each code cell in order. Choose **Kernel → Restart Kernel and Run All Cells** and confirm. Check the answers again. Close the practice copy, select **File → Shut Down** and confirm. Wait for Terminal to return before choosing the next row.

Each edition has 20 code cells, 122 displayed replies and 59 numerical results across its six lessons. Across all 18 notebooks expect 60 code cells, 366 replies and 177 numerical results. Run `deactivate` when you finish.

## 7. Return another day

Open Terminal. If you installed Homebrew in its standard location on a Mac, first run `eval "$(/opt/homebrew/bin/brew shellenv)"`. The example below opens the WolframScript edition of lesson 01. For another edition, replace its folder and the `reader` assignment with the two entries in the appropriate row in step 6.

```sh
. "$HOME/.cargo/env"
export RUSTUP_TOOLCHAIN=stable
cd "$HOME/kelvin-wave"
. .venv/bin/activate
cd 01-shallow-water/wolframscript
reader=../rust/target/release/shallow-water
"$reader" lab
```

## Troubleshooting

| What you see | What to do |
|---|---|
| The clone destination already exists | Keep the old copy. From your home folder run `git clone https://github.com/once-ere/kelvin-wave.git kelvin-practice`, then `cd kelvin-practice`. Use that folder name when returning. |
| The setup detects another engine or edited files | Keep your existing `.upstream`. Use the fresh copy above. This prevents a Windows checkout or another engine version from being used accidentally. |
| `cargo` is missing, or the linker cannot be found | Complete step 2 for your system, run `. "$HOME/.cargo/env"` and check the host in step 3. |
| `python3` points outside the project or JupyterLab is missing | From the project root repeat the activation and package checks in step 4. If installation says the environment is externally managed, check the path again. Install packages inside `.venv`. |
| Cargo uses a different output directory | In this window run `unset CARGO_TARGET_DIR CARGO_BUILD_TARGET`, then repeat step 5. If you configured a different directory in Cargo's own settings, use the default layout for this checkout. |
| No posim kernel or no calculator | Stop the server. Return to the project root and activate the Python environment. Repeat step 5, select the folder and program in the same row of step 6, then run `"$reader" lab` from that edition’s directory. Starting JupyterLab directly can miss the project settings. |
| A picture is missing or the player is blank | Keep the lesson beside its `graphs`, `figures` and `videos` folders. Use a current Chrome or Firefox browser. Drag `videos/wave.webm` or `videos/profiles.webm` from Finder or Files to a new browser tab. Run `"$reader" media` from the edition you selected in step 6 to check its files. |
| A check fails after editing | Save your work under another name. Compare with a separate fresh clone. Running the publishing command would replace your reference files. |
| A test reports a missing font | Viewing and testing the supplied pictures do not need a drawing font. For new pictures see the [port notes](PORTING.md). |

For the changes to the Rust source, how to rebuild the pictures in a spare copy and the limits of the tests, see the [port notes](PORTING.md).
