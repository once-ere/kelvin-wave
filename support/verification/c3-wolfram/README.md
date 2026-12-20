# Local verification of the C3 and Wolfram Language ports

## Testing the Wolfram process reader

On Windows, Wolfram can report that it lost a temporary file containing a program's output. During the printed procedure for the fifth Wolfram lesson this happened while reading the dimensions of an unchanged image. The reader now retries only a successful, read-only `ffprobe` inspection that reported such a stream error. It makes at most three attempts. A nonzero program exit status stops the check immediately.

From the repository root in PowerShell, run the following test with the local Wolfram installation.

```powershell
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\support\verification\c3-wolfram\TestStreams.wls
```

Expect eight lines beginning with `PASS`. The test simulates unavailable streams and counts calls. It checks that persistent errors fail and that a writing program or notebook execution is never repeated. It does not open a notebook or change media.

The [CMake build checks](../cmake-windows/README.md) include the two build modes, the four Windows lab examples and the fix for WolframScript paths in checkout folders containing a space.

The [subsequent interactive test](../interactive-4847bf0/README.md) covers the twelve generated notebooks in JupyterLab. It records the menu actions, the test of the saved copies, browser screenshots and the playback times of all 24 videos.

## Checking a copy saved in JupyterLab

After **File → Save Notebook** and **File → Shut Down**, check just the project you ran from PowerShell in the repository root. Replace the project folder in this example with the one you launched.

```powershell
& 'C:\Program Files\CMake\bin\cmake.exe' '-DPROJECT=01-shallow-water/c3' -P .\support\verification\c3-wolfram\Verify.cmake
```

The verifier first checks the file bytes. If the notebook differs, it asks that project's language implementation to normalize a copy in memory and compares the resulting digest with both publication records. Alternate line storage, indentation, session timing, execution numbers and Jupyter's extra language media type can change. The code, text, kernel and results must match. The other 17 files still require exact byte matches. Running without `-DPROJECT` checks all twelve builds and both guides.

To test the readers themselves, use the next command on a clean copy of the published Lesson 01 with both local toolchains. [TestSaves.cmake](TestSaves.cmake) makes isolated examples under `support/target`. It checks for ten passes, five per language. A harmless reformat must compare equal. An edited number, missing answer and changed instruction must compare unequal. A Python kernel must be rejected. The script also checks that neither reader rewrites a test file.

```powershell
& 'C:\Program Files\CMake\bin\cmake.exe' -P .\support\verification\c3-wolfram\TestSaves.cmake
```

## Original publication test

