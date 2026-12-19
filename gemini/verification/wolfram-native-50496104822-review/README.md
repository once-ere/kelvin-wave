# Independent high-precision review in Wolfram Language

Original source `gemini/verification/native-50496104822/review.py`.

Verify 15 recorded SHA-256 file digests across three systems, then compare all four archived reports with an independent reference. The calculation uses the analytic derivatives and the integral of the squared exponential envelope. It evaluates two sets of thirteen quantities. Expect four PASS lines and `build\reference.csv`. Wolfram evaluates exact expressions at high precision.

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

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\gemini\verification\wolfram-native-50496104822-review\main.wls
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
