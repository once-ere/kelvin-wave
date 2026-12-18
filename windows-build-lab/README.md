# The Microsoft build and the signed runtime

**A Windows 11 laboratory for beginners**

### Why can the same program work here and fail there?

Imagine writing a program that totals the water flowing over a limit. It reports 6.50 cubic metres on your computer. You copy it to a fresh Windows desktop. It stops before it can print a number. Did the arithmetic change?

A **build** is the work of turning source code, the instructions people write, into files a computer can run. We also call the resulting files a build. A **runtime library** supplies common operations a program uses as it runs. Some builds carry these operations inside them. Others ask Windows to load separate files.

> In this project, **Microsoft build** means a Windows program produced for Microsoft's Visual C++ tools and their rules for passing information between compiled programs. **Microsoft’s signed runtime** referred to the Microsoft Visual C++ Redistributable installer whose publisher Windows verified, and, by extension, the runtime files it installs. Each installed file has its own identity and must be checked separately.

### How to use this guide

Read sections 2–4 to learn what is built, what is loaded and what a signature proves. Sections 5–7 prepare your computer. Sections 8–13 each give a question, a command, a prediction and a check. Sections 14–16 repeat the tests inside a disposable Windows desktop and show how to investigate failures. The last sections give the measurements, sources and reproduction steps.

| Section | Language | Build route | Check |
|---|---|---|---|
| 8 | Rust | Cargo in two modes | Excess volume |
| 9 | C3 | Direct | Pulse delay |
| 10 | C3 | CMake | False surge |
| 11 | C3 | Direct and vcpkg | Damaged message |
| 12 | C3 | CMake and vcpkg | Lossless compression |
| 13 | Python | Microsoft C library | Water-level trend |

The names in fixed-width type such as `Build.ps1` refer to files or text to enter. All six experiments live in `windows-build-lab`. Keep the folders together. Its `README.md` is the editable guide. `Guide.tex` is the typesetting source and `Guide.pdf` is the printable edition.

## What makes a build a Microsoft build?

### From a line of code to a running program

A **processor** is the part of the computer that executes instructions. **x64** means the 64-bit instruction family used by the Intel and AMD computers considered here.

A **compiler** translates source code into machine instructions. An **object file** (`.obj`) holds such instructions and references to operations supplied elsewhere. A **linker** joins object files and resolves those references. It can produce an **executable** (`.exe`) that Windows starts, or a **dynamic-link library** (`.dll`), a collection of operations that a running program can load.

An **application binary interface**, or **ABI**, specifies how compiled pieces cooperate. It covers matters such as the sizes of data, the placement of function arguments and the return of results. A **target** identifies the computer and software environment a compiler is preparing code for.

### Which tools did the work?

**Microsoft Visual C++**, abbreviated **MSVC**, supplies Microsoft's C and C++ compiler `cl.exe`, its linker `link.exe` and libraries. The **Windows Software Development Kit** (SDK) supplies Windows definitions and libraries for building programs.

In Rust, the target `x86_64-pc-windows-msvc` selects 64-bit x86, the conventional vendor field `pc`, Windows and the MSVC environment. The Rust compiler `rustc` translates the source. This lab explicitly supplies Microsoft's linker. Other compatible linkers exist, so a target name alone cannot identify the linker that ran.

In C3, `c3c` translates the source into Windows objects. Microsoft `link.exe` links them. For Python, this lab uses Microsoft's C compiler and linker for a library called from Python. Section 13 separates those two jobs.

> “Microsoft build” describes our choice of tools and target. The author of the lesson remains responsible for the code. These locally built programs carry no claim of Microsoft authorship, certification or signature.

## What Windows loads at run time

### Two places to put the same operation

With **static linking**, the linker incorporates needed library code into the program. With **dynamic linking**, an operation can come from a separate DLL. A **dependency** is something a program needs in order to build or run. An **import** is a request for an operation supplied by another file. The Windows **loader** maps the program and the libraries it needs into memory. A required DLL can be missing before the first instruction of your own main function runs.

A Windows library file ending in `.lib` can be a collection of actual object code or an **import library**, which tells the linker how to refer to a DLL. In our C3 packet experiment, `z.lib` is used during linking and `z.dll` must be available at run time.

### Three related pieces

The **C runtime** (CRT) implements services such as standard input and output and memory allocation. The **Universal C Runtime** (UCRT) supplies many standard C operations. Windows 11 includes and services it. Its implementation includes `ucrtbase.dll`. Names beginning with `api-ms-win-crt-` may denote Windows interfaces that forward calls to an implementation.

