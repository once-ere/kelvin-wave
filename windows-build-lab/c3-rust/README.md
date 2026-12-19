# Water volume above a discharge threshold in C3

Original source `windows-build-lab/rust/Cargo.toml`.

Join adjacent discharge samples by straight lines. Above the threshold integrate the entire trapezoid or just the positive triangle when a segment crosses the threshold. Expect 6.50 cubic metres and successful tests of reversed crossings, repeated times and invalid inputs.

## Run on this Windows computer

CMake reads this project's `CMakeLists.txt` in script mode. It runs `C:\Users\nsh\.c3\c3c.exe` with the local standard library and built-in linker. The Microsoft runtime libraries and Windows SDK must be available. The `-DRUN=` argument runs the result after linking. Omit that entire argument to compile only. The executable is `windows-build-lab/c3-rust/build/kelvin.exe`. Run it from the repository root. A semicolon separates successive arguments in the quoted CMake option.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=' -P .\windows-build-lab\c3-rust\CMakeLists.txt
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
