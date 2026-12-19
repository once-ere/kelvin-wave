# Clean Windows 11 installation and JupyterLab checks

19 December 2026. Source for all six downloads was [`a611084`](https://github.com/once-ere/kelvin-wave/tree/a61108432de23ba0766674b247f8486e17f66236). The Windows calculator was [`266393f`](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/tree/266393f94aeae2f2bdc30c1062e0d3b69052a5ae). The [original PDF](https://github.com/once-ere/kelvin-wave/blob/a61108432de23ba0766674b247f8486e17f66236/instructions.pdf) and [revised PDF](../../../instructions.pdf) have separate SHA-256 file fingerprints in [downloads.csv](downloads.csv).

## What a new user would encounter

The original Windows instructions assumed the guest could open an MSIX application package or use Microsoft Store to install App Installer. The first clean Windows Sandbox had neither the file association nor the Store. The commands `py` and `winget` were unavailable. I stopped that guest during the recommended Visual C++ installation after recording the failure. That installation never finished. Its duration alone was not evidence of failure.

I started a second empty guest, installed the x64 Microsoft C++ tools and obtained the matching Windows libraries separately. I registered the Python manager with `Add-AppxPackage`. This avoids the missing file association. I also installed WinGet with Microsoft's PowerShell module. A restricted PowerShell process could not find the module's repair command. A process with the RemoteSigned policy found it and completed the repair. The printed setting applies to that guest process alone. The ZIP option needs no repair. The second guest had both movie installations when the lessons ran.

**Which instructions to print.** Open the [new manual](../../../instructions.pdf) on the physical computer. Choose your lesson in the Sandbox column on page 1. The guest must stay open until you record the results. The instructions for a regular Windows desktop with App Installer remain separate.

## Starting conditions and scope

The [two inventories](baseline.csv) cover the first sign-in of each guest. Windows 11 Enterprise x64 build 26100 ran on an Intel Core Ultra 9 275HX. The guest had 16 GiB of memory, software graphics, networking and Microsoft Edge. The tests used the Sandbox account with administrative privileges, Windows PowerShell 5.1.26100.10248 and no preinstalled developer tools. The automation started guest script processes with a temporary execution policy override. I separately tested the default Restricted policy and the process-only RemoteSigned setting for the WinGet repair. No persistent execution policy was changed. The command, directory, package and association checks describe what was tested. They cannot prove the absence of every possible development file.

The test configuration disabled clipboard, microphone and camera, mounted commands and the original manual read-only, and provided a separate writable results folder. The printed configuration needs no mounted folders and permits copying commands. No host installation, Rust cache, virtual environment, precompiled project, local notebook edit or host account was supplied. Playwright 1.56.0 for browser automation was installed inside the guest in a separate Python environment. Only the test needed it.

### How to read the command record

[commands.csv](commands.csv) lists the 46 Windows command lines per lesson in print order. Page numbers for the original Windows desktop and new Sandbox procedures are separate. I extracted each line from the original PDF, checked it against the Markdown and used it in the guest. The first four lines of each section refer to the same initial installation. They were run once for the guest. Line 4 uses `--exact` in the desktop column and the equivalent `-e` in the Sandbox WinGet option. It succeeded after the missing program was installed. A pass describes the corrected run.

The six project folders were separate Git clones of `main`, each with its own Python packages, calculator checkout and Cargo build directories. The guest shared the installed tools and download caches. Installation used automated PowerShell processes. The installers ran unattended. Checks of installation state and code signing replaced installer dialogs. Independent downloads overlapped the Visual Studio installation. Compilation waited for successful completion. The tests exercised the steps for the supplied inputs, including reopening. They did not rehearse enabling Sandbox in Windows Features, manually clicking installers, alternate operating systems, every recovery branch, or a third clean install of the newly typeset PDF.

## FFmpeg installation experiments

- During the first attempt the WinGet command could not start. After the repair, `winget install --id Gyan.FFmpeg --exact --source winget` installed the full 9.1 package. I removed that guest package for a separate test of the short command.
- `winget install --id Gyan.FFmpeg -e` reached a Microsoft Store source agreement. The unattended session could not answer the prompt and returned `0x8a150042`. I did not accept those terms. `winget install --id Gyan.FFmpeg -e --source winget` succeeded. These trials do not establish whether a nonadministrator account would encounter a prompt.
- Downloading `https://gyan.dev` into `ffmpeg.zip` produced 4,134 bytes beginning with `<!DOCTYPE html>`. Expansion reported that the end of the central directory could not be found. No executable was extracted. The temporary file was removed.
- The [9.1 full ZIP](https://github.com/GyanD/codexffmpeg/releases/download/9.1/ffmpeg-9.1-full_build.zip) was 264,268,459 bytes. Its fingerprint matched WinGet's package record. I extracted the archive below the guest account's local Programs folder. Both executable fingerprints matched the WinGet installations. I checked both versions and removed the temporary download. For the browser and media tests, odd lessons selected WinGet and even lessons selected the extracted binaries.

### Installation references

Microsoft documents [installing Sandbox](https://learn.microsoft.com/en-us/windows/security/application-security/application-isolation/windows-sandbox/windows-sandbox-install), [Sandbox launch files](https://learn.microsoft.com/en-us/windows/security/application-security/application-isolation/windows-sandbox/windows-sandbox-configure-using-wsb-file) and [installing WinGet in Sandbox](https://learn.microsoft.com/en-us/windows/package-manager/winget/). Python documents [Windows installation](https://docs.python.org/3/using/windows.html). Microsoft publishes the [C++ tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/) and [x64 SDK package](https://www.nuget.org/packages/Microsoft.Windows.SDK.CPP.x64/10.0.26100.9457). I downloaded all five setup files again using the manual's addresses. Each matched the corresponding installation file byte for byte.

## Microsoft compilation

Git for Windows was 2.56.1.windows.2, Python was 3.14.11, Rust and Cargo were 1.100.1, and JupyterLab was 4.7.0. The Build Tools installer returned 0 after 22 minutes 47 seconds. The Microsoft installation inventory reported version 18.13.12514.329 in `C:\VS`, complete, launchable and requiring no reboot. The [eleven recorded intervals](installer.csv) between the Windows Installer package verification and signature messages were 120.199 to 120.262 seconds each. Those log intervals identify where time elapsed. They do not establish the cause of the delays.

The compiler target was `x86_64-pc-windows-msvc`. The MSVC tool directory was 14.52.37025. Each build checked Microsoft's signature on `link.exe` version 14.52.37032.0, the required libraries and the processor's fused multiply-add support. The kit packages were Microsoft.Windows.SDK.CPP and Microsoft.Windows.SDK.CPP.x64 version 10.0.26100.9457. I used Cargo's locked release builds and captured the Rust compiler's linker invocations. The calculator dependency `spec_math` reported deprecated floating-point constants. The tests retained the specified dependency versions.

Windows reported valid Microsoft signatures for the guest system copies of `vcruntime140.dll` 14.52.37029.0 and `ucrtbase.dll` 10.0.26100.10248. Microsoft's dependency listing showed the Visual C++ runtime import in each calculator and lesson executable. [builds.csv](builds.csv) records the resulting file fingerprints. Build directories and embedded paths can affect executable fingerprints.

The first test controller read an empty process exit value after waiting asynchronously and stopped its queue. I checked the separate per-command results and final success markers for 01–03, then launched 04–06 with that reporting problem corrected. The empty value was confined to the controller. All twelve compiler and linker runs and the individual Cargo checks were verified separately.

## Browser and media procedure

I used the lesson launcher with a server bound to the guest's loopback address. Automatic opening of the default browser was disabled for the test. Playwright opened the server's own lesson address in a visible Microsoft Edge window inside Sandbox. The test used a 1520 by 1020 browser viewport. The automation followed the JupyterLab menus. It did not issue code execution requests through the server API.

1. Read the active session to confirm the live kernel was `posim`. Select the lesson heading, then choose **Edit > Clear Outputs of All Cells**. Save a temporary copy in place inside the guest. Confirm every code cell had no output and no execution number.
2. Choose **Run > Run All Cells** and wait for Idle. Inspect the displayed media while scrolling. Check for mathematics rendering errors. Save again. Compare every cell's source, every execution number in order and every text reply against the corresponding Git object. Check the kernel in both the file and the running session.
3. Use **File > Shut Down** and confirm. Check the server exit code, shutdown messages, removal of runtime files and absence of Python shutdown errors. Run the four printed commands for the saved notebook, a new execution, media validation and the plain text script.
4. Start a new PowerShell process, restore the tool paths, reopen the lesson in Edge with the printed Cargo command, verify the saved answers and kernel again and shut down. Only the guest copies were written.

The [notebook measurements](notebooks.csv) distinguish saved answers from a new calculation. Each check counts numerical comparisons per invocation. Repeating it before and after the browser run does not increase the number of distinct comparison cases. The two notebook fingerprints correspond to the empty and saved copies in the disposable guest.

### Reading the media measurements

[media.csv](media.csv) has one row per published file. The SHA-256 fingerprint in each row was checked against the file at the tested revision. I also reviewed the browser captures for all diagrams, graphs, maps and a replay of each video.

- **Still pictures.** A separate decode of each published PNG supplied the reference pixels. The browser compared every colour and transparency value in the rendered image at its native resolution of 1,000 by 560. This checks which file JupyterLab displayed. Model checks use the printed axes and values separately.
- **Movies.** A click on the visible player started playback. Both players in each lesson reached 8 seconds. A second play allowed a mid-movie capture without interrupting the measured run. A callback is a notification from the browser when a video frame is presented. The test required at least 90 distinct matching timestamps, the first within 100 milliseconds of the start and the last after 7.8 seconds. The browser's cumulative playback counters and the number of distinct notifications are recorded separately. Neither measures the number of frames in the file.
- **File checks.** For each AV1 movie, ffprobe confirmed 1,000 by 560 pixels, 12 frames per second and 96 frame timestamps, each within the corresponding millisecond rounding interval. FFmpeg decoded all frames. The [map audit](../../src/draw/audit.rs) computes expected colours on a grid of 16,767 sites per frame, checks the initial still exactly there and tests the decoded mean absolute error per colour channel against a limit of 5 on a scale of 255. The [profile audit](../../src/draw/profiles.rs) tests 480 positions on each curve for the still and every decoded movie frame. It checks for motion in both panels and requires at least 475 matches per curve.

### Why a graph can pass with fewer than 481 matches

[samples.csv](samples.csv) gives the actual counts. The comparison graph check recomputes each of the two curves at 481 positions. It looks for the curve colour within five pixels horizontally and vertically of each predicted point. The published criterion requires at least 475 matches per curve. I checked all misses using the graph data, the axis limits in each lesson and the [drawing routine](../../src/draw.rs).

- In lessons 02, 05 and 06 the second curve ends during a gap in the red dashes. The line alternates 11 pixels of colour with 6 pixels of space. At the right boundary the path lengths modulo 17 pixels are about 16.48, 16.35 and 16.26 pixels respectively. The closest qualifying red pixel was seven pixels away in each case.
- In lesson 05 both curves start at 15 metres per second. At the next sampled temperature increase the two predictions differ by only about 0.015 metres per second, or 0.31 vertical pixels. The red line is drawn last. It covers the first two teal points in the search area. The nearest visible teal pixels were eight and six pixels away.

These five positions reflect the drawing order and dash pattern. I kept the data, graph files and test thresholds unchanged.

## Manual checks

I built the new PDF twice with MiKTeX pdfLaTeX. The 175 pages include the original 18 desktop procedures and six complete 11-page Sandbox procedures. All 24 index destinations, printed page numbers, section lengths, lesson names and numerical examples were checked. The Markdown and LaTeX program blocks matched. All 1,896 shell command lines matched the extracted PDF text in their respective sections. I rendered every page, inspected the page layouts, checked the margins and found no LaTeX warnings or overfull boxes. The 12 PowerShell procedures passed parsing in the guest's Windows PowerShell 5.1. The 12 Bash procedures passed syntax checking on the host. Syntax checking does not establish that every branch ran.
