# Independent high-precision review in C3

Original source `gemini/verification/native-50496104822/review.py`.

Verify 15 recorded SHA-256 file digests across three systems, then compare all four archived reports with an independent reference. The calculation uses the analytic derivatives and the integral of the squared exponential envelope. It evaluates two sets of thirteen quantities. Expect four PASS lines and `build\reference.csv`. The decimal implementation uses fourteen groups of six digits after the decimal point, Newton iteration and power series over the argument range used here.

The original coastal calculator is credited to Google Gemini. The supplied statement remains at `gemini/AI_Attribution_Statement.txt`.

## Run on this Windows computer

CMake reads this project's `CMakeLists.txt` in script mode. It runs `C:\Users\nsh\.c3\c3c.exe` with the local standard library and built-in linker. The Microsoft runtime libraries and Windows SDK must be available. The `-DRUN=` argument runs the result after linking. Omit that entire argument to compile only. The executable is `gemini/verification/c3-native-50496104822-review/build/kelvin.exe`. Run it from the repository root. A semicolon separates successive arguments in the quoted CMake option.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=' -P .\gemini\verification\c3-native-50496104822-review\CMakeLists.txt
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
