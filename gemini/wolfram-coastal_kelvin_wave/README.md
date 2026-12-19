# Coastal Kelvin wave calculator in Wolfram Language

Original source `gemini/coastal_kelvin_wave/Cargo.toml`.

Calculate nine inputs and thirteen quantities for a coastal wave 100 km east and 50 km offshore at 3,600 s. The default depth is 100 m. The notebook case uses 40 m. The last two commands print a comma-separated table with 22 data rows.

The original coastal calculator is credited to Google Gemini. The supplied statement remains at `gemini/AI_Attribution_Statement.txt`.

## Run on this Windows computer

Use the activated, local Wolfram installation. The `-script` option passes the arguments that follow the file name to the program. No cloud service or separate compilation is required.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\gemini\wolfram-coastal_kelvin_wave\main.wls
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\gemini\wolfram-coastal_kelvin_wave\main.wls --notebook-01
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\gemini\wolfram-coastal_kelvin_wave\main.wls --csv
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\gemini\wolfram-coastal_kelvin_wave\main.wls --csv --notebook-01
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
