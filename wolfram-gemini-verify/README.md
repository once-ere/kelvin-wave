# Compare two calculators with the notebook in Wolfram Language

Original source `gemini/verify.py`.

Cargo runs the original Rust calculator and the local Python interpreter runs the original Python calculator. The program reads Notebook 01, checks its saved results, appends the observation calculation and runs posim for each parameter set. Expect two passes with nine inputs and thirteen results each. An optional `--output FILE` writes a new report. Use `--write` only when intentionally replacing `gemini/verification/comparison.csv`.

The original coastal calculator is credited to Google Gemini. The supplied statement remains at `gemini/AI_Attribution_Statement.txt`.

## Prepare this Windows computer

**WolframScript** starts a local Wolfram Language computation. Use the activated Windows installation of Wolfram 15.0.1 on this computer. If activation is required, start Wolfram on the desktop, complete the licence prompts and close the application. Check the local engine from PowerShell before running the project.

```powershell
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
& $ws -local -code '$Version'
if ($LASTEXITCODE) { throw 'Check local Wolfram activation' }
```

Expect the local Windows version. The `-script` option reads `main.wls` and passes the arguments after its name to the program. Run the command from the repository root. Keep the relative script path as printed. On this computer an absolute script path containing a space can produce `Get::noopen` even when the exit code is zero. Stop on that message and confirm the expected output. Type each option separately. There is no separate compilation or link step for this script.

## Run this project

This needs the original local calculator at `.upstream\target\release\posim.exe` and the project Python environment at `.venv\Scripts\python.exe`. For a fresh installation on Windows use the full Windows procedure for lesson 01 in the repository's `instructions.pdf`. Stop before starting the Rust lesson. Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-gemini-verify\main.wls
```

The command writes only generated files in this project's `build` directory unless you request a report. Cargo also uses its own target directory. The original source remains in its own folder.
