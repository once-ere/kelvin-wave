# Published Wolfram lessons for Windows Sandbox

Each numbered lesson contains a `wolframscript/publication.zip` archive made from its own published files. The [current verification report](../../verification/layout-985f3d9/README.md) identifies the local WolframScript build and the archive checks. Each archive contains 18 files and a list of their SHA-256 fingerprints. These are the notebook, calculator script, claims and hypotheses, five tables, two verification reports, five pictures and two videos. The archive contains no Wolfram installation, activation data, Python environment, Jupyter server credentials or compiler.

## Running a lesson

Choose your lesson in the right column of the [Sandbox index](../../../instructions.md#sandbox-publications) or open page 261 of [instructions.pdf](../../../instructions.pdf). Use that whole procedure on a fresh guest. Match the downloaded archive to the fingerprint in your manual before expanding it. Use only a trusted source for the archive and the manual.

The **import** action refuses an existing destination. It compares the files with the register and checks the notebook, calculator script, claims, hypotheses and transcript against the original course. The **lab** action launches the guest's JupyterLab with its own posim kernel. The **check** action uses CMake to compile the C3 reader and the corresponding C3 model. The reader permits harmless differences in the way Jupyter saves the notebook. The model checks the Wolfram publication's curves, colour map and video frames without replacing them. Editing inputs does not redraw these images.

## Preparing a new publication on a licensed computer

Use the desktop procedure on pages 176–260 to install the tools, compile posim and build the chosen Wolfram project. Export the fresh publication before opening it in JupyterLab. From the project root in PowerShell, set the project folder to one of the names below.

| Lesson | Project folder |
|---|---|
| 01 | `01-shallow-water/wolframscript` |
| 02 | `02-baroclinic-ocean/wolframscript` |
| 03 | `03-rotating-channel/wolframscript` |
| 04 | `04-equatorial-topology/wolframscript` |
| 05 | `05-warming-climate/wolframscript` |
| 06 | `06-fjords-lakes/wolframscript` |

For example, the following commands export a fresh copy of lesson 01. Use a new output folder each time. The export checks the publication, copies only the [fixed file list](../../verification/c3-wolfram/Files.cmake) and includes the register.

```powershell
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$project = '01-shallow-water/wolframscript'
$package = "$HOME\Desktop\KelvinW01-export"
& $cm "-DPROJECT=$project" -DACTION=export "-DPACKAGE=$package" -P .\support\windows\Published.cmake
if ($LASTEXITCODE) { throw 'Export failed' }
Compress-Archive -Path "$package\*" -DestinationPath "$package.zip"
(Get-FileHash "$package.zip").Hash
```

Changing a file or the ZIP program can change the archive fingerprint. Distribute the matching fingerprint with any new archive. The supplied archives use a fixed date on their ZIP entries. Repackaging with PowerShell's default dates need not produce the same archive bytes. For the checks in the printed manual use the exact supplied archives.
