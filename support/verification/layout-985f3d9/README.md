# Six lessons in three languages

## Windows 11 test on 19 December 2026

Each numbered lesson contains `rust`, `c3` and `wolframscript` projects. Open the [lesson index](../../../README.md#choose-a-lesson-and-language) for direct links. Each published notebook has its own set of five still images and two videos. The **kernel** is the program that receives the instructions in each code cell. All 18 notebooks use the posim kernel supplied with rustSolveIt. Rust, C3 and WolframScript prepare their respective editions and check the calculations.

A **reply** is one displayed result from the kernel. A cell can produce several replies. The numerical checks compare selected numbers with independent calculations in the publishing language. The last three columns below give totals across the three editions of each lesson. The screenshots in each row show Rust on the left, C3 in the middle and WolframScript on the right.

| Browser images | Notebooks | Code cells | Replies | Numerical checks |
|---|---:|---:|---:|---:|
| [01 · Shallow water](01.jpg) | 3 | 9 | 42 | 18 |
| [02 · Two ocean layers](02.jpg) | 3 | 9 | 57 | 27 |
| [03 · Rotating channel](03.jpg) | 3 | 9 | 63 | 27 |
| [04 · Equatorial waves](04.jpg) | 3 | 12 | 42 | 27 |
| [05 · Warming and rain](05.jpg) | 3 | 9 | 63 | 30 |
| [06 · Fjords and lakes](06.jpg) | 3 | 12 | 99 | 48 |
| **Total** | **18** | **60** | **366** | **177** |

## What was tested

The source before reorganization was [985f3d9](https://github.com/once-ere/kelvin-wave/tree/985f3d914aef11c29cb144a7308f7a31cc472e20). The Rust browser checkout used [7ca4bac](https://github.com/once-ere/kelvin-wave/tree/7ca4bac696495aeafb52a5ddf382b1e8fe94f268). The twelve C3 and WolframScript sessions used [df552de](https://github.com/once-ere/kelvin-wave/tree/df552de0bb91a76c0f5b323cf8f9e673ef3c5a3d) and the corresponding locally built publications. The test driver ran from the working repository. It used the separate test copy for all saves.

A **SHA-256 fingerprint** is a number computed from the complete byte sequence of a file. The [session records](sessions.csv) identify the notebook before and after JupyterLab saved it. The [media records](media.csv) identify the files served to Chrome. Every published notebook and every media file in this revision matched the corresponding input fingerprint. Later changes corrected relative links in exported notes and removed one trailing blank line from each WolframScript comparison table. The table check also verified that removing the extra line left every value unchanged. The six [final ZIP archives](archives.csv) each matched all 19 files in their corresponding publication, including the register of fingerprints.

The host ran Windows 11 Pro for Workstations, version 10.0.26300, on x86-64. The test reused a configured local environment. This run covers neither a fresh Sandbox installation nor execution on macOS or Linux.

| Component | Version used |
|---|---|
| Rust and Cargo | 1.100.1, stable-x86_64-pc-windows-msvc |
| rustSolveIt for Windows | [266393f](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/tree/266393f94aeae2f2bdc30c1062e0d3b69052a5ae) |
| Python and JupyterLab | 3.12.13 and 4.7.0 |
| C3 compiler and CMake | 0.8.7 and 4.1.2 |
| Wolfram Language | Local licensed version 15.0.1 through WolframScript |
| FFmpeg and FFprobe | Gyan full build 8.1.1 |
| Chrome, Playwright and Node.js | 159.0.8154.108, 1.66.1 and 24.13.0 |

## What passed and what required another attempt

1. The [Windows browser program](../../../ports/browser/windows-projects.cjs) used Playwright to operate the visible JupyterLab interface in Chrome. For each notebook it cleared the saved results, confirmed the empty state, used **Run → Run All Cells**, saved the results and chose **File → Shut Down**. All 18 servers closed cleanly. All cell sources, execution counts and reply texts matched. The six Rust checkers and the twelve C3 and WolframScript checks accepted the saved files.
2. An early WolframScript check compared a notebook against a Rust file already reformatted by JupyterLab. The driver now obtains the unchanged reference from Git and checks the working copy before clearing any results. A different kernel, edited code or missing answer still fails verification.
3. The [media checks](../../../ports/browser/lessons.cjs) compared all pixels of each of 90 images displayed in JupyterLab with a separate decoding of the corresponding file. These comprised 36 diagrams, 36 graphs and 18 field maps. The six sheets above were also inspected visually to compare the labels, axes, curve shapes, diagram elements and video examples across the three editions. Each video picture on a sheet was taken on replay. Slight differences in capture time shift moving features.
4. A **frame** is one picture in a video. FFprobe verified every encoded presentation time in each of 36 AV1 videos. Each has 96 frames at 12 frames per second, 1,000 by 560 pixels and a duration of eight seconds. All 3,456 frames were decoded for the numerical tests. The [model comparisons](model-checks.csv) record the number of expected curve positions near a pixel of the expected colour. The comparison graphs had 479 to 481 matches out of 481 per curve. Dashes and intersections can obscure a line. The acceptance threshold is 475. The profile plots and their videos had 480 out of 480 on both curves. Each map frame was compared with the model at 16,767 sites. The largest frame average of the absolute errors in the colour components was less than 1.55 on the 0–255 scale. The limit is 5.
5. Chrome reports presentation times separately from the file decoder. The test requires at least 90 distinct expected times, the first at or before 100 milliseconds and the last after 7,800 milliseconds, plus playback to the end. The first C3 profile runs in lessons 02, 04 and 06 reached eight seconds but reported only 85, 77 and 81 distinct times. One dropped frame was reported in the first lesson 04 attempt. The [interrupted runs](retries.csv) are excluded from the pass totals. Each affected notebook ran again in a fresh session with unchanged criteria. The [36 passing playbacks](playback.csv) produced 95 or 96 distinct times each, reached eight seconds and reported zero dropped frames. The checks do not establish what caused the earlier gaps.
6. Cargo passed 25 lesson tests, eight shared library tests and two Windows packaging tests. Each lesson also passed the independent execution and media commands. CMake compiled and linked all 16 C3 programs in script mode. The six lesson programs also built with CMake and Ninja and checked their tables. The local WolframScript publishers ran all six lessons. Both sets of working files passed the 216-file check and both guide conversions passed. A separate check verified all 216 distributed files. All six archives were imported into a separate directory and checked with the C3 models. The Gemini verification programs passed both input cases after the move.
7. MiKTeX compiled [the manual](../../../instructions.pdf) twice. The 417-page PDF had no LaTeX warnings or overfull boxes. The 2,022 lines in Rust procedure blocks occurred in order in the LaTeX and extracted PDF text. The [printed lesson checker](../../../ports/browser/printed-lessons.cjs) checked 678 desktop lines and 2,490 Sandbox lines against both source formats and the PDF. The same checks passed with copies of the twelve actual browser saves. This compares printed commands and results without running the installation commands in a new guest.

## Repeat the tests on a prepared Windows computer

For individual lessons, use the [stand-alone installation procedures](../../../instructions.md). The following additional test is for maintainers who have completed the Windows tool installation, including the local licensed Wolfram engine, Chrome, Node.js with npm and the Poppler utility `pdftotext` on the command search path. Keep the entire checkout, the Python environment in `.venv` and the calculator in `.upstream`. Open PowerShell at the root. Use a fresh working copy for this test. The browser exercise deliberately clears results and saves notebooks. A junction links a directory to an existing directory. The two junctions here share the installed tools. Leave the contents of those linked directories intact.

~~~powershell
$ErrorActionPreference = 'Stop'
$source = (Get-Location).Path
$env:Path = "$source\.venv\Scripts;$env:Path"
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
$trial = Join-Path $source ('tmp\trial-' + [guid]::NewGuid().ToString('N'))
git clone --local --no-hardlinks . $trial
if ($LASTEXITCODE) { throw 'Could not create trial' }
foreach ($folder in '.venv','.upstream') {
    New-Item -ItemType Junction -Path "$trial\$folder" -Target "$source\$folder"
}
npm.cmd ci --prefix ports/browser --ignore-scripts --no-audit --no-fund
if ($LASTEXITCODE) { throw 'Browser test installation failed' }
$driver = Join-Path $source 'ports\browser\windows-projects.cjs'
Set-Location -LiteralPath $trial
$lessons = (Get-ChildItem -Directory -Filter '0?-*' | Sort-Object Name).Name
if ($lessons.Count -ne 6) { throw 'Expected six subjects' }
$verify = '.\support\verification\c3-wolfram\Verify.cmake'
& $cm -DPUBLISHED=ON -P $verify
if ($LASTEXITCODE) { throw 'Distributed files failed' }
foreach ($lesson in $lessons) {
    Push-Location "$lesson\rust"
    try {
        cargo build --release --locked
        if ($LASTEXITCODE) { throw 'Rust build failed' }
        cargo test --release --locked
        if ($LASTEXITCODE) { throw 'Rust tests failed' }
        foreach ($action in 'check','execute','media') {
            cargo run --release --locked -- $action
            if ($LASTEXITCODE) { throw "$lesson failed $action" }
        }
    } finally { Pop-Location }
    foreach ($action in 'build','media-built','check') {
        & $cm "-DRUN=$action" -P ".\$lesson\c3\CMakeLists.txt"
        if ($LASTEXITCODE) { throw "C3 failed $lesson $action" }
        & $ws -script ".\$lesson\wolframscript\main.wls" $action
        if ($LASTEXITCODE) { throw "Wolfram failed $lesson $action" }
    }
}
node $driver $trial --originals
if ($LASTEXITCODE) { throw 'Rust browser test failed' }
node $driver $trial
if ($LASTEXITCODE) { throw 'C3 or WolframScript browser test failed' }
foreach ($lesson in $lessons) {
    foreach ($lang in 'c3','wolframscript') {
        & $cm "-DPROJECT=$lesson/$lang" -P $verify
        if ($LASTEXITCODE) { throw "Saved file failed in $lesson/$lang" }
    }
}
Set-Location -LiteralPath $source
node ports/browser/printed-lessons.cjs
if ($LASTEXITCODE) { throw 'Desktop print check failed' }
node ports/browser/printed-lessons.cjs --sandbox
if ($LASTEXITCODE) { throw 'Sandbox print check failed' }
~~~

Check for a PASS line for each project and inspect `Get::noopen` or other Wolfram errors even when the process returns zero. Keep Chrome visible during playback. The browser program writes the per-project results and screenshots under `support/target/windows-browser` in the trial. Retain the original output of any failed attempt. Use a fresh publication for retries. Do not distribute server configuration, authentication details or notebooks containing private edits.

The measurements above used an isolated Git working tree, copied verified C3 and WolframScript build data and separate invocations of the same browser program. The commands above rebuild all publications in a fresh local clone. They may give different image fingerprints with a different renderer or encoder.
