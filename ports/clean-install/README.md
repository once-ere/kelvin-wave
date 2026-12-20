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

For the complete procedure on an M5 development Mac, follow the [macOS virtual machine guide](../m5-mac/README.md). It includes the inspection below, installation inside the guest, all six JupyterLab runs and a [blank test record](../m5-mac/RECORD.md).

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

1. Continue through steps 3 to 5. A working installation ends with `PASS  All six rust lessons passed the saved, fresh execution and media checks.`
2. Before opening a notebook, identify the exact lesson and calculator revisions. A **revision** is a saved version of a project. Run these commands from the folder containing all six lesson folders.

   ```sh
   git rev-parse HEAD
   git -C .upstream rev-parse HEAD
   rustc -vV
   python3 --version
   python3 -m jupyterlab --version
   ```

3. A **notebook** is a document with explanations and calculations divided into blocks called **cells**. The published notebooks already contain results. To see that your installation can produce them, use a disposable copy. From the numbered folder, with the Python environment active, run `python3 -m nbconvert --ClearOutputPreprocessor.enabled=True --inplace --to notebook lesson.ipynb`. This removes the saved outputs and execution numbers from that copy. Follow [step 6](../README.md#6-open-and-run-a-lesson) in each numbered folder. The [verification record](../verification/clean-install-2026-12-19/README.md) describes what to compare after running the notebook.
4. Each notebook contains two diagrams, two graphs, a map and two videos. Check the axis labels and the direction of the arrows. Play each video all the way to eight seconds and compare the motion with the [expected results](../README.md#expected-results-for-all-six-lessons). After saving and shutting down, run both final checks in step 6. Keep the terminal results. Never publish the login link to your notebook server.

## About the files in this folder

The scripts here are for automatic testing on disposable machines. Students should follow the guide above. The Ubuntu test starts with a new disk from Canonical. The Mac workflow has a different purpose. It checks a reinstallation after setting aside the tools from GitHub's image. **Never run the Mac workflow's machine preparation commands on a personal or shared computer.** They change the location of installed programs.
