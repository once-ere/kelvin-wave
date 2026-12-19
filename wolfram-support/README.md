# Shared publication library in Wolfram Language

Original source `support/Cargo.toml`.

Check each of the six file lists. Normalize Jupyter's line arrays, execution counters and timing fields, serialize the notebook with sorted keys and verify its SHA-256 digest, a number calculated from all its bytes. Run normalization a second time and require identical text. Look for six PASS lines and six files in `build`. The lesson projects also use the table, publishing and media functions here.

## Run on this Windows computer

Use the activated, local Wolfram installation. The `-script` option passes the arguments that follow the file name to the program. No cloud service or separate compilation is required.

Open PowerShell. Enter each line separately. Change only the first path if you stored the checkout elsewhere. Stop on an error.

```powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\wolfram-support\main.wls
```

The command writes only generated files in this project's `build` directory. The original source remains in its own folder.
