# Fresh Ubuntu installations and a separate Apple silicon reinstallation

**20 December 2026, Coordinated Universal Time.** Both new Ubuntu machines passed all 18 notebooks without preinstalled developer tools. **A first installation on macOS remains unverified.** The available Apple silicon machine already had developer tools when GitHub supplied it. The Mac row records what happened when those tools were set aside and new copies installed.

A **notebook** is a document in JupyterLab that combines text, calculations and pictures. A **code cell** contains commands. The **kernel** receives those commands and returns the results. All 18 notebooks use the posim calculator. A **reply** is one displayed result, including confirmation of a definition or assignment. A **frame** is one picture in a movie.

| System | Notebooks | Code cells | Replies | Numeric replies | Still images | Videos | Decoded video frames | Browser frame times per video | Frames reported dropped |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Ubuntu 24.04.5 LTS on x86-64 (first install) | 18 | 60 | 366 | 177 | 90 | 36 | 3,456 | 95–96 | 0 |
| Ubuntu 26.04.1 LTS on x86-64 (first install) | 18 | 60 | 366 | 177 | 90 | 36 | 3,456 | 95–96 | 0 |
| macOS 15.8.3 on Apple silicon (reinstallation) | 18 | 60 | 366 | 177 | 90 | 36 | 3,456 | 95–96 | 0 |

**Linux first installations.** The two guests ran 36 notebooks in total. Their 732 replies included 354 numerical results. All 180 still images matched the source pixels. All 72 videos played to eight seconds. Chromium reported zero dropped frames. All 6,912 video frames matched the earlier Linux decodes. Each notebook passed the first attempt, including the two server shutdowns. These totals exclude the Mac reinstallation.

**Mac reinstallation.** All 18 passed on the first attempt. There were 366 matching replies including 177 numerical results, 90 matching still images and 36 complete video playbacks. All 3,456 video frames matched the previous Apple silicon results. The [log extracts](macos-15/job.txt) include Apple’s installation receipt, compiler version, program architectures and shutdown results. The original system had Xcode 16.4.

The entire jobs took 26 minutes 33 seconds for Ubuntu 24.04, 27 minutes 1 second for Ubuntu 26.04 and 30 minutes 58 seconds for macOS. These times include setup, building, testing and collecting evidence. The tests used JupyterLab 4.7.0 and Chromium 161.0.8219.4. All 54 runs passed on their first attempt. Every completed notebook was saved, reopened, run one cell at a time on a practice copy and rerun after restarting the kernel. The totals count the main run only.

## What changed

