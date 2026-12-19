# Test the Windows least-squares library in Wolfram Language

Original source `windows-build-lab/python/test_fit.py`.

Load the local `fit.dll`, a Windows library exposing the function `fit`. The input is a list of times and water levels. Compare the fitted straight line with a separate sum of products about the means. Expect an intercept of 2.2 cm and a slope of 2.933333 cm/min for the noisy observations. If the library is missing, first open an x64 Developer PowerShell for Visual Studio at the repository root and run `.\windows-build-lab\Build.ps1 python`. The Microsoft toolchain is needed only to construct that test input.

## Run on this Windows computer

Use the activated, local Wolfram installation. The `-script` option passes the arguments that follow the file name to the program. No cloud service or separate compilation is required.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\windows-build-lab\wolfram-python-test-fit\main.wls
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
