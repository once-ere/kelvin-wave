# Test the Windows least-squares library in C3

Original source `windows-build-lab/python/test_fit.py`.

Load the local `fit.dll`, a Windows library exposing the function `fit`. The input is a list of times and water levels. Compare the fitted straight line with a separate sum of products about the means. Expect an intercept of 2.2 cm and a slope of 2.933333 cm/min for the noisy observations. If the library is missing, first open an x64 Developer PowerShell for Visual Studio at the repository root and run `.\windows-build-lab\Build.ps1 python`. The Microsoft toolchain is needed only to construct that test input.

## Run on this Windows computer

CMake reads this project's `CMakeLists.txt` in script mode. It runs `C:\Users\nsh\.c3\c3c.exe` with the local standard library and built-in linker. The Microsoft runtime libraries and Windows SDK must be available. The `-DRUN=` argument runs the result after linking. Omit that entire argument to compile only. The executable is `windows-build-lab/c3-python-test-fit/build/kelvin.exe`. Run it from the repository root. A semicolon separates successive arguments in the quoted CMake option.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\CMake\bin\cmake.exe' '-DRUN=' -P .\windows-build-lab\c3-python-test-fit\CMakeLists.txt
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