The test started from [main at 43a6a9f](https://github.com/once-ere/kelvin-wave/tree/43a6a9f635d13a6192fa0a782acb6435f62e365c). The previous first-install workflow stopped at the six Rust notebooks. [Revision 66c79bf](https://github.com/once-ere/kelvin-wave/tree/66c79bf072dd286531bae42ead48e8ae45eb844a) extended it to all 18 and added checks for the published launch paths and post-save commands. All measurements here use that revision. The 18 notebook files and their diagrams, graphs, maps and movies were unchanged. Each operating system built its own Rust calculator and six lesson programs. The C3 and WolframScript editions used their published files. The source programs that generate those files were last rebuilt during the [licensed Windows test](../../../support/verification/host-41a06ee/README.md).

I corrected the [first-install checklist](../../clean-install/README.md) and the [Mac guest procedure](../../m5-mac/TEST.md). They now name all three subdirectories in each of the six lessons, cover both launches and use the same clearing and saving sequence as the automated test. The worksheet covers all 126 visual items per system. I checked all 18 directory and program pairs against the real folders and Cargo package names, verified the printed answer rounding and counts and checked the syntax of 56 shell command blocks. Syntax checks cannot establish that an installation succeeds.

## Review the browser captures

Each link opens a sheet with one column per edition. Each column has two diagrams, a comparison graph, a map, a frame from the map movie, a graph of two profiles and a frame from the profile movie. A **profile** is the value of a quantity along a line at a given time. Each movie capture was made during a separate replay. The replay times may differ slightly.

| Lesson | Apple silicon | Ubuntu 24.04 | Ubuntu 26.04 |
|---|---|---|---|
| 01  Shallow water | [Reinstallation](macos-15/01.jpg) | [24.04](ubuntu-24.04/01.jpg) | [26.04](ubuntu-26.04/01.jpg) |
| 02  Baroclinic ocean | [Reinstallation](macos-15/02.jpg) | [24.04](ubuntu-24.04/02.jpg) | [26.04](ubuntu-26.04/02.jpg) |
| 03  Rotating channel | [Reinstallation](macos-15/03.jpg) | [24.04](ubuntu-24.04/03.jpg) | [26.04](ubuntu-26.04/03.jpg) |
| 04  Equatorial topology | [Reinstallation](macos-15/04.jpg) | [24.04](ubuntu-24.04/04.jpg) | [26.04](ubuntu-26.04/04.jpg) |
| 05  Warming climate | [Reinstallation](macos-15/05.jpg) | [24.04](ubuntu-24.04/05.jpg) | [26.04](ubuntu-26.04/05.jpg) |
| 06  Fjords and lakes | [Reinstallation](macos-15/06.jpg) | [24.04](ubuntu-24.04/06.jpg) | [26.04](ubuntu-26.04/06.jpg) |

I reviewed the 18 comparison sheets covering all 378 displayed items. Each lesson showed the expected subjects in all three columns. I checked the equal-elevation points and pressure arrows in lesson 01, the opposing layer currents in 02, the steepening face and moving pulse in 03, the straight and curved frequency branches in 04, the diverging speed curves and rainfall bands in 05, and the two shoreline paths and declining mean currents in 06. I found no blank or swapped panels. Small differences between replay captures are consistent with the different capture times.

The graph checks found at least 479 of 481 expected positions on each curve. Both profile curves matched at all 480 positions in each still and in every frame of the profile movies. The maximum mean difference between a map frame and the model prediction was 1.5461 on either Ubuntu system and 2.0840 on macOS, measured on a scale from 0 to 255.

For each map video, Chromium reported 96 total frames and notified the test at 95 distinct times, omitting the notification at time zero. For each profile video, the browser reported 100 total frames and 96 distinct times. Chromium reported zero dropped frames. The independent decoder found 96 pictures in every file. This is evidence of complete files and successful playback. It cannot establish that every frame appeared on a physical screen.

## Starting conditions

A **virtual machine** is a software-created computer with its own operating system and disk. The **host** runs it. The **guest** is the computer inside it. A first installation here requires both a new operating system with no prior development setup and a record of what was present before the first installation command. See the [precise definition and inspection procedure](../../clean-install/README.md#what-unprovisioned-means-for-this-test).

### Ubuntu guests

Each [Ubuntu job](https://github.com/once-ere/kelvin-wave/actions/runs/50580498655) used a GitHub host to start one new 64-bit Ubuntu Minimal guest. The host supplied the virtual hardware, a one-use login and the test instructions. It supplied no project files, development tools, prebuilt programs or package caches to the guest. No host directory was mounted inside it. The guest fetched its own software over the network. The normal system Python interpreter was already present on each Ubuntu disk.

A **SHA-256 fingerprint** is a 64-digit hexadecimal value calculated from the bytes of a file. The [boot script](../../clean-install/boot-ubuntu.sh) checked each downloaded disk against its recorded fingerprint before boot. The guest used a private writable disk over the original image. The release and the virtual computer type were checked inside it.

| Ubuntu | Canonical disk | SHA-256 |
|---|---|---|
| 24.04 | [Noble, 11 December 2026](https://cloud-images.ubuntu.com/minimal/releases/noble/release-20261211/ubuntu-24.04-minimal-cloudimg-amd64.img) | `998917f30f02a11770923b651ee0b8526b54096b375981b4b3d1fbf232e59b60` |
| 26.04 | [Resolute, 15 December 2026](https://cloud-images.ubuntu.com/minimal/releases/resolute/release-20261215/ubuntu-26.04-minimal-cloudimg-amd64.img) | `6276f470cea9c21de7398fddc0bc4fece670cded8b054792a797e5f80586fd2b` |

The [initial inspection](../../clean-install/ubuntu.sh) required the absence of 21 commands, five development packages and seven user directories. These checks include the compilers, the linker, Git, Rust, Cargo, pip, JupyterLab, FFmpeg, the calculator and the lesson directory. The inventory files list one package name and version per row. **Before** precedes the first package installation. **After** follows the Ubuntu prerequisites and the utility that identifies binary file types. **Final** also includes system packages installed for browser testing. The user’s Python environment and Rust installation are separate from the Ubuntu package list.

| Ubuntu | Absence checks | Before | After | Final | Selected log lines |
|---|---|---|---|---|---|
| 24.04 | [33 passed](ubuntu-24.04/initial.txt) | [284 packages](ubuntu-24.04/before.tsv) | [612 packages](ubuntu-24.04/after.tsv) | [639 packages](ubuntu-24.04/final.tsv) | [Build and browser checks](ubuntu-24.04/job.txt) |
| 26.04 | [33 passed](ubuntu-26.04/initial.txt) | [311 packages](ubuntu-26.04/before.tsv) | [616 packages](ubuntu-26.04/after.tsv) | [651 packages](ubuntu-26.04/final.tsv) | [Build and browser checks](ubuntu-26.04/job.txt) |

**A package name worth checking.** The Ubuntu 24.04 disk included `systemd-dev` version `255.4-1ubuntu8.19`. I downloaded the [matching package from the Ubuntu archive](https://archive.ubuntu.com/ubuntu/pool/main/s/systemd/systemd-dev_255.4-1ubuntu8.19_all.deb) and read its file list without installing it. The [46 files](ubuntu-24.04/systemd-dev.txt) comprise 41 interface descriptions, two files of package configuration data and three documentation files. None has execute permission. The disk contained this development-related data, but it supplied no compiler, linker or build tool. The `gcc-…-base` and `libgcc-s1` entries on both systems also warrant distinguishing package names from runnable programs. Both tests established directly that no `gcc` command was available.

In the Ubuntu 26.04 inventory the distribution package named `python3` and the interpreter package named `python3.14` have different version numbers. The interpreter actually reported Python 3.14.4 before setup.

### What was possible on Apple silicon

The repository had no connected self-hosted machine. GitHub’s [Apple silicon runner restrictions](https://docs.github.com/en/actions/reference/runners/github-hosted-runners#limitations-for-arm64-macos-runners) rule out creating a second macOS virtual machine inside the supplied Mac. The [initial Mac inventory](macos-15/initial.txt) records the original tools. The [supplementary workflow](https://github.com/once-ere/kelvin-wave/actions/runs/50580517936) deliberately labels this a **reinstallation**. Moving existing programs cannot establish that a system has never had them. The results exclude the first macOS boot, guest setup and the interactive Apple installation dialog.

On the temporary GitHub Mac only, the job set aside the bundled tools, cleared the selected developer directory and checked that the listed tools were unavailable in the test shell. The Homebrew installer requested Apple’s Command Line Tools through Software Update. The job checked the resulting receipt, compiler and linker, then installed Python and FFmpeg. No personal Mac was modified. Do not run the machine preparation commands on personal or shared hardware.

The [M5 guest setup](../../m5-mac/README.md), [installation and 18 notebook procedures](../../m5-mac/TEST.md) and [blank worksheet](../../m5-mac/RECORD.md) provide a separate procedure for a real first-install test. Begin with a new virtual disk, install macOS without migration and keep the inspection results from before the first installation. Use the guest desktop for the interactive installation prompts. The worksheet remains blank because this starting condition was unavailable.

## Reproduction

1. For a manual test, begin with the [initial inspection](../../clean-install/README.md) on the new operating system and the [Mac and Linux guide](../../README.md). Select a folder and program from the same row. Work through all 18 rows. For a comparison with this revision, run `git switch --detach 66c79bf072dd286531bae42ead48e8ae45eb844a` just after entering the new clone in step 4. The Mac and Linux instructions use different calculator sources.
2. To repeat the controlled Linux test, open **Actions → Ubuntu Minimal installation and JupyterLab → Run workflow**. Select the desired branch, select **lessons** and run it. The [workflow](../../../.github/workflows/ubuntu-minimal.yml) clones the public main branch inside each guest and requires the downloaded revision to equal the one requested. Use main and allow the clone to finish before making another push. The machine must support hardware virtualization. A failure to download the recorded disk or a changed fingerprint stops the test.
3. The separately named **Apple silicon reinstall and JupyterLab** workflow with **lessons** runs on a disposable GitHub Mac only. Its [machine checks](../../../.github/workflows/macos-reinstall.yml) restrict the preparation to that environment. A successful reinstallation does not change the first-install result.
4. Compare the revision, operating system, processor, calculator, JupyterLab, browser, Rust, Python and FFmpeg versions in [jobs.csv](jobs.csv). Each job used a single installation for all 18 notebooks. The workflow archives contain the original measurements, saved notebooks, practice files and screen captures. GitHub was asked to retain them for 14 days. The tables, selected logs and visual comparisons here are kept in Git. A later installation may download newer packages.

### How the test followed the guide

The [installer](../../clean-install/student.sh) used a regular account. It accepted default Rust installer choices with `-y`. Ubuntu confirmed the package list automatically and the Mac used noninteractive installation in place of desktop dialogs. The [engine setup](../../engine.sh) selected [rustSolveIt on Apple silicon](https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0/tree/f656982a9eed262f5d99a7dba1753f3f19171f87) or [rustSolveIt on Linux](https://github.com/once-ere/rustSolveIt_linux_SUNDIALS_7_8_0/tree/c5eb83d9e27a7b3c7fc98823a87686e001121b2c). Cargo compiled and tested the Rust code. Step 5 ran [all three checks](../../verify.sh) in order.

```sh
bash ports/engine.sh
bash ports/verify.sh rust
bash ports/verify.sh c3
bash ports/verify.sh wolframscript
```

The [inspection script](../../clean-install/inspect.sh) downloaded Node.js and checked its fingerprint, then installed Chromium and Playwright. Playwright operates a browser using mouse actions and keyboard input. Ubuntu used a virtual display. These were automated browser tests, with subsequent visual inspection of the captures. They did not involve a person typing every command or observing every frame on a monitor.

The [browser driver](../../browser/native.cjs) read the row for each notebook from the student guide. It checked that the folder occurred exactly once and resolved the specified relative path to the compiled program inside a disposable copy. The [guide results](guide.csv) show the exact relative paths. The driver ran `check` before launching the notebook. It cleared previous outputs through the Edit menu, saved the empty outputs, selected **Run → Run All Cells**, checked the live posim connection, saved again and scrolled to each of the seven visual items.

After **File → Shut Down**, it ran `check`, `execute` and `media` on the saved copy before reopening it. It checked the last answer and the file fingerprint. The driver made a separate exercise copy, used **Shift+Enter** on each code cell and then **Restart Kernel and Run All Cells**. Both shutdowns had to succeed with no remaining kernel records, traceback or server error. The [session records](sessions.csv) include the saved and reopened fingerprints, calculated answers and exercise counts. The [attempt history](attempts.csv) records initial timeouts or incomplete playback observations separately. These are the only two conditions that allow a new complete attempt, up to three attempts in total.

### Independent checks

* The downloaded saved and exercise notebooks were compared with the publication in each directory. The comparisons covered cell identifiers, sources, types, execution order and text of every output. All [replies](replies.csv) were also compared with the [licensed Windows test](../../../support/verification/host-41a06ee/replies.csv). Each of the six subjects has three copies of the same notebook document, each using the assets in its own directory.
* Each [still image](media.csv) had to match the pixels decoded from the corresponding file. The graphs and maps were checked against the Rust equations. The [model results](model-checks.csv) give the number of expected curve positions found, the minimum over the profile movies and the largest mean absolute colour error for each map movie. A curve needs at least 475 matches out of 481 graph or 480 profile samples. At 16,767 sample points in each map frame the mean absolute channel error must stay below 5 out of 255.
* Every eight-second movie has 96 pictures at 12 frames per second. FFprobe checked the times in the file. During uninterrupted playback the browser had to reach the end with at least 90 distinct notifications, starting by 100 milliseconds and extending past 7,800 milliseconds. The browser’s counters, notifications and the number of pictures in a file are separate measurements. A second playback supplied a screen capture without interrupting the first measurement.
* FFmpeg decoded every picture at 1,000 by 560 pixels with three bytes per pixel, one each for red, green and blue. [Decoded fingerprints](decoded.csv) were checked against the [previous native run on the corresponding system](../native-9dce15e/decoded.csv). This avoids treating the [known colour conversion difference](../native-9dce15e/README.md#why-the-mac-video-colours-differ-slightly) between Apple silicon and x86-64 as a changed source video. Each source file was checked separately against Git.
