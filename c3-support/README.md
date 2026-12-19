# Shared publication library in C3

Original source `support/Cargo.toml`.

Check each of the six file lists. Normalize Jupyter's line arrays, execution counters and timing fields, serialize the notebook with sorted keys and verify its SHA-256 digest, a number calculated from all its bytes. Run normalization a second time and require identical text. Look for six PASS lines and six files in `build`. The lesson projects also use the table, publishing and media functions here.

## Run on this Windows computer

CMake reads this project's `CMakeLists.txt` in script mode. It runs `C:\Users\nsh\.c3\c3c.exe` with the local standard library and built-in linker. The Microsoft runtime libraries and Windows SDK must be available. The `-DRUN=` argument runs the result after linking. Omit that entire argument to compile only. The executable is `c3-support/build/kelvin.exe`. Run it from the repository root. A semicolon separates successive arguments in the quoted CMake option.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=' -P .\c3-support\CMakeLists.txt
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
