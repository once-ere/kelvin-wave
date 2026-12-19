# Coastal wave calculator for the Python example in Wolfram Language

Original source `gemini/kelvin_wave_calculator.py`.

Compute the Python example with the same units, order of multiplication and observation point. The commands print both human-readable reports followed by both comma-separated tables. Each table contains nine inputs and thirteen results. The default depth is 100 m and the notebook depth is 40 m.

The original coastal calculator is credited to Google Gemini. The supplied statement remains at `gemini/AI_Attribution_Statement.txt`.

## Run on this Windows computer

Use the activated, local Wolfram installation. The `-script` option passes the arguments that follow the file name to the program. No cloud service or separate compilation is required.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-gemini-calculator\main.wls
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-gemini-calculator\main.wls --notebook-01
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-gemini-calculator\main.wls --csv
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-gemini-calculator\main.wls --csv --notebook-01
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
