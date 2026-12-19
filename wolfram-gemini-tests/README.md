# Coastal calculator tests in Wolfram Language

Original source `gemini/test_kelvin_wave_calculator.py`.

Check the six Notebook 01 values, the default observation, the moving crest and the continuity equation by independent differences in space and time. Reject invalid physical parameters and coordinates. Expect PASS.

The original coastal calculator is credited to Google Gemini. The supplied statement remains at `gemini/AI_Attribution_Statement.txt`.

## Run on this Windows computer

Use the activated, local Wolfram installation. The `-script` option passes the arguments that follow the file name to the program. No cloud service or separate compilation is required.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-gemini-tests\main.wls
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
