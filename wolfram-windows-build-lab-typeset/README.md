# Convert the Windows guide to LaTeX in Wolfram Language

Original source `windows-build-lab/typeset.py`.

Read `windows-build-lab/README.md`, convert its headings, formulas, links and code to the guide's LaTeX format and check the result against `windows-build-lab/Guide.tex`. Expect 20 pages of source in `build\Guide.tex`. As with the original converter, PDF compilation is a separate operation.

## Run on this Windows computer

Use the activated, local Wolfram installation. The `-script` option passes the arguments that follow the file name to the program. No cloud service or separate compilation is required.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-windows-build-lab-typeset\main.wls
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
