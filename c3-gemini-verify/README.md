# Compare two calculators with the notebook in C3

Original source `gemini/verify.py`.

Cargo runs the original Rust calculator and the local Python interpreter runs the original Python calculator. The program reads Notebook 01, checks its saved results, appends the observation calculation and runs posim for each parameter set. Expect two passes with nine inputs and thirteen results each. An optional `--output FILE` writes a new report. Use `--write` only when intentionally replacing `gemini/verification/comparison.csv`.

The original coastal calculator is credited to Google Gemini. The supplied statement remains at `gemini/AI_Attribution_Statement.txt`.

## Run on this Windows computer

CMake reads this project's `CMakeLists.txt` in script mode. It runs `C:\Users\nsh\.c3\c3c.exe` with the local standard library and built-in linker. The Microsoft runtime libraries and Windows SDK must be available. The `-DRUN=` argument runs the result after linking. Omit that entire argument to compile only. The executable is `c3-gemini-verify/build/kelvin.exe`. Run it from the repository root. A semicolon separates successive arguments in the quoted CMake option.

This needs the original local calculator at `.upstream\target\release\posim.exe` and the project Python environment at `.venv\Scripts\python.exe`. For a fresh installation on Windows use the full Windows procedure for lesson 01 in the repository's `instructions.pdf`. Stop before starting the Rust lesson. Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=' -P .\c3-gemini-verify\CMakeLists.txt
```

The command writes only generated files in this project's `build` directory unless you request a report. Cargo also uses its own target directory. The original source remains in its own folder.
