# Checking a first installation

**You can use an existing computer to study the lessons.** The checks here are for someone repeating a first installation test. Leave existing software in place. A **virtual machine** is a computer created in software that runs its own operating system. To test a first installation, start a new virtual machine or use a separate computer with a new operating system.

A **compiler** translates source code into computer instructions. A **linker** joins those instructions to the supporting software they need. Compilers, linkers and the programs that manage them are examples of developer tools.

Use [step 1 of the beginner guide](../README.md#1-choose-your-computer) first. Before installing anything, run the commands below in Terminal. They only report information. Save the output with your test notes.

## What “unprovisioned” means for this test

**Provisioning** means preparing a computer for a particular job by installing software, changing settings or supplying files and accounts. **Unprovisioned for this test** means that, immediately before the first installation step, the operating system and the test account have never been prepared to build or run this project. The definition concerns the starting state and history. The processor model alone cannot establish either.

* The operating system is installed and usable. Its ordinary utilities, network connection, web browser, update service and an account permitted to install software may already exist. The test may use a remote connection to send instructions. Ubuntu can include its normal system Python. macOS can include launchers that ask to install Apple’s tools.
* No usable developer suite, compiler, linker, software development kit, Git installation, Homebrew installation on the Mac, Rust installation, Cargo package collection or prepared build environment has been supplied. A **software development kit** provides the interface files and libraries needed to build programs for a system.
* There is no installed JupyterLab, project Python environment, rustSolveIt calculator or kernel, FFmpeg installation, copy of the lessons, compiled output or saved configuration from an earlier run. The test receives no prebuilt software or package cache from a host computer. It downloads the tools and lesson files during the documented steps.
* There must be evidence of how the machine started, such as a known operating system image and a package inventory. Checks for missing commands alone cannot establish installation history. Hiding an executable, removing tools after installation or starting a new account on a development machine does not establish a first installation.

An Apple silicon development Mac can run these notebooks normally. For a first installation test it could host a separate, newly installed macOS virtual machine if one is available. The starting condition applies to the guest. An existing personal computer does not need to be erased, altered or loaned for this purpose.

## Apple silicon

For the complete procedure on an M5 development Mac, follow the [macOS virtual machine guide](../m5-mac/README.md). It includes the inspection below, installation inside the guest, all 18 JupyterLab runs and a [blank test record](../m5-mac/RECORD.md). The [new guest installer](../m5-mac/AUTOMATIC.md) performs the software checks, installation and JupyterLab tests after you have created and inspected the guest.

Apple supplies the compiler and linker with both Xcode, its application for writing programs, and the smaller Command Line Tools package. Homebrew installs software. Rustup installs Rust. The programs below look for signs of an earlier installation. They do not change the selected tools.

```sh
sw_vers
uname -sm
if xcode-select -p; then
  echo "An Apple developer directory is selected."
else
  echo "No Apple developer directory is selected."
fi
for folder in /Applications/Xcode.app /Library/Developer/CommandLineTools /opt/homebrew "$HOME/.rustup" "$HOME/.cargo"
do
  if test -e "$folder"; then echo "Found $folder"; fi
done
for tool in brew rustup rustc cargo python3.13 ffmpeg jupyter
do
  if command -v "$tool"; then echo "$tool is already available"; fi
done
```

Check the Applications folder in Finder for other copies of Xcode, including copies with a version number in the name. If the command `xcode-select -p` reports an error and the next line says there is no selected directory, this is expected on a new Mac. Continue with the instructions below.

Expect `Darwin arm64`. A fresh Mac can have files named `/usr/bin/git` and `/usr/bin/clang`. These can be launchers that request installation of Apple's developer tools. Finding a file by that name does not establish that the tools are installed. Apple explains the [installation prompt](https://developer.apple.com/documentation/xcode/installing-the-command-line-tools) and the [selected developer directory](https://developer.apple.com/documentation/xcode/configuring-command-line-tools-settings).

Before continuing, record whether the system is new or has been used for development. A missing directory cannot establish the history of the machine. To check a first installation, start before installing Xcode, Apple's Command Line Tools, Homebrew or Rust. Follow [step 2A](../README.md#2a-mac), including the installation dialog and the check after it finishes.

## Ubuntu

```sh
uname -sm
cat /etc/os-release
for tool in cc gcc g++ clang ld make git cargo rustc rustup pip3 jupyter ffmpeg
do
  if command -v "$tool"; then echo "$tool is already available"; fi
done
```

Expect `Linux x86_64`. The absence of output from the loop means that the shell cannot find any listed program. Ubuntu can already have the ordinary Python interpreter for operating system tasks. A **virtual environment** is the private folder for this project’s Python software. You will create it and install JupyterLab, which displays the notebooks in a browser. Follow [step 2B](../README.md#2b-ubuntu).

## Both systems

1. Continue through [steps 3 to 5](../README.md#3-install-rust). Run all three verification commands in step 5. The three successful endings name the Rust, C3 and WolframScript editions. Each must report that all six lessons passed the saved, fresh execution and media checks. Keep the same project copy and Python environment for the entire test.
2. Before opening a notebook, identify the exact lesson and calculator revisions. A **revision** is a saved version of a project. Run these commands from the folder containing all six lesson folders.

   ```sh
   git rev-parse HEAD
   git -C .upstream rev-parse HEAD
   rustc -vV
   python3 --version
   python3 -m jupyterlab --version
   ```

3. A **notebook** is a document divided into blocks called **cells**. From [the table in step 6](../README.md#6-open-and-run-a-lesson) select a folder and the matching program. The folder must end with the edition name. Use the new test copy only. The program first checks the supplied answers. Open JupyterLab with `"$reader" lab`, wait for the posim kernel to be ready, choose **Edit → Clear Outputs of All Cells**, save and confirm that the code cells have no answers. Choose **Run → Run All Cells**, wait for **Idle**, save and check the results.
4. Each notebook contains two diagrams, two graphs, a map and two videos. Compare all seven with the [visual predictions](../m5-mac/TEST.md#c-inspect-all-seven-visual-items). Read the axes and arrow directions. Watch both players advance to eight seconds. The clock drawn in each movie represents simulated time.
5. Shut down through the **File** menu, wait for Terminal and follow the `check`, `execute`, `media` and second `lab` commands in [step 6](../README.md#6-open-and-run-a-lesson). Check the saved answer before executing any cells. Use a separate practice file for individual cells and the kernel restart. Shut down again. Keep the terminal results private and never publish a server login link. Repeat steps 3 through 5 of this checklist for all 18 rows. The [expected results](../README.md#expected-results-for-the-six-lessons-in-every-edition) include the number of code cells and final answer for each subject. Count only the first complete run for each row.

The [installation report with inventories and browser captures](../verification/first-install-66c79bf/README.md) covers the two fresh Ubuntu systems and the separate Mac reinstallation.

## About the files in this folder

The scripts here are for automatic testing on disposable machines. Students can use the manual steps above. Each installation runs the three editions in sequence. The browser test follows the 18 program paths from the guide and runs the post-save checks before reopening each notebook. The Ubuntu test starts with a new disk from Canonical. The Mac workflow has a different purpose. It checks a reinstallation after setting aside the tools from GitHub's image. **Never run the Mac workflow's machine preparation commands on a personal or shared computer.** They change the location of installed programs.
