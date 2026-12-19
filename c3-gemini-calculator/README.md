# Coastal wave calculator for the Python example in C3

Original source `gemini/kelvin_wave_calculator.py`.

Compute the Python example with the same units, order of multiplication and observation point. The commands print both human-readable reports followed by both comma-separated tables. Each table contains nine inputs and thirteen results. The default depth is 100 m and the notebook depth is 40 m.

The original coastal calculator is credited to Google Gemini. The supplied statement remains at `gemini/AI_Attribution_Statement.txt`.

## Run on this Windows computer

CMake reads this project's `CMakeLists.txt` in script mode. It runs `C:\Users\nsh\.c3\c3c.exe` with the local standard library and built-in linker. The Microsoft runtime libraries and Windows SDK must be available. The `-DRUN=` argument runs the result after linking. Omit that entire argument to compile only. The executable is `c3-gemini-calculator/build/kelvin.exe`. Run it from the repository root. A semicolon separates successive arguments in the quoted CMake option.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=' -P .\c3-gemini-calculator\CMakeLists.txt
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=--notebook-01' -P .\c3-gemini-calculator\CMakeLists.txt
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=--csv' -P .\c3-gemini-calculator\CMakeLists.txt
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=--csv;--notebook-01' -P .\c3-gemini-calculator\CMakeLists.txt
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
