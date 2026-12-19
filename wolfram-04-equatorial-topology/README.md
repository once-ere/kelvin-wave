# Equatorial waves in Wolfram Language

Original source `04-equatorial-topology/Cargo.toml`.

Compute the Chern number from the complex phases around cells on a sphere. Vary the mesh and phase convention and plot two frequency branches.

## Run on this Windows computer

Use the activated, local Wolfram installation. The `-script` option passes the arguments that follow the file name to the program. No cloud service or separate compilation is required.

This needs the original local calculator at `.upstream\target\release\posim.exe` and the project Python environment at `.venv\Scripts\python.exe`. For a fresh installation on Windows use the full Windows procedure for lesson 04 in the repository's `instructions.pdf`. Stop before starting the Rust lesson. The media commands need local FFmpeg and FFprobe on PATH, with drawtext, librav1e, and Windows Arial available. Close any previous run in this project first. Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-04-equatorial-topology\main.wls tables
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-04-equatorial-topology\main.wls check
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-04-equatorial-topology\main.wls execute
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-04-equatorial-topology\main.wls media
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-04-equatorial-topology\main.wls build
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-04-equatorial-topology\main.wls media-built
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-04-equatorial-topology\main.wls lab
```

## Results in command order

1. `tables` calculates five tables and checks their headings and every data row against the original.
2. `check` also verifies the original file list, notebook contents and local calculator transcript. The notebook must be saved with the posim kernel and executed results.
3. `execute` generates a new notebook from the chapter and runs it with the local Jupyter kernel. Expect 14 replies and 9 numerical comparisons.
4. `media` checks the original plots and every frame of both movies.
5. `build` publishes under `wolfram-04-equatorial-topology/build`. It replaces generated files there. Save your own edits elsewhere first. Expect a notebook, script, five tables, claims, hypothesis, three figures, two graphs, two eight-second videos and verification files.
6. `media-built` checks the generated plots and movies. Each video has 96 frames. A mean absolute error of 5 colour levels or more in any map frame fails.
7. `lab` starts JupyterLab on the local build directory. Open `lesson.ipynb` if needed. Confirm the kernel says `posim`, choose **Run → Run All Cells** and wait for the execution numbers. Inspect both movies and the plots. Select **File → Shut Down** to stop the server.

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
