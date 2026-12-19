# Coastal wave calculator for the Python example in Wolfram Language

Original source `gemini/kelvin_wave_calculator.py`.

Compute the Python example with the same units, order of multiplication and observation point. The commands print both human-readable reports followed by both comma-separated tables. Each table contains nine inputs and thirteen results. The default depth is 100 m and the notebook depth is 40 m.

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
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-gemini-calculator\main.wls
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-gemini-calculator\main.wls --notebook-01
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-gemini-calculator\main.wls --csv
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-gemini-calculator\main.wls --csv --notebook-01
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
