# Independent high-precision review in Wolfram Language

Original source `gemini/verification/native-50496104822/review.py`.

Verify 15 recorded SHA-256 file digests across three systems, then compare all four archived reports with an independent reference. The calculation uses the analytic derivatives and the integral of the squared exponential envelope. It evaluates two sets of thirteen quantities. Expect four PASS lines and `build\reference.csv`. Wolfram evaluates exact expressions at high precision.

The original coastal calculator is credited to Google Gemini. The supplied statement remains at `gemini/AI_Attribution_Statement.txt`.

## Run on this Windows computer

Use the activated, local Wolfram installation. The `-script` option passes the arguments that follow the file name to the program. No cloud service or separate compilation is required.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\gemini\verification\wolfram-native-50496104822-review\main.wls
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
