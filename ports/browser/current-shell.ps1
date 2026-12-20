# Optional test driver for a disposable Windows Sandbox. Run this from
# the student's PowerShell process after preparing the selected lesson.
# The caller supplies its own reviewed launch and verification commands.
# This script never evaluates text from a PDF, log or Jupyter server.
param(
    [Parameter(Mandatory)][string]$Lesson,
    [Parameter(Mandatory)][scriptblock]$LaunchAndCheck
)
$ErrorActionPreference = 'Stop'
if ($env:USERNAME -ne 'WDAGUtilityAccount' -or !$env:KELVIN_INITIAL_PATH) {
    throw 'Record the initial command search path in the guest before using the test driver.'
}
if ($Lesson -notmatch '^0[1-6]-[a-z-]+/(rust|c3|wolframscript)$') { throw 'Unknown lesson' }
$working = (Get-Location).Path
# Rust's printed launch command runs inside the individual Cargo project.
# The observer still needs the checkout root to verify the original file.
if ($Lesson.EndsWith('/rust')) {
    $working = (Resolve-Path -LiteralPath '..\..').Path
    if ((Resolve-Path -LiteralPath (Join-Path $working $Lesson)).Path -ne (Get-Location).Path) {
        throw 'Start in the selected Rust project.'
    }
}
$test = Join-Path $working 'support\target\windows-browser'
if (Test-Path -LiteralPath $test) { throw 'Use a new test checkout to preserve previous results.' }
$null = New-Item -ItemType Directory -Path $test
$driver = Join-Path $PSScriptRoot 'windows-projects.cjs'
$node = (Get-Command node.exe -CommandType Application).Source
$options = '--sandbox'
if ($Lesson.EndsWith('/wolframscript')) { $options += ' --published' }
function Start-LessonBrowserTest([string]$Mode, [string]$Flags) {
    $arguments = '"{0}" "{1}" --{2} {3} {4}' -f $driver, $working, $Mode, $Lesson, $Flags
    $job = Start-Process -FilePath $node -ArgumentList $arguments -PassThru -WindowStyle Hidden `
        -RedirectStandardOutput "$test\$Mode.log" -RedirectStandardError "$test\$Mode.err"
    # Retain access to the process before it exits. Windows PowerShell 5.1
    # can otherwise return an empty ExitCode after WaitForExit succeeds.
    $null = $job.Handle
    return $job
}
function Wait-LessonBrowserTest($Job, [string]$Mode) {
    if (!$Job.WaitForExit(200000)) { throw "Timeout during $Mode." }
    if ($null -eq $Job.ExitCode) { throw "Missing exit code during $Mode." }
    if ($Job.ExitCode -ne 0) { throw "$Mode exited with $($Job.ExitCode). Read $Mode.err." }
}
$observer = Start-LessonBrowserTest 'manual' "$options --current-shell"
$limit = (Get-Date).AddSeconds(90)
do {
    if ($observer.HasExited -or (Get-Date) -gt $limit) { throw 'Browser startup failed. Read manual.err.' }
    Start-Sleep -Milliseconds 200
    $ready = @(Get-ChildItem -LiteralPath $test -Directory -Filter 'config-*' |
        Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'ready') })
} until ($ready.Count)
if ($ready.Count -ne 1) { throw 'Expected exactly one browser configuration.' }
$config = $ready[0].FullName
if ((Get-Content -LiteralPath "$config\ready" -Raw) -ne $Lesson) { throw 'Unexpected lesson' }
$priorConfig = $env:JUPYTER_CONFIG_DIR
$priorSettings = $env:JUPYTERLAB_SETTINGS_DIR
$priorEncoding = [Console]::OutputEncoding
try {
    # The browser opens the local HTML launch file. Suppress a second tab.
    $env:JUPYTER_CONFIG_DIR = $config
    $env:JUPYTERLAB_SETTINGS_DIR = "$config\settings"
    $result = '1'
    # In Windows PowerShell 5.1, Out-File selects the file encoding only.
    # The pipe must also decode the posim transcript as UTF-8. Otherwise
    # a function definition's em dash is decoded using the OEM code page.
    if ($Lesson.EndsWith('/rust')) {
        [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
    }
    & $LaunchAndCheck | Out-File -LiteralPath "$config\verification.txt" -Width 1024 -Encoding utf8
    if ($LASTEXITCODE) { throw 'Launch or verification command failed.' }
    $result = '0'
} finally {
    if ($Lesson.EndsWith('/rust')) { [Console]::OutputEncoding = $priorEncoding }
    $env:JUPYTER_CONFIG_DIR = $priorConfig
    $env:JUPYTERLAB_SETTINGS_DIR = $priorSettings
    # Publish the status after closing the output file.
    [IO.File]::WriteAllText("$config\result.tmp", $result)
    [IO.File]::Move("$config\result.tmp", "$config\complete")
}
Wait-LessonBrowserTest $observer 'manual'
$exercise = Start-LessonBrowserTest 'practice' $options
Wait-LessonBrowserTest $exercise 'practice'
Write-Output "PASS $Lesson interactive run, second window, Shift+Enter and kernel restart"
