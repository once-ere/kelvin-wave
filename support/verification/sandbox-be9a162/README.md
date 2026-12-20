# Twelve JupyterLab lessons in a clean Windows 11 Sandbox

The measurements below refer to the original test. The example commands use the current project layout. See the [new layout and browser checks](../layout-985f3d9/README.md) for the repeat on Windows.

**19 December 2026.** Windows Sandbox created a temporary Windows computer, called the guest, on the physical computer, called the host. The [initial inventory](baseline.csv) records the state before installation. None of the 22 tested development commands was available. The guest had Edge, with no Microsoft Store, App Installer or WinGet.

The guest compiled and linked all six C3 projects through CMake. All twelve notebooks ran in JupyterLab inside the guest. A kernel is the process that evaluates a notebook's code. All twelve used the course's **posim** kernel. The [saved runs](runs.csv) and [numerical results](answers.csv) cover 40 code cells, 244 replies and 118 numerical answers in the main runs.

**Wolfram licensing limits the conclusion.** There was no activation for this guest. The installed, licensed WolframScript 15.0.1 on the host generated all six Wolfram publications anew. A publication contains the notebook, calculations, illustrations, videos and verification data. The guest imported the [six archives](../../windows/published/README.md), ran their notebook cells locally with posim and checked their files against the corresponding C3 models. No Wolfram program, credentials or activation were transferred. This exercise leaves the first installation, activation and execution of WolframScript itself inside Sandbox untested. Regenerating those publications requires a licensed computer.

## Results by lesson

Start on page 261 of [instructions.pdf](../../../instructions.pdf) for the twelve independent Sandbox procedures. Each link below opens a contact sheet of images captured inside the guest. The upper half shows the C3 lesson and the lower half the publication produced by WolframScript. Each half contains two diagrams, a comparison graph, an initial map, a frame from the map video, a profile graph and a frame from the profile video. The two players can reach slightly different times during capture.

| Browser captures | C3 pages | Wolfram pages | Features inspected |
|---|---:|---:|---|
| [01 Shallow water](01-shallow-water.jpg) | 262–274 | 275–287 | Equal elevations, pressure arrows, offshore decay and the effect of depth |
| [02 Baroclinic ocean](02-baroclinic-ocean.jpg) | 288–300 | 301–313 | The moving interface, opposite currents in the two layers and equatorial confinement |
| [03 Rotating channel](03-rotating-channel.jpg) | 314–326 | 327–339 | Changing crest height across the channel, convergence of trajectories and front steepening |
| [04 Equatorial waves](04-equatorial-topology.jpg) | 340–352 | 353–365 | Orientation on a sphere and the Kelvin and Yanai curves at the same frequency |
| [05 Warming and rainfall](05-warming-climate.jpg) | 366–378 | 379–391 | Convergence, rainfall departures and two predicted changes in speed |
| [06 Fjords and lakes](06-fjords-lakes.jpg) | 392–404 | 405–417 | Two shoreline paths, division of wave power, weakening current and interface displacement |

## Installation and repairs

The guest ran Windows 11 Enterprise x64 build 26100, Windows PowerShell 5.1.26100.10248 and the standard Sandbox account. It had 16,384 MiB of memory, software graphics and network access. The processor was an Intel Core Ultra 9 275HX. Clipboard redirection, microphone and camera were disabled. Automation used an extra read-only folder for scripts, the original manual, proposed corrections and course data, plus a separate writable folder for evidence. The logon script used a process-only execution policy. The host policy was unchanged.

