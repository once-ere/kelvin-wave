# Six licensed WolframScript rebuilds for the Apple silicon rehearsal

On 20 December 2026 I ran the six Wolfram Language publishers on the local Windows 11 machine using **Wolfram 15.0.1**. The [source revision](https://github.com/once-ere/kelvin-wave/tree/d1077b4fd7914b64bc4d949f37a651f05d857870) contains the Mac and Windows branches. The Apple silicon machine available for testing had no Wolfram activation. This folder records the **Windows** origin of the six rebuilt publications. The [M5 guest procedure](../../m5-mac/AUTOMATIC.md) instead runs a locally activated Apple silicon kernel directly in the guest. It never reads this transfer record.

## Calculation and checks

I used an isolated directory under the project's ignored temporary folder, with copies of the source and reference files, the local JupyterLab 4.7.0 environment and the Windows rustSolveIt calculator from [revision 266393f](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/tree/266393f94aeae2f2bdc30c1062e0d3b69052a5ae). The first preparation omitted the Rust reference tables. The first run stopped on the missing `scalars.csv` before producing a publication. I added the required inputs and verified that there were no old publication registers. The [six complete runs](runs.txt) include start and completion times in Coordinated Universal Time. I ran this command once per project, where `$project` is the absolute path of that lesson’s `wolframscript` folder.

~~~powershell
$ws = 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe'
& $ws -local -script (Join-Path $project main.wls) build
if ($LASTEXITCODE) { throw 'WolframScript build failed' }
~~~

The program evaluated each `Model.wl`, checked the five calculated tables against the Rust data and executed the new notebook with posim. It generated all pictures and encoded the two eight-second movies using FFmpeg 8.1.1. The recorded comparisons check both curves in the graphs, the positions of both moving profiles and 16,767 map samples per movie frame. The total was 122 replies and 59 numerical comparisons across the six projects.

I also regenerated the six Windows C3 publications from the shared sources with CMake 4.1.2 and C3 0.8.7. The [C3 output](c3-windows.txt) records the results of the following command in the same isolated workspace, with `$project` set to the absolute path of each `c3` folder.

~~~powershell
$cm = 'C:\Program Files\CMake\bin\cmake.exe'
& $cm '-DRUN=build' -P (Join-Path $project CMakeLists.txt)
if ($LASTEXITCODE) { throw 'C3 build failed' }
~~~

Using [the independent picture comparison](../../m5-mac/publications.py) I decoded all 60 stills and all 2,304 video frames from the twelve new Windows publications. [Every comparison](rendered-windows.csv) with the corresponding committed picture found zero difference. The Apple silicon rehearsal uses its own freshly compiled C3 projects.

## Transfer without duplicate media

Each publisher writes eighteen files and a nineteenth file called `verification/SHA256SUMS`. The latter lists the SHA-256 fingerprint of each of the other files. A fingerprint is a number computed from every byte of a file. I compared all 114 files from the WolframScript builds to their checked-in counterparts. The only differences were the following.

* Twelve WebM movie files had new track identifiers. A track is the sequence of encoded pictures in the movie. Its eight-byte identifier appears twice, starting at offsets 284 and 399 when the first byte has offset zero. Replacing those two occurrences reproduced every byte of the rebuilt file. Frame data did not change.
* The six registers recorded the new video fingerprints.

[The transfer table](rebuilt.csv) stores every new fingerprint and the old and new identifiers. The [transfer program](transfer.py) recorded this table from the actual build directories with `--record`. I ran `--recover` in a different empty directory and compared all 114 resulting files directly with the Windows builds. Every byte matched. The GitHub rehearsal repeats that reconstruction, verifies every digest before use and checks both movies against each independent C3 model. A missing or changed required input fails the test.

To reproduce the transfer check from the repository root with the project Python environment and Pillow installed, run the following in macOS Terminal. This command writes only to a new temporary directory. It does not run WolframScript.

~~~bash
destination=$(mktemp -d) &&
.venv/bin/python3 ports/verification/wolfram-d1077b4/transfer.py --recover "$destination" &&
printf 'Reconstructed files in %s\n' "$destination"
~~~

Expect six confirmations, each reporting nineteen verified files. Keep this historical transfer separate from future source tests. It establishes exactly which bytes the test used. Only a new guest with an activated local Wolfram product can test the native Mac publishing step.
