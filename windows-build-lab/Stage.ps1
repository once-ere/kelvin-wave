# Check the direct imports, then share only these freshly copied files.
# No personal directory, environment settings or compilers go into the guest.
$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    $dir = New-Item -ItemType Directory -Path ("build\sandbox-" + (Get-Date -Format 'yyyyMMdd-HHmmss'))
    $inputPath = (New-Item -ItemType Directory -Path "$dir\input").FullName
    $files = @(
        'rust\target\static\x86_64-pc-windows-msvc\release\pulse-area.exe',
        'rust\target\dynamic\x86_64-pc-windows-msvc\release\pulse-area.exe',
        'build\lag\lag.exe', 'build\surge\surge.exe',
        'build\packet\packet.exe', 'build\packet\z.dll',
        'build\buoy\buoy.exe', 'build\buoy\z.dll',
        'build\python\fit.dll', 'python\test_fit.py', 'Test-Examples.ps1',
        'build\packages\x64-windows\share\zlib\copyright'
    )
    foreach ($file in $files) {
        if ($file -match '\.exe$|fit\.dll$') {
            $imports = (& dumpbin /nologo /dependents $file) -join [Environment]::NewLine
            if ($LASTEXITCODE -ne 0) { throw "Cannot read $file" }
            $dynamic = $imports -match 'VCRUNTIME140\.dll'
            $zlib = $imports -match '\bz\.dll'
            if ($dynamic -ne ($file -notlike '*\static\*')) { throw "Check CRT on $file" }
            if ($zlib -ne ($file -match '(packet|buoy)\.exe$')) { throw "Check zlib on $file" }
            Write-Output "$file VCRUNTIME140=$dynamic z.dll=$zlib"
        }
        $to = Join-Path $inputPath $file
        $null = New-Item -ItemType Directory -Force (Split-Path $to)
        Copy-Item -LiteralPath $file -Destination $to
        if ((Get-FileHash -LiteralPath $file).Hash -ne (Get-FileHash -LiteralPath $to).Hash) {
            throw "Copy failed: $file"
        }
    }
    $escaped = [Security.SecurityElement]::Escape($inputPath)
    $config = @"
<Configuration>
  <VGpu>Disable</VGpu>
  <AudioInput>Disable</AudioInput>
  <VideoInput>Disable</VideoInput>
  <MappedFolders>
    <MappedFolder>
      <HostFolder>$escaped</HostFolder>
      <SandboxFolder>C:\LabInput</SandboxFolder>
      <ReadOnly>true</ReadOnly>
    </MappedFolder>
  </MappedFolders>
</Configuration>
"@
    $config | Set-Content -Encoding UTF8 "$dir\Examples.wsb"
    Write-Output "Open $dir\Examples.wsb"
} finally { Pop-Location }
