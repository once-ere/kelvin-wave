# Windows Sandbox packager in Wolfram Language

Original source `support/windows/Cargo.toml`.

The first command tests XML escaping, the single read-only mapping and six executable names. The second packages a clean Git checkout. It requires Git, tar, Cargo with the x86_64-pc-windows-msvc toolchain, Microsoft's build tools and the Windows SDK. The checkout in `.upstream` must be at `266393f94aeae2f2bdc30c1062e0d3b69052a5ae`. Both repositories must have clean tracked files. The packager uses Cargo to link the original seven guest programs with a static Microsoft C runtime. The engine also needs fused multiply-add instructions. Only after all six checks pass will it write `build\sandbox-…\Lessons.wsb`. It does not start the guest. Two absolute arguments select alternate Kelvin-wave and engine checkouts, in that order.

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
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\support\wolfram-windows\main.wls --test
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\support\wolfram-windows\main.wls
```

The command writes only generated files in this project's `build` directory and Cargo target directories. The original source remains in its own folder.
