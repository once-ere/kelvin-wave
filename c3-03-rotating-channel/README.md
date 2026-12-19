# Rotating channel in C3

Original source `03-rotating-channel/Cargo.toml`.

Use bisection to invert the characteristic map before the first crossing. Evaluate solitary pulses and the differential equation residual at six resolutions.

## Run on this Windows computer

CMake reads this project's `CMakeLists.txt` in script mode. It runs `C:\Users\nsh\.c3\c3c.exe` with the local standard library and built-in linker. The Microsoft runtime libraries and Windows SDK must be available. The `-DRUN=` argument runs the result after linking. Omit that entire argument to compile only. The executable is `c3-03-rotating-channel/build/kelvin.exe`. Run it from the repository root. A semicolon separates successive arguments in the quoted CMake option.

This needs the original local calculator at `.upstream\target\release\posim.exe` and the project Python environment at `.venv\Scripts\python.exe`. For a fresh installation on Windows use the full Windows procedure for lesson 03 in the repository's `instructions.pdf`. Stop before starting the Rust lesson. The media commands need local FFmpeg and FFprobe on PATH, with drawtext, librav1e, and Windows Arial available. Close any previous run in this project first. Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=tables' -P .\c3-03-rotating-channel\CMakeLists.txt
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=check' -P .\c3-03-rotating-channel\CMakeLists.txt
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=execute' -P .\c3-03-rotating-channel\CMakeLists.txt
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=media' -P .\c3-03-rotating-channel\CMakeLists.txt
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=build' -P .\c3-03-rotating-channel\CMakeLists.txt
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=media-built' -P .\c3-03-rotating-channel\CMakeLists.txt
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=lab' -P .\c3-03-rotating-channel\CMakeLists.txt
```

## Results in command order

1. `tables` calculates five tables and checks their headings and every data row against the original.
2. `check` also verifies the original file list, notebook contents and local calculator transcript. The notebook must be saved with the posim kernel and executed results.
3. `execute` generates a new notebook from the chapter and runs it with the local Jupyter kernel. Expect 21 replies and 9 numerical comparisons.
4. `media` checks the original plots and every frame of both movies.
5. `build` publishes under `c3-03-rotating-channel/build`. It replaces generated files there. Save your own edits elsewhere first. Expect a notebook, script, five tables, claims, hypothesis, three figures, two graphs, two eight-second videos and verification files.
6. `media-built` checks the generated plots and movies. Each video has 96 frames. A mean absolute error of 5 colour levels or more in any map frame fails.
7. `lab` starts JupyterLab on the local build directory. Open `lesson.ipynb` if needed. Confirm the kernel says `posim`, choose **Run → Run All Cells** and wait for the execution numbers. Inspect both movies and the plots. Select **File → Shut Down** to stop the server.

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
