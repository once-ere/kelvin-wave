# Water volume above a discharge threshold in Wolfram Language

Original source `windows-build-lab/rust/Cargo.toml`.

Join adjacent discharge samples by straight lines. Above the threshold integrate the entire trapezoid or just the positive triangle when a segment crosses the threshold. Expect 6.50 cubic metres and successful tests of reversed crossings, repeated times and invalid inputs.

## Run on this Windows computer

Use the activated, local Wolfram installation. The `-script` option passes the arguments that follow the file name to the program. No cloud service or separate compilation is required.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\windows-build-lab\wolfram-rust\main.wls
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
