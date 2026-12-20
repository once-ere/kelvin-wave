# Local Windows 11 test with Wolfram 15.0.1

**19 December 2026.** The [tested revision](https://github.com/once-ere/kelvin-wave/tree/41a06eebe16005176b0215d8ed9a2fda0b34972c) was the tip of `main` at the start. This run used the installed tools on the physical Windows 11 computer. All six WolframScript notebooks, their calculation tables and their media were built from source with the licensed local Wolfram engine. No publication archive supplied a build input. This differs from the [earlier Sandbox run](../sandbox-8825fd5/README.md), where the Wolfram publications were imported.

## Results by lesson

Each row covers the Rust, C3 and WolframScript editions. A **kernel** is the program that evaluates notebook cells. The three editions use the same posim kernel. The code that publishes the lesson and performs independent numerical checks is different for each edition. A **reply** is one result from the calculator, including messages that confirm a definition. The numerical column counts only the replies that consist of a number.

Select a lesson in the first column to see the images captured in JupyterLab. Each sheet places Rust on the left, C3 in the middle and WolframScript on the right. The last two columns identify the desktop pages of [instructions.pdf](../../../instructions.pdf). The two page ranges in the last column give C3 first and WolframScript second.

| Lesson and browser captures | Notebooks | Code cells | Replies | Numerical | Rust | C3 and WolframScript |
|---|---:|---:|---:|---:|---|---|
| [01 · Shallow water](01.jpg) | 3 | 9 | 42 | 18 | 2–7 | 177–183, 184–190 |
| [02 · Two ocean layers](02.jpg) | 3 | 9 | 57 | 27 | 20–25 | 191–197, 198–204 |
| [03 · Rotating channel](03.jpg) | 3 | 9 | 63 | 27 | 38–43 | 205–211, 212–218 |
| [04 · Equatorial waves](04.jpg) | 3 | 12 | 42 | 27 | 56–61 | 219–225, 226–232 |
| [05 · Warming and rainfall](05.jpg) | 3 | 9 | 63 | 30 | 74–79 | 233–239, 240–246 |
| [06 · Fjords and lakes](06.jpg) | 3 | 12 | 99 | 48 | 92–97 | 247–253, 254–260 |
| **Total** | **18** | **60** | **366** | **177** | | |

## What was installed and what was rebuilt

The test reused the configured Windows desktop, the Python environment and the pinned rustSolveIt calculator. It did not reinstall Windows or its development tools. Three independent copies of the tested Git revision kept the browser saves out of the working repository. One copy held the Rust exercises. The second held the C3 and WolframScript builds. The third was used to check the Rust reference data independently with C3 and WolframScript. All project build directories started empty or absent. Some independent builds ran at the same time. The browser tested one notebook at a time.

| Component | Local version or identifier |
|---|---|
| Operating system | Windows 11 Pro for Workstations, 10.0.26300, x64 |
| Windows command interpreter for the test | PowerShell 7.7.0 |
| Rust and Cargo | 1.100.1, stable-x86_64-pc-windows-msvc |
| rustSolveIt | [Windows revision 266393f](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/tree/266393f94aeae2f2bdc30c1062e0d3b69052a5ae) |
| Python and JupyterLab | 3.12.13 and 4.7.0 |
| WolframScript local engine | Wolfram 15.0.1 for Microsoft Windows, 64-bit, 2 July 2026 |
| C3 and CMake | 0.8.7 and 4.1.2 |
| FFmpeg and FFprobe | 8.1.1 full build |
| Chrome, Playwright Core and Node.js | 159.0.8154.108, 1.66.1 and 24.13.0 |

A **SHA-256 fingerprint** is a 64-digit hexadecimal representation of a number calculated from a file's bytes. The posim executable had fingerprint `d0047c02616b7b6a87930c7a7e55f42ccc081b03c818365f9274ba526ca25f72`. The PDF had fingerprint `08feb3033801e75a1d1df18881b9059a198184389c08f1b1e228f86ef5c99462`.

* The [build record](builds.csv) lists the 66 actions and process exit codes. A zero exit code marks successful completion. Times include the local offset from Coordinated Universal Time. Cargo passed all 25 Rust tests. CMake ran the local C3 compiler and its built-in linker. The WolframScript command used `-local -script` and each project's `main.wls` file. A separate query confirmed the running Wolfram version and installation directory.
* The [inventory](inventory.csv) compares the 378 entries in the build and publication registers, including the notebook fingerprints before JupyterLab saved them. The C3 and WolframScript builds each have 18 registered files per project. The Rust projects have 27 each. The [archive check](archives.csv) also verified the 18 files and the register inside each of the six existing Wolfram archives against its published directory.
* The [177 numerical comparisons](numbers.csv) report the posim value, the result in the publishing language and the absolute value of their difference. There were 52 nonzero differences. The largest recorded difference was approximately 1.48 × 10⁻¹² in the units of that quantity. All passed their project's numerical tests. The printed answer test is separate and uses six significant digits.

## Checking the saved notebooks

The [browser driver](../../../ports/browser/windows-projects.cjs) used Playwright to operate visible Chrome windows. This is an automated user-interface test. The new `--reopen` option performs the second session for a local build without requiring the Sandbox folder structure.

1. The first session opened JupyterLab, verified the lesson heading and posim indicator, cleared the outputs, saved and confirmed that the code cells were empty of results. It selected **Run → Run All Cells**, waited for the kernel to become idle and saved again. The Jupyter server's own session record independently confirmed the live kernel name.
2. The driver compared the cells and the [complete reply text](replies.csv), scrolled to each picture, played both videos and chose **File → Shut Down**. It required the launcher to exit successfully and checked that no server or kernel runtime record remained in the test folder.
3. A new server opened the saved notebook. The program scrolled to the last saved reply and required it to be visible. A separate exercise copy in that folder started without answers. The driver used **Shift+Enter** on each code cell and then **Kernel → Restart Kernel and Run All Cells**. Both sets of answers had to match. The [session records](runs.csv) include the original, saved and reopened fingerprints.
4. The [checks after shutdown](after-save.csv) used Cargo for Rust, the compiled C3 reader for C3 and the licensed Wolfram reader for WolframScript. A notebook save can change execution metadata and JSON formatting. The readers verify the cell content, kernel and results. Each working notebook also had to retain its exact saved bytes during the checks. All six separate Rust terminal transcripts matched in full, including non-ASCII punctuation.
5. The [additional independent checks](independent.csv) ran the C3 and WolframScript `check`, `execute` and `media` commands in a third checkout. Here `media` tests the original Rust figures and videos against the independent model. In the main rebuild, `media-built` tests each language's newly produced files.
6. The [manual checker](../../../ports/browser/printed-lessons.cjs) now selects the Windows desktop Rust procedures with `--originals`. These sections are interleaved with the macOS and Ubuntu sections. It matched 294 Rust lines and 702 C3 and WolframScript lines in order across the PDF, Markdown and LaTeX. The desktop check now includes all 24 video paths in the C3 and WolframScript procedures. The old program explicitly skipped those lines even though they were printed correctly. It also compared the 18 actual notebook saves against the printed answer pages. The two Sandbox comparisons were repeated as document checks only. The computer remained on the local Windows desktop throughout.

## Verifying all 126 media files

There are two diagrams, two graphs, one map and two videos in every notebook. Each image is 1,000 by 560 pixels. Each video contains 96 frames at 12 frames per second. The checks answer three distinct questions.

**Did the browser display the intended files?** The [browser measurements](media.csv) include the fingerprint of each file. The browser compared the pixels of every displayed still with a separate decode of the corresponding local file. FFprobe checked all 96 encoded frame times in every video. Chrome had to play to the end at eight seconds and start playing again. The test took a screenshot during replay. Screen captures can have slightly different displayed times across editions. The comparison of decoded frames uses matching frame numbers.

**Did the media agree with the calculations?** The [model checks](model-checks.csv) found at least 479 of 481 samples near the expected colour on each comparison curve. Each still profile and every video profile matched all 480 samples per curve. The field check compared the model and decoded colours at 16,767 points in each frame. The largest mean absolute difference in a frame was about 1.54613 on a scale from 0 to 255.

**Did rebuilding change anything visible?** The [file comparisons](files.csv) found 102 identical files. The other 24 were the two rebuilt videos in each C3 and WolframScript project. Each WebM file stores a number identifying its video track and a reference to that number in its tags. The [track identifier](https://www.rfc-editor.org/rfc/rfc9559.html#section-5.1.4.1.2) and [tag reference](https://www.rfc-editor.org/rfc/rfc9559.html#section-5.1.8.1.1.3) were the only fields that changed. The checker compared all bytes outside those fields and required the two numbers within each file to agree.

The new [media comparison program](../../../ports/browser/compare-media.cjs) decoded both the working and published copies of all 126 files. Each picture was represented by one byte of red, green and blue per pixel, in that order. All [3,546 pairs of picture fingerprints](decoded.csv) matched. This covers 90 stills and 3,456 video frames. The different video file fingerprints also explain why the newly generated file registers differ from the published ones. There was no need to replace working publications with files that differ only in track identifiers.

## Playback attempts and limitations

Each browser playback had to reach eight seconds. The observer also required at least 90 distinct frame times, with the first no later than 100 milliseconds and the last later than 7,800 milliseconds. It used the same rules for every [attempt](attempts.csv).

The first Rust 04 wave video reached the end. Chrome counted 96 frames and reported zero drops, but its callbacks reported only 80 distinct times and stopped at 6,667 milliseconds. A callback is a notification from the browser that it has presented a video frame. This attempt failed the measurement requirement. I preserved the result, verified the notebook content and repeated the complete notebook test with the original input. The repeat reported 95 distinct times for the wave video and 96 for the profiles video. The evidence does not establish the cause of the missing notifications.

The 36 successful playbacks recorded 94 to 96 distinct presentation times each, 3,436 in total. Chrome reported zero dropped frames on these runs. The independent decoder checked all 3,456 frames. The incomplete first attempt remains in the log and is excluded from those totals. All 18 saved notebooks passed the final checks, including the full 60-cell keyboard exercise and the 60-cell kernel restart exercise.

## Reading the browser captures

I inspected the six sheets at the top of this report. The diagrams in lesson 01 compare pressures at the same elevation. The graph shows that wave energy decreases more rapidly with distance offshore than crest height. In lesson 02 the two layers have oppositely directed currents. The later profile in lesson 03 has a steeper descending face. In lesson 04 the two curves cross the chosen positive frequency at different wave numbers. The two speeds in lesson 05 start together and separate with warming. Lesson 06 shows a declining mean current along the shore and a weakening wave with distance offshore.

A native video control bar can appear at the bottom of a playback capture. The sheets show what Chrome displayed at the instant of capture. The comparison of the full uncompressed pictures does not use screenshots or player controls.

## How to repeat the local checks

For an individual lesson, use the desktop page range from the table. For a maintainer repeating the complete test, the commands below assume a **prepared** local Windows computer with the tools in the version table. The main checkout contains the updated verification programs from this report. Leave your notebooks there untouched. Use PowerShell in the repository root. The test uses real JupyterLab windows and temporarily clears and saves answers in separate checkouts. Keep the display on and allow the browser to complete a video before using its controls.

### 1. Confirm the local interpreter and prepare the copies

The script queries the installation directory and version. Confirm that they show the local 15.0.1 installation. The `-local` option selects that installation. The two junctions in each copy are Windows directory links to the existing Python environment and calculator. This keeps their contents out of the Git repository. The code below creates the copies inside the ignored `tmp` directory.

~~~powershell
$ErrorActionPreference = 'Stop'
$source = (Get-Location).Path
$env:Path = "$source\.venv\Scripts;$env:Path"
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
& $ws -local -code '{$Version, $InstallationDirectory}'
if ($LASTEXITCODE) { throw 'Local Wolfram check failed' }
$revision = '41a06eebe16005176b0215d8ed9a2fda0b34972c'
$homeTest = Join-Path $source ('tmp\local-' + [guid]::NewGuid().ToString('N'))
$null = New-Item -ItemType Directory -Path $homeTest
$rustTrial = Join-Path $homeTest 'original'
$trial = Join-Path $homeTest 'trial'
$cross = Join-Path $homeTest 'cross'
foreach ($copy in $rustTrial,$trial,$cross) {
    git clone --local --no-hardlinks . $copy
    if ($LASTEXITCODE) { throw 'Clone failed' }
    git -C $copy checkout --detach $revision
    if ($LASTEXITCODE) { throw 'Revision unavailable' }
    foreach ($folder in '.venv','.upstream') {
        $null = New-Item -ItemType Junction -Path "$copy\$folder" -Target "$source\$folder"
    }
}
$lessons = (Get-ChildItem -LiteralPath $trial -Directory -Filter '0?-*' | Sort-Object Name).Name
if ($lessons.Count -ne 6) { throw 'Expected six lessons' }
$driver = Join-Path $source 'ports\browser\windows-projects.cjs'
$check = '.\support\verification\c3-wolfram\Verify.cmake'
~~~

Chrome and the Node.js package `playwright-core` are required by the automated browser check. This test reused the installed package. To install it in a new checkout use `npm.cmd ci --prefix ports/browser --ignore-scripts --no-audit --no-fund` from the root. The command replaces any current package installation in that subdirectory.

### 2. Build and verify the lessons

Run the following in the same window. The commands are listed sequentially so that a failure identifies the relevant project. The first CMake invocation checks the distributed files. Each `build` invocation generates a working publication from the corresponding model. The standalone `check`, `execute` and `media` commands in the third copy preserve those new files for the browser.

~~~powershell
Set-Location -LiteralPath $trial
& $cm -DPUBLISHED=ON -P $check
if ($LASTEXITCODE) { throw 'Published file check failed' }
foreach ($lesson in $lessons) {
    Set-Location -LiteralPath "$rustTrial\$lesson\rust"
    cargo build --release --locked
    if ($LASTEXITCODE) { throw "$lesson build failed" }
    cargo test --release --locked
    if ($LASTEXITCODE) { throw "$lesson tests failed" }
    foreach ($action in 'check','execute','media') {
        cargo run --release --locked -- $action
        if ($LASTEXITCODE) { throw "$lesson Rust $action failed" }
    }
    Set-Location -LiteralPath $trial
    foreach ($action in 'build','media-built','check') {
        & $cm "-DRUN=$action" -P ".\$lesson\c3\CMakeLists.txt"
        if ($LASTEXITCODE) { throw "$lesson C3 $action failed" }
        & $ws -local -script ".\$lesson\wolframscript\main.wls" $action
        if ($LASTEXITCODE) { throw "$lesson Wolfram $action failed" }
    }
    Set-Location -LiteralPath $cross
    foreach ($action in 'check','execute','media') {
        & $cm "-DRUN=$action" -P ".\$lesson\c3\CMakeLists.txt"
        if ($LASTEXITCODE) { throw "$lesson C3 comparison failed" }
        & $ws -local -script ".\$lesson\wolframscript\main.wls" $action
        if ($LASTEXITCODE) { throw "$lesson Wolfram comparison failed" }
    }
}
Set-Location -LiteralPath $source
~~~

### 3. Use JupyterLab and check the saves

This loop launches the same browser and verification commands once per notebook. It creates a folder of saved copies with the names used by the PDF. A failed attempt must be investigated before continuing. The browser deliberately refuses to clear a previously edited notebook. For a repeat, keep the failed evidence and use a fresh, verified copy of the affected notebook.

~~~powershell
$saved = Join-Path $homeTest 'saved'
foreach ($lang in 'rust','c3','wolframscript') {
    foreach ($lesson in $lessons) {
        $unit = "$lesson/$lang"
        $id = $lesson.Substring(0,2)
        if ($lang -eq 'rust') {
            $copy = $rustTrial
            $folder = "Kelvin$id"
            $book = "$unit/lesson.ipynb"
            node $driver $copy --originals --reopen $unit
        } else {
            $copy = $trial
            $folder = if ($lang -eq 'c3') { "KelvinC$id" } else { "KelvinW$id" }
            $book = "$unit/build/lesson.ipynb"
            node $driver $copy --reopen $unit
        }
        if ($LASTEXITCODE) { throw "Browser test failed for $unit" }
        $record = Get-Content -Raw "$copy\support\target\windows-browser\$lesson-$lang.json" | ConvertFrom-Json
        if ($record.saved -ne $record.reopened.saved) { throw 'Second launch changed the save' }
        if ($lang -eq 'rust') {
            Set-Location -LiteralPath "$copy\$unit"
            foreach ($action in 'check','execute','media') {
                cargo run --release --locked -- $action
                if ($LASTEXITCODE) { throw "$lesson Rust $action failed" }
            }
            $oldEncoding = [Console]::OutputEncoding
            try {
                [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
                $actual = (..\..\.upstream\target\release\posim.exe --script lesson.posim | Out-String -Width 4096).Trim()
                if ($LASTEXITCODE) { throw 'Terminal run failed' }
            } finally { [Console]::OutputEncoding = $oldEncoding }
            $expected = (Get-Content verification\transcript.txt -Raw -Encoding utf8).Trim()
            if ($actual.Replace([string][char]13,'') -cne $expected.Replace([string][char]13,'')) {
                throw 'Terminal transcript mismatch'
            }
        } else {
            Set-Location -LiteralPath $copy
            & $cm "-DPROJECT=$unit" -P $check
            if ($LASTEXITCODE) { throw "$unit notebook comparison failed" }
            if ($lang -eq 'c3') {
                & $cm '-DRUN=media-built' -P ".\$unit\CMakeLists.txt"
            } else {
                & $ws -local -script ".\$unit\main.wls" media-built
            }
            if ($LASTEXITCODE) { throw "$unit media check failed" }
        }
        $dest = "$saved\$folder\$book"
        $null = New-Item -ItemType Directory -Path (Split-Path -Parent $dest) -Force
        Copy-Item -LiteralPath "$copy\$book" -Destination $dest
        if ((Get-FileHash -LiteralPath $dest).Hash -ne $record.saved) { throw 'Saved copy changed' }
        Set-Location -LiteralPath $source
    }
}
~~~

### 4. Compare the media and printed results

Use `pdftotext` on the command search path. The media comparison expects a new output directory. The reference files are those in the checkout containing the program. They must still be the published files for this test. The two output files are `files.csv` and `decoded.csv`. Each row of the latter gives the picture number and the two fingerprints. The printed checks report 122 Rust replies and 244 replies for the remaining lessons.

~~~powershell
Set-Location -LiteralPath $source
node ports/browser/compare-media.cjs $rustTrial $trial "$homeTest\pixels"
if ($LASTEXITCODE) { throw 'Decoded image comparison failed' }
$env:KELVIN_SAVED_ROOT = $saved
node ports/browser/printed-lessons.cjs --originals --saved
if ($LASTEXITCODE) { throw 'Rust answer pages differ' }
node ports/browser/printed-lessons.cjs --saved
if ($LASTEXITCODE) { throw 'C3 or WolframScript answer pages differ' }
~~~

Keep server files, login tokens, private paths and licensing information out of shared test reports.
