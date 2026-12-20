# Shared publication library in Wolfram Language

Original source `support/Cargo.toml`.

Check each of the six file lists. Normalize Jupyter's line arrays, execution counters and timing fields, serialize the notebook with sorted keys and verify its SHA-256 digest, a number calculated from all its bytes. Run normalization a second time and require identical text. Use a clean copy of all six numbered lessons with the posim kernel. Look for six PASS lines and six files in `build`. The lesson projects also use the table, publishing and media functions here.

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
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\support/wolframscript\main.wls
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
