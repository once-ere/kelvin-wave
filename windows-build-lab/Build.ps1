# Run from x64 Developer PowerShell. Each example can also run by itself.
[CmdletBinding()]
param([ValidateSet('all','rust','lag','surge','packet','buoy','python')]
      [string]$Example = 'all')
$ErrorActionPreference = 'Stop'
function Invoke-LabTool([string]$Program, [string[]]$Arguments) {
    & $Program @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$Program failed with exit code $LASTEXITCODE" }
}
function Build-CMakeLesson([string]$Name, [string]$Folder, [bool]$WithZlib) {
    $cmake = 'C:\Program Files\CMake\bin\cmake.exe'
    $ctest = Join-Path (Split-Path -Parent $cmake) 'ctest.exe'
    $options = @('-S',"c3\$Folder",'-B',"build\$Name",'-G','Ninja',
        '-DCMAKE_BUILD_TYPE=Release','-DCMAKE_C_COMPILER=cl',
        "-DC3_COMPILER:FILEPATH=$env:USERPROFILE\.c3\c3c.exe")
    if ($WithZlib) {
        # vcpkg install already ran. Keep CMake pointed at that exact tree.
        $options += @("-DCMAKE_TOOLCHAIN_FILE=$env:VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake",
            "-DVCPKG_INSTALLED_DIR=$packages",'-DVCPKG_TARGET_TRIPLET=x64-windows',
            '-DVCPKG_MANIFEST_MODE=OFF','-DVCPKG_APPLOCAL_DEPS=OFF')
    }
    Invoke-LabTool $cmake $options
    # A restored example may have an older timestamp than the failed test.
    # Rebuild these tiny projects to ensure that the source on disk is tested.
    Invoke-LabTool $cmake @('--build',"build\$Name",'--clean-first','--verbose')
    Invoke-LabTool $ctest @('--test-dir',"build\$Name",'--verbose','--no-tests=error')
}
Push-Location $PSScriptRoot
try {
    if ($env:VSCMD_ARG_TGT_ARCH -ne 'x64') { throw 'Use x64 Developer PowerShell.' }
    # Other Windows tool collections may also supply a program named link.
    $linker = (Get-Command link.exe -CommandType Application | Select-Object -First 1).Source
    if (!$env:VCToolsInstallDir -or !$linker.StartsWith($env:VCToolsInstallDir, [StringComparison]::OrdinalIgnoreCase)) {
        throw 'Microsoft link.exe must come first. Reopen x64 Developer PowerShell.'
    }
    $null = New-Item -ItemType Directory -Force build
    $packages = Join-Path $PSScriptRoot 'build\packages'
    if ($Example -in 'packet','buoy','all') {
        if (!$env:VCPKG_ROOT) { throw 'Set VCPKG_ROOT to the folder containing vcpkg.exe.' }
        Invoke-LabTool "$env:VCPKG_ROOT\vcpkg.exe" @('install','--triplet','x64-windows',
            '--x-manifest-root=c3',"--x-install-root=$packages")
    }
    if ($Example -in 'lag','all') { Build-CMakeLesson lag direct $false }
    if ($Example -in 'surge','all') { Build-CMakeLesson surge cmake $false }
    if ($Example -in 'packet','all') { Build-CMakeLesson packet vcpkg $true }
    if ($Example -in 'buoy','all') { Build-CMakeLesson buoy cmake-vcpkg $true }
    if ($Example -in 'rust','all') {
        # Keep the two Cargo products apart. Restore the caller's options on error.
        $oldFlags = $env:CARGO_ENCODED_RUSTFLAGS
        $oldLinker = $env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER
        $target = 'x86_64-pc-windows-msvc'
        $env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = (Get-Command link.exe).Source
        try {
            foreach ($mode in 'dynamic','static') {
                $sign = if ($mode -eq 'static') { '+' } else { '-' }
                $env:CARGO_ENCODED_RUSTFLAGS = "-Ctarget-feature=$sign" + 'crt-static'
                $dir = "rust\target\$mode"
                $options = @('--manifest-path','rust\Cargo.toml','--release','--locked',
                             '--target',$target,'--target-dir',$dir)
                Invoke-LabTool cargo (@('test') + $options)
                Invoke-LabTool cargo (@('build') + $options)
                Invoke-LabTool "$dir\$target\release\pulse-area.exe" @()
            }
        } finally {
            $env:CARGO_ENCODED_RUSTFLAGS = $oldFlags
            $env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = $oldLinker
        }
    }
    if ($Example -in 'python','all') {
        $null = New-Item -ItemType Directory -Force build\python
        # /MD selects the release DLL runtime. /LD asks cl to produce a DLL.
        Invoke-LabTool cl.exe @('/nologo','/std:c17','/W4','/WX','/MD','/LD',
            'python\fit.c','/Fobuild\python\fit.obj','/Febuild\python\fit.dll',
            '/link','/IMPLIB:build\python\fit.lib')
        Invoke-LabTool python @('-m','compileall','-q','-f','python')
        Invoke-LabTool python @('python\test_fit.py')
    }
} finally { Pop-Location }
