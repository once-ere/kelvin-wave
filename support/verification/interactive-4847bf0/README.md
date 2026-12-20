# Twelve interactive JupyterLab tests on local Windows

The measurements below refer to the original test. The example commands use the current project layout. See the [new layout and browser checks](../layout-985f3d9/README.md) for the repeat on Windows.

On 19 December 2026 I tested the six C3 builds and six WolframScript builds from [4847bf0](https://github.com/once-ere/kelvin-wave/tree/4847bf039de6a924041eb1d30c969264fe7f80d8). The [project index](../../../C3-WOLFRAM.md) lists the launch commands. I used a disposable local Git clone with the existing Python environment and rustSolveIt checkout linked into it. This preserved the owner's local change to Notebook 01. No reference override was active in the clone. The same computer supplied C3 0.8.7, CMake 4.1.2, Wolfram Language 15.0.1 and FFmpeg 8.1.1.

**All twelve runs passed.** Each run started a new JupyterLab 4.7.0 server from the project's `lab` command. [The browser test](../../../ports/browser/windows-projects.cjs) used Playwright Core 1.66.1 to operate visible, local Google Chrome 159.0.8154.108 with a fresh browser context. This was automated interaction through the real menus and players. The browser was opened by the test instead of the system's default browser association. The earlier command-line notebook tests ran separately.

## Evidence by lesson

Each preview shows the C3 view first and the WolframScript view second. The five stills in each view are the two explanatory diagrams, comparison graph, initial colour map and two-panel graph. The extra pictures show the two players during replay. The counts in the middle columns apply to **each** implementation.

| Lesson and browser captures | All cells | Code cells | Fresh replies | C3 | WolframScript |
|---|---:|---:|---:|---|---|
| [01 Shallow water](01-shallow-water.jpg) | 18 | 3 | 14 | Pass | Pass |
| [02 Baroclinic ocean](02-baroclinic-ocean.jpg) | 15 | 3 | 19 | Pass | Pass |
| [03 Rotating channel](03-rotating-channel.jpg) | 15 | 3 | 21 | Pass | Pass |
| [04 Equatorial topology](04-equatorial-topology.jpg) | 17 | 4 | 14 | Pass | Pass |
| [05 Warming climate](05-warming-climate.jpg) | 16 | 3 | 21 | Pass | Pass |
| [06 Fjords and lakes](06-fjords-lakes.jpg) | 17 | 4 | 33 | Pass | Pass |

[The run register](runs.csv) gives the numbers of cells and outputs, the exit result and the SHA-256 digests before and after the browser save. A digest is a value calculated from all the bytes in a file. The [media register](media.csv) includes 60 still images and 24 videos. The [presentation times](playback.json) record what the browser reported during the first uninterrupted playback. The command logs for [C3](c3-commands.txt) and [WolframScript](wolfram-commands.txt) record all six preparation steps for every project. The preview sheets use reduced copies of browser screenshots. Pixel comparisons used the original image dimensions.

## What the browser test did

1. Opened `lesson.ipynb` at the root of the selected project's `build` folder. Checked the lesson heading and waited for **posim (physical_object) | Idle**. Both languages generate posim notebooks.
2. Clicked **Edit → Clear Outputs of All Cells**, then **File → Save Notebook**. Read back the saved file and required empty output lists and empty execution numbers before starting. This prevents previously published answers from passing the execution test.
3. Clicked **Run → Run All Cells** and **File → Save Notebook**. Required consecutive execution numbers from 1, unchanged cell types and source text, the posim kernel, and exact agreement of every displayed answer with its reference. Across the two implementations, 40 code cells returned 244 replies.
4. Scrolled through the notebook as JupyterLab loaded the cells. Checked the visible size, the original 1000 × 560 dimensions and all decoded pixels of each still against the intended local image. I reviewed the captured diagrams, axes, legends, maps and profile panels.
5. Clicked the native player on each video, observed the clock advancing, waited for the end at 8 seconds and recorded frame times. Each movie was replayed for a screenshot so capturing an image would not interrupt the first playback. I checked motion in both panels and the change in the wave field.
6. Used **File → Shut Down** and confirmed the dialog. Required a successful launcher exit, no remaining server or kernel records in the project's private runtime directory and unchanged saved results.

Each of the 24 generated videos contained 96 AV1 frames at 12 frames per second. FFprobe checked all encoded presentation times. Each project's `media-built` command decoded its two generated videos separately from Chrome. Their [scientific checks](../c3-wolfram/README.md) examine 16,767 locations per field frame and 480 points on each moving trace per profile frame. All 2,304 encoded frames passed. The separate `media` action also checked the original material.

Chrome reported zero dropped frames. It sent 2,290 distinct frame times across the 24 plays. A browser callback is a notification that a picture was submitted for display. All twelve map players first sent that notification at 83 milliseconds. Eleven profile players sent all 96 times. The WolframScript lesson 04 profile player omitted notifications at 3,667 and 3,750 milliseconds. Both times were present in the decoded file. These notifications cannot establish that the screen displayed every single picture. The browser's cumulative frame counters were 96 for the maps and 100 for the profiles. I used the file measurements to count encoded frames and the browser to establish continuous playback to the end.

## Error found and corrected

A normal save in JupyterLab changed the file's indentation, split strings into arrays of lines and added a language media type. The original combined check stopped on `01-shallow-water/c3/build/lesson.ipynb` with “Changed after publication” even though the three code cells and 14 answers matched. The [fix in cc40b7d](https://github.com/once-ere/kelvin-wave/commit/cc40b7de34d3dbd4ffd8d20fde9b556a856adf51) compares the saved notebook in memory using its publisher's normalization rules. The 17 other files in each project still require their original file digests. Neither reader rewrites a save.

I applied the corrected readers and verifier to the test checkout while keeping the six models, all notebooks, the media and the launchers at the tested revision. Both language readers accepted the harmless reformatted example and rejected a changed numerical answer, a missing output, edited code and a Python kernel. The [regression test](../c3-wolfram/TestSaves.cmake) checked that none of the ten reads altered a sample. All twelve real browser saves passed the corrected check. The full verifier also checked the two guide conversions.

The shared notebook opening text describes the Rust source project. It can misdirect a reader to Cargo after finishing a generated project. Each of the twelve project guides now gives its own save and verification instructions. The generated file to open is `build/lesson.ipynb`. The intermediate `input.ipynb` and `fresh.ipynb` files serve the publishing process.

## Reproduce the browser tests on the prepared Windows computer

The individual README files contain the manual steps. For the repeatable browser test, start with a checkout containing the test scripts, installed local tools, Google Chrome and Node.js with npm. Close any previous test server. Leave Chrome visible during playback. The following commands create a disposable checkout. The **Clear Outputs** action affects its generated copies. Keep the original checkout separate.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
$source = (Get-Location).Path
$trial = Join-Path $source ('tmp\lab-' + [guid]::NewGuid().ToString('N').Substring(0,8))
git clone --local --no-hardlinks . $trial
if ($LASTEXITCODE) { throw 'Could not create the separate checkout' }
foreach ($folder in '.venv','.upstream') {
    New-Item -ItemType Junction -Path (Join-Path $trial $folder) -Target (Join-Path $source $folder) -ErrorAction Stop
}
npm.cmd ci --prefix ports/browser --ignore-scripts --no-audit --no-fund
if ($LASTEXITCODE) { throw 'Could not install the locked browser library' }
$env:KELVIN_REFERENCE = $null
$cmake = 'C:\Program Files\CMake\bin\cmake.exe'
$wolfram = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
$lessons = '01-shallow-water','02-baroclinic-ocean','03-rotating-channel','04-equatorial-topology','05-warming-climate','06-fjords-lakes'
Set-Location -LiteralPath $trial
foreach ($lesson in $lessons) {
    foreach ($action in 'tables','check','execute','media','build','media-built') {
        & $cmake "-DRUN=$action" -P ".\$lesson\c3\CMakeLists.txt"
        if ($LASTEXITCODE) { throw "C3 failed for $lesson $action" }
        & $wolfram -script ".\$lesson\wolframscript\main.wls" $action
        if ($LASTEXITCODE) { throw "Wolfram failed for $lesson $action" }
    }
}
& $cmake '-DRUN=' -P .\c3-windows-build-lab-typeset\CMakeLists.txt
if ($LASTEXITCODE) { throw 'C3 guide failed' }
& $wolfram -script .\wolfram-windows-build-lab-typeset\main.wls
if ($LASTEXITCODE) { throw 'Wolfram guide failed' }
node (Join-Path $source 'ports\browser\windows-projects.cjs') $trial
if ($LASTEXITCODE) { throw 'Browser test failed' }
& $cmake -P .\support\verification\c3-wolfram\Verify.cmake
if ($LASTEXITCODE) { throw 'Publication verification failed' }
& $cmake -P .\support\verification\c3-wolfram\TestSaves.cmake
if ($LASTEXITCODE) { throw 'Save regression failed' }
Set-Location -LiteralPath $source
```

A junction is a directory link. The trial uses the existing environment and engine through these links. Do not remove files inside those two linked directories. The browser measurements and screenshots remain under `support/target/windows-browser` in the trial. Do not publish runtime records or browser login URLs. On an individual retry start with a fresh publication of the affected lesson. Pass its folder name, for example `01-shallow-water/c3`, after `$trial` on the Node command line. The browser test refuses to clear a notebook whose bytes already differ from the original.
