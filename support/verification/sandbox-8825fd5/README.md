# Windows 11 Sandbox test of all 18 notebooks

## Which test was run

The [tested revision](https://github.com/once-ere/kelvin-wave/tree/8825fd5f77bab6d2f66c63b07401cef57b206b8d) was the tip of `main` when the test began on 19 December 2026. The **host** is the physical computer. The **guest** is a temporary copy of Windows created by Windows Sandbox. No previous Sandbox was running. The host opened a new guest with the six settings lines from [instructions.pdf](../../../instructions.pdf), page 110. These specify software graphics, 16,384 MiB of memory and disabled camera and microphone input. The guest reported Windows 11 Enterprise x64 build 26100, an Intel Core Ultra 9 275HX, 24 logical processors and Windows PowerShell 5.1.26100.10248.

The [starting inventory](baseline.csv) preceded the installations. None of the 22 developer commands or the 13 checked development and project locations were present. Edge was available. WinGet, Microsoft Store, App Installer and the Python installation manager were absent. This inventory checks the specific prerequisites in the manual. It does not enumerate every installed Windows component.

The two indexes on pages 1 and 261 identify the Sandbox instructions. The test followed pages 110–175 and 262–417. The PDF in every checkout matched the host copy. Its **SHA-256 fingerprint**, a number calculated from all the file bytes to detect a change, was `08feb3033801e75a1d1df18881b9059a198184389c08f1b1e228f86ef5c99462`.

### How the test differs from typing the instructions by hand

* One new guest served the whole course. Windows Sandbox command-line tools started the desktop and ran reviewed Windows PowerShell scripts under the guest account. Two test folders were mapped after startup. A read-only folder supplied the test instructions and browser checks. An initially empty writable folder collected the results. The guest downloaded all its development tools and project files. No host Python environment, compiler, kernel, lesson executable or activation was supplied.
* The programs installed once in the guest remained available to subsequent procedures. Each of the 18 projects had a separate GitHub download, local Python environment and build of the [pinned Windows calculator](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/tree/266393f94aeae2f2bdc30c1062e0d3b69052a5ae). Two projects could be preparing at the same time. The primary video measurements ran in sequence. The tests used scripts to enter commands, check results and operate the visible Edge interface.
* The **kernel** is the program that receives the instructions in a notebook cell. All three editions use the posim kernel. The six Rust programs built with Cargo and the Microsoft linker. The six C3 programs compiled and linked through CMake, using the [built-in C3 linker](../../c3/Build.cmake) and the installed Microsoft libraries. These C3 programs generated new media. The six WolframScript procedures imported the supplied publications, checked their fingerprints, ran the cells in posim and checked the media using the corresponding C3 models. The guest had no licensed Wolfram installation. Rebuilding the publications in Wolfram Language is outside the printed Sandbox procedure.
* The browser test used Node.js 24.13.0 with Playwright 1.66.1 and Edge 159.0.4402.55. These are test tools. To avoid opening two tabs, the test disabled automatic browser launch and opened JupyterLab through the local launch file for the selected server. It kept authentication enabled. No server addresses, session credentials or private configuration files are included here.

## Installation and line-by-line results

The [command record](commands.csv) lists each printed PowerShell line in page order. The page and item numbers identify repeated commands. The time columns use the local clock with its UTC offset. The first and last entries refer to the primary procedure and one reopening. A blank time means there was no individual timestamp for that line.

| Treatment of printed lines | Lines | Meaning |
|---|---:|---|
| execute | 1,367 | Executed and recorded in the guest |
| resumed | 7 | Rust 01, items 128–134, recorded after resuming the first checkout |
| shared Kelvin01 | 1,003 | These lines installed shared prerequisites, already satisfied by the identical line in the first Rust procedure |
| shared KelvinC01 | 209 | The 19 lines to install CMake and C3 were already satisfied for the 11 later procedures |
| method B omitted | 198 | The book offers two FFmpeg methods. Method A succeeded. The 11 alternative WinGet lines in each procedure were skipped |
| reopen | 516 | A separate PowerShell process executed the last page. Its script was compared line by line with that page and the reopened answer was checked |
| **Total** | **3,300** | **Six procedures each of 162, 197 and 191 lines** |

The [tool fingerprints](tools.csv) include the checked installers and programs. A blank signature field means that this inventory records no separate publisher result for that file. Both Microsoft software development kit packages passed NuGet signature verification. The signed x64 linker version was 14.52.37032.0. The three required library checks passed in the original and reopened sessions. The quiet Microsoft Build Tools installer returned zero after 22 minutes 51 seconds. [Eleven package log intervals](installer.csv) were approximately 120 seconds each, measured from the start of package verification to the signature log entry. These timestamps do not identify a cause for the delay.

The guest installed Git 2.56.1.windows.2, Microsoft C++ tools 14.52.37025, Windows development kit packages 10.0.26100.9457, Python 3.14.11, Rust and Cargo 1.100.1, JupyterLab 4.7.0, FFmpeg and FFprobe 9.1, CMake 4.1.2 and C3 0.8.7. Every checkout used the processor test in the manual and reported no broken Python package requirements. The [working session records](runs.csv) give each notebook's original Git revision, saved file fingerprint, reopened fingerprint, live kernel, execution counts and shutdown results.

## Browser and mathematical checks

For each notebook the browser program checked the visible lesson heading, the **posim (physical_object)** indicator, the live kernel name and its idle state. It chose **Edit → Clear Outputs of All Cells**, saved and confirmed the empty result. It then chose **Run → Run All Cells**, saved, inspected the pictures and played both videos. The test chose **File → Shut Down**, confirmed the action and waited for the launcher to exit. The language-specific checks read the resulting notebook and files.

The last page of each procedure reopened the saved notebook in a new PowerShell process. Its temporary compiler settings were removed and the original command search path was restored first. The browser test located the last saved answer and required the saved file to remain unchanged. In a third session, a separate copy was used for **Shift+Enter** on each code cell and **Restart Kernel and Run All Cells**. This exercise kept the primary file intact.

A **reply** is a displayed result from a code cell. Some replies confirm that a quantity was set or a function was defined. The [full replies](replies.csv) include these confirmations. The [numerical comparisons](numbers.csv) record the calculator values, publisher results and absolute differences. The answer pages show numbers rounded to six significant digits. The following counts combine all three editions. The image links open sheets of browser captures with Rust, C3 and the WolframScript publication in adjacent columns.

| Browser captures | PDF pages for Rust, C3 and WolframScript | Code cells | Replies | Numerical checks |
|---|---|---:|---:|---:|
| [01 · Shallow water](01.jpg) | 110–120, 262–274, 275–287 | 9 | 42 | 18 |
| [02 · Two ocean layers](02.jpg) | 121–131, 288–300, 301–313 | 9 | 57 | 27 |
| [03 · Rotating channel](03.jpg) | 132–142, 314–326, 327–339 | 9 | 63 | 27 |
| [04 · Equatorial waves](04.jpg) | 143–153, 340–352, 353–365 | 12 | 42 | 27 |
| [05 · Warming and rainfall](05.jpg) | 154–164, 366–378, 379–391 | 9 | 63 | 30 |
| [06 · Fjords and lakes](06.jpg) | 165–175, 392–404, 405–417 | 12 | 99 | 48 |
| **Total** | **18 notebooks** | **60** | **366** | **177** |


All 366 replies matched the text in the corresponding published notebook. All 177 numeric replies matched the rounded numbers in the PDF. Comparison with the three language implementations is a different test. The fourth column in [numbers.csv](numbers.csv) is the Rust, C3 or Wolfram value for the edition in the first column. The Wolfram values came from the checked publication. Of 177 reported absolute differences, 52 were nonzero. The largest was about 1.48 × 10⁻¹² in the units of the corresponding quantity. The six Rust projects passed 25 Cargo tests in total, excluding the repeat runs.

## What the pictures and playback established

Each edition has two explanatory diagrams, two graphs, a map of the field and two eight-second videos. That gives 90 still images and 36 videos. The [browser records](media.csv) include the file fingerprints, playback end times and the time of each distinct video frame that Edge reported to the test program. The browser showed the expected pixels in every still image. Both videos in every lesson reached eight seconds, reported zero dropped frames and played again for a second observation. The browser reported 95 or 96 distinct presentation times per video. A browser callback can miss a presentation time. The separate decoding check covers every frame.

For the [model comparisons](model-checks.csv), the verification programs looked near the calculated curve locations for the corresponding line colours. They found at least 479 of 481 samples per comparison curve and 480 of 480 samples per profile curve in the stills and in every video frame. At 16,767 locations in each field frame, they compared the decoded colours with the model. The largest mean absolute error for a frame was 1.54613 on a colour scale from 0 to 255.

The [decoded image records](decoded.csv) cover 90 stills and 3,456 video frames in order. Each picture is 1,000 pixels wide and 560 pixels high. Each pixel contributes one byte each for red, green and blue, in that order. The host decoded the guest files and computed the fingerprint of each picture. For the 84 files identical to the publication, the same bytes supplied both sides of the comparison. For the 42 newly generated C3 files, the encoded files differed and both versions were decoded separately. **All 3,546 pictures matched pixel for pixel.** The comparison tests the displayed result. It does not establish which part of the encoding process changed the file bytes.

I also inspected the six sheets linked above. In particular, the two warming scenarios in lesson 05 start at the same speed and diverge. In lesson 06 the fjord current decreases with distance and the wave weakens offshore. The sheets show one instant from each replay. Small differences in the displayed times between columns come from the timing of the screen capture. Frame comparisons use the same frame number on both sides.

## Failures and corrections

1. In Rust 01 a simultaneous read of the temporary progress file blocked a write at item 128. The recording scripts were changed to allow reading during a write and to retry a failed write. Items 128–134 were repeated in the existing checkout. The temporary transcript checker also read a UTF-8 file using the default Windows PowerShell text encoding. Reading explicitly as UTF-8 recovered the expected text. UTF-8 is a rule for representing characters as bytes.
2. In Rust 02 the primary notebook and its two later sessions completed, but the extra terminal comparison failed. Windows PowerShell 5.1 interpreted the bytes sent through a pipe by posim using code page 437, a different character encoding. The em dash in reply 16 became `ΓÇö`. The [controlled comparison](encoding.csv) repeated the same program with the original encoding, UTF-8 and the restored encoding. The nine numbers matched every time. Only UTF-8 recovered the entire text.
3. The original Rust 02 failure was the one nonzero result in the 16-project batch after the first two installations. It remains a failed attempt. A second terminal run supplied the corrected transcript for comparison. The [PowerShell driver](../../../ports/browser/current-shell.ps1) now selects UTF-8 for Rust output capture and restores the prior encoding even after an error. The [browser checker](../../../ports/browser/windows-projects.cjs) now compares the whole terminal transcript with the expected text. Checking only the final reply number would miss this error.

4. The [two repeat runs](repeats.csv) used fresh GitHub downloads of Rust 01 and 02 in the same guest with the installed prerequisites. Both used the corrected driver and full transcript check. Both passed the build, Cargo tests, command-line checks, all three JupyterLab sessions and all media checks. Each new notebook save and its seven media files matched the corresponding primary files by fingerprint. The table of 18 results counts each project once.
5. After checking the records outside the guest, I closed that Sandbox. The Windows Sandbox list was then empty. No change to the printed instructions, model code, lesson files or published media was required by these observations.

## Reproducing the checks

For a student, choose a lesson in the table above and follow the page range for your edition in the [PDF](../../../instructions.pdf). The first page of each range starts with setting up the guest. Use the FFmpeg download under method A in this environment. Keep the guest open through the check in a second PowerShell window. Record your results outside it before closing the guest.

### Optional automated browser check for maintainers

The following example tests the first Rust notebook. Use a disposable guest. The test clears, executes and saves a working notebook. It requires the helper files alongside this report, which extend the earlier browser checker to the Rust Sandbox procedures. The tested project itself can be checked out at the revision at the top of this report.

1. In the guest, start Windows PowerShell as directed on page 110. For the optional observer, use a session that allows locally written scripts. This test used `powershell.exe -NoProfile -ExecutionPolicy RemoteSigned` for that process. Before changing the command search path, run the first command below. It records the initial path for the second window.
2. Follow pages 110–116 through the `execute` command in step 9. Keep that PowerShell window in the lesson folder. Use the copy in the printed home folder. For the test, make Edge and the Windows x64 distribution of Node.js 24.13.0 with npm available inside the guest. The example assumes its extracted folder is `C:\inspection\node-v24.13.0-win-x64`. Copy the contents of [ports/browser](../../../ports/browser) from the revision containing this report into `C:\inspection`. The project under test stays separate. Use the second block to install the browser utilities.
3. Run the final block in that same window. It uses the printed launch and verification commands. A failed program stops the test. The observer handles the visible JupyterLab actions, second window and extra practice run. Its logs are under `support\target\windows-browser` in this checkout. For the other Rust lessons, use each one's own folder and its project name in `-Lesson` within a fresh checkout. The [two examples for C3 and published Wolfram lessons](../sandbox-5cd91c3/README.md) use their own printed commands and start at the checkout root.

~~~powershell
# Before installation
$env:KELVIN_INITIAL_PATH = $env:Path
~~~

~~~powershell
# After step 9, in the lesson folder
$env:Path = "C:\inspection\node-v24.13.0-win-x64;$env:Path"
npm.cmd ci --prefix C:\inspection --ignore-scripts --no-fund --no-audit
if ($LASTEXITCODE) { throw 'Browser dependency installation failed' }
~~~

~~~powershell
& C:\inspection\current-shell.ps1 -Lesson '01-shallow-water/rust' -LaunchAndCheck {
    cargo run --release --locked -- lab
    if ($LASTEXITCODE) { throw 'Launcher failed' }
    cargo run --release --locked -- check
    if ($LASTEXITCODE) { throw 'Saved notebook comparison failed' }
    cargo run --release --locked -- execute
    if ($LASTEXITCODE) { throw 'Fresh execution failed' }
    cargo run --release --locked -- media
    if ($LASTEXITCODE) { throw 'Media verification failed' }
    ..\..\.upstream\target\release\posim.exe --script lesson.posim
    if ($LASTEXITCODE) { throw 'Terminal execution failed' }
}
~~~

### Comparing the saved answers with the manual

On the host use Node.js and `pdftotext` with the project root as the working directory. Before closing the guest, save the 18 notebooks outside the guest under a single parent folder. Preserve their relative paths. For example, the three paths for lesson 01 begin with `Kelvin01\01-shallow-water\rust\`, `KelvinC01\01-shallow-water\c3\build\` and `KelvinW01\01-shallow-water\wolframscript\build\`. Keep the filename `lesson.ipynb` in each. Compare the saved file fingerprints with the observer records. In this example the parent is `D:\KelvinResults`. Substitute your own folder.

~~~powershell
$env:KELVIN_SAVED_ROOT = 'D:\KelvinResults'
node ports/browser/printed-lessons.cjs --sandbox --originals --saved
if ($LASTEXITCODE) { throw 'Rust answer comparison failed' }
node ports/browser/printed-lessons.cjs --sandbox --saved
if ($LASTEXITCODE) { throw 'C3 or Wolfram answer comparison failed' }
~~~

The [manual checker](../../../ports/browser/printed-lessons.cjs) compares the printed code and example lines in order with the Markdown and LaTeX sources. The Rust check covered 1,044 lines and the other check covered 2,490. These counts include configuration and example text in addition to the 3,300 PowerShell lines. The separate comparison with the ordinary desktop answer pages also passed for the twelve C3 and WolframScript saves. That last comparison did not install the desktop editions in the guest.