The **Visual C++ runtime** includes compiler support for tasks such as handling exceptions. `vcruntime140.dll` is one such file. A program can also require other files such as `vcruntime140_1.dll` or the C++ standard library `msvcp140.dll`. The digits 140 are part of a family name. Check the file's version for its actual revision.

The **Visual C++ Redistributable** is Microsoft's installable package for supported release libraries. The x64 installer is `vc_redist.x64.exe`. It supplies neither the compiler nor the entire Windows SDK. Rust, C3 and Python are separate installations.

> With Microsoft's C compiler, `/MD` selects the shared release CRT and `/MT` the static release CRT. In Rust, `+crt-static` requests static CRT linkage and `-crt-static` requests dynamic linkage on this target. A statically linked CRT still permits imports from Windows itself.

## How to check the publisher

A **digital signature** ties a file's signed content to a publisher's signing key. A **certificate** connects that key with an identity. **Authenticode** is the Windows mechanism used here to validate the signature and its trust chain. A valid signature establishes what Windows verified for that file under the current trust rules. It cannot establish that the program is bug-free or that it will work on this machine.

### Download, examine, then decide

The **architecture** of a program is the processor family and bit width it targets. Use the x64 package for our x64 programs. A 32-bit program can need the x86 package even on a 64-bit computer.

**PowerShell** is a Windows program that runs commands. Open it from Start. Enter one line at a time. A vertical bar passes results to the next command. A name beginning with `$` stores a value. The following commands download the x64 installer from Microsoft's official address into your temporary folder, then display its signature, publisher, version and fingerprint. Use a new file name if that destination is already occupied.

```powershell
$f = Join-Path $env:TEMP 'vc_redist.x64.exe'
Invoke-WebRequest -UseBasicParsing https://aka.ms/vc14/vc_redist.x64.exe -OutFile $f
$s = Get-AuthenticodeSignature -FilePath $f
$s.Status
$s.SignerCertificate.Subject
(Get-Item $f).VersionInfo.ProductVersion
Get-FileHash $f -Algorithm SHA256
```

**SHA-256** calculates a 64-digit hexadecimal fingerprint of the file's bytes. Hexadecimal uses digits 0–9 and letters A–F. Equal fingerprints provide strong evidence that two copies have the same bytes. A fingerprint by itself does not name the publisher. A newer legitimate download can have another fingerprint.

> Proceed only if the status is **Valid** and the installer certificate identifies **Microsoft Corporation**. If either check fails, stop. Check your clock and internet connection, then return to [Microsoft’s download page](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist). Avoid unofficial DLL downloads.

If the correct runtime is missing, enter `Start-Process -FilePath $f -Wait`. Read the installer, approve the verified publisher if authorized, select Install and follow its prompts. Restart if required. Keep a newer compatible installation. The package should match the program's architecture and be at least as recent as the tools used to build it.

## Prepare the host computer

Your everyday Windows computer is the **host**. A **guest** is a separate Windows environment running inside it. Prepare the host first. This lab uses 64-bit Windows 11 on Intel or AMD, internet access during installation, and space for the developer tools. Use an account allowed to install them. The examples work independently of JupyterLab.

### Install the common tools

