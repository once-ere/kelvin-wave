# Test the Windows least-squares library in Wolfram Language

Original source `windows-build-lab/python/test_fit.py`.

Load the local `fit.dll`, a Windows library exposing the function `fit`. The input is a list of times and water levels. Compare the fitted straight line with a separate sum of products about the means. Expect an intercept of 2.2 cm and a slope of 2.933333 cm/min for the noisy observations. If the library is missing, first open an x64 Developer PowerShell for Visual Studio at the repository root and run `.\windows-build-lab\Build.ps1 python`. The Microsoft toolchain is needed only to construct that test input.

## Prepare this Windows computer

**WolframScript** starts a local Wolfram Language computation. Use the activated Windows installation of Wolfram 15.0.1 on this computer. If activation is required, start Wolfram on the desktop, complete the licence prompts and close the application. Check the local engine from PowerShell before running the project.

```powershell
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
& $ws -local -code '$Version'
if ($LASTEXITCODE) { throw 'Check local Wolfram activation' }
```

Expect the local Windows version. The `-script` option reads `main.wls` and passes the arguments after its name to the program. Run the command from the repository root. Keep the relative script path as printed. On this computer an absolute script path containing a space can produce `Get::noopen` even when the exit code is zero. Stop on that message and confirm the expected output. Type each option separately. There is no separate compilation or link step for this script.

## Run this project

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\windows-build-lab\wolfram-python-test-fit\main.wls
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
