# Windows Sandbox packager in Wolfram Language

Original source `support/windows/Cargo.toml`.

The first command tests XML escaping, the single read-only mapping and six executable names. The second packages a clean Git checkout. It requires Git, tar, Cargo with the x86_64-pc-windows-msvc toolchain, Microsoft's build tools and the Windows SDK. The checkout in `.upstream` must be at `266393f94aeae2f2bdc30c1062e0d3b69052a5ae`. Both repositories must have clean tracked files. The packager uses Cargo to link the original seven guest programs with a static Microsoft C runtime. The engine also needs fused multiply-add instructions. Only after all six checks pass will it write `build\sandbox-…\Lessons.wsb`. It does not start the guest. Two absolute arguments select alternate Kelvin-wave and engine checkouts, in that order.

## Run on this Windows computer

Use the activated, local Wolfram installation. The `-script` option passes the arguments that follow the file name to the program. No cloud service or separate compilation is required.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\support\wolfram-windows\main.wls --test
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\support\wolfram-windows\main.wls
```

The command writes only generated files in this project's `build` directory and Cargo target directories. The original source remains in its own folder.
