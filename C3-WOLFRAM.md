# Running the Kelvin-wave projects in C3 and Wolfram Language

**Clean Windows Sandbox.** Use the [Sandbox procedures](instructions.md#sandbox-publications) on pages 261–417 for a temporary guest without developer tools. The guest compiles C3 with CMake. A licensed computer produced the six [Wolfram archives](support/windows/published/README.md). A student can run their cells in the guest with posim and verify the images against the C3 calculations without installing Wolfram. The ordinary Windows WolframScript procedures below cover rebuilding with a local activation.

For a first installation, select a language and lesson in the [Windows 11 table](instructions.md#windows-11-lessons-built-with-c3-or-wolframscript) or open page 176 of the [printable instructions](instructions.pdf). Each procedure includes the Rust calculator, the Python environment, the publisher, execution in JupyterLab and the expected answers. The original lessons use Rust and Python on pages 2–175.

The [interactive JupyterLab results](support/verification/interactive-4847bf0/README.md) include screenshots from both versions of each lesson. Open the project instructions in the table before launching JupyterLab. Each publisher creates `build/lesson.ipynb` and the posim kernel runs its calculations. Follow the selected project's instructions for saving and checking that copy.

For example, after saving the WolframScript version of Lesson 01 and shutting down JupyterLab, enter this command in PowerShell at the repository root.

```powershell
& 'C:\Program Files\CMake\bin\cmake.exe' '-DPROJECT=wolfram-01-shallow-water' -P .\support\verification\c3-wolfram\Verify.cmake
```

There are ten original Rust projects and six independent Python programs. Each row links to the original and both new projects. Each new folder sits beside the folder containing the original. Select a project name to open its instructions. All commands run on the local Windows machine.

| Original | C3 with CMake | WolframScript |
|---|---|---|
| [`01-shallow-water/Cargo.toml`](01-shallow-water/Cargo.toml) | [`c3-01-shallow-water`](c3-01-shallow-water/README.md) | [`wolfram-01-shallow-water`](wolfram-01-shallow-water/README.md) |
| [`02-baroclinic-ocean/Cargo.toml`](02-baroclinic-ocean/Cargo.toml) | [`c3-02-baroclinic-ocean`](c3-02-baroclinic-ocean/README.md) | [`wolfram-02-baroclinic-ocean`](wolfram-02-baroclinic-ocean/README.md) |
| [`03-rotating-channel/Cargo.toml`](03-rotating-channel/Cargo.toml) | [`c3-03-rotating-channel`](c3-03-rotating-channel/README.md) | [`wolfram-03-rotating-channel`](wolfram-03-rotating-channel/README.md) |
| [`04-equatorial-topology/Cargo.toml`](04-equatorial-topology/Cargo.toml) | [`c3-04-equatorial-topology`](c3-04-equatorial-topology/README.md) | [`wolfram-04-equatorial-topology`](wolfram-04-equatorial-topology/README.md) |
| [`05-warming-climate/Cargo.toml`](05-warming-climate/Cargo.toml) | [`c3-05-warming-climate`](c3-05-warming-climate/README.md) | [`wolfram-05-warming-climate`](wolfram-05-warming-climate/README.md) |
| [`06-fjords-lakes/Cargo.toml`](06-fjords-lakes/Cargo.toml) | [`c3-06-fjords-lakes`](c3-06-fjords-lakes/README.md) | [`wolfram-06-fjords-lakes`](wolfram-06-fjords-lakes/README.md) |
| [`support/Cargo.toml`](support/Cargo.toml) | [`c3-support`](c3-support/README.md) | [`wolfram-support`](wolfram-support/README.md) |
| [`support/windows/Cargo.toml`](support/windows/Cargo.toml) | [`support/c3-windows`](support/c3-windows/README.md) | [`support/wolfram-windows`](support/wolfram-windows/README.md) |
| [`gemini/coastal_kelvin_wave/Cargo.toml`](gemini/coastal_kelvin_wave/Cargo.toml) | [`gemini/c3-coastal_kelvin_wave`](gemini/c3-coastal_kelvin_wave/README.md) | [`gemini/wolfram-coastal_kelvin_wave`](gemini/wolfram-coastal_kelvin_wave/README.md) |
| [`windows-build-lab/rust/Cargo.toml`](windows-build-lab/rust/Cargo.toml) | [`windows-build-lab/c3-rust`](windows-build-lab/c3-rust/README.md) | [`windows-build-lab/wolfram-rust`](windows-build-lab/wolfram-rust/README.md) |
| [`gemini/kelvin_wave_calculator.py`](gemini/kelvin_wave_calculator.py) | [`c3-gemini-calculator`](c3-gemini-calculator/README.md) | [`wolfram-gemini-calculator`](wolfram-gemini-calculator/README.md) |
| [`gemini/test_kelvin_wave_calculator.py`](gemini/test_kelvin_wave_calculator.py) | [`c3-gemini-tests`](c3-gemini-tests/README.md) | [`wolfram-gemini-tests`](wolfram-gemini-tests/README.md) |
| [`gemini/verify.py`](gemini/verify.py) | [`c3-gemini-verify`](c3-gemini-verify/README.md) | [`wolfram-gemini-verify`](wolfram-gemini-verify/README.md) |
| [`gemini/verification/native-50496104822/review.py`](gemini/verification/native-50496104822/review.py) | [`gemini/verification/c3-native-50496104822-review`](gemini/verification/c3-native-50496104822-review/README.md) | [`gemini/verification/wolfram-native-50496104822-review`](gemini/verification/wolfram-native-50496104822-review/README.md) |
| [`windows-build-lab/python/test_fit.py`](windows-build-lab/python/test_fit.py) | [`windows-build-lab/c3-python-test-fit`](windows-build-lab/c3-python-test-fit/README.md) | [`windows-build-lab/wolfram-python-test-fit`](windows-build-lab/wolfram-python-test-fit/README.md) |
| [`windows-build-lab/typeset.py`](windows-build-lab/typeset.py) | [`c3-windows-build-lab-typeset`](c3-windows-build-lab-typeset/README.md) | [`wolfram-windows-build-lab-typeset`](wolfram-windows-build-lab-typeset/README.md) |

## First calculation

A **terminal** is a window where you enter commands. Open PowerShell on the computer with the installed tools. Copy one line at a time. If the checkout is in another folder, replace the first path. These commands use the coastal calculator. It needs neither Jupyter nor an ocean data download.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=--notebook-01' -P .\gemini\c3-coastal_kelvin_wave\CMakeLists.txt
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\gemini\wolfram-coastal_kelvin_wave\main.wls --notebook-01
```

Both commands print a speed close to 19.8091 metres per second. For a depth of 40 metres and gravitational acceleration of 9.81 metres per second squared, this is the square root of their product. Omitting `--notebook-01` selects the supplied example at 100 metres. In the CMake command leave `'-DRUN='` intact to run with no arguments. The [original attribution statement](gemini/AI_Attribution_Statement.txt) credits Google Gemini.

## Local tools and file locations

* **CMake** reads the build instructions in a project's `CMakeLists.txt`. The `-P` command uses script mode. It needs no generator or separate C compiler. CMake uses the complete C3 installation in the current user's `.c3` folder. On the tested computer the compiler was `C:\Users\nsh\.c3\c3c.exe`. Its built-in linker combines compiled code with Windows libraries to create `build\kelvin.exe`. This uses the dynamic Microsoft runtime and the Windows software development kit.
* **WolframScript** runs the Wolfram Language code in the local activated installation. Use `-script` to pass the arguments after `main.wls`. The numeric loops compiled by the Wolfram media code run on the Wolfram virtual machine. The diagram renderer uses the local Wolfram graphics system.
* **Folders with spaces.** Run WolframScript from the repository root. Keep the script path relative, as shown in the commands. The local program can report `Get::noopen` and return zero when a full script path includes a space. Check the printed results.
* Each project owns its `build` folder. Rebuilding replaces generated files in that folder. Save your own work elsewhere first. Git ignores these files. The six original chapters, drawings, tables, notebooks and videos remain in their existing folders. Both ports share the fixed axis captions in `support/plot-labels`. The captions contain text and placement information. Data marks are calculated from the model.
* **Runtime dependencies** are programs needed for specific operations. The lesson action `tables` uses neither Jupyter nor the Rust executable. Lesson verification uses the original posim calculator. Notebook execution and the JupyterLab launcher also use the existing Python environment and the posim adapter. For a working installation use the Windows 11 procedure for the chosen lesson in [instructions.pdf](instructions.pdf). Media work uses local FFmpeg and FFprobe. The full Gyan 8.1.1 build tested here provides the font renderer, the rav1e AV1 encoder, the WebM container and the decoder. The compiler never downloads another toolchain.
* The Sandbox packagers invoke Git, tar and Cargo because the requested guest payload contains the seven original Windows executables. They leave the guest closed. The Gemini verification programs run the two original calculators and posim for the comparison. The Windows fitting examples load the original test library. The remaining programs carry out their own calculations.

## Publish all six lessons and check the results

Start from a prepared checkout with the original `posim` notebooks. Use the commands below after installation. Each `build` executes a new notebook, renders both diagrams, the map and two graphs, creates two eight-second videos and decodes them for testing. The last check also requires the two guide conversions included in this sequence. Allow several minutes and keep at least 2 GB free for temporary frame data and results.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
$cmake = 'C:\Program Files\CMake\bin\cmake.exe'
$wolfram = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
$lessons = '01-shallow-water','02-baroclinic-ocean','03-rotating-channel','04-equatorial-topology','05-warming-climate','06-fjords-lakes'
foreach ($lesson in $lessons) {
    & $cmake '-DRUN=build' -P ".\c3-$lesson\CMakeLists.txt"
    if ($LASTEXITCODE) { throw "C3 failed for $lesson" }
    & $wolfram -script ".\wolfram-$lesson\main.wls" build
    if ($LASTEXITCODE) { throw "Wolfram failed for $lesson" }
}
& $cmake '-DRUN=' -P .\c3-windows-build-lab-typeset\CMakeLists.txt
if ($LASTEXITCODE) { throw 'C3 guide conversion failed' }
& $wolfram -script .\wolfram-windows-build-lab-typeset\main.wls
if ($LASTEXITCODE) { throw 'Wolfram guide conversion failed' }
& $cmake -P .\support\verification\c3-wolfram\Verify.cmake
if ($LASTEXITCODE) { throw 'Publication check failed' }
```

Expect a final `PASS 216 lesson files and both guides`. Each lesson has 18 entries in its generated file register. Finish every build before running the check. An in-progress build may have new drawings and an old file register. To read a generated notebook in JupyterLab, use the `lab` command in its project instructions above.

## Compile all 16 C3 ports without running them

In PowerShell at the repository root, use the following CMake command. Each build replaces only the compiled program and intermediate build files. It leaves saved notebooks alone. An error stops the check at the affected project.

```powershell
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
& $cm -P .\support\verification\c3-wolfram\CheckBuilds.cmake
if ($LASTEXITCODE) { throw 'CMake script build failed' }
```

Each project also has a CMake target named `kelvin`. A target is a named build operation. If you have installed Ninja, the program that runs CMake's generated build rules, check the configuration and build stages separately using the same window.

```powershell
ninja --version
& $cm '-DCHECK_NINJA=ON' -P .\support\verification\c3-wolfram\CheckBuilds.cmake
if ($LASTEXITCODE) { throw 'CMake and Ninja build failed' }
```

Both checks end with `PASS 16 C3 ports compiled and linked`. The four additional C3 examples in the [Windows laboratory](windows-build-lab/README.md) use CMake, Ninja, the Microsoft linker and CTest. Run them in x64 Developer PowerShell. The [build report](support/verification/cmake-windows/README.md) records both groups.

## How to interpret agreement

The ports preserve the six physical models and the two original parameter sets. The checks distinguish identical bytes, identical numerical values after decimal parsing and agreement within stated rounding limits. Labels and colours are drawn by different libraries. A compressed video can pass every physical check without having identical bytes. The [verification record](support/verification/c3-wolfram/README.md) gives the bounds, commands, measurements and limitations.
