# Windows build and instruction checks

On 19 December 2026 I used the installed tools on the Windows x64 development computer. I started with [d09e107](https://github.com/once-ere/kelvin-wave/tree/d09e10750f71f4b9befb4e6c60156b3d20caa4b0) and a separate checkout named `cm test`. I tested the CMake changes there. A second local clone named `cm verified` used [4a03a15](https://github.com/once-ere/kelvin-wave/tree/4a03a157971ed8bfd839b63ff60399db7bcbb442) with the subsequent verifier corrections. Both directory names deliberately include a space. Both clones used directory links to the existing Python environment and rustSolveIt checkout. The original Notebook 01 in each clone came from Git. No reference override was active.

## Build and execution results

| Test | Result |
|---|---|
| Individual C3 port instructions, CMake script mode | 16 programs compiled and linked |
| Individual C3 port instructions, CMake configuration and Ninja build | 16 programs compiled and linked |
| Combined [CheckBuilds.cmake](../c3-wolfram/CheckBuilds.cmake) in both modes | 16 successes each time |
| Four additional C3 programs in the [Windows lab](../../../windows-build-lab/README.md) | 4 CTest passes |
| Rust in the Windows lab | 3 tests per runtime choice, 6.50 cubic metres in both runs |
| Python in the Windows lab | 3 tests passed, fitted slope 2.933333 centimetres per minute |
| C3 and WolframScript [command register](commands.csv) | 52 successful commands per implementation |
| Additional full Sandbox packaging commands | 2 packages, each with 7 executables and a read-only mapping |
| Fresh [lesson publications](publications.csv) | 244 posim replies and 118 numerical comparisons across 12 builds |
| Calculator reports compared against the Rust and Python records | 8 exact matches after line-ending conversion |
| Saved notebook regression tests | 10 expected outcomes |
| Full publication verifier | 216 registered files and both generated guides passed |

CMake 4.1.2 used C3 0.8.7 at `C:\Users\nsh\.c3\c3c.exe`. The port build uses the standard library and runtime from the same installation. The other tools included the activated local Wolfram Language 15.0.1 engine, FFmpeg 8.1.1, Microsoft C/C++ 19.52.37032, Ninja, vcpkg and zlib 1.3.2 package revision 2. The notebook environment used Python 3.12.13. The independent Windows lab used Python 3.14.5. The calculator revision was `266393f94aeae2f2bdc30c1062e0d3b69052a5ae`.

Each C3 port previously supported the CMake script command. The new CMake project target also supports a separate configuration and build. Both paths run the same C3 compilation and link rule. That rule runs every time to prevent an older restored source file from leaving the wrong executable in use. The optional Ninja stage requires Ninja. The one-line script build needs only CMake, the installed C3 package and Windows development libraries.

In the Windows lab, `lag` and `packet` previously bypassed CMake. All four applications now use the CMake rules, Ninja and the Microsoft linker. The lab script checks the runtime imports through the packaging step. The host tests measured a lag of 2 samples at 8 m/s, corrected a 15 cm excess at index 4, detected 72 of 72 single-bit changes and restored 256 bytes from 43 compressed bytes. I also ran the stand-alone CMake commands from page 19 of the guide. The lab package and both lesson packages were prepared locally. This check did not start a Sandbox guest.

## What the tests measured

The [project index](../../../C3-WOLFRAM.md) gives the commands for all 32 ports. In the command register, `default` means no arguments and a semicolon separates arguments. The register includes each packager's self-test. I ran the two full packaging commands separately in the clean checkout. For the lessons I used `tables`, `check`, `execute`, `media`, `build` and `media-built`. For each language I also ran all four documented forms of both coastal calculators, the calculator tests, the comparison program, the high-precision review, the shared notebook checks, the Windows lab ports and the guide converter.

Each new publication had two eight-second movies containing 96 frames each. The scientific checks decoded all 2,304 generated frames. The largest average absolute difference over 16,767 sampled locations per map frame was below 1.55 colour levels on the 0–255 scale. The failure threshold is 5. Both curves in every profile frame matched at all 480 tested locations. The [earlier scientific record](../c3-wolfram/README.md) gives the criteria.

I used each project's `lab` command in the checkout with a space. The [launcher measurements](launchers.csv) record the authenticated local JupyterLab page response, kernel, cell count, saved reply count and shutdown. Each server was restricted to the local machine. Browser opening was disabled for this launch check. I compared the saved notebook before and after shutdown. The separate [interactive browser record](../interactive-4847bf0/README.md) contains the previous menu actions, playback checks and screenshots. I also copied all twelve of those browser saves into the second test checkout, checked each recorded file digest, ran the corrected verifier and confirmed all twelve digests remained unchanged.

## Why a quoted path could still fail

On this computer WolframScript printed `Get::noopen` for an absolute script name containing a space. The reported file name ended at the first space and the process returned zero. In the same directory, the relative path produced the full 23-line calculator report. The failure also affected the notebook reader. The three verification scripts now set the working directory to the repository root and pass relative script and notebook paths. They require the expected content in addition to successful process termination. The numerical criteria are unchanged.

To repeat this regression, use a separate checkout whose name contains a space. From its root, build the twelve publications and both guides using the [project instructions](../../../C3-WOLFRAM.md). Then run each line below in PowerShell and stop on a failed check. Each C3 build writes to its own project directory. Use a fresh copy before regenerating a lesson that contains your work.

```powershell
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
$tests = '.\support\verification\c3-wolfram'
& $cm -P "$tests\CheckBuilds.cmake"
& $cm '-DCHECK_NINJA=ON' -P "$tests\CheckBuilds.cmake"
& $cm -P "$tests\CompareCalculators.cmake"
& $cm -P "$tests\TestSaves.cmake"
& $cm -P "$tests\Verify.cmake"
```

## Why the local Notebook 01 was excluded

A kernel is the program that executes notebook code. The [published notebook](../../../01-shallow-water/rust/lesson.ipynb) specifies `posim (physical_object)` with kernel name `posim` and extension `.posim`. The local file specified `Python 3 (ipykernel)` with kernel name `python3`, language `python`, extension `.py`, Python version 3.12.13, IPython editor and syntax settings and a Python exporter. Both retained the pairing with `lesson.posim`.

The local file is a valid notebook in format 4.5. It uses one space of indentation in place of two, stores all 18 cell sources and 14 plain-text replies as lists of lines, and occupies 29,483 bytes compared with 28,223 bytes on main. After joining the lines, the notebook reader found every cell identical, including identifiers, source, execution counts and all saved answers. Substituting the two published metadata fields, `kernelspec` and `language_info`, made the two loaded documents equal.

I cleared outputs in memory and ran the selected kernels with the local Jupyter notebook client. Counting all cells from one, cells 9 and 11 failed on their first `let` instruction under Python. Cell 13 failed because Python had no definition for `exp`. The original posim copy and the in-memory metadata correction each produced all 14 expected replies. The local selection would therefore break a fresh execution even though the saved outputs looked correct. The local edit predated the build check. I left that file unchanged and excluded it from the commits. These SHA-256 digests identify the exact file bytes.

| Notebook | SHA-256 |
|---|---|
| Published | `58c1861f3c180153026fed1dff4592dbe2b5a4ddbbe99ace1c12ffc87d9c4a96` |
| Local, before and after testing | `5423313e84c75c91576084a21f0e946cb3634674db55ebd203eb726df28e8fe1` |

## Documentation checks

The [main manual](../../../instructions.pdf) has 260 pages. Page 176 links to twelve independent Windows procedures on pages 177–260. I typeset both manuals twice with MiKTeX pdfLaTeX and visually inspected representative pages. All 678 added PowerShell lines parsed and matched in Markdown, LaTeX and text extracted from the PDF. The command checks used the installed development environment. Installation steps such as downloading tools and activating Wolfram were checked as text only in this run.

The [Windows lab guide](../../../windows-build-lab/Guide.pdf) has 20 pages. Its original typesetting replaced straight single quotes in command examples with curved punctuation. I corrected the Python, C3 and Wolfram Language converters. All three now produce identical LaTeX and all 89 PowerShell lines match the text extracted from the guide.