**1.** Install [Git for Windows](https://git-scm.com/download/win), the tool for downloading and tracking project files. Keep its command-line option enabled.

**2.** Install [Microsoft C++ Build Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/). Select **Desktop development with C++** with the x64/x86 MSVC tools and a recent Windows SDK. Existing Visual Studio users can add this workload through Modify in Visual Studio Installer. Complete any requested restart.

**3.** Open PowerShell from Start. The following lines locate the newest installed Visual Studio product that provides the C++ tools and prepare this window for 64-bit commands. The `&` tells PowerShell to run a program at a stored path. Repeat these commands in each new window.

```powershell
$finder = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
$tools = 'Microsoft.VisualStudio.Component.VC.Tools.x86.x64'
$vs = & $finder -latest -products * -requires $tools -property installationPath
& "$vs\Common7\Tools\Launch-VsDevShell.ps1" -Arch amd64 -HostArch amd64
$env:VSCMD_ARG_TGT_ARCH
Get-Command cl.exe,link.exe,dumpbin.exe | Select-Object Name,Source
```

Expect `x64` and programs under Visual Studio. `dumpbin.exe` examines compiled files. Another installed package can supply an unrelated program called `link.exe`. If that appears first, reopen the Microsoft developer shell before continuing.

> Review the supplied PowerShell scripts before you run them. If your computer blocks scripts, use an approved developer environment or ask the administrator. The guest procedure in section 15 uses individual commands and needs no change to Windows script policy.

## Add the language and build tools

**Rust.** Install [rustup](https://rustup.rs/), which manages Rust versions. **Cargo** is Rust's build and test program. Install the stable Microsoft target toolchain with the first command below. A toolchain is a set of programs that work together to produce an executable.

**C3.** Download the Windows x64 package from [C3’s official installation guide](https://c3-lang.org/getting-started/prebuilt-binaries/). Extract the whole package, including its standard library. Add the directory containing `c3c.exe` to your user **Path**, the list of folders Windows searches for commands. To do this, search Start for **Edit environment variables for your account**, select Path, Edit, New, enter the directory and confirm.

**CMake and Ninja.** Install [CMake](https://cmake.org/download/) with its Path option. Extract [Ninja](https://github.com/ninja-build/ninja/releases) and put its folder on Path if needed. CMake describes how to build the program and generates build instructions. Ninja follows those instructions. The two direct C3 projects use neither as their project build system.

**Python.** Install the official [Python install manager](https://www.python.org/downloads/windows/) and run `py install 3.14`. A working 64-bit Python 3.14 installation also suffices. The tests need only its standard library.

### Check in a new developer window

Repeat section 5 step 3. Run each line separately. Stop at the first missing command. The lab used C3 0.8.7 and CMake 4.1.2. The CMake files require at least 3.24.

```powershell
rustup toolchain install stable-x86_64-pc-windows-msvc --profile minimal
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
rustc -vV
cargo --version
c3c --version
cmake --version
ninja --version
python -VV
python -c "import struct; print(8 * struct.calcsize('P'))"
```

Expect the Rust host to end in `windows-msvc` and Python's last line to be `64`, the size in bits of a memory address in that process.

## Download the projects and build them

**vcpkg** is Microsoft's package manager for compiled libraries. A **manifest** lists requested packages. Our `c3\vcpkg.json` requests **zlib**, a library for compressing and checking data. Its **baseline** selects a particular revision of the package catalogue. The **triplet** `x64-windows` selects 64-bit Windows packages with the normal shared runtime settings.

### Prepare vcpkg once

Run these lines from your developer window. If you already have a working copy, set `VCPKG_ROOT` to its folder and skip cloning and bootstrapping. Bootstrap means preparing `vcpkg.exe` for use. Repeat the environment assignment in a new window.

```powershell
$env:VCPKG_ROOT = "$HOME\vcpkg"
git clone https://github.com/microsoft/vcpkg.git $env:VCPKG_ROOT
& "$env:VCPKG_ROOT\bootstrap-vcpkg.bat" -disableMetrics
& "$env:VCPKG_ROOT\vcpkg.exe" version
```

### Get the lab and run it

Use a new destination. If you already have the repository, open its `windows-build-lab` folder in the prepared window and skip the first three lines. A script is a saved list of commands. Read `Build.ps1`, `Test-Examples.ps1` and `Stage.ps1`. The dot and backslash mean “in this folder”.

```powershell
Set-Location $HOME
git clone https://github.com/once-ere/kelvin-wave.git
Set-Location .\kelvin-wave\windows-build-lab
.\Build.ps1
.\Test-Examples.ps1
.\Stage.ps1
```

The first command after entering the folder installs the requested dependency into `build\packages`, compiles, links and tests. The second runs the results again. Expect **PASS**. The last checks DLL imports and creates an optional Sandbox package. No installer starts automatically.

> Choose just one lab by giving its name to `Build.ps1`. The direct projects are `lag` and `packet`. The CMake projects are `surge` and `buoy`. Only `packet` and `buoy` use vcpkg. A vcpkg package can internally use CMake even when the C3 application is linked directly.

## Rust · How much water crossed a limit?

A **discharge** is a volume of water passing a point in one unit of time. At times 0, 3, 8 and 10 seconds a gauge reports 0, 4, 2 and 0 cubic metres per second. How much water passed above a limit of 2 cubic metres per second? Read `rust\src\main.rs`.

### Predict the result

Connect successive readings by straight lines. Subtract 2 from each height. Keep only the parts above zero. The line crosses the limit at 1.5 seconds. The first triangle is 1.5 seconds wide and 2 units high. The next triangle is 5 seconds wide and 2 units high. A triangle's area is half its base times its height. Seconds cancel the “per second” in the discharge.

$$
V=\frac{1.5\times2}{2}+\frac{5\times2}{2}=6.50\ \mathrm{m}^{3}.
$$

Here `V` denotes the excess volume. Simply setting each negative endpoint to zero before drawing the line would overcount the first interval.

### Build, run and inspect

From the lab folder in your prepared window, run these lines. The variable `$end` abbreviates the shared part of the two file paths.

```powershell
.\Build.ps1 rust
$end = 'x86_64-pc-windows-msvc\release\pulse-area.exe'
dumpbin /dependents ".\rust\target\dynamic\$end"
dumpbin /dependents ".\rust\target\static\$end"
```

The script uses `cargo test` and `cargo build` with `--release` for optimized code and `--locked` to keep the recorded dependency choices unchanged. Each build has a separate output folder. The tests check uneven spacing, crossings in either direction and invalid measurements.

> Expect three tests to pass twice and two lines reporting **6.50 cubic metres**. The dynamic version directly imports `VCRUNTIME140.dll`. The static one omits that import. Compare the full lists to see the remaining Windows requirements.

## C3 · Time a travelling pulse

**Route A.** Compile the application directly without CMake or vcpkg. Open `c3\direct\lag.c3`.

Two gauges are 80 metres apart. Each records one value every five seconds. The first series is 1, 3, 7, 4, 2, 1. The second is 0, 0, 1, 3, 6, 4, 2, 1, 0, 0. **Lag** means the delay between the two recordings of the same pulse.

### Match the shapes

Try five delays, from zero through four samples. Compare the same six values from the first recording with six consecutive values from the second. Subtract each pair, square the differences to keep positive and negative errors from cancelling, then add them. Choose the smallest sum.

At a delay of two samples, only 7 versus 6 differs. The sum of squares is 1. The delay is 10 seconds. Dividing distance by time gives 8 metres per second. This is an estimate for these readings, assuming the pulse travelled between the gauges.

```powershell
.\Build.ps1 lag
dumpbin /dependents .\build\lag\lag.exe
```

### What the script does

It enters `build\lag`, calls `c3c compile-only` with `--target windows-x64`, `--single-module=yes` and `--wincrt=dynamic`, and writes `lag.obj`. The single-module option collects the compiled pieces in one object.

Next `link.exe` combines that object with the libraries named in `Build-DirectLesson` in `Build.ps1`. `msvcrt.lib` selects the release DLL runtime libraries for the modern Microsoft tools. `dbghelp.lib` supplies functions used by C3's debugging support. The resulting `lag.exe` checks the predicted delay and error.

> Expect **lag: 2 samples, error 1, speed 8 m/s** and a direct import of `VCRUNTIME140.dll`. An unresolved symbol at link time means the linker could not find a required definition. Check the library list and the selected architecture.

## C3 · Find a false surge

**Route B.** Let CMake drive the build without vcpkg. Read `c3\cmake\surge.c3` and the `CMakeLists.txt` beside it.

A gauge is expected to rise by two centimetres each minute. Its nine readings in centimetres are 10, 12, 14, 16, 33, 20, 22, 24 and 26. The first position has **index** 0, so the unusually high value sits at index 4.

### Compare with the neighbours

For each interior reading, compare it with the average of its two neighbours. Doubling the difference keeps the arithmetic in whole numbers. Call the left reading `L`, the middle reading `M` and the right reading `R`. The doubled difference `D` at the suspect reading is

$$
D=2M-L-R=2(33)-16-20=30\ \mathrm{cm}.
$$

The reading is high by 15 centimetres. The program flags a positive difference exceeding five centimetres, requires exactly one detection, corrects 33 to 18 and checks all nine values against the predicted straight line. It has no two-sided comparison for either endpoint. A real flood needs more evidence than this artificial test.

### Build and verify

```powershell
.\Build.ps1 surge
ctest --test-dir build\surge --verbose
dumpbin /dependents build\surge\surge.exe
```

`c3\BuildC3.cmake` tells CMake exactly how to compile the C3 source. CMake's C toolchain selects the Microsoft linker for the generated object. Ninja runs the build commands. **CTest** is CMake's test runner. It checks the exit status of `surge.exe`. An exit status is the number returned when a program finishes. Our examples use zero for success.

> Expect **index 4, excess 15 cm, repaired 18 cm** and one CTest pass. In a spare copy, change 33 to 34 in the source and rebuild. The prediction of 15 cm will fail. Restore 33 and rebuild before packaging.

## C3 · Detect a changed message

**Route C.** Link the application directly and use vcpkg for zlib. Open `c3\vcpkg\packet.c3`. A **bit** is one binary digit, 0 or 1. A **byte** holds eight bits. The nine characters `123456789` occupy nine bytes in the character encoding called ASCII. This gives 72 positions where a single bit might change.

### One calculation, two ways

A **cyclic redundancy check** (CRC) calculates a short check value from a sequence of bits. The CRC-32 operation used by zlib produces a 32-bit result. It helps detect accidental damage. A matching CRC cannot prove who sent the message or rule out all possible changes.

The program checks the standard result for all nine bytes. It then checks the first four bytes and passes that result into the calculation for the final five. These two ways must agree. Finally the program changes one bit, recalculates, restores it and repeats for every position.

```powershell
.\Build.ps1 packet
dumpbin /dependents build\packet\packet.exe
python -c "import zlib; print(hex(zlib.crc32(b'123456789')))"
```

The last line uses Python's own zlib interface to cross-check the reference value. Expect `0xcbf43926`. The prefix `0x` indicates hexadecimal. This check uses the same algorithm through another interface.

### Connect a library correctly

The C3 declaration marked `extern` describes a function supplied by the library. In this Windows interface, C's `unsigned long` is 32 bits wide even though a memory address is 64 bits wide. C3's `uint` matches that unsigned quantity. A wrong declaration can cause incorrect results or a crash.

> Expect **72 of 72** detected changes. In addition to the Microsoft runtime, the executable directly imports `z.dll`. The build links `build\packages\x64-windows\lib\z.lib` and copies the matching DLL from the package's `bin` folder beside the executable.

## C3 · Save a buoy recording

**Route D.** Use CMake and vcpkg together. Open `c3\cmake-vcpkg\buoy.c3` and its `CMakeLists.txt`.

A buoy records 256 values. In every block of 32 samples the values rise from 0 to 16 and descend to 1. Each value fits in a byte. **Lossless compression** means encoding information in a form from which every original byte can be recovered.

### Test both success and failure

The program calls zlib's `compress2` with room for 512 output bytes and compression level 6. A **buffer** is a reserved region of memory. The program gives zlib the size of the output buffer, and zlib writes back the number of bytes used.

Next `uncompress` restores the data into a 256-byte buffer. The test checks its size and compares every byte. Finally it changes the last byte of the compressed stream's check value, resets the available output size and requires the data-error return code `-3`.

```powershell
.\Build.ps1 buoy
ctest --test-dir build\buoy --verbose
dumpbin /dependents build\buoy\buoy.exe
```

### Follow the dependency

The script gives CMake vcpkg's toolchain file and the prepared `build\packages` directory. `find_package(ZLIB REQUIRED)` locates the dependency. `ZLIB::ZLIB` is CMake's named description of the library to link. A final copy puts the release `z.dll` beside `buoy.exe`.

> The measured run used **43 bytes** to store 256 bytes. It restored all 256 and rejected the damaged stream. Different compressors can produce different lengths. The test requires a size reduction on this repeating signal, exact recovery and detection of this error. It never assumes all data will shrink.

## Python · Fit a water-level trend

**Question.** What straight line best describes noisy water levels? At 0, 1, 3, 4 and 7 minutes the readings are 2, 6, 10, 14 and 23 centimetres. A line has an **intercept**, the predicted level at time zero, and a **slope**, the change per minute.

**Least squares** chooses the line with the smallest sum of squared vertical differences between predictions and readings. Write `t` for each time, `y` for its reading, and a bar for an average. The symbol below that looks like a capital Greek sigma means “add over all pairs”. The slope `b` and intercept `a` are

$$
b=\frac{\sum (t-\bar t)(y-\bar y)}{\sum (t-\bar t)^2},\qquad a=\bar y-b\bar t .
$$

### What gets compiled?

```powershell
.\Build.ps1 python
dumpbin /dependents build\python\fit.dll
python -m compileall -q -f python
python python\test_fit.py
```

Microsoft's `cl.exe` compiles `python\fit.c` and runs the linker. `/LD` requests a DLL and `/MD` selects the shared release CRT. The resulting `fit.dll` exports a function, meaning another program can call it by name.

**CPython**, the Python implementation used here, translates `test_fit.py` to **bytecode**, instructions for the Python interpreter. `compileall` writes a cached copy. Python's `ctypes` library calls the native function in `fit.dll` using specified argument and result types. There is no Microsoft link step for the Python file itself.

> Expect **2.200000 cm** and **2.933333 cm/min**. The three tests check a known line, compare noisy data with Python's `statistics.linear_regression`, and reject bad inputs. Equal times make the denominator zero. The script also asks Windows for the path of the loaded runtime in this Python process.

## Prepare Windows Sandbox

**Windows Sandbox** is a disposable Windows environment on the host. Its Windows installation, programs and user folders are separate from the host's. Installing the Redistributable on the host does not automatically install it inside the guest.

### Start with a known package

**1.** On a supported Windows 11 Pro, Enterprise or Education computer, follow [Microsoft’s Sandbox installation instructions](https://learn.microsoft.com/en-us/windows/security/application-security/application-isolation/windows-sandbox/windows-sandbox-install). The computer must support virtualization, the ability to run another computer environment within Windows. Enable Windows Sandbox in **Turn Windows features on or off** if needed. Save your work first and restart if requested.

**2.** On the host, run section 7. `Stage.ps1` uses `dumpbin` to check the direct imports and copies 12 files, including zlib's copyright notice. It checks the copy fingerprints. It prints the path to `Examples.wsb`, a Windows Sandbox settings file. Keep the generated folder in place.

**3.** Open that file in File Explorer. The configuration uses software graphics, disables microphone and camera input, and maps the prepared folder read-only to `C:\LabInput` in the guest. Mapping makes selected host files visible inside the guest. The guest cannot write back through this mapping. Networking remains available for downloads. No setup command runs automatically.

### Inside the guest

Open **Windows PowerShell** from the guest Start menu. Copy the package to a writable folder. Start with a new guest each time you repeat this block.

```powershell
Set-Location $env:USERPROFILE
Copy-Item -Recurse C:\LabInput .\winlab
Set-Location .\winlab
Test-Path C:\Windows\System32\vcruntime140.dll
$end = 'x86_64-pc-windows-msvc\release\pulse-area.exe'
& ".\rust\target\static\$end"
```

> Expect **6.50 cubic metres**. A file test returning `False` means that specific system path is absent. Another folder can still contain a copy. Preserve needed work outside the guest before closing Sandbox. Closing discards its local files.

## Run the experiment inside the guest

Before installing anything, run the two lines below from the same `winlab` folder. If a missing-library message appears, record the file name and dismiss the message. Some guest images may already provide the library. Leave existing system files alone.

```powershell
& ".\rust\target\dynamic\$end"
$LASTEXITCODE
```

### Install the two independent prerequisites

**First**, if needed, repeat section 4 **in the guest**. Check the installer signature and version before installing the x64 package. Verify the result below. A system DLL can have a different Microsoft certificate name from the installer.

```powershell
$dll = "$env:SystemRoot\System32\vcruntime140.dll"
(Get-Item $dll).VersionInfo.FileVersion
(Get-AuthenticodeSignature $dll).Status
(Get-AuthenticodeSignature $dll).SignerCertificate.Subject
```

**Second**, install 64-bit Python 3.14 in the guest as in section 6. If the guest lacks an app to open the downloaded Python manager package, open PowerShell in Downloads and use `Add-AppxPackage -Path .\python-manager-26.5.msix` with the actual file name. Open a new guest PowerShell window, enter `py install 3.14` and check `python -VV`.

### Repeat every check

These individual commands work even if the guest restricts script files. After each program, check `$LASTEXITCODE` for zero. Compare the output with sections 8–13.

```powershell
Set-Location "$env:USERPROFILE\winlab"
$end = 'x86_64-pc-windows-msvc\release\pulse-area.exe'
& ".\rust\target\static\$end"
& ".\rust\target\dynamic\$end"
.\build\lag\lag.exe
.\build\surge\surge.exe
.\build\packet\packet.exe
.\build\buoy\buoy.exe
python python\test_fit.py
```

To compile inside the guest instead, follow sections 5–7 there in a full clone. The small mapped package contains the built programs. It omits the compiler and project sources needed to rebuild them.

## Diagnose the right failure

### Which step failed?

**Command missing.** Use `Get-Command c3c` or `Get-Command link.exe`. In the developer window, the first linker must belong to Visual Studio. If vcpkg cannot find the baseline, use a full Git clone of vcpkg. If CMake remembers a different compiler, use a fresh checkout and repeat section 7.

**Compilation failed.** Start with the first source location in the error message. A linker never repairs invalid language syntax. Check `c3c --version` and the targeted 64-bit Windows environment.

**Linking failed.** A missing `z.lib` concerns the build machine. Check the package folder and selected triplet. A message such as `LNK2019` means an external symbol was referenced but could not be resolved. Check declarations, libraries and the architecture of every input.

**Loading failed.** A missing `z.dll` concerns the running program. Repeat the package build and keep the matching DLL beside the program. For `vcruntime140.dll`, follow section 4. [Windows status](https://learn.microsoft.com/en-us/openspecs/windows_protocols/ms-erref/596a1078-e883-4972-9bbc-49e60bebca55) `0xC0000135` means a required DLL was missing. This number alone cannot identify it. Check the dialog and the dependency list.

### Inspect the actual process

```powershell
dumpbin /dependents .\build\python\fit.dll
python python\test_fit.py
```

`dumpbin` lists direct imports of one file. It gives neither all indirect dependencies nor the path Windows selected. The Python test asks Windows which runtime is already loaded into that process. Copy the printed path when repeating the signature and version checks from section 15.

> A successful run with an older application-local library establishes one observed result. It does not guarantee compatibility. For deployment, use a supported interpreter and matching libraries. Verify the actual versions. Never replace files inside Python or System32 by hand.

## What the tests established

**Recorded on 18 December 2026, Windows x64.** A fresh copy in a folder containing a space repeated the complete host build. All six source examples passed there and again in the guest. `verification/results.csv` gives the individual checks and the measured results.

### Host

The Microsoft tools directory was 14.52.37025. The compiler file version was 19.52.37032.0, the linker was 14.52.37032.0 and the SDK was 10.0.28000.0. The system Redistributable and `vcruntime140.dll` were 14.52.37029. The Windows signature check reported Valid. Python 3.14.5 loaded its own valid 14.42.34438.0 copy.

The tests used Rust and Cargo 1.100.1, C3 0.8.7, CMake 4.1.2, Ninja 1.13.2, vcpkg dated 27 July 2026 and zlib 1.3.2, package revision 2. Both compiled Rust variants passed three tests each. CTest passed both CMake programs. The two direct C3 programs passed their internal checks. Python passed three tests.

The surge example also failed as expected when 34 replaced 33. A copy preserving the original file date exposed stale build output. The script now rebuilds the two CMake examples from source on every run. Restoring 33 passed.

### Windows Sandbox

The test reused a Windows 11 build 26100 guest already running Python 3.14.11. Before installation, System32 lacked `vcruntime140.dll`. The static Rust copy returned zero. The dynamic copy printed nothing and returned −1073741515, the signed decimal form of `0xC0000135`.

Windows reported a **Valid** Microsoft Corporation signature on the x64 installer, version 14.52.37025.0. It exited with zero. The installed runtime file had the same version and a valid Microsoft Windows Software Compatibility Publisher signature. Python loaded its own valid 14.51.36247.0 runtime. These filenames, versions and publisher checks are separate observations.

> All 12 guest file fingerprints matched the host before and after installation. The dynamic copy then reported 6.50. The test used an existing transfer folder and individual guest commands. The new read-only settings file was generated and checked separately. A final rebuild repeated the host and guest tests. No compiler was needed in the guest for these six runs.

## Apply the result to your own project

### Pick a delivery method

For a program whose users can install software, start with a supported shared release runtime. Identify the target architecture. Record the compiler and linker versions. Build the program and run its tests on the host. Inspect each executable and DLL, including libraries supplied by other projects. Provide the official installer link, the required library versions and the tested setup steps.

For a small Rust program that must run on a bare desktop, compare a static CRT build as in section 8. Verify what remains in its import list. Updates to statically included code require rebuilding and replacing the affected program. Shared libraries can be serviced independently. Check the distribution terms for each component before distributing it.

For C3, choose the simplest route that describes all required libraries. A direct build can use a package manager. A CMake project can have no external packages. The choice of build system is independent of how you obtain dependencies.

For Python, document the interpreter version and architecture, the Python packages, and each separately compiled extension or DLL. A Python script that calls no native extension of your own normally needs no local C compilation. The interpreter can still use the Visual C++ runtime.

### How this applies to Kelvin waves

The original term **Microsoft build** covered the Rust simulation engine `posim.exe` and the six lesson programs built for `x86_64-pc-windows-msvc`. Python runs JupyterLab and the adapter between the notebooks and that engine. Those are distinct processes.

The earlier installer called **Microsoft’s signed runtime** was the x64 Visual C++ Redistributable version **14.44.35211.0**, verified in a previous disposable guest. The later static Sandbox package built the runtime into the lesson programs. This lab checked a more recent signed installer, version **14.52.37025.0**, in a separate comparison. None of those numbers is a Rust version.

> For a release, test the same files on a second machine or a fresh guest. Keep the build inputs, tool versions, file fingerprints, expected output and failure checks together. Distinguish a tested configuration from any untested machine.

## Start a project from a tested one

For a first project, copy the Rust example into a new folder. Start from the lab folder with the section 6 toolchain selected. Use a new name if `my-flow` already exists.

```powershell
New-Item -ItemType Directory .\my-flow
Copy-Item rust\Cargo.toml,rust\Cargo.lock .\my-flow
Copy-Item -Recurse rust\src .\my-flow
cargo test --release --locked --manifest-path my-flow\Cargo.toml
cargo run --release --locked --manifest-path my-flow\Cargo.toml
```

Edit `my-flow\src\main.rs` in a text editor. Change the readings, predict the new answer and update the corresponding test. Rebuild before distributing the new program.

### Link a C3 program yourself

From the lab folder use the developer window. The commands make a separate build folder, compile one source file and link the resulting object with the same libraries as route A. A space separates arguments. The variable named `libs` stores several file names at once.

```powershell
New-Item -ItemType Directory -Force build\manual
Push-Location build\manual
$src = '..\..\c3\direct\lag.c3'
$flags = '--target','windows-x64','--single-module=yes','--wincrt=dynamic'
c3c compile-only $src $flags -o lag.obj
$libs = 'msvcrt.lib','kernel32.lib','user32.lib','ws2_32.lib'
$libs += 'advapi32.lib','shell32.lib','legacy_stdio_definitions.lib','dbghelp.lib'
link.exe /nologo /subsystem:console /out:lag.exe lag.obj $libs
.\lag.exe
dumpbin /dependents lag.exe
Pop-Location
```

Check each command before continuing. Expect 8 m/s and a shared runtime import. To start your own direct C3 project, substitute your own source path and output name. Include any extra libraries used by your functions.

## Reproduce the guide and check the sources

**Markdown** is a plain-text format for headings, links and code. **LaTeX** is a typesetting language. **TeXworks** is the editor that runs the typesetting program. Here `typeset.py` converts this guide's Markdown into a complete LaTeX file. It uses only Python's standard library. The supplied LaTeX file can also be compiled independently.

### Make the printable document

Install [MiKTeX](https://miktex.org/download). In the lab folder, run the following. Regenerating `Guide.tex` replaces that file, so edit `README.md` first or preserve separate LaTeX edits in a copy.

```powershell
python typeset.py
$tw = 'C:\Program Files\MiKTeX\miktex\bin\x64\miktex-texworks.exe'
& $tw (Resolve-Path .\Guide.tex).Path
```

In TeXworks choose **pdfLaTeX** beside the green Typeset button. Click Typeset or press **Ctrl+T**. Let MiKTeX complete required package installation if prompted. Typeset twice to resolve bookmarks. Check `Guide.pdf` for 20 pages, the three equations, all commands and the last page number. `verification` contains the measured data.

### Primary references

**Microsoft tools.** [Developer command line](https://learn.microsoft.com/en-us/cpp/build/building-on-the-command-line), [runtime libraries](https://learn.microsoft.com/en-us/cpp/c-runtime-library/crt-library-features), [runtime options](https://learn.microsoft.com/en-us/cpp/build/reference/md-mt-ld-use-run-time-library), [binary compatibility](https://learn.microsoft.com/en-us/cpp/porting/binary-compat-2015-2017), [signature checks](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.security/get-authenticodesignature), [direct imports](https://learn.microsoft.com/en-us/cpp/build/reference/dependents) and [DLL search order](https://learn.microsoft.com/en-us/windows/win32/dlls/dynamic-link-library-search-order).

**Build and runtime interfaces.** [Rust Windows target](https://doc.rust-lang.org/rustc/platform-support/windows-msvc.html), [Rust linkage](https://doc.rust-lang.org/reference/linkage.html), [C3 compiler](https://github.com/c3lang/c3c/releases), [CMake custom commands](https://cmake.org/cmake/help/latest/command/add_custom_command.html), [vcpkg integration](https://learn.microsoft.com/en-us/vcpkg/users/buildsystems/cmake-integration), [zlib manual](https://www.zlib.net/manual.html), [Python bytecode](https://docs.python.org/3.14/library/compileall.html), [native calls](https://docs.python.org/3.14/library/ctypes.html) and [linear regression](https://docs.python.org/3.14/library/statistics.html#statistics.linear_regression).

**Sandbox.** [Microsoft’s configuration reference](https://learn.microsoft.com/en-us/windows/security/application-security/application-isolation/windows-sandbox/windows-sandbox-configure-using-wsb-file) describes read-only mappings and software graphics. Inspect a configuration before opening it. Only share the prepared folder.
