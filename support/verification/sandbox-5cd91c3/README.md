# Running pages 261–417 in a new Windows 11 Sandbox

The measurements below refer to the original test. The example commands use the current project layout. See the [new layout and browser checks](../layout-985f3d9/README.md) for the repeat on Windows.

On 19 December 2026 I downloaded [main at 5cd91c3](https://github.com/once-ere/kelvin-wave/tree/5cd91c3df7b0c1921e4283df67fbb145af46329a) in a new Windows Sandbox. The physical computer is the **host**. The temporary Windows computer in Sandbox is the **guest**. The [manual](../../../instructions.pdf) in every project matched the host copy. Its SHA-256 fingerprint, a number calculated from the exact bytes of the file, was `1fe91813e87f6609faac5838995609f124b7d2e53461324aad2fc8c285a80c78`.

**Scope.** I followed the two columns of the index on page 261. The six C3 procedures build the lessons and generate their media in the guest. The other six use the WolframScript publications already present in the downloaded project. The guest checks each archive against the printed fingerprint before opening it. The **kernel** is the program that evaluates a notebook's code. Here all twelve use the posim calculator built in the guest. The test covers those calculations and independent checks of the published figures and movies. It involves no installation, activation or execution of WolframScript in the guest.

## What was in the guest

I confirmed that no previous Sandbox was running. The host was Windows 11 Pro for Workstations x64. The [initial inventory](baseline.csv) was taken before installation in a freshly started Windows 11 Enterprise x64 guest, build 26100. The guest reported an Intel Core Ultra 9 275HX with 24 logical processors, the standard Sandbox account and Windows PowerShell 5.1.26100.10248. Edge was present. All 22 listed developer commands, the checked installation and project folders, Microsoft Store, App Installer, WinGet and the Python manager were absent.

The launch file contained the six lines on page 262. It selected software graphics, 16,384 MiB of memory, disabled microphone and camera input and no shared folders at startup. The test used the Windows Sandbox command line to create the desktop, check the administrator account and enter the reviewed commands. It did not require an administrator to install Windows Sandbox again, a host restart or manual typing in Notepad.

**A host security warning occurred.** Microsoft Defender blocked one long Windows Sandbox command line while I was staging test instructions. It reported `Trojan:Win32/ClickFix.CCM!MTB`, recorded removal and indicated that no further action was required. I did not retry the blocked command, restore anything from quarantine, add exclusions or disable protection. The recorded detection identified the command line. Separate Defender scans of the test folder and both browser test files reported no threats. Those scans do not establish why the command was flagged.

For test automation I subsequently shared a dedicated read-only folder of reviewed instructions and browser test code. I used a separate, initially empty writable folder for the test records. These mappings were additional to the printed launch settings. No compiler, development installation, prebuilt lesson executable, host Python environment or host Jupyter server was supplied to the guest. The guest downloaded the tools, project and dependencies itself. The six Wolfram archives came from Git in the ordinary project downloads.

## How the printed steps were checked

I rendered all 157 requested pages. The [word coordinates](layout.csv) show the outer bounds of the text on each page in points, with 72 points per inch. All bounds were inside the page. The [print check](../../../ports/browser/printed-lessons.cjs) matched all 2,490 lines of code blocks across the PDF, Markdown and LaTeX, including repeated commands, the configuration blocks and printed fingerprints. It checked page and project identifiers and the answer pages. I also reviewed rendered examples, including pages 261, 265, 285, 350, 374 and 417.

There was **one clean installation** for the twelve experiments. The procedures deliberately repeat the machine installation for a reader starting with any one lesson. As page 269 directs, I installed the tools once per guest. Each experiment received its own new Git checkout, Python environment, rustSolveIt checkout and Cargo build. Projects ran in groups of up to three, sharing only the guest's installed tools and download caches. Each Cargo invocation used at most six build jobs.

The [line record](commands.csv) preserves all 2,328 printed PowerShell lines in page order. The columns distinguish instructions actually executed, instructions already satisfied by the first installation and the alternative explicitly skipped in the book. The following counts refer to the primary run and one reopening per project.

| Line disposition | Count | Evidence |
|---|---:|---|
| Executed in the session that prepared each project | 990 | Begin and end entries recorded by guest PowerShell |
| Executed in the new PowerShell process on each last page | 348 | 29 ordered instructions per project, process result and visible reopened answer |
| Shared from the successful first installation | 858 | Each omitted duplicate has the same command at the same position in the C3 lesson 01 procedure |
| Skipped by the instruction to choose one FFmpeg method | 132 | Method A succeeded. Method B has 11 lines in each of 12 procedures |
| Total | 2,328 | 197 lines per C3 procedure and 191 per Wolfram publication |

The command files include explicit stop conditions, version and signature checks. I used Windows PowerShell scripts to enter commands in order. They recorded start and finish times where the parent process ran the lines. The separate reopen programs, shared installation lines and skipped alternative have no individual timestamps. They have different labels in the table. The extra keyboard exercise repeats the reopen commands and is excluded from the counts.

### Installation checkpoints

* The Git installer had a valid signature from Johannes Schindelin. Windows reported valid Microsoft signatures on the Build Tools installer, NuGet and the x64 linker. The quiet Build Tools installation on page 263 took 22 minutes 47.85 seconds, from 13:57:13.869 to 14:20:01.717 local time. It returned zero without requiring a restart. The [eleven installer intervals](installer.csv) measure time between the start of a package verification and the signature log entry. Each was just over 120 seconds. I waited for the installer to finish before executing page 264.
* NuGet verified the signatures of both Microsoft Windows software development kit packages at version 10.0.26100.9457. PowerShell found the three libraries listed on page 264. Rust used Microsoft's linker 14.52.37032.0 from the Microsoft C++ tools 14.52.37025. The C3 build used the compiler's built-in linker with the Microsoft libraries found by CMake. All six C3 projects used CMake script mode.
* I used the Python manager package on page 265 and the FFmpeg ZIP on page 266. I checked the printed fingerprints before installation or extraction. The [file record](files.csv) includes the downloaded installers, installed executables and course publications. The URL for the FFmpeg archive is distinct from the vendor's home page.
* Every checkout passed the compiled check for fused multiply-add, a processor operation with one rounding. The Python package check in each separate environment reported no broken requirements. Each copy built [rustSolveIt at 266393f](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/tree/266393f94aeae2f2bdc30c1062e0d3b69052a5ae) with `cargo build --release --locked -p posim`.
* Versions were Git 2.56.1.windows.2, Rust and Cargo 1.100.1 for the Microsoft x64 target, Python 3.14.11, JupyterLab 4.7.0, C3 0.8.7, CMake 4.1.2, FFmpeg and FFprobe 9.1 full build. I added Node.js 24.13.0 and Playwright Core 1.66.1 in a separate guest folder solely to operate Edge for the tests.

## Running and reopening the notebooks

The [PowerShell test program](../../../ports/browser/current-shell.ps1) coordinates with the [browser test](../../../ports/browser/windows-projects.cjs). I ran the launcher and the post-save verification in the same PowerShell process that prepared the project. These browser tools were under test outside the student checkouts. The lesson code, instructions, archives and CMake rules in those checkouts came directly from the tested revision. To avoid a duplicate browser tab I disabled automatic opening for the test. The test opened the private HTML launch file described in step 12 directly in visible Edge. It confirmed the lesson title, the on-screen `posim (physical_object)` indicator and the kernel name in the live Jupyter session.

The test selected **Edit > Clear Outputs of All Cells**, saved and verified that the previous results had disappeared. It selected **Run > Run All Cells**, waited for completion and saved. It compared every source cell and output with the reference, checked the media, saved again, then selected **File > Shut Down** and confirmed. Step 18 verified the saved publication including the other 17 files. Jupyter can change the arrangement of a notebook's text and execution metadata on saving. The verification allows these differences while checking content, replies and kernel.

For step 19 the browser test opened a new PowerShell process with the initial search path restored and temporary compiler settings removed. That process ran the last page's commands. The observer required a valid linker signature and three successful library checks. It looked for the final saved answer in JupyterLab, checked the notebook fingerprint was unchanged and confirmed clean shutdown. The optional exercise used a separate copy in the same folder. It ran each code cell in order with **Shift+Enter**, then tested **Kernel > Restart Kernel and Run All Cells**. These operations preserved the student's saved result.

### A failure in the test program and its correction

The first three projects (C3 lessons 01 and 02 and Wolfram publication 01) passed the ordinary run and reopening checks. The PowerShell observer then treated an empty process exit code as a failure and stopped before the extra exercise. I reproduced this separately in the guest. The initial test of a program that returned zero gave an empty value. Retaining a Windows process handle, which keeps the process status available to the caller, returned zero for success and seven for an intentional failure. The [three observations](process.csv) preserve that distinction.

I changed the test program to retain the handle and check the exit code explicitly. I confirmed the first three saved file fingerprints and their successful reopen records before running their remaining keyboard exercises separately. The separate session initially declined local scripts under its default policy. I used the same temporary RemoteSigned policy as the other guest automation sessions. This setting applies only to the guest process. The other nine projects tested the corrected program from the start of their browser runs. A separate queue check used an ambiguous PowerShell argument and stopped after successful individual runs. I specified the log file using `-LiteralPath` and the text using `-Pattern`, then resumed at the next unstarted projects. The lesson work and results were preserved.

## Results in JupyterLab

Each link opens a contact sheet from the new guest's Edge 159.0.4402.55 session. The top half contains the C3 results and the bottom half the WolframScript publication. In each half the first row shows two diagrams and a comparison graph. The second row shows the initial map, a frame from the map video, a profile graph and a frame from its video. I reviewed each pair against the observations described in step 16. The replay captures may show different model times. The pixel comparisons used matching frame numbers.

| Lesson and browser captures | C3 pages | Published Wolfram pages | Checks on the illustrations |
|---|---:|---:|---|
| [01 Shallow water](01-shallow-water.jpg) | 262–274 | 275–287 | Equal elevations under unequal water columns, pressure forces, different offshore decay rates and faster motion in deeper water |
| [02 Two ocean layers](02-baroclinic-ocean.jpg) | 288–300 | 301–313 | Opposing layer velocities, reversal of the rotational acceleration across the equator and varying interface displacement |
| [03 Rotating channel](03-rotating-channel.jpg) | 314–326 | 327–339 | Channel walls, converging paths, steepening front, motion of the solitary crest and the two pulse widths |
| [04 Equatorial waves](04-equatorial-topology.jpg) | 340–352 | 353–365 | Orientation on the sphere, two crossings of the chosen frequency and the two directions of crest motion |
| [05 Warming and rainfall](05-warming-climate.jpg) | 366–378 | 379–391 | Wind convergence, heating contribution, two speed predictions, movement of wet regions and rainfall profiles |
| [06 Fjords and lakes](06-fjords-lakes.jpg) | 392–404 | 405–417 | Shoreline paths, allocation of wave power, decrease of the mean currents and attenuation of the travelling wave |

* The [run record](runs.csv) lists the 12 actual kernels, 40 code cells and 244 matching replies. The [answer table](answers.csv) compares all 118 numerical answers with the six significant digits printed in the manual. It includes the model result and the difference reported for each quantity. Both sets of printed answer pages matched the saved guest notebooks.
* All 60 still images decoded at 1,000 by 560 pixels. The displayed pixels matched the corresponding local image in each case. The [media list](media.csv) identifies the files. The [playback record](playback.csv) lists the distinct frame times reported by Edge and the player counters. Every video reached the eight-second end. FFprobe confirmed 96 encoded frames at 12 frames per second in each file. Edge reported zero dropped frames and 2,292 distinct frame times across the 24 plays. Twelve players reported all 96 times. The other twelve omitted only the notification at time zero. The decoding check covers that initial frame as well.
* The [scientific checks](scientific.csv) were repeated after saving. They cover curve locations in both graphs, the initial map and every frame in both videos. The comparison graph has 481 test positions per curve. The profile graph and each profile frame have 480 per curve. At least 475 must match. The map check measures the mean absolute error in the red, green and blue intensities at 16,767 sites per frame. The allowed error is less than 5 on a scale of 0 to 255. Both comparison curves matched at all 481 positions. The still and moving profiles matched at all 480 positions on both curves. The largest frame mean error was 1.54613 out of 255.
* In an additional test I used FFmpeg in the guest to decode each still and each video frame to 8-bit red, green and blue values. I recorded a separate SHA-256 fingerprint for all 1,680,000 bytes of each picture. The [paired results](decoded.csv) compare the six C3 lessons with the six supplied publications at the same frame number. All 1,152 pairs of corresponding movie frames matched exactly after decoding, covering all 2,304 video frames.
* Differences between two renderings of the same material are distinct from a browser failing to display its own file. The [still-image comparison](stills.csv) reports changed pixels, the largest and mean absolute channel differences, and the smallest enclosing rectangle in zero-based pixel coordinates from the top left. [C3](../../../support/c3/diagrams.c3) draws shapes and positions labels from the vector source. [Wolfram](../../../support/wolframscript/Diagrams.wl) imports the drawing as graphics and converts it to pixels with `Rasterize`. Eleven of the 30 paired still images were identical. All twelve diagrams had rendering differences, including the edges of lettering and strokes. I inspected each pair for the relationships described in the manual. The six comparison graphs differed at 5 to 48 pixels out of 560,000 each. The initial map in lesson 01 differed at two pixels by one intensity level. Every profile graph and the other five initial maps matched exactly.

The results test the supplied experiments and inputs. Agreement between implementations does not validate every physical assumption. The published evidence excludes private browser launch files, login information and raw console logs.

## Repeating the test

For a student, the complete procedure for one experiment starts at its page in the table. For maintainers, the optional checks below add an observer to the ordinary procedure. The observer operates on disposable copies and clears outputs.

On a computer with Node.js and `pdftotext` installed, run these commands in PowerShell from the project root. They compare printed lines with both source formats and compare printed results with the reference notebooks. They do not run commands extracted from a document.

```powershell
node ports/browser/printed-lessons.cjs --sandbox
node ports/browser/printed-lessons.cjs
```

For the automated browser check use a new guest project and an independent checkout of this report's version of the browser tools. Before changing search paths in the student's PowerShell window, save the initial command search path with the following line.

```powershell
$env:KELVIN_INITIAL_PATH = $env:Path
```

Work through step 11 of the chosen Sandbox procedure. Keep that window open. The test requires Edge and Node.js with npm available in the guest. In the following example `C:\inspection` contains just the contents of [ports/browser](../../../ports/browser) from the same revision as the student checkout. Copy those files to that location for testing. The student project remains in its own printed home folder. Install the observer's locked dependency.

```powershell
npm.cmd ci --prefix C:\inspection --ignore-scripts --no-fund --no-audit
if ($LASTEXITCODE) { throw 'Browser test installation failed' }
```

Use Windows PowerShell with permission to run local scripts. If local policy permits, the process-only RemoteSigned setting shown on page 266 can be used for the observer. The student procedure does not require the observer. Run the following block from the project root for a freshly built C3 lesson 01. The observer opens the lesson, operates the menus and shuts down the server before PowerShell reaches the verification command. A failing external program must stop the exercise.

```powershell
& C:\inspection\current-shell.ps1 -Lesson '01-shallow-water/c3' -LaunchAndCheck {
    & $cm '-DRUN=lab' -P "$project\CMakeLists.txt"
    if ($LASTEXITCODE) { throw 'Launcher failed' }
    $check = '.\support\verification\c3-wolfram\Verify.cmake'
    & $cm '-DPROJECT=01-shallow-water/c3' -P $check
    if ($LASTEXITCODE) { throw 'Saved lesson check failed' }
    & $cm '-DRUN=media-built' -P "$project\CMakeLists.txt"
    if ($LASTEXITCODE) { throw 'Media check failed' }
    git rev-parse HEAD
    git -C .upstream rev-parse HEAD
    Get-Content "$project\build\verification\comparisons.csv"
}
```

For a separately prepared Wolfram publication 01, run this example in its own PowerShell session after step 11.

```powershell
& C:\inspection\current-shell.ps1 -Lesson '01-shallow-water/wolframscript' -LaunchAndCheck {
    & $cm "-DPROJECT=$project" -DACTION=lab -P .\support\windows\Published.cmake
    if ($LASTEXITCODE) { throw 'Launcher failed' }
    & $cm "-DPROJECT=$project" -DACTION=check -P .\support\windows\Published.cmake
    if ($LASTEXITCODE) { throw 'Publication check failed' }
    git rev-parse HEAD
    git -C .upstream rev-parse HEAD
    Get-Content "$project\build\verification\comparisons.csv"
}
```

For another experiment, use its project name in `-Lesson` and in the C3 verification command, with that experiment's own step 12 and step 18 commands. The observer performs step 19 and the optional exercises. Records appear under `support/target/windows-browser` in the disposable checkout. Keep Jupyter server files and private launch addresses out of the public record.

For the final comparison, preserve each saved notebook at its printed relative path under a common parent, for example `KelvinC01\01-shallow-water/c3\build\lesson.ipynb`. Check each copied file against the saved fingerprint in its browser result. With the twelve files under that parent, set `$env:KELVIN_SAVED_ROOT` to its absolute path in PowerShell. From the repository root, run the two comparisons below.

```powershell
node ports/browser/printed-lessons.cjs --sandbox --saved
node ports/browser/printed-lessons.cjs --saved
```
