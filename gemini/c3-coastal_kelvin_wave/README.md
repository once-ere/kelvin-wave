# Coastal Kelvin wave calculator in C3

Original source `gemini/coastal_kelvin_wave/Cargo.toml`.

Calculate nine inputs and thirteen quantities for a coastal wave 100 km east and 50 km offshore at 3,600 s. The default depth is 100 m. The notebook case uses 40 m. The last two commands print a comma-separated table with 22 data rows.

The original coastal calculator is credited to Google Gemini. The supplied statement remains at `gemini/AI_Attribution_Statement.txt`.

## Run on this Windows computer

CMake reads this project's `CMakeLists.txt` in script mode. It runs `C:\Users\nsh\.c3\c3c.exe` with the local standard library and built-in linker. The Microsoft runtime libraries and Windows SDK must be available. The `-DRUN=` argument runs the result after linking. Omit that entire argument to compile only. The executable is `gemini/c3-coastal_kelvin_wave/build/kelvin.exe`. Run it from the repository root. A semicolon separates successive arguments in the quoted CMake option.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=' -P .\gemini\c3-coastal_kelvin_wave\CMakeLists.txt
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=--notebook-01' -P .\gemini\c3-coastal_kelvin_wave\CMakeLists.txt
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=--csv' -P .\gemini\c3-coastal_kelvin_wave\CMakeLists.txt
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=--csv;--notebook-01' -P .\gemini\c3-coastal_kelvin_wave\CMakeLists.txt
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
