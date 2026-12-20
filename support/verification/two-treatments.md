# Verification of the six rewritten Kelvin wave lessons

Test date 18 December 2026, Pacific time. The [per-lesson measurements](two-treatments.csv) refer to [the notebook revision tested on Windows](https://github.com/once-ere/kelvin-wave/tree/f1c7f8a2b46e9067d2e477d44a3bf7791173c7ca). Use the [installation and build instructions](../../PROVENANCE.md#first-build-and-execution-on-windows) or the [Apple silicon and Ubuntu instructions](../../ports/README.md) before repeating the checks below.

## What changed

Each lesson opens with the installation, execution, expected output and shutdown instructions. The expert sections give the governing equations, sign conventions, assumptions, derivation and limits. The high-school section starts again with physical observations and numerical examples. The worked calculations serve both readings. Scientific references and testable predictions appear in each chapter and in the corresponding `claims` and `hypotheses` folders.

The two drawings in each row show the geometry and a mathematical relationship. The last column specifies the quantities plotted in the new two-panel graph and video. A **profile** here is the value of a quantity along a line at one instant. The colour map and original movie remain in each lesson. In the table, units of length are metres (m) and kilometres (km), and units of time include seconds (s) and hours (h). One centimetre (cm) is 0.01 m and one millimetre (mm) is 0.001 m.

| Lesson and derivation | Diagrams | New comparison and units |
|---|---|---|
| [1. Coastal pressure](../../01-shallow-water/rust/chapter.md) | [Two water columns](../../01-shallow-water/rust/figures/geometry.png) and [forces on a parcel](../../01-shallow-water/rust/figures/balance.png) | [Surface height in cm](../../01-shallow-water/rust/graphs/profiles.png) along a line 100 km offshore for depths of 40 and 10 m. Position in km and time in h. |
| [2. Two-layer ocean](../../02-baroclinic-ocean/rust/chapter.md) | [Layer thickness](../../02-baroclinic-ocean/rust/figures/geometry.png) and [rotational acceleration](../../02-baroclinic-ocean/rust/figures/balance.png) | [Equatorial depression in m](../../02-baroclinic-ocean/rust/graphs/profiles.png) for 200 and 2,000 m upper layers with the same total depth. Position in km and time in days. |
| [3. Rotating channel](../../03-rotating-channel/rust/chapter.md) | [Cross-channel section](../../03-rotating-channel/rust/figures/geometry.png) and [paths of constant elevation](../../03-rotating-channel/rust/figures/balance.png) | [Wall height in mm](../../03-rotating-channel/rust/graphs/profiles.png) for peaks of 4 and 2 mm. Position in m relative to the initial centre moving at the linear wave speed, time in s. |
| [4. Equatorial waves](../../04-equatorial-topology/rust/chapter.md) | [Parameter sphere](../../04-equatorial-topology/rust/figures/geometry.png) and [two frequency crossings](../../04-equatorial-topology/rust/figures/balance.png) | [Height divided by local amplitude](../../04-equatorial-topology/rust/graphs/profiles.png) for Kelvin and Yanai waves with the same angular frequency. The chapter gives the common length and time scales. All three axes are dimensionless. |
| [5. Warming and rain](../../05-warming-climate/rust/chapter.md) | [Wind convergence](../../05-warming-climate/rust/figures/geometry.png) and [squared speed calculation](../../05-warming-climate/rust/figures/balance.png) | [Rainfall departure in mm/day](../../05-warming-climate/rust/graphs/profiles.png) for two assumptions about the dry wave speed, with identical wind amplitude and moisture. Position in km and time in days. |
| [6. Fjord and lake](../../06-fjords-lakes/rust/chapter.md) | [Two shorelines](../../06-fjords-lakes/rust/figures/geometry.png) and [wave power budget](../../06-fjords-lakes/rust/figures/balance.png) | [Interface depression divided by source amplitude](../../06-fjords-lakes/rust/graphs/profiles.png) in a fjord and a lake. Position in km and time in h. The final lake position is just before the source restores the amplitude. |

### How to trace a plotted value

1. Read the equation and units in `chapter.md`. The calculator expressions in `lesson.posim` are identical to the code cells in order. Each project implements its basic model in `src/lib.rs`. The new `src/profiles.rs` names the two cases, converts the plotted units and computes their values. Its test checks a consequence of the equations, such as the dependence of solitary pulse width on height.
2. Read `calculations/profiles.csv`. Each line after the header gives the zero-based frame number, time in the model, position and the upper and lower ordinates, meaning the two vertical values. There are 49 positions in each of 96 frames, including both ends. The [Rust renderer](../src/draw/profiles.rs) draws 481 positions per panel and saves every tenth position to the table. Frame 38 of indices 0 through 95 is the graph at $38/95=0.4$ of the simulated interval.
3. For example, for the fourth lesson the normalized heights at the common origin are both $\cos(t/2)$. At frame 38, $t=0.4(4\pi)$, so each value is $\cos(0.8\pi)\simeq-0.809017$. Check the [row at frame 38 and position zero](../../04-equatorial-topology/rust/calculations/profiles.csv#L1888). Directions of crest motion differ even at this shared value.
4. The original diagrams are editable vector drawings stored in `src/geometry.svg` and `src/balance.svg`. The build renders them as portable images with the same font selection used for the plots. They are explanatory schematics. Distances and force lengths are quantitative only where the text or scale indicates a numerical comparison.

## Reproduction and numerical evidence

The Windows host used Rust and Cargo 1.100.1 for `x86_64-pc-windows-msvc`, the 64-bit Windows target using Microsoft's linker and libraries. The pinned calculator revision was `266393f94aeae2f2bdc30c1062e0d3b69052a5ae`. Its Windows executable had SHA-256 file fingerprint `D0047C02616B7B6A87930C7A7E55F42CCC081B03C818365F9274BA526CA25F72`. The shared test package and the six independent projects each have their own Cargo manifest and lockfile. All numerical and graphics changes, frame generation, compression and file packaging are in Rust with vector drawing inputs. Python supplies the existing Jupyter connection. Browser automation was used only for testing.

In PowerShell, start in the repository folder after installation. These checks use the published media. Each lesson's `media` action needs FFmpeg, the program used to decode the movie. `clippy` checks Rust code for common mistakes. Install it with `rustup component add clippy` if needed. If `cargo fmt` is unavailable, install the formatter with `rustup component add rustfmt`.

```powershell
$packages = @('support') + (Get-ChildItem -Directory | Where-Object { $_.Name -match '^0[1-6]-' } | Select-Object -ExpandProperty Name)
foreach ($folder in $packages) {
    Push-Location -LiteralPath $folder
    try {
        cargo fmt --check
        if ($LASTEXITCODE) { throw "Formatting failed in $folder" }
        cargo clippy --release --locked --all-targets -- -D warnings
        if ($LASTEXITCODE) { throw "Clippy failed in $folder" }
        cargo test --release --locked
        if ($LASTEXITCODE) { throw "Tests failed in $folder" }
        if ($folder -ne 'support') {
            foreach ($action in 'check', 'execute', 'media') {
                cargo run --release --locked -- $action
                if ($LASTEXITCODE) { throw "$action failed in $folder" }
            }
        }
    } finally {
        Pop-Location
    }
}
```

To regenerate a single lesson, use a spare copy. In its numbered folder run `cargo run --release --locked -- build`. This overwrites the notebook, tables, illustrations, videos and file fingerprints. Then repeat the checks. In the saved notebook, changing a code cell updates the printed calculations only. To change the scenarios in a movie, edit the corresponding parameters and test in `src/profiles.rs`, update the explanation and rebuild in that copy.

The Windows checks passed 19 physics tests, six new comparison tests and eight shared tests. The 20 code cells returned 122 matching replies including setup messages. All 59 numerical results agreed with the independent Rust calculations within the [published tolerances](../../PROVENANCE.md#audit-trail). The publication tests verified 27 fingerprints per lesson, the required section order, nonempty image descriptions, local file links, both players, the saved replies and the 4,704 sampled positions and times per comparison table. The notebook fingerprint normalizes harmless differences in Jupyter's storage format, retaining cell contents, results and the required kernel.

A comparison against [the starting revision](https://github.com/once-ere/kelvin-wave/tree/8d8e6b5a70bb36ab7d429de5780528ccd017b172) found no byte changes to any original `videos/wave.webm`, `graphs/comparison.png`, `figures/field.png` or `lesson.posim`. The Windows copy of the first notebook initially selected the Python kernel. The preserved source text matched the tracked lesson. Regenerating the notebook restored `posim` as its calculator. The test rejects a future save with a different kernel.

## Graphs, drawings and video files

I inspected the two diagrams, the two graphs and the initial map for each lesson. The checks included arrow directions, force balance, units, reference frames, axis labels and agreement with the predicted signs and magnitudes. In lesson 1 the bottom pressure force points upward. It balances the top pressure force plus the parcel's weight. The horizontal comparison fixes elevation before taking the pressure difference. In lesson 3 the paths approach each other as the slope diverges. In lesson 4 the plotted frequency slopes describe groups, while the crests in the second video can move in opposite directions. These interpretations require reading the equations alongside the pictures.

The original [graph and map tests](../src/draw/audit.rs) sample 481 locations per curve. They look for the appropriate colour within five pixels vertically and horizontally, allowing gaps between dashes and places where one curve covers another. The required count is at least 475 per curve. The observed range was 479 to 481. A hit means a colour was found near a calculated point. It does not establish a mathematical identity.

The map test compares 16,767 sites in every decoded frame with the evaluated field. At those sites the initial uncompressed figure agrees exactly. Across all six movies, the largest frame mean of absolute red, green and blue channel errors was 1.4411 levels on a scale from 0 to 255, below the limit of 5. Compression can change individual pixels. The comparison test samples the midpoint of each of 480 intervals in each panel, allowing three pixels horizontally and four vertically. All 480 matched in each still panel and every movie panel. The checks also reject repeated images and missing or extra frames.

FFmpeg 8.1.1 and its inspection tool `ffprobe` decoded all 12 movies as AV1 video in WebM files, 1,000 by 560 pixels at 12 frames per second, duration 8 seconds each. Across 1,152 frames, every stored time matched the nearest millisecond to $1000j/12$ for frame number $j=0,\ldots,95$. To repeat the timing check in the repository root, use PowerShell.

```powershell
$movies = Get-ChildItem -Path '0*-*/videos/*.webm'
if ($movies.Count -ne 12) { throw 'Expected 12 movies' }
foreach ($movie in $movies) {
    $times = ffprobe -v error -select_streams v:0 -show_entries frame=best_effort_timestamp_time -of csv=p=0 $movie.FullName
    if ($LASTEXITCODE -or $times.Count -ne 96) { throw "Frame count in $movie" }
    foreach ($j in 0..95) {
        $expected = [Math]::Round(1000 * $j / 12)
        if ([Math]::Abs(1000 * [double]$times[$j] - $expected) -gt 0.00001) {
            throw "Unexpected timestamp in $movie at frame $j"
        }
    }
    Write-Output "$movie passed"
}
```

## JupyterLab on the Windows host

The browser test used JupyterLab 4.4.10 with the project's local `posim (physical_object)` kernel and Chrome 159.0.8154.108 in headless mode, which runs the browser without opening a visible desktop window. Playwright Core 1.56.1 operated the browser. The notebook, calculations, verification records and media were copied into a separate local JupyterLab directory. The tests began with the saved answers and execution counts cleared in those copies. The earlier Windows Sandbox installation tests are distinct historical runs.

To reproduce the user-facing checks in a disposable copy of each lesson, follow its first cell, start `cargo run --release --locked -- lab` and use the following procedure.

1. Confirm the kernel name. Clear existing outputs with the notebook's **Edit** menu. Wait for the status bar to show **posim (physical_object) | Idle**. The words in the instructions are also visible while the kernel is starting. Use the status bar itself.
2. Choose **Run → Run All Cells**, wait for the numbered results and **Idle**, save and verify each displayed reply against `verification/transcript.txt`. The browser tests compared the saved replies in order. All 122 agreed. If a new connection stalls, allow the kernel to finish starting, then choose **Kernel → Restart Kernel and Run All Cells**. Check the selected kernel again before saving.
3. Scroll from top to bottom. Check each diagram against the accompanying explanation. Find the original graph, map, new graph and both movie controls. Start each movie and wait until the counter reaches **0:08**. Move the pointer away so the controls fade. Follow a crest or a rainfall maximum and compare its position with the text.
4. Shut down JupyterLab. In the lesson folder, run `cargo run --release --locked -- check`. This preserves every source cell and answer in the comparison even when Jupyter changes line storage or execution counters.

For a single count of all mathematical expressions, the first automated pass kept every notebook cell on the page by using the notebook setting `windowingMode` set to `none` in a temporary settings folder. It counted the rendered mathematical elements, inspected error markers, checked the width of displayed equations and decoded the five images per notebook. The 1,480 by 990 browser viewport showed no reported equation overflow. The counts for lessons 1 through 6 were 134, 76, 114, 141, 90 and 107. They match the 662 mathematical expressions delimited in the chapter sources. The derivations and physics tests address the separate question of mathematical validity.

The first attempt for lesson 5 timed out after a kernel connection closed during startup. The first automation check could match the word “Idle” in the instructional text. Requiring the complete kernel status and allowing it to settle before choosing **Run All Cells** succeeded on a fresh copy. The server also logged unsupported optional communication messages. No saved calculator reply was missing on the completed passes.

In the [measurement table](two-treatments.csv), the final four columns are browser duration in seconds and the number of frames Chrome reported dropping during the completed all-cells-visible test. The first lesson's original movie had one dropped frame during that replay. An earlier pass of lesson 2 also reported one dropped frame, and its recorded replay had zero. Each movie reached its eight-second endpoint. The separate file checks above measure the actual recording.

### Playback during ordinary scrolling

A second pass used JupyterLab's default setting, which adds or removes cells from the page as the reader scrolls. Fresh copies were run through the menu, saved and checked again. The browser scrolled through each notebook, decoded each picture when visible and played both movies in place. Chrome's cumulative `totalVideoFrames` counter reached 100 for the comparison movies, so an initial check equating it with the number of encoded frames failed. The decoder and the individual presentation times provide separate evidence.

The follow-up measured actual presentation times with the browser's `requestVideoFrameCallback` method, which reports media time when a frame is submitted for presentation. The [observations](browser-playback.csv) record the callback count, first and last reported time in milliseconds, player endpoint in seconds, browser frame counters and the number of unexpected times. The counter covers the element's history and may differ from the number of distinct timestamps reported during playback. A frame already displayed before registration can be absent from the callbacks. The file test includes time zero on every movie.

In the completed pass with default scrolling, the six saved copies matched **98 source cells and 122 replies** and all 30 images loaded. All 12 players reached 8 seconds with zero reported dropped frames. Each comparison movie had 96 distinct callback times from 0 to 7,917 ms even though the cumulative counter was 100. Each map movie had 95 distinct callback times, from 83 to 7,917 ms, with time zero absent. Every reported time belonged to the encoded sequence. The last column, `missing_ms`, records a missing time in milliseconds. A blank field means no missing time. These observations do not identify why Chrome's cumulative counter differed.

## Independent builds on macOS and Ubuntu

The [native test run](https://github.com/once-ere/kelvin-wave/actions/runs/50439112693) passed on [macOS 15](https://github.com/once-ere/kelvin-wave/actions/runs/50439112693/job/155630840845), [Ubuntu 24.04](https://github.com/once-ere/kelvin-wave/actions/runs/50439112693/job/155630840569) and [Ubuntu 26.04](https://github.com/once-ere/kelvin-wave/actions/runs/50439112693/job/155630840893). Each machine compiled its platform's calculator, checked and executed the published lessons, started and stopped each server, rebuilt the lessons and media, and tested the regenerated files. The [workflow](../../.github/workflows/native-ports.yml) inspects both movies in each directory. Browser interaction was tested separately on Windows.

The native jobs tested [8456df2](https://github.com/once-ere/kelvin-wave/tree/8456df246e79e044c1a18a36b9b8a14921243993), the first complete six-lesson revision. The [subsequent changes](https://github.com/once-ere/kelvin-wave/compare/8456df2...f1c7f8a) added the elementary speed derivation in lesson 1 and clarified rotation and effective depth in lesson 2. They changed only those chapter texts, generated notebooks and fingerprints. The final Windows tests include those revisions. No new Windows Sandbox installation was performed for this rewrite.
