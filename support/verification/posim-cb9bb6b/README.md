# Restoring Notebook 01 and running the six original lessons

On 19 December 2026 I fetched the GitHub `main` branch and verified that it matched [cb9bb6b](https://github.com/once-ere/kelvin-wave/tree/cb9bb6bfea22708244db6fdc67e385d9bf04adcb). The only local change was [Notebook 01](../../../01-shallow-water/rust/lesson.ipynb). It selected Python 3 for instructions written in posim. The [previous comparison](../cmake-windows/README.md#why-the-local-notebook-01-was-excluded) records the failed executions under Python. The user requested restoration of this file.

I ran `git restore --source=origin/main --worktree -- 01-shallow-water/lesson.ipynb`. This replaced the local file. The SHA-256 digest, a value calculated from a file's bytes, changed from `5423313e84c75c91576084a21f0e946cb3634674db55ebd203eb726df28e8fe1` to `58c1861f3c180153026fed1dff4592dbe2b5a4ddbbe99ace1c12ffc87d9c4a96`. The latter matches both the published file and its [verification record](../../../01-shallow-water/rust/verification/SHA256SUMS). All six source notebooks matched the files on GitHub after the restoration. No notebook changes were needed on GitHub.

## Results

A kernel is the program that receives instructions from a notebook and returns results. All six notebooks specified the kernel name `posim`, display name `posim (physical_object)`, language `posim` and companion file `lesson.posim`. The links in the first column show the JupyterLab window after each save. The selected kernel and its idle status appear in the bottom bar.

| Lesson | Live kernel | Code cells | New replies | Numerical comparisons | Cargo tests |
|---|---|---:|---:|---:|---:|
| [01 Shallow water](01-shallow-water.png) | posim | 3 | 14 | 6 | 4 |
| [02 Baroclinic ocean](02-baroclinic-ocean.png) | posim | 3 | 19 | 9 | 4 |
| [03 Rotating channel](03-rotating-channel.png) | posim | 3 | 21 | 9 | 5 |
| [04 Equatorial topology](04-equatorial-topology.png) | posim | 4 | 14 | 9 | 4 |
| [05 Warming climate](05-warming-climate.png) | posim | 3 | 21 | 10 | 4 |
| [06 Fjords and lakes](06-fjords-lakes.png) | posim | 4 | 33 | 16 | 4 |
| **Total** | **6 passed** | **20** | **122** | **59** | **25** |

The [run register](runs.csv) contains the original and saved file digests. JupyterLab can split text into lists of lines and change formatting. The Rust verifier checked the normalized saved copy against the publication. The verifier also ran directly on all six originals in the restored workspace. Eight additional tests of the shared Rust library passed.

## How the results were obtained

I used the existing Windows installation with Cargo 1.100.1, Python 3.12.13, JupyterLab 4.7.0, Playwright Core 1.66.1 and Chrome 159.0.8154.108. The local rustSolveIt revision was `266393f94aeae2f2bdc30c1062e0d3b69052a5ae`. I built and tested the six Rust programs separately. Each program's `execute` action also ran the calculations in a fresh kernel before browser testing.

1. I made a disposable local clone and verified each notebook against the restored file. The [Windows browser test](../../../ports/browser/windows-projects.cjs) now accepts `--originals`. It compares each working notebook with its Git version before allowing any outputs to be cleared.
2. For each lesson the test started the Rust `lab` command and operated a visible local Chrome window. It waited for the correct heading and **posim (physical_object) | Idle**, used **Edit → Clear Outputs of All Cells**, then **File → Save Notebook**. It read back the saved file and confirmed zero replies and empty execution numbers.
3. It selected **Run → Run All Cells**, waited for the kernel to become idle and saved again. The live Jupyter session for `lesson.ipynb` reported the kernel name `posim`. The test required unchanged cell sources, sequential execution numbers and an exact match for every reply.
4. It compared the decoded pixels of all [30 displayed images](images.csv) with the intended files, played [12 videos](playback.csv) to the end and used **File → Shut Down**. All six launchers exited successfully without leaving server or kernel records. Each lesson's Rust `check` command validated the browser save without rewriting it.
5. The independent Rust `media` checks sampled the graphs and decoded all 1,152 video frames. Each movie contained 96 frames over eight seconds. Chrome reported zero dropped frames. Its timing notifications covered 92 to 96 distinct frame times per movie. They do not certify the presentation of every individual frame. The playback register distinguishes these notifications from the encoded frame count.

On the first attempt, the new browser test ran the final Cargo check from the repository root. The check needed the individual lesson folder. I fixed the command's working directory and repeated Lesson 01 from a fresh copy. The table records the complete successful run.

## Repeat on a prepared Windows computer

Start in the repository root with the installed tools, the compiled posim engine, the Python environment, Git, Node.js, npm, Chrome, FFmpeg and FFprobe. The [installation manual](../../../instructions.md) covers the original lesson setup. These PowerShell lines reuse the local engine and Python environment through directory links. Keep this test copy separate. Do not delete files inside the linked folders.

```powershell
$ErrorActionPreference = 'Stop'
$source = (Get-Location).Path
$trial = Join-Path $source ('tmp\posim-' + [guid]::NewGuid().ToString('N'))
git clone --quiet --local --no-hardlinks . $trial
if ($LASTEXITCODE) { throw 'Local clone failed' }
foreach ($folder in '.venv','.upstream') {
    New-Item -ItemType Junction -Path (Join-Path $trial $folder) -Target (Join-Path $source $folder)
}
$env:Path = "$source\.venv\Scripts;$env:Path"
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
if (!(Test-Path 'ports/browser/node_modules/playwright-core')) {
    npm.cmd ci --prefix ports/browser --ignore-scripts --no-audit --no-fund
    if ($LASTEXITCODE) { throw 'Browser library installation failed' }
}
foreach ($project in Get-ChildItem -LiteralPath $trial -Directory | Where-Object Name -Match '^0[1-6]-') {
    Push-Location -LiteralPath $project.FullName
    try {
        cargo build --release --locked
        if ($LASTEXITCODE) { throw 'Build failed' }
        cargo test --release --locked
        if ($LASTEXITCODE) { throw 'Rust tests failed' }
        foreach ($action in 'check','execute','media') {
            cargo run --release --locked -- $action
            if ($LASTEXITCODE) { throw "$action failed" }
        }
    } finally { Pop-Location }
}
cargo test --release --locked --manifest-path "$trial\support\Cargo.toml"
if ($LASTEXITCODE) { throw 'Shared tests failed' }
node .\ports\browser\windows-projects.cjs $trial --originals
if ($LASTEXITCODE) { throw 'Browser verification failed' }
```

Expect six completed lessons. The trial's `support/target/windows-browser` directory contains measurements and screenshots. Keep local configuration files and private server addresses out of published evidence.
