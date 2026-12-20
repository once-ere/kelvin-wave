# Equatorial waves in Wolfram Language

The [published notebook](lesson.ipynb) and its data are below this language folder. The launcher uses a working copy in `build/lesson.ipynb`. Back up edits before regenerating it. See [all three editions](../README.md).

Original source `04-equatorial-topology/rust/Cargo.toml`.

Compute the Chern number from the complex phases around cells on a sphere. Vary the mesh and phase convention and plot two frequency branches.

## Prepare this Windows computer

**WolframScript** starts a local Wolfram Language computation. Use the activated Windows installation of Wolfram 15.0.1 on this computer. If activation is required, start Wolfram on the desktop, complete the licence prompts and close the application. Check the local engine from PowerShell before running the project.

```powershell
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
& $ws -local -code '$Version'
if ($LASTEXITCODE) { throw 'Check local Wolfram activation' }
```

Expect the local Windows version. The `-script` option reads `main.wls` and passes the arguments after its name to the program. Run the command from the repository root. Keep the relative script path as printed. On this computer an absolute script path containing a space can produce `Get::noopen` even when the exit code is zero. Stop on that message and confirm the expected output. Type each option separately. There is no separate compilation or link step for this script.

## Run this project

This needs the original local calculator at `.upstream\target\release\posim.exe` and the project Python environment at `.venv\Scripts\python.exe`. The Windows WolframScript procedure for lesson 04 in the repository's `instructions.pdf` includes installation and execution. If you have already prepared this checkout, remain at its root. The media commands need local FFmpeg and FFprobe on PATH, with drawtext, librav1e, and Windows Arial available. Close any previous run in this project first. The reference notebook in the sibling rust folder must use posim. Preserve edited files and use a fresh checkout if the source selects Python. Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\04-equatorial-topology\wolframscript\main.wls tables
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\04-equatorial-topology\wolframscript\main.wls check
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\04-equatorial-topology\wolframscript\main.wls execute
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\04-equatorial-topology\wolframscript\main.wls media
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\04-equatorial-topology\wolframscript\main.wls build
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\04-equatorial-topology\wolframscript\main.wls media-built
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\04-equatorial-topology\wolframscript\main.wls lab
```

## Results in command order

1. `tables` calculates five tables and checks their headings and every data row against the original.
2. `check` also verifies the original file list, notebook contents and local calculator transcript. The notebook must be saved with the posim kernel and executed results.
3. `execute` generates a new notebook from the chapter and runs it with the local Jupyter kernel. Expect 14 replies and 9 numerical comparisons.
4. `media` checks the original plots and every frame of both movies.
5. `build` publishes under `04-equatorial-topology/wolframscript/build`. It replaces generated files there. Save your own edits elsewhere first. Expect a notebook, script, five tables, claims, hypothesis, three figures, two graphs, two eight-second videos and verification files.
6. `media-built` checks the generated plots and movies. Each video has 96 frames. A mean absolute error of 5 colour levels or more in any map frame fails.
7. `lab` starts a local JupyterLab server. Leave PowerShell open. Finish the following steps in the browser before entering another command.

## Run and check this copy in JupyterLab

The published notebook includes instructions for the original Rust project. In this WolframScript project, use the procedure here for launching, saving and checking. The calculation language inside the notebook is still **posim**. A kernel is the program that receives each calculation and returns its answer.

1. In JupyterLab, open `lesson.ipynb` if it did not open automatically. The files `input.ipynb` and `fresh.ipynb` are intermediate files used by the publisher. Confirm the first heading ends with `04-equatorial-topology`.
2. Check the kernel name at the upper right. It should say **posim (physical_object)**. If it says Python, select the kernel name and choose **posim (physical_object)**. Wait for **Idle** in the status bar. If posim is missing, stop the server and launch it with this project's `lab` command.
3. The published file already contains answers. To prove a fresh run on a disposable copy, click the notebook, select **Edit → Clear Outputs of All Cells** and then **File → Save Notebook**. The numbered results should disappear. Skip this clearing step when preserving your own work.
4. Select **Run → Run All Cells**. Wait for **Idle**. On the first run, the 4 code cells should be numbered from 1 to 4. Multiple replies can appear under one number. Expect 14 replies in total. Select **File → Save Notebook** and wait for **Saving completed**. Use **File → Save Notebook As** before changing an input.
5. Scroll back to the top. Find both explanatory drawings, the comparison graph, the colour map and the graph with two panels. Start each of the two video players and let each clock advance to **0:08**. The times printed inside the movie are model times. The artwork represents the published inputs and stays fixed when you edit a calculation.
6. Choose **File → Shut Down**, confirm **Shut Down** and wait for the PowerShell prompt. Closing only the tab leaves the server running.
7. In the same PowerShell window, from the repository root, enter this command to check the copy you actually saved.

```powershell
& 'C:\Program Files\CMake\bin\cmake.exe' '-DPROJECT=04-equatorial-topology/wolframscript' -P .\support\verification\c3-wolfram\Verify.cmake
```

Expect `PASS wolframscript 04-equatorial-topology including the canonical notebook and 192 frames`. Here **canonical** means that the checker converts Jupyter's alternate ways of saving the same text and its session counters to one consistent representation in memory. It checks the lesson text, code, answers and kernel against the published record. The other 17 files must still match the generated file list. Use `media-built` for the additional pixel and motion checks.

The earlier `check` command uses the original published inputs. The command above checks `04-equatorial-topology/wolframscript/build/lesson.ipynb`. Keep your saved work before repeating `build` because that command replaces the generated lesson. If the checker reports a difference, inspect the saved copy first.
