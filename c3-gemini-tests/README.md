# Coastal calculator tests in C3

Original source `gemini/test_kelvin_wave_calculator.py`.

Check the six Notebook 01 values, the default observation, the moving crest and the continuity equation by independent differences in space and time. Reject invalid physical parameters and coordinates. Expect PASS.

The original coastal calculator is credited to Google Gemini. The supplied statement remains at `gemini/AI_Attribution_Statement.txt`.

## Run on this Windows computer

CMake reads this project's `CMakeLists.txt` in script mode. It runs `C:\Users\nsh\.c3\c3c.exe` with the local standard library and built-in linker. The Microsoft runtime libraries and Windows SDK must be available. The `-DRUN=` argument runs the result after linking. Omit that entire argument to compile only. The executable is `c3-gemini-tests/build/kelvin.exe`. Run it from the repository root. A semicolon separates successive arguments in the quoted CMake option.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=' -P .\c3-gemini-tests\CMakeLists.txt
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
