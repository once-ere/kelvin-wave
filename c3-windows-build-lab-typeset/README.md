# Convert the Windows guide to LaTeX in C3

Original source `windows-build-lab/typeset.py`.

Read `windows-build-lab/README.md`, convert its headings, formulas, links and code to the guide's LaTeX format and check the result against `windows-build-lab/Guide.tex`. Expect 20 pages of source in `build\Guide.tex`. As with the original converter, PDF compilation is a separate operation.

## Run on this Windows computer

CMake reads this project's `CMakeLists.txt` in script mode. It runs `C:\Users\nsh\.c3\c3c.exe` with the local standard library and built-in linker. The Microsoft runtime libraries and Windows SDK must be available. The `-DRUN=` argument runs the result after linking. Omit that entire argument to compile only. The executable is `c3-windows-build-lab-typeset/build/kelvin.exe`. Run it from the repository root. A semicolon separates successive arguments in the quoted CMake option.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=' -P .\c3-windows-build-lab-typeset\CMakeLists.txt
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