The test ran on 19 December 2026 on the local Windows development computer. The [project index](../../../C3-WOLFRAM.md) lists all 16 original programs and both implementations for each. The original input revision was [1b6c13a](https://github.com/once-ere/kelvin-wave/tree/1b6c13a9cc53fcdf98fc8cb761e1a0879f103e68). The local rustSolveIt revision was `266393f94aeae2f2bdc30c1062e0d3b69052a5ae`.

## What was tested

The tools were C3 0.8.7 at `C:\Users\nsh\.c3\c3c.exe`, CMake 4.1.2 at `C:\Program Files\CMake\bin\cmake.exe`, the locally activated Wolfram Language 15.0.1 through `C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe` and the local FFmpeg 8.1.1 full build. The [C3 build file](../../../support/c3/Build.cmake) invokes the compiler with the installed library, the built-in linker, the dynamic Windows C runtime and optimization level 1. Every C3 program compiled and linked. Every WolframScript entry point ran locally.

The pre-existing working copy of Notebook 01 selected `python3`. Its SHA-256 digest before and after this work was `5423313e84c75c91576084a21f0e946cb3634674db55ebd203eb726df28e8fe1`. I kept that file unchanged. For the published lesson tests I exported the six Git index copies to a separate directory and set `KELVIN_REFERENCE` for those processes. This setting selects only the reference notebook. It leaves the original chapter, script, tables, saved replies and file digests in force. Both support programs failed as expected when run directly against the Python-kernel copy.

On a clean checkout no override is needed. If your own notebook contains work you wish to preserve, the following PowerShell procedure tests the staged notebooks without rewriting the working copies. Run it only when the staging area contains no proposed notebook changes. Use a new empty destination.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
git diff --cached --exit-code -- '0*/lesson.ipynb'
if ($LASTEXITCODE) { throw 'The staging area differs from HEAD' }
$books = git ls-files -- '0*/lesson.ipynb'
if ($books.Count -ne 6) { throw 'Expected six published lessons' }
$folder = 'tmp/reference-' + [guid]::NewGuid().ToString('N')
git checkout-index "--prefix=$folder/" -- $books
if ($LASTEXITCODE) { throw 'Notebook export failed' }
$env:KELVIN_REFERENCE = (Resolve-Path $folder).Path
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=' -P .\support/c3\CMakeLists.txt
if ($LASTEXITCODE) { throw 'C3 inventory failed' }
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\support/wolframscript\main.wls
if ($LASTEXITCODE) { throw 'Wolfram inventory failed' }
```

Run other checks in that same window. When finished, enter `$env:KELVIN_REFERENCE = $null`. Saving a notebook with the wrong kernel remains an error when testing the normal working files.

## Lesson results

An execution reply is one displayed result from the posim kernel. A scalar comparison checks one numerical answer against the port's calculation. The two rightmost columns report the largest, over all 96 map frames, of the mean absolute difference in red, green and blue colour levels. Each channel ranges from 0 to 255. Both ports produced the same counts and the same errors to the precision shown.

| Lesson | Cells served | Replies | Scalars | Experiment rows | Original video | New video |
|---|---:|---:|---:|---:|---:|---:|
| Shallow water | 18 | 14 | 6 | 6 | 1.31431 | 1.32194 |
| Two layers | 15 | 19 | 9 | 39 | 1.36101 | 1.30711 |
| Channel | 15 | 21 | 9 | 6 | 1.30109 | 1.54613 |
| Equatorial modes | 17 | 14 | 9 | 5 | 1.37868 | 1.37794 |
| Warming climate | 16 | 21 | 10 | 153 | 1.44114 | 1.36427 |
| Fjord and lake | 17 | 33 | 16 | 492 | 1.29811 | 1.34480 |

* Both implementations ran `execute` and `build`. These generate cells from the chapter and execute them through the real local Jupyter kernel using nbconvert. Each language produced 122 matching replies and 59 scalar comparisons. Each `lab` launcher started a separate local JupyterLab server. I checked its lesson URL for HTTP status 200, queried the kernel list and notebook contents, and shut down each of the twelve test servers. The launcher test used loopback with browser opening disabled. The kernel executions were automated, without a manual browser session.
* Both libraries normalize Jupyter's saved line arrays, timing information and execution counters. After normalization all twelve rebuilt notebooks matched the original SHA-256 digests. The calculator scripts, transcripts, claims and hypotheses also matched exactly.
* Each implementation generated 30 numerical tables containing 58,330 data rows. A separate read of the saved files compared all headers, row and column counts, labels and 234,967 numbers per language. The largest fraction of the allowed error was 0.00000697 for C3 and 0.68287 for Wolfram. Text formatting, quoting and decimal precision vary. The original graph header for lesson 04 includes an unquoted comma in the Yanai legend. The programs preserve that header and parse the numerical rows separately.
* The diagrams were rebuilt from each lesson's two SVG vector drawings. I inspected image previews and corrected the loss of dashed guides in Wolfram's SVG importer. The C3 reader implements the drawing elements and path operators used in this repository. It is specific to these diagrams. Font spacing and smoothing differ across renderers.
* The graph checks use 481 positions per curve. The minimum acceptable count is 475. All regenerated curves passed at all 481 positions. The two moving profiles are tested at 480 positions per panel between the plotted vertices. Every new frame and the still at frame 38 passed at all 480 positions. Both panels must change between frames.
* The field checks evaluate the equations at 16,767 sites in each frame. The initial still must match exactly there. Consecutive sampled frames must differ. Mean absolute error must stay below 5 in every decoded frame. Each language also checked all 12 original videos. In total, the two new sets contain 24 movies and 2,304 frames. FFprobe confirmed AV1 video at 1000 × 560, 12 frames per second, 96 frames and 8 seconds per movie. Encoding and drawing differences are expected.

## Numerical criteria

Let \(v\) be a computed number and \(r\) the reference. The test accepts finite values satisfying \(|v-r|\le a+b|r|\). Here \(a\) is an absolute allowance in the units of the entry. The dimensionless coefficient \(b\) allows for rounding proportional to the size of the reference. The absolute term also covers entries whose theoretical value is zero.

| Table or comparison | \(a\) | \(b\) |
|---|---:|---:|
| Scalar table | 1e-15 | 1e-12 |
| Experiment in lessons 01 to 06, respectively | 1e-13, 1e-14, 3e-10, 2e-12, 6e-10, 1e-14 | 7e-10 |
| Comparison graph | 1e-12 | 1e-10 |
| Map | 2e-12 | 1e-10 |
| Profiles | 2e-12 | 2e-12 |
| Scalar against posim | 1e-15 | 1e-10 |
| Original Gemini comparison | 1e-15 | 1e-12 |

The experimental columns have different output precision. For example, the scaled residual of a second difference in the rotating channel involves subtraction of nearly equal values. The physical models, sampling coordinates and reported units are fixed for the comparison. The bounds above describe reproduction of the supplied calculations. They provide no estimate of observational uncertainty.

## Additional programs

* Both calculator ports for each original reproduced all nine input values and thirteen results in both parameter sets. This gives 176 numerical entries across eight reports. The final check also compared the decimal strings including exponents. In Wolfram the division is rounded once to the nearest representable binary value and the order of the four factors in the elevation derivative is preserved. This resolved last-digit differences found in the initial run.
* Both calculator test projects passed the moving-crest, finite-difference continuity and invalid-input tests. Both verification projects ran the original Rust and Python calculators against the Notebook 01 script, the saved replies and the supplemental observation. Both archive reviews checked 15 recorded file digests and the four retained reports. The Wolfram reference evaluates symbolic derivatives and an exact integral at 60-digit precision. The C3 reference uses 84 fractional decimal places internally and the closed forms of the same derivatives and integral. For cross-shore distance \(y\) and positive decay radius \(R\), the squared envelope is proportional to \(\exp(-2y/R)\). Its integral from zero to \(R\) divided by its integral from zero to infinity is \(1-\exp(-2)\).
* Both pulse integrators returned 6.50 cubic metres above the threshold. They tested crossings in both directions, unequal time intervals and invalid data. Both fitting projects loaded the original `fit.dll` and queried the loaded Windows runtime. The noisy series gave an intercept of 2.200000 cm and slope of 2.933333 cm/min. The original library was already present. The two converters reproduced the 20-page LaTeX source byte for byte. Its SHA-256 digest is `d7f880959717eecb371ec59025cd3bf97b6af45d7370780024f50906e8350847`.
* Both Windows packagers refused the modified working tree. For a positive test I supplied a separate clean local Git clone at the original input revision and the clean, pinned engine checkout. The packagers used Cargo for the original payload programs, linked the Microsoft runtime statically and checked all six lesson programs in the staged copies. Each input tree contained 187 files, including seven executables. Both configurations contained one read-only mapping. The packagers did not launch Windows Sandbox.

## Repeat the comparisons

Use the exact build commands in the [index](../../../C3-WOLFRAM.md) to regenerate the twelve lessons and both guides. Then run these lines from the checkout root.

```powershell
& 'C:\Program Files\CMake\bin\cmake.exe' -P .\support\verification\c3-wolfram\Verify.cmake
if ($LASTEXITCODE) { throw 'Generated publication differs' }
& 'C:\Program Files\CMake\bin\cmake.exe' -P .\support\verification\c3-wolfram\CompareCalculators.cmake
if ($LASTEXITCODE) { throw 'Calculator report differs' }
```

[Verify.cmake](Verify.cmake) checks the 18 generated files of each lesson against its current register, five files per lesson against the original register, image dimensions, video properties and both converted guides. [CompareCalculators.cmake](CompareCalculators.cmake) compiles both C3 calculator projects, invokes both local WolframScript calculators and compares all eight reports with the archive after standardizing line endings. [outputs.sha256](outputs.sha256) records the 216 generated file fingerprints for the [current layout](../layout-985f3d9/README.md). These are observations from this computer. A later font, graphics library or video encoder can change image or video bytes. Use `media-built` to verify the scientific content of a rebuilt publication.