1. The twelve new Git clones in the guest started from [be9a162](https://github.com/once-ere/kelvin-wave/tree/be9a1620507cf7c4ddc68c4b0ae557ef5e495fb0). Each copy contained the same 260-page manual. The installation combined that manual's Sandbox setup and its Windows language procedures. The desktop instructions alone required resources absent from this guest. The corrected 417-page manual includes a complete Sandbox procedure for each project. The [file list](files.csv) records SHA-256 fingerprints, which identify the exact bytes of the two manuals, selected downloads, tools, test programs and publications.
2. Git for Windows 2.56.1.windows.2 and Visual Studio Build Tools installed in the guest. The Microsoft installer began at 13:08:23 and ended at 13:31:12 local time with exit code zero. The [installer timings](installer.csv) show eleven intervals of about two minutes between the start of a package verification and its signature log entry. The installation finished without a restart. The test waited for completion and verified the linker before compiling.
3. NuGet installed the signed Windows software development kit packages 10.0.26100.9457. The test checked Microsoft's linker 14.52.37032.0 from the Microsoft C++ tools 14.52.37025, the headers and x64 libraries. Rust and Cargo 1.100.1 targeted `x86_64-pc-windows-msvc`. A Rust probe compiled, linked and confirmed support for fused multiply-add instructions.
4. PowerShell installed the Python manager package directly and installed Python 3.14.11. The WinGet repair used the Microsoft.WinGet.Client module and produced WinGet 1.30.320. Both the WinGet installation of Gyan.FFmpeg and the alternative version 9.1 full ZIP produced identical FFmpeg and FFprobe executables. The two installation methods were tested separately in this guest. A student chooses one.
5. Each project had a separate Python environment with JupyterLab 4.7.0. The twelve package checks passed. Each project had a separate [rustSolveIt checkout](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/tree/266393f94aeae2f2bdc30c1062e0d3b69052a5ae) and a successful `cargo build --release --locked -p posim`. Downloads overlapped, projects shared the guest's newly populated download caches and Cargo used up to six jobs per build.
6. CMake 4.1.2 and C3 0.8.7 came from their Windows x64 archives. An initial automated selection picked the Arm archive. The architecture check caught that mistake before use. The manual now names `c3-windows.zip` explicitly. The installed compiler and CMake executable matched the corresponding host files.
7. All six first C3 builds stopped at the first compilation command. The first Wolfram lesson's C3 verification also stopped there. The [C3 linker code](https://github.com/c3lang/c3c/blob/90de6bbabdd68f80fc3f558fdfae95faec69ca88/src/compiler/linker.c#L128-L195) could not discover the separately installed libraries and requested permission to obtain another set. No additional license was accepted. [The CMake fix](https://github.com/once-ere/kelvin-wave/commit/fc884edc7671da8d09527fd0c15a6c2879221ffa) checks the library search path and passes both directories to C3 in one argument. C3 uses its built-in linker with the Microsoft libraries. Cargo uses Microsoft's linker. All six C3 builds and the interrupted verification passed on retry. The six desktop projects also passed in CMake script mode and in configured builds using Ninja.
8. The licensed host ran the six Wolfram projects' table generation, numerical checks, execution, original media checks, publication and generated media checks. The [transfer program](../../windows/Published.cmake) exports only 18 specified files and their register. Tests included refusing an existing destination, a mismatched study and a changed answer. The guest supplied its own kernel and server configuration.

## What the printed and interactive tests establish

The [command record](commands.csv) lists the 2,328 PowerShell lines on pages 262–417 with repetitions and page numbers. Each C3 procedure has 197 lines and each Wolfram procedure has 191. Windows PowerShell parsed all twelve sets. The [print test](../../../ports/browser/printed-lessons.cjs) compared all 2,490 lines of code blocks, including configuration and text, in order across the Markdown, LaTeX and PDF. It also checked the six archive fingerprints, page numbers and expected results. The earlier desktop procedures still passed their 678-line check.

The command record describes the scope of each test. There was **one clean installation**. The machine-wide installation was shared across twelve separate project folders. Reviewed PowerShell scripts performed the installation and project steps with extra checks, some renamed variables and separate processes. The first run used the original instructions, then applied corrections in the guest. The scripts did not type every repeated installer command twelve times or repeat the desktop graphical installers. The browser tests used the revised launch, verification and reopen commands.

The [browser test](../../../ports/browser/windows-projects.cjs) used Playwright Core 1.66.1 with Node.js 24.13.0 to operate visible Edge 159.0.4402.55 in the guest. It suppressed the extra automatically opened browser window. For each project it opened the notebook, cleared and saved empty outputs, checked the live kernel, selected **Run All Cells**, waited for completion and inspected the results. It saved and shut down JupyterLab, checked the publication, then reopened in a new PowerShell process. The final answer remained visible and the saved file was unchanged. A third launch opened Jupyter's local HTML launch file directly. A temporary copy exercised Shift+Enter in order and **Restart Kernel and Run All Cells**. All three sessions in each successful test shut down cleanly. The source notebooks in Git were unchanged.

The browser ran from the original checkouts with the CMake repair and the Wolfram publication support supplied where needed. A separate download of [168ae33](https://github.com/once-ere/kelvin-wave/tree/168ae333e236b7353917892c2d3338cacff7088a) in the same guest checked the new PDF, compared the six archives and [rechecked the saved results and media](recheck.csv) with the published code. This last check reused the saved output files. It did not repeat installation or replace the interactive results.

## Verifying the answers and media

* Each saved source cell and reply matched the corresponding original lesson in order. The numerical comparison used the six significant digits printed in the manual. The [answer table](answers.csv) retains the guest's values, the model values and the recorded differences. These checks establish agreement for the supplied examples. They do not validate a model for arbitrary input data.
* All 60 still images decoded at 1,000 by 560 pixels in Edge. Their decoded pixels matched the corresponding local files. The [media register](media.csv) identifies each file by its SHA-256 fingerprint. I reviewed all six paired contact sheets for the content listed above.
* All 24 videos reached 8 seconds in the browser. FFprobe confirmed the expected sequence of 96 frame times at 12 frames per second in each AV1 video. The [playback table](playback.csv) distinguishes encoded frames from the times Edge reported to the test program and gives each replay capture interval. Edge reported 2,289 distinct frame times across the 24 plays. Fifteen players omitted only the time zero notification. Edge recorded one dropped frame during the C3 lesson 02 profile video even though the test received all 96 distinct times for that video. The browser's playback counters and its notifications are separate measurements. [Three direct replays](replays.csv) of the same file in guest Edge each reached 8 seconds with no additional drops. For each replay I opened a new page, paused at zero and measured the change in the browser counters from just before playback to its end. Those counters exclude any frames already processed before playback. The encoded frame count comes from FFprobe.
* The [numerical media checks](scientific.csv) used FFmpeg to decode all 2,304 guest video frames. For a map frame the test compares red, green and blue values with the model at 16,767 sites and takes the mean absolute channel error on a scale of 0 to 255. Each mean must remain below 5. A curve check looks for the expected colour close to the model position at each sampled horizontal coordinate. The check requires at least 475 hits per curve. The largest guest frame mean error was 1.54613 out of 255. Both comparison curves matched at all 481 positions. Both profile curves matched at all 480 positions in each still and every decoded profile frame. The table includes separate measurements by the licensed Wolfram publisher on the host.

## Repeating the checks

A student can choose one complete procedure in [the Sandbox index](../../../instructions.md#sandbox-publications). The following commands are for maintainers who want to repeat the automated checks. The test changes saved outputs. Use disposable copies.

On a computer with Node.js and `pdftotext` on the command search path, open PowerShell in the root of the checked-out repository. The commands below read the manual without executing commands extracted from the PDF.

```powershell
node ports/browser/printed-lessons.cjs
node ports/browser/printed-lessons.cjs --sandbox
```

In the guest, prepare one project through step 11 of its procedure. Retain the PowerShell environment, including the library and compiler paths. For the optional automated test install Node.js with npm in the guest and use a separate checkout for the browser program. For example, for C3 lesson 01 run the following commands from that same PowerShell window. The browser program uses Edge and the project folder names printed in the manual.

```powershell
Set-Location $HOME
git clone --branch main https://github.com/once-ere/kelvin-wave.git KelvinInspection
Set-Location KelvinInspection
npm.cmd ci --prefix ports/browser
node ports/browser/windows-projects.cjs "$HOME\KelvinC01" --manual 01-shallow-water/c3 --sandbox
if ($LASTEXITCODE) { throw 'C3 browser test failed' }
node ports/browser/windows-projects.cjs "$HOME\KelvinC01" --practice 01-shallow-water/c3 --sandbox
if ($LASTEXITCODE) { throw 'C3 exercise failed' }
```

For an imported Wolfram lesson add `--published` on both runs. With Wolfram lesson 01 prepared, the following example uses the guest's existing test checkout.

```powershell
Set-Location "$HOME\KelvinInspection"
$copy = "$HOME\KelvinW01"
$project = '01-shallow-water/wolframscript'
node ports/browser/windows-projects.cjs $copy --manual $project --sandbox --published
if ($LASTEXITCODE) { throw 'Wolfram publication browser test failed' }
node ports/browser/windows-projects.cjs $copy --practice $project --sandbox --published
if ($LASTEXITCODE) { throw 'Wolfram publication exercise failed' }
```

For lessons 02–06 use the corresponding home folder and project name printed in that procedure. Evidence appears under `support/target/windows-browser` inside each test project. With all twelve saved notebooks in their printed folders and `pdftotext` available, run `node ports/browser/printed-lessons.cjs --sandbox --saved` from the repository root. For this comparison I copied the saved notebooks to the host under the same relative folder names and verified their fingerprints. Changing the Windows profile path for the test caused MiKTeX to fail to load its configuration. The print test now accepts the parent folder of the copies in `$env:KELVIN_SAVED_ROOT` while retaining the normal profile. Both the desktop and Sandbox checks with `--saved` passed. The public record excludes runtime directories, launch credentials, private logs and executables.
