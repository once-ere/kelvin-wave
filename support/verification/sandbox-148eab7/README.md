# Six rewritten Kelvin wave notebooks in a clean Windows 11 Sandbox

**Passed on 18 December 2026.** The version at the tip of [main when testing began](https://github.com/once-ere/kelvin-wave/tree/148eab798c4f27cbfec160773acab6f47b64e817) was `148eab798c4f27cbfec160773acab6f47b64e817`. A second check on GitHub after execution returned the same version. The [Windows rustSolveIt calculator and its Jupyter interface](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/tree/266393f94aeae2f2bdc30c1062e0d3b69052a5ae) came from `266393f94aeae2f2bdc30c1062e0d3b69052a5ae`. The documentation commit that adds this report comes later. The six projects did not need changes.

Windows Sandbox creates a temporary Windows computer called the **guest**. The computer that starts it is the **host**. The **Microsoft build** in this test means the Rust compiler translated the Rust source for 64-bit Windows using the Microsoft Visual C++ target, `x86_64-pc-windows-msvc`. A **linker** combines compiled code and references to libraries into an executable program. The installed Microsoft linker, `link.exe`, produced the calculator `posim.exe` and all six lesson executables inside the guest.

A **kernel** is the program that handles a notebook's calculation requests. Here the Jupyter interface sends them to the rustSolveIt calculator. A **runtime library** provides routines a program calls while it runs. Windows loaded Microsoft's signed library `VCRUNTIME140.dll` from the system folder for each Rust program. Python, which runs JupyterLab and the interface, loaded a different signed version from its own folder.

## What passed

In each Edge tab I used **Run → Run All Cells** in JupyterLab and saved the result with **Ctrl+S**. Each notebook started with empty results and no previous execution numbers. I checked the displays in the running notebooks, played both embedded videos in each and inspected the saved files before stopping the servers. I used a reduced browser zoom to see the illustrations together and restored normal zoom in the last tab.

A **reply** below is one displayed calculator result, including confirmations of assigned values and function definitions. A **numerical comparison** checks a calculated number against the Rust model. It is a separate test. The last column gives the final displayed number so a reader can find the end of each run.

| Lesson | Code cells | Fresh replies | Numerical comparisons | Last number |
|---|---:|---:|---:|---:|
| [1 · Shallow water](../../../01-shallow-water/rust/lesson.ipynb) | 3 | 14 | 6 | 0.8646647167633873 |
| [2 · Ocean layers](../../../02-baroclinic-ocean/rust/lesson.ipynb) | 3 | 19 | 9 | 49.55371955948746 |
| [3 · Rotating channel](../../../03-rotating-channel/rust/lesson.ipynb) | 3 | 21 | 9 | 2.4144598168787583 |
| [4 · Equatorial topology](../../../04-equatorial-topology/rust/lesson.ipynb) | 4 | 14 | 9 | 0.6065306597126334 |
| [5 · Warming and rainfall](../../../05-warming-climate/rust/lesson.ipynb) | 3 | 21 | 10 | 837.0948140632391 |
| [6 · Fjords and lakes](../../../06-fjords-lakes/rust/lesson.ipynb) | 4 | 33 | 16 | 0.7364028618842733 |
| **Total** | **20** | **122** | **59** | |

For all 98 cells I compared the cell type and complete source text in the original, cleared and saved documents. The checks required the `posim` kernel, consecutive code execution numbers starting at 1, the original output count for each cell, and exact agreement of every displayed plain-text result in order. Jupyter changed the file representation on save. The [three file fingerprints per lesson](saves.csv) distinguish those stages. A fingerprint here is the 64-digit hexadecimal value calculated by the SHA-256 algorithm from the file's bytes.

The guest's Rust programs then accepted the six browser saves with `check` and independently executed each notebook with `execute`. All 122 replies matched again. The [Rust test results](results.txt) include 25 lesson tests, eight shared tests and two Windows packaging tests, all passing. The repeated eight shared tests after shutdown are counted only once.

## What appeared in Edge

Each row covers the two explanatory diagrams, the comparison graph, the map and its video, and the second graph and its video. The **profile** is a graph of a quantity along a line at a specified time. Lengths use metres (m), kilometres (km), centimetres (cm) and millimetres (mm). Speeds in cm/s are centimetres per second. The times in these observations are the model's simulated times. Each player runs for eight real seconds. Positions read from a picture are approximate.

| Lesson | Two diagrams | Comparison graph | Map and map video | Profile graph and profile video |
|---|---|---|---|---|
| 1 | Points A and B share an elevation, with a taller water column above B. The greater pressure on the right gives a net force to the left. The plan view shows opposing northward and southward accelerations. | Both fractions start at one. Energy per area falls faster offshore than crest height. | The strongest colours lie at the coast. The crest starting at zero moves about 130 km east by 1.83 hours. The pattern repeats at 5.609 hours. | The still shows 2.244 hours. By 5.609 hours the wave in 40 m of water has travelled a full wavelength and the one in 10 m has travelled half. |
| 2 | Beneath an interface depression the two currents point opposite ways. The red arrows for the upper layer point towards the equator from both sides. | The upper current peaks near 9.3 cm/s at the equator. The lower current is weak and negative. | Blue is centred on 5,000 km initially. The positive maximum moves east, reaching about 3,370 km by day 16.692. The initial pattern returns at day 49.554. | The day 8 graph shows the equal-depth case ahead. At day 20 its maximum is near 9,200 km, compared with about 4,000 km for the 200 m upper layer. |
| 3 | Crest height falls from 4.00 to 2.41 mm across the channel. Lines of constant elevation approach the 2 m mark from opposite sides. | At 85% of the time to the first crossing, the dashed curve descends more steeply through zero near 2 m. | One positive crest moves from 2 to 10 m by 7.947 seconds. Its height decreases across the channel. | The 48 second still shows the taller, narrower pulse ahead. At 120 seconds the gains relative to the linear wave are about 1.95 and 0.97 m. |
| 4 | The sphere section shows the cap. The arrows trace the four edges of a cell in order. The other diagram marks positive slopes of 0.2 and 1 at the same frequency. | The straight Kelvin branch passes through the origin. The dashed positive-frequency Yanai branch stays above it. | The equatorial maxima shift east by about 1.3 distance units at time 1.305. The pattern repeats at time 4. | The still shows time 5.027. The Kelvin crest moves east and the Yanai crest west. Both repeat at time 12.566. The slopes give the speeds of wave groups, whereas the crests follow individual peaks. |
| 5 | Air converges near 1,500 km and diverges near 4,500 km. The two warmer cases leave squared speeds of 43.7 and 259.7 (m/s)², where m/s denotes metres per second. | From the same initial speed, the solid curve falls and the dashed curve rises. | The positive rainfall departure initially at 1,500 km moves east towards 3,500 km by day 1.406. The field repeats at day 4.309. | The day 1.724 still shows equal amplitudes and separated peaks. The lower curve advances faster and returns to its initial position at day 4.309. |
| 6 | The straight fjord and 40 km lake circuit have distinct sources. The power diagram divides 691.875 into 3.503 for work and 688.372 remaining, in microwatts per square metre. | Both currents weaken along the shore. The fjord curve starts above the dashed lake curve. | Colours weaken away from shore. The positive band advances into the fjord at 4.042 hours. The display reaches 12 hours and repeats the initial pattern. | The 4.8 hour still shows two different wavelengths. At 12 hours the fjord returns to its starting phase while the lake has completed only part of a circuit. |

The visual review checked the actual browser display at multiple instants. The frame-by-frame checks below used decoded files. The test concerns these teaching models and their implementation. It does not establish how accurately they predict a particular ocean, lake or climate.

## Independent checks of the delivered files

The [file table](files.csv) covers the 27 entries in each lesson's `verification/SHA256SUMS` list in the original guest checkout. Each list excludes itself and the local `.gitignore` file. I verified these fingerprints against the host checkout. For a second copy in `C:\regenerated` I supplied only the nine inputs per lesson in the table, together with the guest-built calculator and its Jupyter adapter in the adjacent `.upstream` directory. From each new lesson folder I ran the original guest executable with `build`, `check` and `media`. The new folders contained no notebook or media before generation. **All 108 generated files and all 54 copied inputs matched byte for byte.** This includes the six notebooks, both diagrams made from each lesson's vector drawings, the other 18 still images and the 12 videos.

The [map and graph checks](../../src/draw/audit.rs) and [profile checks](../../src/draw/profiles.rs) compare predicted positions and colours with decoded pixels. The two graph tests search near an expected position because the curves have thickness, gaps in the dashed line and intersections. Each curve must have at least 475 matches. The original and regenerated files gave the same results.

| Lesson | Graph hits per curve out of 481 | Largest frame mean absolute colour error out of 255 | Profile hits per curve out of 480, still and worst frame |
|---|---:|---:|---:|
| 1 | 481, 481 | 1.3143 | 480, 480 |
| 2 | 481, 480 | 1.3610 | 480, 480 |
| 3 | 481, 481 | 1.3011 | 480, 480 |
| 4 | 481, 481 | 1.3787 | 480, 480 |
| 5 | 479, 480 | 1.4411 | 480, 480 |
| 6 | 481, 480 | 1.2981 | 480, 480 |

For each map, the initial still matched the model exactly at 16,767 sampled positions. For each video frame the test averaged the absolute differences between calculated and decoded red, green and blue values over all these positions. Each average had to be below 5. The sampled fields in consecutive frames had to differ. For both curves in each profile video the test evaluated 480 positions in every frame. The [measurements](results.txt) include both passes.

FFmpeg is a program that decodes video. Its inspection tool `ffprobe` [reported](videos.csv) the AV1 video format, 1,000 × 560 pixels, 96 frames at 12 frames per second and 8 seconds for each file. All 1,152 frame start times agreed with the frame number starting from zero divided by 12, rounded to the nearest millisecond. The last frame begins at 7.917 seconds. The model time printed in that frame is the end of the simulated interval.

## Installation, linking and shutdown evidence

All times are Pacific time on 18 December 2026, eight hours behind Coordinated Universal Time. The [installation excerpts](installation.txt) group records by operation. They include the executable search before installation, download addresses, fingerprints, versions, build commands and the beginning of each linker trace. A failed executable search only establishes absence from the command search path. The separate directory checks document the initial absence of Visual Studio Installer, the usual Windows kit folder, Rust user folders, the system runtime and the project.

- The new Windows 11 Enterprise 64-bit guest, build 26100, booted at 19:58:59. It had 16,384 megabytes of configured memory. Virtual graphics acceleration, microphone input and camera input were disabled. The host used the [Windows Sandbox command line](https://learn.microsoft.com/en-us/windows/security/application-security/application-isolation/windows-sandbox/windows-sandbox-cli) to run setup and tests in the logged-in guest. It shared a read-only folder for test commands and an initially empty writable evidence folder. The guest downloaded both repositories and all tools. No host build products were supplied.
- The Microsoft installer ran from 20:01:00 to 20:23:50 and returned 0. The selected C++ component completed. The installer query reported version 18.13.12514.329, complete, launchable, with no reboot required. The [11 measured intervals](installer-timing.csv) from package verification to the digital signature message totalled 1,322.575 seconds of a 1,370.048 second installation. These times locate the delay in the logs. Security settings were left unchanged.
- The Windows Software Development Kit supplies system declarations and libraries. I used Microsoft's [64-bit NuGet package](https://www.nuget.org/packages/Microsoft.Windows.SDK.CPP.x64/10.0.26100.9457) with its companion package. Both passed signature verification. This run tested the installed C++ tools plus that kit distribution. It did not exercise the entire optional Visual Studio desktop workload or its separate kit installer.
- Compilation began at 20:23:57 in empty build directories. Rust and Cargo were version 1.100.1. The [program table](programs.csv) records seven successful builds, actual linker paths, line numbers in the local Rust traces, program headers, library imports and executable fingerprints. The linker file version was 14.52.37032.0. The directory version was 14.52.37025. The executable headers identify linker version 14.52 and machine type 8664 hexadecimal, meaning 64-bit x86. The Rust compiler compiled the Rust code. The installed C++ compiler was also present.
- The browser was Microsoft Edge 159.0.4402.55. Python 3.14.11 ran JupyterLab 4.7.0 with ipykernel 7.4.0 and nbconvert 7.18.0. See the [Python package inventory](python-packages.txt). The [session excerpts](sessions.txt) include the six running lesson programs and six calculator processes, a representative Python process, the two signed libraries, save times, warnings, shutdown records and final checks. The Rust programs loaded the system runtime 14.52.37029.0. Python loaded 14.51.36247.0 beside its own executable. The signatures apply to those libraries and Microsoft tools. They do not sign the newly compiled Rust executables.
- I used **File → Shut Down** and confirmed in each tab. The last tab closed at about 20:43:36. At 20:44:58 the six server ports had no listeners, the six runtime folders had no server or kernel records, and no Python, calculator or lesson processes remained. There were no matching application fault, error reporting or hang events (Windows event numbers 1000, 1001 and 1002). I found no Python traceback, ignored exception, fatal interpreter error, socket error or Jupyter error record in the checked logs. The previous intermittent shutdown failure did not occur during this run. I closed the disposable guest after collecting the evidence.

### Warnings and test procedure corrections

Each JupyterLab server warned that it could not check the frontend build status without Node.js, that the cleared notebook was initially untrusted, and that the connection timeout exceeded the ping interval. The exact messages are in [sessions.txt](sessions.txt). I left the trust and network settings unchanged. All six sessions ran, saved and played both videos. The calculator build reported deprecated uses of `std::f64::NAN` and `std::f64::INFINITY` in the upstream `spec_math` dependency.

A first attempt to run a script file was restricted, so the test used inline PowerShell commands without changing execution policy. The initial Git installer filename failed to download. The successful signed file was `Git-2.56.1.2-64-bit.exe`. After the calculator build exited successfully, a test script initially expected the words `invoking linker`. Rust printed the calculator's linker command directly and used those words for the lessons. I corrected the trace search and checked the actual path in both forms. These were changes to the test procedure. The repositories' source files were unchanged.

## Repeat the test

For the usual setup see [first build and execution](../../../PROVENANCE.md#first-build-and-execution-on-windows). The steps below reproduce the particular installation tested here. Use a new, network-connected, 64-bit Windows 11 Sandbox, with the settings above. For a manual run the host shares are optional. Work in **Windows PowerShell inside the guest**. Everything in the guest disappears when you close Sandbox. Keep the same PowerShell window open between steps. Stop if any command reports an error or a version or signature check fails.

### 1. Install the tools

Create `C:\tools` and open it. Download the six files from the addresses marked `Download` in [installation.txt](installation.txt), using the local names immediately before `SHA256` there. Before running the files, use `Get-FileHash` on each and compare with the recorded value. A URL containing `latest` or `stable` can change. A later tool version is a different test environment. Check the recorded signers of the Visual Studio, Git and NuGet programs with `Get-AuthenticodeSignature`. The [Visual Studio installer options](https://learn.microsoft.com/en-us/visualstudio/install/use-command-line-parameters-to-install-visual-studio) select the C++ tools and wait for completion.

```powershell
Set-Location C:\tools
$component = 'Microsoft.VisualStudio.Component.VC.Tools.x86.x64'
$arguments = "--quiet --wait --norestart --installPath C:\VS --add $component"
$setup = Start-Process .\vs_BuildTools.exe -ArgumentList $arguments -Wait -PassThru
if ($setup.ExitCode -ne 0) { throw "Build Tools returned $($setup.ExitCode)" }
$vswhere = 'C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe'
& $vswhere -products '*' -requires $component -format json

.\nuget.exe install Microsoft.Windows.SDK.CPP.x64 -Version 10.0.26100.9457 -Source https://api.nuget.org/v3/index.json -OutputDirectory sdk -NonInteractive -DirectDownload -NoHttpCache
Get-ChildItem .\sdk -Recurse -Filter *.nupkg | ForEach-Object {
    Get-FileHash $_.FullName
    .\nuget.exe verify -Signatures $_.FullName
    if ($LASTEXITCODE) { throw "Package verification failed" }
}
```

Require `isComplete` and `isLaunchable` to be true and `isRebootRequired` to be false. Check that both kit package fingerprints match. The original setup overlapped independent downloads and installations. These instructions run them in sequence. Use version 1.100.1 of the Rust tools, the stable release in this test. Cargo is Rust's build and test program.

```powershell
$gitSetup = Start-Process .\gitsetup.exe -ArgumentList '/VERYSILENT /NORESTART /SP- /SUPPRESSMSGBOXES' -Wait -PassThru
if ($gitSetup.ExitCode) { throw 'Git installation failed' }
.\rustup-init.exe -y --default-host x86_64-pc-windows-msvc --default-toolchain 1.100.1-x86_64-pc-windows-msvc --profile default
Add-AppxPackage -Path C:\tools\python-manager.msix
& "$env:LOCALAPPDATA\Microsoft\WindowsApps\py.exe" install 3.14
tar.exe -xf ffmpeg.zip
$pythonDir = "$env:LOCALAPPDATA\Python\pythoncore-3.14-64"
$env:Path = "$HOME\.cargo\bin;$pythonDir;$pythonDir\Scripts;C:\Program Files\Git\cmd;C:\tools\ffmpeg-8.1.1-essentials_build\bin;$env:Path"
$env:PYTHONUTF8 = '1'
python -V
python -m pip install jupyterlab==4.7.0 ipykernel==7.4.0 nbconvert==7.18.0
python -m pip check
rustc -vV
cargo -V
ffprobe -version
```

Check for Python 3.14.11, no broken package requirements, the Rust target named above, Cargo 1.100.1 and FFmpeg 8.1.1. The original run installed the three Python packages without specifying versions. The example fixes the three versions obtained. Check the other packages with `python -m pip list` against [the inventory](python-packages.txt).

### 2. Select the source versions and tell Rust which linker to use

Git copies the source and lets you select the recorded version even after the main branch advances. Only the folders needed for this calculator are selected from the second repository. The variables below apply to this PowerShell session. They give the compiler the folders for the Microsoft headers and libraries.

```powershell
git clone https://github.com/once-ere/kelvin-wave.git C:\kw
Set-Location C:\kw
git checkout --detach 148eab798c4f27cbfec160773acab6f47b64e817
git clone --filter=blob:none --no-checkout https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0.git .upstream
Set-Location .upstream
git sparse-checkout set .cargo posim quantum physical_object special_functions sundials_rs vendor jupyter
git checkout --detach 266393f94aeae2f2bdc30c1062e0d3b69052a5ae
$vs='C:\VS'
$ver=(Get-Content "$vs\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt" -Raw).Trim()
$vc="$vs\VC\Tools\MSVC\$ver"
$bin="$vc\bin\Hostx64\x64"
$kit='C:\tools\sdk\Microsoft.Windows.SDK.CPP.x64.10.0.26100.9457\c'
$inc='C:\tools\sdk\Microsoft.Windows.SDK.CPP.10.0.26100.9457\c\Include\10.0.26100.0'
$env:Path="$bin;$env:Path"
$env:LIB="$vc\lib\x64;$kit\ucrt\x64;$kit\um\x64"
$env:INCLUDE="$vc\include;$inc\ucrt;$inc\shared;$inc\um;$inc\winrt"
$env:VCINSTALLDIR="$vs\VC\"
$env:VCToolsInstallDir="$vc\"
$env:VSCMD_ARG_TGT_ARCH="x64"
$link="$bin\link.exe"
$env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER=$link
foreach($path in @($link,"$bin\cl.exe","$vc\lib\x64\msvcrt.lib","$kit\ucrt\x64\ucrt.lib","$kit\um\x64\kernel32.lib")){
 if(!(Test-Path -LiteralPath $path)){throw "missing $path"}
}
$env:Path = "C:\Windows\System32;$env:Path"
Get-AuthenticodeSignature $link
Get-AuthenticodeSignature C:\Windows\System32\vcruntime140.dll
```

### 3. Compile, link and test

Both signatures should be valid. The command window should still be in `C:\kw\.upstream`. The option `--locked` asks Cargo to keep the dependency versions in each project's `Cargo.lock`. The compiler log records the link command. Use the final command for the program being tested, since the build may also link helper programs. The two `/dump` commands read the executable's architecture and the names of the libraries it imports.

```powershell
$env:RUSTC_LOG = 'rustc_codegen_ssa::back::link=info'
cargo build --release --locked -vv -p posim 2> C:\tools\posim-build.log
if ($LASTEXITCODE) { throw 'Calculator build failed' }
& $link /dump /headers .\target\release\posim.exe
& $link /dump /dependents .\target\release\posim.exe
Set-Location C:\kw
$lessons = Get-ChildItem -Directory -Filter '0*' | Sort-Object Name
foreach ($lesson in $lessons) {
    Set-Location $lesson.FullName
    $name = $lesson.Name.Substring(3)
    cargo build --release --locked -vv 2> "C:\tools\$name-build.log"
    if ($LASTEXITCODE) { throw "Build failed for $name" }
    & $link /dump /headers ".\target\release\$name.exe"
    & $link /dump /dependents ".\target\release\$name.exe"
}
Set-Location C:\kw
Remove-Item Env:RUSTC_LOG
cargo test --release --locked --manifest-path support\Cargo.toml
cargo test --release --locked --manifest-path support\windows\Cargo.toml
foreach ($lesson in $lessons) {
    Set-Location $lesson.FullName
    cargo test --release --locked
    if ($LASTEXITCODE) { throw "Lesson tests failed" }
    $program = ".\target\release\$($lesson.Name.Substring(3)).exe"
    & $program check
    if ($LASTEXITCODE) { throw "Lesson check failed" }
    & $program media
    if ($LASTEXITCODE) { throw "Media check failed" }
    foreach ($video in 'wave','profiles') {
        ffprobe -v error -count_frames -select_streams v:0 -show_entries stream=codec_name,width,height,nb_read_frames,avg_frame_rate:frame=best_effort_timestamp_time:format=duration -of json "videos/$video.webm"
    }
}
Set-Location C:\kw
```

Check the results against the tables above. To repeat the regeneration test, make the separate tree described under [file checks](#independent-checks-of-the-delivered-files). Run the full path to the original executable while working in the corresponding new folder. The `build` **lesson command** replaces the generated files in that working folder. The `cargo build` **compiler command** above builds the executable. Keep the original checkout for the interactive test.

The following commands construct the separate tree. They compare every listed file with the corresponding original, then return to the original checkout. The calculator and the adapter are copied only within this guest.

```powershell
$copyRoot = 'C:\regenerated'
if (Test-Path $copyRoot) { throw 'Use a fresh guest or a new empty location' }
New-Item -ItemType Directory -Path "$copyRoot\.upstream\target\release" -Force | Out-Null
Copy-Item -Recurse -LiteralPath 'C:\kw\.upstream\jupyter' -Destination "$copyRoot\.upstream\jupyter"
Copy-Item -LiteralPath 'C:\kw\.upstream\target\release\posim.exe' -Destination "$copyRoot\.upstream\target\release\posim.exe"
$matched = 0
foreach ($lesson in $lessons) {
    $folder = Join-Path $copyRoot $lesson.Name
    New-Item -ItemType Directory -Path $folder | Out-Null
    foreach ($entry in 'src','tests','Cargo.toml','Cargo.lock','chapter.md') {
        Copy-Item -LiteralPath (Join-Path $lesson.FullName $entry) -Destination $folder -Recurse
    }
    $program = Join-Path $lesson.FullName "target\release\$($lesson.Name.Substring(3)).exe"
    Set-Location $folder
    foreach ($action in 'build','check','media') {
        & $program $action
        if ($LASTEXITCODE) { throw "$action failed in $folder" }
    }
    $list = Get-Content -LiteralPath (Join-Path $lesson.FullName 'verification\SHA256SUMS')
    if ($list.Count -ne 27) { throw "Unexpected file count in $folder" }
    foreach ($row in $list) {
        $expected, $file = $row -split '  ', 2
        $old = Get-FileHash -LiteralPath (Join-Path $lesson.FullName $file)
        $new = Get-FileHash -LiteralPath (Join-Path $folder $file)
        if ($old.Hash -ne $expected -or $old.Hash -ne $new.Hash) { throw "Mismatch in $file" }
        $matched++
    }
}
Set-Location C:\kw
if ($matched -ne 162) { throw 'Incomplete file comparison' }
"$matched files matched"
```

### 4. Run the lessons in JupyterLab

Use a disposable checkout for these commands. The clearing command removes saved answers from the guest copy. The example starts all six servers. A server is a program that handles requests from a browser. Each lesson opens its own Edge tab. The server addresses can differ from this run.

```powershell
foreach ($lesson in $lessons) {
    Set-Location $lesson.FullName
    $tag = $lesson.Name.Substring(0,2)
    Copy-Item lesson.ipynb "C:\tools\$tag-before.ipynb"
    python -m nbconvert --ClearOutputPreprocessor.enabled=True --inplace --to notebook lesson.ipynb
    if ($LASTEXITCODE) { throw "Could not clear $tag" }
    Copy-Item lesson.ipynb "C:\tools\$tag-cleared.ipynb"
    $program = Join-Path $lesson.FullName "target\release\$($lesson.Name.Substring(3)).exe"
    Start-Process -FilePath $program -ArgumentList 'lab' -WorkingDirectory $lesson.FullName -RedirectStandardError "C:\kw\$tag-lab.stderr" -RedirectStandardOutput "C:\kw\$tag-lab.stdout" -WindowStyle Hidden
    Start-Sleep -Seconds 5
}
Set-Location C:\kw
```

1. Identify the lesson by the first heading. Wait for **posim (physical_object) | Idle**. Select **Run → Run All Cells**, wait for **Idle** again, then press **Ctrl+S**. Check the execution numbers and final value against the table.
2. Use the list icon on the left to open the table of contents. Visit the expert sections for the two diagrams. Scroll through the calculations for the two graphs and the map. Play each video within its cell. Check the changing image and simulated time, then compare the final picture with the observations above. The player controls can cover the bottom axis until the pointer moves away.
3. For each server choose **File → Shut Down** and confirm. On a short display, scroll inside the File menu to reach the last entry. After all six servers stop, use the commands below to check the actual saves and execute the calculations again in fresh kernels.

```powershell
foreach ($lesson in $lessons) {
    Set-Location $lesson.FullName
    $program = ".\target\release\$($lesson.Name.Substring(3)).exe"
    & $program check
    if ($LASTEXITCODE) { throw "Saved notebook failed" }
    & $program execute
    if ($LASTEXITCODE) { throw "Fresh execution failed" }
}
Set-Location C:\kw
cargo test --release --locked --manifest-path support\Cargo.toml
Select-String -Path .\*-lab.stderr -Pattern 'Kernel shutdown:|shutdown request|Traceback|Exception ignored|Fatal Python error|WinError|^\[E '
```

Expect one kernel shutdown and one shutdown request for each lesson, and no matching errors. The [session record](sessions.txt) omits connection credentials and kernel identifiers. Full server logs can contain access tokens. Keep them private.
