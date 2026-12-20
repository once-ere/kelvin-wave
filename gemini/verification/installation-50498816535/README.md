# Gemini calculators after installation

A **first installation** here starts on a new operating system with no previous installation of the project's developer tools. A **reinstallation** starts on a machine that has had such tools. The [project definition](../../../ports/clean-install/README.md#what-unprovisioned-means-for-this-test) lists the checks. **A first installation on Apple silicon remains untested.**

On 19 December 2026 all three machines tested the same [revision of main](https://github.com/once-ere/kelvin-wave/tree/6af8cfaba005b4419d7969a8a0032644a70a681b). It includes the two supplied PDFs. The [test script](../../check-install.sh) used a new copy of the repository, compiled and linked the Rust calculator twice, once in its source folder and once after extracting the ZIP, and ran the Python calculator. It also built and tested the Rust program for [Notebook 01](../../../01-shallow-water/rust/lesson.ipynb) and ran its cells through a new **kernel**, the program that evaluates the notebook's code. The kernel used the platform-specific [rustSolveIt build](../../../ports/engine.sh). This test used commands in a terminal. It did not include a browser session.

## Linux starting conditions

A **virtual machine** runs a separate operating system called a **guest**. The computer running it is the **host**. The [startup script](../../../ports/clean-install/boot-ubuntu.sh) checked each Ubuntu Minimal disk against its recorded SHA-256 fingerprint, a number calculated from the entire file. It gave each guest a new writable disk and no access to the host's project folder, developer tools or package caches. The GitHub checkout in the first step is on the host. The guest downloaded the project itself only after installation began.

| Job | Initial inspection | Packages before setup | After Ubuntu package installation | Python | C compiler |
| --- | --- | ---: | ---: | --- | --- |
| [Ubuntu 24.04.5](https://github.com/once-ere/kelvin-wave/actions/runs/50498816535/job/155817355223) | [34 absences](ubuntu-24.04/inspection.txt) | [284](ubuntu-24.04/before.tsv) | [612](ubuntu-24.04/after.tsv) | 3.12.3 | [GCC 13.3.0](ubuntu-24.04/system.txt) |
| [Ubuntu 26.04.1](https://github.com/once-ere/kelvin-wave/actions/runs/50498816535/job/155817355075) | [34 absences](ubuntu-26.04/inspection.txt) | [311](ubuntu-26.04/before.tsv) | [616](ubuntu-26.04/after.tsv) | 3.14.4 | [GCC 15.2.0](ubuntu-26.04/system.txt) |

Both [initial inspections](../../../ports/clean-install/ubuntu.sh) found 22 commands, five packages and seven user paths absent. The checks covered the compiler, linker, Git, Rust, Cargo, the Python package installer, JupyterLab, posim and the lesson directory. Ubuntu already supplied its system Python interpreter. Some installed libraries have names containing `gcc`. A library that a compiled program uses does not provide the compiler. The second package list was taken after installing Ubuntu packages, including the `file` utility for identifying executable formats, and before installing Rust or the project's Python packages.

## Apple silicon starting conditions

The [macOS 15.8.3 job](https://github.com/once-ere/kelvin-wave/actions/runs/50498814487/job/155817348751) started with a working compiler and linker in [Xcode 16.4](macos-15/before.txt). On this disposable computer the [workflow](../../../.github/workflows/macos-reinstall.yml) set aside Xcode, the Command Line Tools and other installed software. It checked that Apple had no developer directory selected and that the listed tools were unavailable in the test shell. The [installation log excerpts](macos-15/installation.txt) show the subsequent download and installation of the Command Line Tools. The [final inspection](macos-15/system.txt) located the compiler and linker in `/Library/Developer/CommandLineTools` and recorded Apple Clang 17.0.0 and Python 3.13.18.

GitHub [does not support running another virtual machine inside these Apple silicon machines](https://docs.github.com/en/actions/reference/runners/github-hosted-runners#limitations-for-arm64-macos-runners). No separate new macOS guest was available. This test establishes that the project worked after reinstallation. It leaves the initial setup of a previously untouched Mac unverified.

## What the numbers establish

For each [set of inputs](../../README.md#what-stays-fixed-and-what-changes), the [verifier](../../verify.py) checked five wave parameters plus water density, two coordinates and elapsed time. Only the five wave parameters belong to the original notebook. The other four locate and define the additional observation. The Rust program, Python program and rustSolveIt calculation had to agree on all nine before any answer was accepted.

* **Six direct comparisons.** A fresh execution reproduced all 14 notebook replies, including eight setup confirmations. Both calculators matched each of the six numerical answers exactly at the stored precision. For example, at a depth of 40 metres each returned a speed of 19.809088823063014 metres per second.
* **Twenty additional comparisons.** The [additional code](../observation.posim) supplied seven quantities at the observation point for the lesson inputs. For Gemini's original case the verifier changed only the depth, amplitude and wavelength in memory. It then compared all 13 quantities. The [table](../comparison.csv) labels only the six direct rows `notebook`.
* **Acceptance rule.** For a rustSolveIt value $r$, the absolute difference for each pair of programs had to be at most $10^{-15}+10^{-12}|r|$ in the reported units. The first term allows small rounding errors near zero. Rust and Python agreed numerically on all 26 rows. Both passed every comparison with rustSolveIt. Their common value of approximately $-3.39\times10^{-21}$ metres per second for the sum of the two mass conservation terms at the lesson inputs is consistent with the theoretical value of zero.

On Windows I separately substituted a 41 metre depth, a wrong saved reply and a 0.01 increase in the calculated fraction of energy, one test at a time in memory. The verifier rejected all three. It also refused to overwrite an existing results file with `--output` or to combine that option with `--write`.

## Test reports

Each machine used Rust and Cargo 1.100.1, JupyterLab 4.7.0 and ipykernel 7.4.0. The executable descriptions in each system report show that rustSolveIt, the lesson program and both Rust calculator builds used the intended processor. The [archive report](archive.txt) identifies the ZIP and all nine files in it, including both PDFs and Gemini's attribution. The extracted and repository builds produced identical output for each example.

| System | Rust tests | ZIP tests | Python tests | Lesson tests and fresh replies | Quantities per calculator |
| --- | ---: | ---: | ---: | ---: | ---: |
| Ubuntu 24.04 | [5/5](ubuntu-24.04/rust-tests.txt) | [5/5](ubuntu-24.04/zip-tests.txt) | [4/4](ubuntu-24.04/python-tests.txt) | [4/4 and 14/14](ubuntu-24.04/notebook.txt) | [26/26](ubuntu-24.04/verification.txt) |
| Ubuntu 26.04 | [5/5](ubuntu-26.04/rust-tests.txt) | [5/5](ubuntu-26.04/zip-tests.txt) | [4/4](ubuntu-26.04/python-tests.txt) | [4/4 and 14/14](ubuntu-26.04/notebook.txt) | [26/26](ubuntu-26.04/verification.txt) |
| macOS 15, reinstallation | [5/5](macos-15/rust-tests.txt) | [5/5](macos-15/zip-tests.txt) | [4/4](macos-15/python-tests.txt) | [4/4 and 14/14](macos-15/notebook.txt) | [26/26](macos-15/verification.txt) |

The [file register](files.csv) lists all 41 files downloaded from the three jobs. Each row gives the job, filename, retained copy, byte count and SHA-256 fingerprint. Paths start at [gemini/verification](../). Identical reports share a single stored copy. In particular, each of the four raw calculator reports matched its [earlier copy](../native-50496104822/README.md#evidence-and-reproduction) byte for byte. All three comparison tables matched the [published table](../comparison.csv) byte for byte. The two Ubuntu inspection excerpts and the Mac installation excerpt were taken separately from the job logs. Their timestamps use Coordinated Universal Time.

I checked the downloaded reports against the six numbers stored in the tested revision of the notebook. I also repeated the [independent calculation](../native-50496104822/review.py) with 60 decimal digits of working precision. It integrates the squared wave elevation and differentiates the fields to check energy and mass conservation. All values were within the stated limits. With Python and mpmath 1.3.0 installed, run `python gemini/verification/native-50496104822/review.py` from the project root to repeat the numerical check on the identical retained reports.

## Repeat the tests

A repository maintainer can use [GitHub Actions](https://github.com/once-ere/kelvin-wave/actions). Choose **Ubuntu Minimal installation and JupyterLab** for two new Ubuntu machines or **Apple silicon reinstall and JupyterLab** for a disposable Mac with an installation history. Select **Run workflow**, choose **main**, change the test choice from **lessons** to **calculators**, then start the run. Leave main unchanged until the machines have copied the repository. Each machine checks that it received the requested revision. Open each completed job to see its steps. The downloadable collections of files named `calculators-…` are available for 14 days. Never copy the Mac preparation commands onto a personal computer.

For the outstanding first installation on a Mac, use a [new macOS guest on the M5](../../../ports/m5-mac/README.md) and record its history and initial inspection **before installing tools**. In the guest follow [steps 1 through 5](../../../ports/m5-mac/TEST.md), including the [optional calculator comparison](../../../ports/m5-mac/TEST.md#optional-comparison-with-geminis-rust-and-python-calculators). Keep the original inspection with the new reports. The calculation script alone cannot establish the starting conditions.
