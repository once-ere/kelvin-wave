# This needs only Windows PowerShell, Python and the prepared files.
$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    $paths = @(
        'rust\target\static\x86_64-pc-windows-msvc\release\pulse-area.exe',
        'rust\target\dynamic\x86_64-pc-windows-msvc\release\pulse-area.exe',
        'build\lag\lag.exe', 'build\surge\surge.exe',
        'build\packet\packet.exe', 'build\buoy\buoy.exe'
    )
    foreach ($path in $paths) {
        Write-Output $path
        & ".\$path"
        if ($LASTEXITCODE -ne 0) { throw "$path exited with $LASTEXITCODE" }
    }
    python python\test_fit.py
    if ($LASTEXITCODE -ne 0) { throw 'Python tests failed' }
    Write-Output 'PASS: two Rust binaries, four C3 programs and the Python tests.'
} finally { Pop-Location }
