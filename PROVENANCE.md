# Provenance and reproduction

## Testing the printed posim registration instructions

**20 December 2026.** A kernel runs a notebook's calculation cells. Registration supplies the instructions that JupyterLab needs to start that kernel. A server supplies the browser page. Its list of available kernels, the active kernel and the name saved in a notebook are three distinct observations. I checked all three.

**What changed.** Each of the 18 lessons now includes registration after building the calculator and again when reopening a saved copy. This applies to every operating system covered by that lesson. The [manual index](instructions.md) and the [page list](ports/verification/manual-a723f9d/routes.csv) identify the procedures. Manual revision `d59f6e73a656e40b7c9874efc986086df8cb62a0` contains the Markdown, LaTeX and PDF. All student notebooks remained unchanged in the original working folder.

**GUIDE-50649092111-1. PASS.** All 5,406 printed lines in the 48 procedures matched the Markdown and LaTeX command blocks. I compared all command blocks, including repeated lines, filenames and configuration text, in order. Both registration steps and the instructions for switching kernels appear in every procedure. The first draft ran to 422 pages. Shortening repeated explanations restored the original 417 pages. The first line counter expected 294 Windows Rust lines. The extra four commands per procedure bring that count to 318. The updated checker requires each pair in its correct position. I rendered all pages, checked margins and inspected the layout. The [claims ledger](ports/verification/manual-a723f9d/claims.csv) records the tests. Independent review is pending.

**Windows setup.** I used the local Intel Core Ultra 9 275HX computer with Windows 11 x64 build 26300. It already had developer tools. I created 18 new Git downloads in unused folders named KT20 followed by R, C or W and the two-digit lesson number. These letters identify Rust, C3 and WolframScript in the test records. The existing Kelvin folders were left alone. Each checkout used `a723f9d109bbec25ddbc973ad4d518159af30e7f`. The new manual and tests were developed against that input. Windows used [rustSolveIt](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/tree/266393f94aeae2f2bdc30c1062e0d3b69052a5ae) at `266393f94aeae2f2bdc30c1062e0d3b69052a5ae`.

**GUIDE-50649092111-2. PASS.** All 18 Windows installations built posim and listed both required kernels. I ran 990 applicable PowerShell lines in the order printed, with the fresh folder names. Each of the 18 procedures omitted the two conditional installation commands for Python and FFmpeg after confirming their versions. I used separate processes for installation, calculator build, lesson build, launch and reopening. I restored the same folder and environment settings at each boundary. The [commands](ports/verification/manual-a723f9d/commands.json) include extra checks for error exits. The [stage record](ports/verification/manual-a723f9d/stages.csv) gives the actual start, end, deadline and outcome. Each process tree had a 325-second work limit within 360 seconds. The longest single invocation took 147.314 seconds. Repeated checks finished within their original deadlines.

**Tools.** Git 2.51.2.windows.1, Python 3.14.5, JupyterLab 4.7.0, Rust and Cargo 1.100.1 with the Microsoft x64 target, CMake 4.1.2, C3 0.8.7, local licensed Wolfram 15.0.1, FFmpeg and ffprobe 8.1.1. The 25 Cargo tests passed. Each C3 lesson built through CMake. All six WolframScript publishers ran locally. The [Windows results](ports/verification/manual-a723f9d/windows.csv) include 177 numerical comparisons. A separate in-memory execution for each environment used the registered kernel without launcher settings.

**Reproducing the registration.** After the printed build, run these commands from the folder containing `.venv` in ordinary Windows PowerShell. Expect **PASS**, then both **posim** and **python3** inside that folder. Repeat in a new window before reopening.

~~~powershell
.\.venv\Scripts\python.exe support\windows\register_posim.py
.\.venv\Scripts\python.exe -m jupyter kernelspec list
~~~

### Browser results and independent checks

**GUIDE-50649092111-3. PASS.** All 18 Windows notebooks ran with posim and returned 366 matching replies across 60 cells. Node.js 24.13.0 and Playwright 1.66.1 operated the JupyterLab menus in Edge 159.0.4402.72 without a visible window. The [driver changes](ports/verification/manual-a723f9d/driver.diff) show how the test used the printed launch commands, checked the second kernel list and ran the keyboard exercise. The lesson server opened the Rust copy or the newly generated C3 or WolframScript copy. I cleared old results, ran every cell, saved, verified the active session, shut down and verified the saved file in a second server. The practice copy ran one cell at a time, then again after restarting the kernel. The [archive](ports/verification/manual-a723f9d/sessions.zip) contains 18 browser reports and 36 saved notebooks. I omitted a generic guest label from local Rust reports. All tests here ran on the Windows host.

**First attempts that failed.** The [failure record](ports/verification/manual-a723f9d/failures.json) preserves three failures. C3 lesson 04 reopened with all 14 replies, but its log recorded a communication socket error during the restart exercise. Repeating the reopening and keyboard exercise separately passed, including a clean shutdown. The underlying cause is unresolved. In Rust and C3 lesson 06 the comparison videos both reached eight seconds with only 81 distinct frame times reported. The requirement was at least 90. Repeating both browser tests under lighter load passed without changing the requirement. These observations do not establish the cause of the earlier gaps.

**Playback and file checks.** All 36 diagrams, 36 graphs and 18 maps matched their displayed pixels. The 36 videos finished in eight seconds each. The [accepted playbacks](ports/verification/manual-a723f9d/media.csv) contained 3,416 distinct frame times summed across the players. Edge reported nine dropped frames across four playbacks. A frame is one video picture. A missed browser notification is separate from a recorded drop. FFmpeg decoded every file independently, yielding 96 [frame fingerprints](ports/verification/manual-a723f9d/frames.csv) per movie. A SHA-256 fingerprint is a value computed from bytes. For a video, set `$file` to its full path and run this command in PowerShell.

~~~powershell
ffmpeg -nostdin -v error -xerror -threads 1 -filter_threads 1 -i "$file" -map 0:v:0 -pix_fmt rgb24 -fps_mode passthrough -threads 1 -f framehash -hash sha256 -
~~~

**GUIDE-50649092111-4. PASS.** Each native system ran all 18 notebooks with 366 matching replies using the installed kernel. The [two GitHub jobs](https://github.com/once-ere/kelvin-wave/actions/runs/50649092111) ran at revision `919b91b8380fa9d98028bc89e5f88f6354295ba2` on Apple silicon macOS 15.8.3 with Python 3.13.17 and Ubuntu 26.04.1 x86-64 with Python 3.14.4. Both used Rust 1.100.1 and JupyterLab 4.7.0. In fresh environments I used the pinned platform sources from `ports/engine.sh` and ran these commands twice.

~~~bash
.venv/bin/python3 support/register_posim.py
.venv/bin/python3 -m jupyter kernelspec list
~~~

**Scope.** The [native results](ports/verification/manual-a723f9d/native.csv) came from the Jupyter execution library without a browser. The jobs took 84 and 88 seconds. To repeat from an authorized checkout with the GitHub command line installed, run `gh workflow run posim-registration.yml --ref main`. The Windows Sandbox procedures received line checks only. Fresh operating system installations and interactive Mac and Ubuntu browser sessions were **NOT RUN** in this test.

**GUIDE-50649092111-5. PASS.** The verifier rejected 96 missing registration commands and 18 incorrect Python kernel selections. I first checked a fresh download of revision `03c93a0f457b4e957e2b93a48f05ea69839b5f8f`. The permanent test now omits each registration command in turn from an in-memory copy of the printed lines. For every saved Windows lesson it changes only the requested kernel name in a temporary file. Each test must fail for the expected reason. This checks the kernel field independently of file fingerprints. The verifier leaves the original files intact.

**Read back the evidence.** From the repository root with Python 3.14.5, Pillow 12.2.0 and the PDF text extractor `pdftotext` available, run `python ports/verification/manual-a723f9d/check.py`. Expect three **PASS** lines. To reproduce the PDF from the root with MiKTeX, run `pdflatex -interaction=nonstopmode -halt-on-error instructions.tex` twice. The test used the additional output option `--output-directory=tmp/pdfs/manual-posim` for temporary files.

## Why JupyterLab offered only Python and No Kernel

**Windows 11, 20 December 2026.** A notebook is a file containing text, pictures and blocks of code called cells. A kernel is the program that runs the cells. All 18 lessons use the same calculator, `posim`. Rust, C3 and WolframScript identify the programs that produced the lessons. Those names do not determine which kernel to choose.

**The choice is available now.** The JupyterLab server is the program that supplies the page in your browser. It lists the kernels it can start. A file can request a kernel that the server cannot find. When only **Python 3 (ipykernel)** and **No Kernel** are available, choose **No Kernel** to read the file. Python cannot evaluate these lesson commands. There was no usable calculation option in that list.

### If the lesson is already open

1. Keep any new work in a separate copy before reloading a page. An old browser tab can still contain an earlier version of a restored file. Avoid saving that version over the restored original.
2. Click the lesson tab. If it already shows **posim (physical_object)** and **Idle**, the calculator is ready. If it shows Python or No Kernel, open **Kernel**, choose **Change Kernel...**, select **posim (physical_object)** and click **Select**.
3. Wait for **Idle**. In a working copy, choose **Run**, then **Run All Cells**. Check the new results for errors. Choose **File**, then **Save Notebook**. Close and reopen the copy and check the kernel name again.
4. If the list is stale, reload the page after preserving your work. If the choice is still missing, use the following commands and open the page supplied by that new process.

### Start from PowerShell or restore the missing registration

A Python environment is a folder containing a particular Python installation and its packages. This project uses `.venv`. A kernel specification is a file named `kernel.json` that tells Jupyter how to start a kernel. Registration places that file where this environment looks for it. I completed the registration here. The repair is safe to repeat with the same configuration.

Open a normal PowerShell window. Run one line at a time. The first line selects the project folder. The second uses this project's Python to register the existing calculator. The third lists available kernels. Stop on an error. Expect **PASS** and entries for both `posim` and `python3` before the fourth line starts JupyterLab.

~~~powershell
Set-Location -LiteralPath 'D:\Developer\github\kelvin-wave'
.\.venv\Scripts\python.exe support\windows\register_posim.py
.\.venv\Scripts\python.exe -m jupyter kernelspec list
.\.venv\Scripts\python.exe -m jupyterlab
~~~

Keep the window open. Use the new browser page or the private link printed in that window. In the file pane, open a numbered subject folder, then `rust`, `c3` or `wolframscript`, then `lesson.ipynb`. Use the steps above. To stop a server you started, protect work in all its tabs, choose **File**, then **Shut Down**, and confirm.

This repair requires JupyterLab in `.venv`, the existing calculator and its Python interface. If Python is missing, the project environment needs installation. A missing calculator or interface requires the Windows project build. A conflicting registration causes the [repair program](support/windows/register_posim.py) to stop. Keep the old file and inspect its location in the kernel list before making any change. A different JupyterLab installation may use different search folders.

### What changed in the two files

**Inputs.** The two filenames remained `01-shallow-water/wolframscript/lesson.ipynb` and `03-rotating-channel/rust/lesson.ipynb`. The working folder is the copy on this computer. Git stores revisions of the project. The online branch `main`, its local reference `origin/main` and the local revision agreed at `f17f20f30927daf1d0f5095df89f4dfd3364252f` before restoration. I preserved the earlier local files privately and restored only the named files. The recovery command below is a historical record. Running it again would discard new uncommitted edits to those files.

~~~powershell
git restore --source=origin/main --worktree -- 01-shallow-water/wolframscript/lesson.ipynb 03-rotating-channel/rust/lesson.ipynb
git diff --exit-code origin/main -- "*.ipynb"
~~~

**The saved request.** Metadata means information stored alongside the cells. In each earlier copy the field `metadata.kernelspec.name` was `python3`. Its menu label was **Python 3 (ipykernel)**. The language description recorded Python 3.12.13 and the suffix `.py`. In the restored files these values are `posim`, **posim (physical_object)**, the language `posim` and the suffix `.posim`. Both still refer to `lesson.posim`. Joining text fragments into strings for comparison left identical cells, counts and saved answers. Only the kernel specification and language description differed after that conversion.

**POSIM-50645410921-1. PASS.** Saving after choosing Python reproduced both earlier local files byte for byte. A fingerprint is a value calculated from file bytes using SHA-256. The [control record](ports/verification/posim-f17f20f/control.csv) gives the original, pre-restoration and reproduced fingerprints. I restricted two temporary servers to Python and repeated the experiment after the repair. The only enabled choices were **No Kernel** and **Python 3 (ipykernel)**. I selected Python and saved without executing a lesson cell. This demonstrates how the change can occur. The files cannot establish which earlier server or save event produced it.

**The missing registration.** The lesson launcher can supply a temporary kernel search location through a process setting named `JUPYTER_PATH`. That setting need not reach a separately launched server. [Jupyter Client 8.10.0, Kernel specs](https://jupyter-client.readthedocs.io/en/stable/kernels.html#kernel-specs) documents the environment directory and extra search locations. Having `posim.exe` on disk is only one prerequisite.

**POSIM-50645410921-2. PASS.** The Windows project environment listed only python3 before registration and both python3 and posim afterward. The [registration record](ports/verification/posim-f17f20f/registration.json) includes the before and after lists. At 15:52 Coordinated Universal Time a read-only request to `/api/kernelspecs` on the running project server returned success code 200 and both names. This check did not close the server or change an open tab.

**Scope of the repair.** Revision `48a670b5a8bdb552a89d42b0d136a42cee2fde6c` supplies the installer. It used `support/c3/kernel.json` as a template and created `.venv/share/jupyter/kernels/posim/kernel.json` locally. It specifies this environment's Python, `.upstream/jupyter` for the interface and `.upstream/target/release/posim.exe` for the calculator. It leaves the Python kernel in place. A repeat succeeded. A test with the system Python stopped as intended. Recreating the environment removes its registration. Run the repair again in a rebuilt environment.

### Verification of all 18 lessons

**POSIM-50645410921-3. PASS.** Both copies switched from Python to posim through the Kernel menu and saved the correct results. The [two menu tests](ports/verification/posim-f17f20f/switch.json) began with the exact Python copies. After the change, lesson 01 returned 14 expected replies and lesson 03 returned 21. Both saved files requested posim.

**POSIM-50645410921-4. PASS.** All 18 Windows lessons ran with posim and returned all 366 expected replies in each of two configurations. The [Windows records](ports/verification/posim-f17f20f/windows.csv) separate two sets of 18 disposable copies. First I supplied a temporary specification like a lesson launcher. Then I removed the extra search settings and launched through `.venv` with the new registration. Each new server offered both kernels. The browser cleared prior results, ran all cells and saved. I checked the active session, the replies and shutdown. The saved files matched the Ubuntu copies byte for byte. The three editions share the calculator.

**Windows reproduction.** Tests used Windows 11 x64 build 26300, Python 3.12.13, JupyterLab 4.7.0, [Windows rustSolveIt](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/tree/266393f94aeae2f2bdc30c1062e0d3b69052a5ae), Node.js 24.13.0 and Chrome 159.0.8154.108 without a visible window. Playwright 1.66.1 controlled the real menus. With those tools and the repaired environment, run from the repository root. The first command installs the locked browser library. The second creates disposable Python copies for the third. The last three each run six lessons. Each invocation has a separate 300-second work limit.

~~~powershell
npm ci --prefix ports/browser
node ports/verification/posim-f17f20f/windows.cjs unavailable
node ports/verification/posim-f17f20f/windows.cjs switch
node ports/verification/posim-f17f20f/windows.cjs rust
node ports/verification/posim-f17f20f/windows.cjs c3
node ports/verification/posim-f17f20f/windows.cjs wolframscript
~~~

The [Windows command log](ports/verification/posim-f17f20f/windows-stages.csv) gives original and replay commands. Append `--temporary` to each edition command to reproduce the earlier temporary setup. Its kernel inventory was not recorded. Check `results.jsonl` under each new folder in `tmp/posim-recheck` for **PASS**. Private working copies and connection details remain local.

**POSIM-50645410921-5. PASS.** All 18 Ubuntu sessions passed with posim, 60 code cells and 366 matching replies. The [Ubuntu run](https://github.com/once-ere/kelvin-wave/actions/runs/50645410921) used `gh workflow run linux-notebooks.yml --ref main` at the input revision. Its 17 [jobs](ports/verification/posim-f17f20f/stages.csv) took at most 275 seconds each. The [first wait](ports/verification/posim-f17f20f/attempts.csv) for Rust lesson 05 to become idle failed. The second attempt passed inside the same deadline. The [phase checks](ports/verification/posim-f17f20f/phases.csv) include save, reopen, running individual cells, restart, rerun and shutdown. Ubuntu 26.04.1 used existing Rust lessons, rebuilt C3 publications and verified Windows Wolfram 15.0.1 publications. A Linux Wolfram rebuild was **BLOCKED**. This was an execution test on prepared machines.

I inspected the six sheets in the evidence folder. The 36 diagrams, 36 graphs and 18 maps matched the displayed files. All 36 eight-second videos finished. The browser reported 3,438 distinct frame times and zero dropped frames. Decoding each movie separately on Windows and Linux gave identical fingerprints for all 3,456 frames.

**Offline check.** With Python 3.14.5 and Pillow 12.2.0, run `python ports/verification/posim-f17f20f/check.py` from the project root. Expect two **PASS** lines. The verifier reads the [saved sessions](ports/verification/posim-f17f20f/sessions.zip), the [claims ledger](ports/verification/posim-f17f20f/claims.csv) and the [file fingerprints](ports/verification/posim-f17f20f/SHA256SUMS). Independent review is pending.

## Linux verification of the 18 JupyterLab notebooks

**20 December 2026.** A notebook holds a lesson and its executable cells. JupyterLab opens the notebook in a browser. The kernel is the program that evaluates the cells. The [Ubuntu run](https://github.com/once-ere/kelvin-wave/actions/runs/50644142155) tested six subjects in each of the Rust, C3 and WolframScript editions using the Linux posim kernel. It started from main at `a25bc4c68bbc3e59df97f4936c9ac708f9a3cb05`. The tested revision was `7f878e41014d221e5c23f7f61d3511f96bfadf6d`. No tracked lesson source was changed for this run.

**Environment.** GitHub supplied x86-64 virtual computers with Ubuntu 26.04.1 LTS and developer tools already installed. A job is an independently timed stage executed by one of these computers. Each job used a fresh copy of the repository. The first began at 15:30:32 and the last finished at 15:37:52 Coordinated Universal Time. This was an execution and rebuild test. A first installation without developer tools was **NOT RUN**. I used clean Git copies for local verification as well, to preserve edits in the working folder. The [software record](ports/verification/linux-staged-7f878e4/software.csv) lists the versions. They included Python 3.14.4, rustc 1.100.1, CMake 4.5.1, C3 0.8.7, FFmpeg 8.0.1-3ubuntu2, JupyterLab 4.7.0, Playwright 1.66.1, and Chromium 161.0.8219.4.

**What changed.** CMake previously rejected the Linux platform. On Linux the official C3 0.8.7 package contains the compiler and standard library without a separate runtime directory. The build now checks the files shipped for each platform. The Linux drawing code asks Fontconfig to locate Liberation Sans Regular and Bold, then verifies the selected filenames. The browser now reports playback interruptions separately from the number of pictures shown. Offline tests initially failed because Windows could not start the default `/bin/bash`. I selected Git Bash with `KELVIN_TEST_BASH`. Ten tests passed and three required the earlier Mac captures. Supplying those captures in a separate copy allowed all 13 tests to pass. The server readiness test also passed.

**Origin of the notebooks.** A publisher constructs a notebook and its associated files. Rust used the published lessons. CMake compiled and linked all six C3 publishers on Linux. Their results went into fresh build folders. A native WolframScript rebuild was **BLOCKED** because the Linux host had no local WolframScript command. The six [licensed Windows Wolfram 15.0.1 builds](ports/verification/wolfram-d1077b4/README.md) supplied those files. No activation was copied. All 18 sessions used Linux. The three editions share a calculator, so agreement is a consistency check.

### Build and execution results

The [claims ledger](ports/verification/linux-staged-7f878e4/claims.csv) gives the four checks, evidence and limits. Independent review is pending. A SHA-256 fingerprint is a 64-digit hexadecimal value computed from a file's bytes.

**LINUX-50644142155-1. PASS.** All 17 jobs finished within their deadlines. The 114 files from the licensed Wolfram build matched their recorded fingerprints. Each job had a 360-second limit from runner start through upload. Its work budget was 300 seconds starting before dependency retrieval. An elapsed-time limit covered the command and its children. The [job record](ports/verification/linux-staged-7f878e4/stages.csv) includes start and end times in Coordinated Universal Time, commands, deadlines and purposes. The longest job took 196 seconds. Cargo reported 25 passing tests. I checked the seven package fingerprints, 13 [executables](ports/verification/linux-staged-7f878e4/binaries.csv) and all 12 lists of [published files](ports/verification/linux-staged-7f878e4/outputs.csv).

**LINUX-50644142155-2. PASS.** All 18 JupyterLab sessions passed with posim. The 60 code cells produced 366 matching replies. The lesson programs passed 177 numerical comparisons. Playwright controlled the visible Chromium browser on a virtual display. The driver verified posim, cleared the output, ran every cell, saved, closed the server, reopened the saved file and checked the answers. It ran a separate practice copy one cell at a time with Shift+Enter, restarted the kernel, ran every cell again and checked shutdown. See the [phase records](ports/verification/linux-staged-7f878e4/phases.csv) and [attempts](ports/verification/linux-staged-7f878e4/attempts.csv). All 18 sessions passed on the first attempt. All 366 replies also matched the earlier Apple silicon run.

### Linux media results

A frame is one picture in a video. A decoder reads the stored pictures in order. A browser notification records the time of a frame observed during playback. Gaps in the notification list and drops reported by the player are different measurements.

**LINUX-50644142155-3. PASS.** All 90 still images and 36 eight-second videos passed the display checks. The independent decoder read 96 frames per video, or 3,456 video frames. The driver checked 36 diagrams, 36 graphs and 18 field maps. In a separate [comparison](ports/verification/linux-staged-7f878e4/screens.csv) I located each 1,000 by 560 pixel picture in its browser capture at the original scale. All 560,000 pixels matched in each case. The driver played each video to its end and captured a still on replay. Each player had to report at least 90 distinct frame times, the first by 100 milliseconds and the last after 7,800 milliseconds. Chromium reported zero dropped frames and 3,438 distinct frame times in total. The browser recorded no waiting, stalls, pauses, seeking or errors during measured playback. Eighteen players reported 96 distinct times. The other eighteen reported 95, omitting only time zero. See [playback times](ports/verification/linux-staged-7f878e4/playback.csv) and [player events](ports/verification/linux-staged-7f878e4/events.csv).

**LINUX-50644142155-4. PASS.** The 18 model checks passed. All 2,364 pictures from the twelve C3 and WolframScript publications passed the comparison with the corresponding project files. The Rust checks require at least 475 matches out of 481 comparison samples and 475 out of 480 samples per profile curve. Each wave movie was checked against its field model at 16,767 positions per frame. The smallest match counts were 479 and 480 respectively. The [worst mean colour error](ports/verification/linux-staged-7f878e4/models.csv) was 1.5461 on a scale from 0 to 255, below the limit of 5.

The [picture comparison](ports/verification/linux-staged-7f878e4/rendered.csv) checks C3 and WolframScript results against the published versions. The largest mean absolute colour difference was 1.971892. Dividing a picture into a 20 by 14 grid and comparing the average colours in corresponding blocks gave a maximum difference of 4. The limits of 6 and 55 allow for font rendering and video compression. Each tested build also had to match its own independently decoded pictures exactly. All 1,182 C3 pictures differed from the earlier Ubuntu 26.04 reference at `66c79bf` and passed both limits. All 1,182 Rust and 1,182 WolframScript pictures matched that reference exactly.

**Visual review.** The columns on each sheet show Rust, C3 and WolframScript in that order. Replay times vary slightly between columns. In [01](ports/verification/linux-staged-7f878e4/01.jpg) the wave amplitude decreases offshore. In [02](ports/verification/linux-staged-7f878e4/02.jpg) the two layer currents have opposite signs. The descending face in [03](ports/verification/linux-staged-7f878e4/03.jpg) steepens while the map shows the pulse moving along the channel. Both branches in [04](ports/verification/linux-staged-7f878e4/04.jpg) have positive slopes at the marked frequency. The two warming scenarios in [05](ports/verification/linux-staged-7f878e4/05.jpg) separate as temperature increases. In [06](ports/verification/linux-staged-7f878e4/06.jpg) both mean currents weaken along the shore. I inspected all 126 views for labels, axes and consistency with the plotted predictions.

**Second decoder check.** Each RGB pixel has red, green and blue intensity values. On the local Windows computer, FFmpeg 8.1.1 decoded the exact movie inputs from the Ubuntu builds and the Rust publication. All 3,456 RGB frame fingerprints matched Linux FFmpeg 8.0.1 with the default processor settings on both machines. The [video record](ports/verification/linux-staged-7f878e4/cross-decode.csv) gives the fingerprint of each movie and of the sequence of 96 frame fingerprints. To reproduce the latter, concatenate the 96 binary SHA-256 values in display order, then calculate SHA-256 on those bytes.

### Reproduce the Linux checks

Start at the root of a clean checkout that contains the [Linux evidence](ports/verification/linux-staged-7f878e4/sessions.zip). The archive contains the 18 browser reports and 36 saved copies. On Ubuntu with Python 3.11 or later and its virtual environment package installed, use a new folder for the temporary environment. The following commands check the saved evidence. A mismatch stops the verifier. A successful run prints `PASS 17 job records`.

~~~bash
python3 -m venv tmp/linux-evidence-env
. tmp/linux-evidence-env/bin/activate
python3 -m pip install Pillow
python3 ports/verification/linux-staged-7f878e4/check.py
deactivate
~~~

The full archive has a 14-day retention setting. I verified its [fingerprint](ports/verification/linux-staged-7f878e4/archive.sha256) and all 454 internal records after download. While it is available, use the GitHub command-line tool, called `gh`, in a checkout of this repository. Choose a new destination. Expect `evidence.zip: OK`.

~~~bash
gh run download 50644142155 -n archive -D tmp/linux-50644142155
(cd tmp/linux-50644142155 && sha256sum -c archive.sha256)
~~~

To decode one movie, replace `INPUT` with its quoted path. Use the published Rust files or the corresponding files under `rebuilt` in the extracted evidence for C3 and WolframScript. Enter these lines in Bash. In PowerShell, remove the backslash and join the lines with a space. Expect 96 frame records.

~~~bash
ffmpeg -nostdin -v error -xerror -threads 1 -filter_threads 1 -i INPUT \
    -map 0:v:0 -pix_fmt rgb24 -fps_mode passthrough -threads 1 -f framehash -hash sha256 -
~~~

The original launch command was `gh workflow run linux-notebooks.yml --ref main`. It requires permission to start a GitHub Actions run. Check `git ls-remote origin refs/heads/main` before any authorized repeat. A later revision requires its own evidence. The [workflow](https://github.com/once-ere/kelvin-wave/blob/7f878e41014d221e5c23f7f61d3511f96bfadf6d/.github/workflows/linux-notebooks.yml) calls the [shared stage script](https://github.com/once-ere/kelvin-wave/blob/7f878e41014d221e5c23f7f61d3511f96bfadf6d/ports/m5-mac/bounded.sh). It selects [rustSolveIt for Linux](https://github.com/once-ere/rustSolveIt_linux_SUNDIALS_7_8_0/tree/c5eb83d9e27a7b3c7fc98823a87686e001121b2c), runs Cargo with locked dependencies, uses CMake for each C3 program and launches two notebooks per browser job with a separate server for each session. The final job checks the files and records before accepting the archive.

I used Python 3.14.5 and Mistune 3.1.4 on Windows for the Markdown conversion and MiKTeX for the PDF. To compile the corresponding LaTeX source, run `pdflatex -interaction=nonstopmode -halt-on-error PROVENANCE.tex` twice from the root. Compare the printed commands with the Markdown and inspect all pages. The historical entries below retain their original scope.

## Apple silicon verification after the 50631782558 handoff

**20 December 2026.** This entry follows [the stopped run](ports/verification/mac-source-6679fd8/HANDOFF-MAC-50631782558.md). Its original failure remains in the record. The replacement test used GitHub virtual Macs with developer tools already installed. A notebook is the lesson document. Its kernel is the program that evaluates its code. A publisher creates that document and its media before the lesson opens.

**Scope.** JupyterLab is the application that opens notebooks in a web browser. Each of the six lessons has Rust, C3 and WolframScript editions. The task was to execute all six lessons in each of three editions in JupyterLab. The Mac version of the posim kernel evaluated all three. They share a calculator, so agreement between editions measures consistency. A first installation in a new M5 guest remains **NOT RUN**. A Mac rebuild of the Wolfram Language sources remains **BLOCKED**. The engine job found no local WolframScript command. The six [publications generated on Windows with licensed Wolfram 15.0.1](ports/verification/wolfram-d1077b4/README.md) supplied the WolframScript files. All notebook sessions ran on macOS. No activation files were copied.

### Earlier failure and correction

The test driver is the program that operates Chromium, the web browser. It reads the connection details that Jupyter saves in a temporary runtime file. A job runs one command sequence on a virtual Mac. The runner is the computer assigned to that job.

[Run 50640072736](https://github.com/once-ere/kelvin-wave/actions/runs/50640072736) at `83f8d162b8b084b1b77e24a1d54097454dde8369` ended in **FAIL**. The job `bash ports/m5-mac/bounded.sh c3-56` tested the climate and fjord lessons. It started at 14:58:40 and ended at 15:01:02 Coordinated Universal Time (UTC), after 142 seconds. C3 lesson 05 matched 21 replies, displayed five stills and played both videos. Chromium reported `ERR_CONNECTION_REFUSED` when reopening the saved notebook. Lesson 06 in that job and the combined archive were **NOT RUN**. The other 16 sessions completed. Their [job history](ports/verification/mac-staged-8ff7550/earlier-jobs.csv) is separate from the results below.

The original driver opened a page as soon as it read this file. That file alone cannot establish that the server already accepts requests. The corrected driver waits up to 15 seconds for the local Jupyter version response before navigation. The probe sends no launch credential and follows no redirects. A regression test requires a closed port and an incomplete reply to fail the readiness check before a valid reply passes. The connection refusal left the exact cause uncertain.

### Results for revision 8ff7550

The tested commit was `8ff7550e6c93f72ab2b7e8958b3e68289716950f`. The [corrected run](https://github.com/once-ere/kelvin-wave/actions/runs/50641168354) used macOS 15.8.3 on Apple silicon. Tools included Python 3.13.18, rustc 1.100.1, CMake 4.5.1, C3 0.8.7, FFmpeg 9.1, JupyterLab 4.7.0, Playwright 1.66.1, and Chromium 161.0.8219.4. The [software record](ports/verification/mac-staged-8ff7550/software.csv) gives the versions per session. A SHA-256 fingerprint is a 64-digit hexadecimal value calculated from a file's bytes. The [publication records](ports/verification/mac-staged-8ff7550/outputs.csv) include the six C3 executables, twelve lists of fingerprints and 216 listed products. The [claims ledger](ports/verification/mac-staged-8ff7550/claims.csv) identifies the evidence for the checks below. Independent review is pending.

**MAC5064-1. PASS.** All 17 jobs finished within their deadlines. The 114 files from the licensed Wolfram build matched their recorded fingerprints. The first job began at 15:03:10 UTC and the last ended at 15:20:59 UTC. The [job record](ports/verification/mac-staged-8ff7550/stages.csv) lists commands, purposes, UTC start and finish times and deadlines. Each job had 360 seconds from runner start, including checkout and upload. The command had a separate 300-second budget starting before dependency retrieval. Queue time preceded runner start. Scripts use process-group termination and a six-minute job limit. The longest job took 296 seconds. Cargo reported 25 passing tests. The [binary record](ports/verification/mac-staged-8ff7550/binaries.csv) covers the calculator, six Rust lesson programs and six C3 publishers.

**MAC5064-2. PASS.** All 18 JupyterLab sessions passed with posim. The 60 code cells produced 366 matching replies. The lesson programs passed 177 numerical comparisons. Playwright controlled visible Chromium windows. The driver cleared old output, used Run All Cells, saved, shut down, reopened the same file and checked its saved answers. In a practice copy it ran each cell with Shift+Enter, restarted the kernel and reran all cells. It checked both shutdowns. In particular, the corrected C3 05 session matched 21 replies after reopening and C3 06 matched 33. The [phase record](ports/verification/mac-staged-8ff7550/phases.csv) distinguishes these steps. All 18 sessions passed on the first attempt.

**MAC5064-3. PASS.** A frame is one picture in a video. A decoder reads the stored pictures in order. All 90 still images and 36 eight-second videos passed the display checks. The independent decoder read 96 frames per video, or 3,456 video frames. For each of the 36 diagrams, 36 graphs and 18 field maps, the displayed pixels matched the file. The browser played each video to its end and captured an image on replay. Chromium reported 3 dropped frames in 2 players and 3,435 distinct frame times in total. One drop occurred in the C3 profile video for lesson 03 and two in the WolframScript wave video for lesson 01. The cause of these drops is unknown. A frame notification records a browser observation. The separate FFmpeg check decoded every stored frame, including times without a notification. The acceptance rule required at least 90 distinct times per video, the first by 100 milliseconds and the last after 7,800 milliseconds. [Playback](ports/verification/mac-staged-8ff7550/playback.csv) gives times, missing notifications and drops. The driver records incomplete playbacks and any repeated attempts. It does not log every brief buffering event.

**MAC5064-4. PASS.** The 18 model checks passed. All 2,364 pictures from the twelve C3 and WolframScript publications passed the comparison with the corresponding project files. Each curve must match at least 475 of 481 samples on the comparison graph or 475 of 480 on each profile. The lowest counts were 479 and 480, respectively. The Rust programs sample 16,767 field sites in each frame. The worst mean colour error was 2.084 on a 0 to 255 scale, below 5. The [picture comparison](ports/verification/mac-staged-8ff7550/rendered.csv) checks the C3 and WolframScript images against their published counterparts. The largest mean absolute colour difference was 1.541791 and the largest difference between corresponding block averages was 5 on a 20 by 14 grid. The limits of 6 and 55 allow for font and compression differences. All 1,182 C3 pictures differed in at least one byte from the earlier Mac reference at `122acc8`. The new C3 pictures matched the independently decoded new builds exactly and met both comparison limits. All Rust and WolframScript pictures matched that earlier reference exactly. The [measurements](ports/verification/mac-staged-8ff7550/models.csv) test predicted curve positions and field colours separately. Rust used the earlier Apple silicon picture reference. Each comparison sheet shows the seven browser views for Rust, C3 and WolframScript side by side. See [01](ports/verification/mac-staged-8ff7550/01.jpg), [02](ports/verification/mac-staged-8ff7550/02.jpg), [03](ports/verification/mac-staged-8ff7550/03.jpg), [04](ports/verification/mac-staged-8ff7550/04.jpg), [05](ports/verification/mac-staged-8ff7550/05.jpg) and [06](ports/verification/mac-staged-8ff7550/06.jpg).

### What the pictures show

I reviewed all 126 views on the six sheets for labels, direction, axes and agreement with the models. Lesson 01 shows the shoreward concentration of the crest. In 02 the upper and lower currents have opposite signs. Lesson 03 shows the steeper descending face and a travelling pulse. In 04 both dispersion curves have positive slopes at the labelled frequency. Lesson 05 separates the two temperature responses. In 06 both mean currents weaken with distance. Different replay times can place a crest at different positions across a row. The [screen comparison](ports/verification/mac-staged-8ff7550/screens.csv) tested both possible vertical positions in each 1,000 by 561 pixel capture. All 560,000 pixels of each original image matched without scaling.

**Additional decoder check.** The three channels of an RGB pixel give its red, green and blue intensities. On Windows, FFmpeg 8.1.1 with default processor settings produced different RGB fingerprints from Mac FFmpeg 9.1 for all 3,456 frames. Holding the input and Windows decoder fixed and adding `-cpuflags 0` disabled processor-specific optimizations and reproduced all 3,456 Mac fingerprints. Both Windows runs also matched all 1,152 corresponding C3 frames between the two builds despite different movie file fingerprints. The [cross-check](ports/verification/mac-staged-8ff7550/cross-decode.csv) records both comparisons. For each column summarizing a movie, hash the 96 binary SHA-256 digests in display order as one byte sequence. To repeat, use the source path for a Rust movie or the matching file under `rebuilt` in the extracted evidence for the other editions. In a Bash shell, replace `INPUT` with the quoted path. Run once as printed and once with `-cpuflags 0` just after `INPUT`. In PowerShell, join the two lines with a space and omit the final backslash on the first line.

~~~bash
ffmpeg -nostdin -v error -xerror -threads 1 -filter_threads 1 -i INPUT \
    -map 0:v:0 -pix_fmt rgb24 -fps_mode passthrough -threads 1 -f framehash -hash sha256 -
~~~

### Reproduction and retained evidence

Start at the repository root on the evidence commit or a later copy with the same lesson files. Use Python 3.11 or newer. Pillow is the image library required by the report reader. If Pillow is missing, create a separate environment in a new directory using the following macOS commands. This keeps the installation separate from your other projects.

~~~bash
python3 -m venv tmp/mac-evidence-env
. tmp/mac-evidence-env/bin/activate
python3 -m pip install Pillow
~~~

Run the following read-only check. It verifies the evidence using the stored sessions, without a GitHub login or a new browser run. The expected line begins with `PASS 17 job records`. A mismatch stops the check.

~~~bash
python3 ports/verification/mac-staged-8ff7550/check.py
~~~

If you created the separate environment, type `deactivate` after the check. The [retained ZIP file](ports/verification/mac-staged-8ff7550/sessions.zip) contains 18 browser reports and 36 saved notebooks. The larger workflow archive has a 14-day retention setting. Its [fingerprint](ports/verification/mac-staged-8ff7550/archive.sha256) and all 454 internal records were checked again after download. To retrieve that archive during retention, use the GitHub command-line tool, called `gh`, from a checkout of this repository. Use a new destination folder. The last command must report `evidence.zip: OK` on macOS.

~~~bash
gh run download 50641168354 -n archive -D tmp/mac-50641168354
(cd tmp/mac-50641168354 && shasum -a 256 -c archive.sha256)
~~~

From the repository root, run `node --test ports/browser/readiness.test.cjs` with Node.js 22 or newer to check the startup correction. Expect one passing test. The original launch command was `gh workflow run mac-notebooks.yml --ref main`. It requests the version then at the tip of main. Before any authorized repeat, use `git ls-remote origin refs/heads/main` to identify the version that would run. A later revision needs a new record. The [workflow](https://github.com/once-ere/kelvin-wave/blob/8ff7550e6c93f72ab2b7e8958b3e68289716950f/.github/workflows/mac-notebooks.yml) invokes [the bounded script](https://github.com/once-ere/kelvin-wave/blob/8ff7550e6c93f72ab2b7e8958b3e68289716950f/ports/m5-mac/bounded.sh) on GitHub Macs with the build tools installed. It uses [rustSolveIt for Apple silicon](https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0/tree/f656982a9eed262f5d99a7dba1753f3f19171f87) and Cargo with locked dependencies. CMake configures and builds each C3 target. Each browser tests two lessons of one edition. The archive job checks the revision, binaries, saved replies, images and decoded frames before accepting the combined evidence.

On Windows I used Python 3.14.5 with Mistune 3.1.4 to parse the Markdown and MiKTeX to compile the corresponding LaTeX twice. Run `pdflatex -interaction=nonstopmode -halt-on-error PROVENANCE.tex` twice from the repository root. Check the resulting text against the Markdown and inspect each page. This entry preserves the earlier records below.

## Adoption of the Kelvin-wave hard rules

**Effective 20 December 2026.** The owner approved the 40 rules in `create_rules/HARD-RULES-proposed.md` at commit `e54c46e6dd6c4ce3389cdfd752b2f074ce84ca96`. The active editions are `HARD-RULES.md`, `HARD-RULES.tex` and `HARD-RULES.pdf` in the repository root. They apply to the six lessons and their supporting software. The adoption changes the title and opening decision notice only. The text from A1 through J3, including the response to a timeout, is unchanged. The proposal, the original templates and earlier verification results retain their historical status.

**Execution record.** Work began at 14:43:54 UTC on 20 December 2026 with a 360-second deadline of 14:49:54 UTC. The local Windows working copy was on `main`, clean at the commit above. The commands `git rev-parse --show-toplevel`, `git remote get-url origin`, `git status --short --branch` and `git rev-parse HEAD` identified the checkout and the destination `https://github.com/once-ere/kelvin-wave.git`. The owner requested a single publication to main. No recurring process is required.

**Reproduction.** In the repository root, compare the approved and active Markdown and LaTeX files. Replace the title and decision notice with the adoption wording. Keep every numbered paragraph and the timeout response unchanged. Run each of the following commands twice with MiKTeX 26.5, using pdfTeX 1.40.29. This build directed temporary files to `tmp/pdfs/adoption` and copied the completed documents to the root.

~~~powershell
pdflatex -interaction=nonstopmode -halt-on-error -file-line-error HARD-RULES.tex
pdflatex -interaction=nonstopmode -halt-on-error -file-line-error PROVENANCE.tex
~~~

**Checks.** I used Python to compare the source files to the approved Git objects, then compared the full rule text after the opening notice in both formats. The six-page rules PDF contains all 40 identifiers in order. I used text extraction and page rendering to check the compiled documents. The historical record below is preserved in the master Markdown. I used Mistune 3.1.4 to parse headings, paragraphs, equations, links, lists, tables and code for the corresponding LaTeX edition. The printed record retains the earlier results, including failures. This was document verification. Independent review is pending. No notebook or scientific computation was rerun for this adoption.

**File checks.** A SHA-256 fingerprint identifies the bytes of a file. From the root use `Get-FileHash -Algorithm SHA256 HARD-RULES.*` in PowerShell. A subsequent compilation can change PDF metadata, so compare the text and the original recorded files separately.

| Document | SHA-256 fingerprint |
| --- | --- |
| Approved Markdown | `b019004ca5b62708901cf38ce51f47eb86ffd707996e6e6dc14cfeac019b2252` |
| Active Markdown | `6bfe0d01fc2d859505c6eac2b6b695c7fa0c5a25f342a8605362f6f8eb7a4b3a` |
| Active LaTeX | `97d2e0f4de8659777cb223225e53e2caae5d3f16f67d03963201b6182244d5b3` |
| Active PDF | `7a016e857bb1929dd83252636b95cda6b57a6fa96b9fea73fc24b59341106c61` |

## A5 failure on the Apple silicon source rehearsal

**FAIL.** On 20 December 2026 the [hosted Mac run](https://github.com/once-ere/kelvin-wave/actions/runs/50631782558/job/156231986809) at [6679fd8](https://github.com/once-ere/kelvin-wave/tree/6679fd85516d33f383b0634d685718420b60aa60) exceeded the 360-second limit. The workflow started at 13:33:04 UTC. The installation and test step ran from 13:33:09 to 14:06:53 UTC, 2,024 seconds. The original job timeout was 90 minutes. When the six-minute rule was supplied, I requested cancellation and stopped the watcher. GitHub recorded the workflow as completed with conclusion `cancelled` at 14:06:59 UTC. The archive count was zero. I did not restart the run.

These were the dispatch, monitoring and cancellation commands. The first starts the complete installation and browser test, the second observes progress and the third stops that run.

~~~bash
gh workflow run macos-reinstall.yml --ref main -f suite=guest-script
gh run watch 50631782558 --interval 80 --exit-status --compact
gh run cancel 50631782558 --repo once-ere/kelvin-wave
~~~

The over-limit step ran the following command in the temporary Mac's clean shell. It installs the tools, builds the Rust calculator and six C3 projects, verifies six licensed Windows WolframScript rebuilds on the Mac, and exercises the newly generated publications in JupyterLab. Its purpose is to detect build, execution, media and persistence errors that testing the original files would miss.

~~~bash
/bin/bash "$TMPDIR/install.sh" --rehearsal
~~~

The [per-notebook record](ports/verification/mac-source-6679fd8/sessions.csv) shows 13 completed browser checks, one interruption and four unstarted notebooks. The [selected log lines](ports/verification/mac-source-6679fd8/events.txt) and [named A5 handoff](ports/verification/mac-source-6679fd8/HANDOFF-MAC-50631782558.md) preserve the evidence and remaining work. The [Windows source test](ports/verification/wolfram-d1077b4/README.md) used local Wolfram 15.0.1. The [separate Apple silicon compiler test](https://github.com/once-ere/kelvin-wave/actions/runs/50631089667) passed. The hosted Mac had no activated Wolfram kernel. The [guest installation](ports/m5-mac/AUTOMATIC.md) requires local activation to run the twelve publishers from source. A new M5 guest, native Mac Wolfram publishing and all 18 browser results in one run remain unverified.

## Automatic installation and verification in an Apple silicon guest

**20 December 2026, Coordinated Universal Time.** The [guest procedure](ports/m5-mac/AUTOMATIC.md) starts with the standard macOS shell and requires no previous developer installation. The [rehearsal at 122acc8](ports/verification/mac-script-122acc8/README.md) ran on a disposable GitHub virtual Mac that originally had Xcode installed. It tested reinstallation, compilation, JupyterLab execution and evidence collection. A new guest on an M5 and Apple’s interactive installation dialog remain untested.

All [18 notebook runs](ports/verification/mac-script-122acc8/sessions.csv) completed on their first attempts. The 366 replies, 90 still images and 3,456 video frames matched the earlier Mac results. All 36 videos ran for eight seconds. Chromium [reported two dropped frames](ports/verification/mac-script-122acc8/playback.csv) in the C3 profile movie for lesson 05. Independent decoding verified both pictures. The local archive passed readback of all 202 files listed in its manifest. Nine offline tests covered the evidence, simulated starting conditions, interruption and recovery, and the optional summary publication using simulated GitHub responses.

## First installations on Ubuntu and a separate Apple silicon reinstallation

**20 December 2026, Coordinated Universal Time.** The [installation report](ports/verification/first-install-66c79bf/README.md) covers [revision 66c79bf](https://github.com/once-ere/kelvin-wave/tree/66c79bf072dd286531bae42ead48e8ae45eb844a). Two new Ubuntu Minimal guests passed 33 starting checks each. Their [24.04](ports/verification/first-install-66c79bf/ubuntu-24.04/before.tsv) and [26.04](ports/verification/first-install-66c79bf/ubuntu-26.04/before.tsv) inventories were recorded before installing developer tools. Each guest built its own rustSolveIt calculator and six Rust lesson programs, then ran all 18 published notebooks through JupyterLab with Playwright. All 732 replies, 180 still images and 72 video playbacks passed. The test used the existing published C3 and WolframScript files.

**The macOS first installation remains unverified.** The [starting Mac inventory](ports/verification/first-install-66c79bf/macos-15/initial.txt) shows Xcode 16.4. On that temporary machine, the separate reinstallation passed all 18 notebooks, 90 still images and 36 videos. The [Mac guest guide](ports/m5-mac/README.md) and [worksheet](ports/m5-mac/RECORD.md) now cover all 18 notebooks from the first inspection onward.

The extended test reads each directory and program from the user guide, verifies a new execution after saving, rechecks the media and reopens the saved notebook. The [54 attempts](ports/verification/first-install-66c79bf/attempts.csv) all succeeded without retries. The [10,638 decoded pictures](ports/verification/first-install-66c79bf/decoded.csv) matched the earlier run on their respective systems.

## Apple silicon and Ubuntu JupyterLab verification

**20 December 2026, Coordinated Universal Time.** The [native test report](ports/verification/native-9dce15e/README.md) covers [revision 9dce15e](https://github.com/once-ere/kelvin-wave/tree/9dce15e6c15e5a0a0c2c4f109d3f18c77dabb0ec) on GitHub's macOS 15 Apple silicon, Ubuntu 24.04 and Ubuntu 26.04 computers. All three systems built their own rustSolveIt calculator and six Rust programs. Each ran the six Rust notebooks and the twelve published C3 and WolframScript notebooks with posim. The C3 and WolframScript publishers were last rebuilt on the licensed Windows workstation described below.

The [54 JupyterLab tests](ports/verification/native-9dce15e/sessions.csv) included clearing outputs, running the calculations, saving, reopening, executing individual cells and restarting the kernel. All [1,098 replies](ports/verification/native-9dce15e/replies.csv) matched the Windows records. The [media results](ports/verification/native-9dce15e/media.csv) cover 270 still images and 108 video playbacks. All 10,368 encoded video frames decoded. A [controlled comparison](ports/verification/native-9dce15e/conversion.csv) reproduced the small Mac colour differences using identical uncompressed video data. The report preserves four earlier attempts and explains the corrected macOS directory comparison, the longer startup timeout and changes to the handling of temporary notebooks and kernel connections during shutdown.

## Local Windows 11 rebuild with licensed Wolfram 15.0.1

**19 December 2026.** The [report and reproduction commands](support/verification/host-41a06ee/README.md) cover the [tested revision 41a06ee](https://github.com/once-ere/kelvin-wave/commit/41a06eebe16005176b0215d8ed9a2fda0b34972c). All six WolframScript projects regenerated their notebooks, calculations, diagrams, graphs and videos from source with the licensed local engine. Cargo built the six Rust projects and passed 25 tests. CMake compiled and linked all six C3 projects. The runs reused the local Python installation and rustSolveIt calculator.

The [18 browser records](support/verification/host-41a06ee/runs.csv) cover execution, saving, reopening, individual cell execution and a kernel restart in JupyterLab. The 366 replies included 177 numerical answers that agreed with the printed desktop manual. The [attempt history](support/verification/host-41a06ee/attempts.csv) preserves incomplete playback observations separately from completed tests. All [90 still images and 36 videos](support/verification/host-41a06ee/media.csv) were checked in Chrome. The [decoded comparisons](support/verification/host-41a06ee/decoded.csv) show that all 3,546 pictures matched the publication. The only differences in the 24 regenerated video files were track identifiers and their references.

The verification tools now compare the Windows desktop Rust answer pages, check all printed video paths, reopen local notebooks and compare every decoded picture. These changes leave the published course materials intact.

## Fresh Windows 11 Sandbox after the six lessons were reorganized

**19 December 2026.** The [test report and reproduction procedure](support/verification/sandbox-8825fd5/README.md) cover commit [8825fd5](https://github.com/once-ere/kelvin-wave/commit/8825fd5f77bab6d2f66c63b07401cef57b206b8d). One new Windows 11 guest started without the [checked developer tools](support/verification/sandbox-8825fd5/baseline.csv). The [command record](support/verification/sandbox-8825fd5/commands.csv) distinguishes the 3,300 PowerShell lines on pages 110–175 and 262–417, including shared prerequisites and the unused alternative FFmpeg installation. Six Rust and six C3 lessons built inside the guest. The other six used the supplied WolframScript publications. This procedure does not rebuild them with a licensed Wolfram installation.

All [18 JupyterLab runs](support/verification/sandbox-8825fd5/runs.csv) used posim in Edge under browser automation. All 366 replies matched, including 177 numerical answers at the precision printed in the manual. The [media records](support/verification/sandbox-8825fd5/media.csv) cover 90 stills and 36 complete video playbacks. All [3,546 decoded pictures](support/verification/sandbox-8825fd5/decoded.csv) matched the published pixels. The [repeat results](support/verification/sandbox-8825fd5/repeats.csv) cover two new downloads after errors in the test recorder and Windows PowerShell text capture. The corrections affect the verification tools. The lessons and manual remain unchanged.

## Six lessons, each with Rust, C3 and WolframScript

**19 December 2026, local Windows 11.** The [lesson index](README.md#choose-a-lesson-and-language) links to all 18 notebooks. Each numbered folder contains three language folders with their source, calculations, reports, images and videos. Shared programs remain under [support](support/). The [stand-alone manual](instructions.md) and [417-page PDF](instructions.pdf) use the new paths. The [CMake and WolframScript guide](C3-WOLFRAM.md) distinguishes the published files from editable build copies.

The [verification report and reproduction commands](support/verification/layout-985f3d9/README.md) identify the revisions, installed programs, corrections and test limits. All 18 [JupyterLab sessions](support/verification/layout-985f3d9/sessions.csv) used the posim kernel. The 60 code cells returned 366 matching replies. The [126 media records](support/verification/layout-985f3d9/media.csv) and [numerical checks](support/verification/layout-985f3d9/model-checks.csv) cover 90 still images and 36 videos. Three C3 playbacks required a repeat. The final runs met the original criteria. This test used an installed Windows development environment.

Previous measurements and Git revisions below describe their own dates. Where a file has moved, current instructions and navigation links use the new path. Historical data files retain their original identifiers.

## New Windows 11 Sandbox test of pages 261–417

On 19 December 2026 I started a new Windows 11 Enterprise Sandbox without the developer tools listed in the [initial inventory](support/verification/sandbox-5cd91c3/baseline.csv). All twelve guest checkouts used [5cd91c3](https://github.com/once-ere/kelvin-wave/tree/5cd91c3df7b0c1921e4283df67fbb145af46329a) directly. Each built its own posim calculator. CMake compiled and linked all six C3 projects. As page 261 specifies, the other six procedures used WolframScript publications from the repository. The guest ran their notebook calculations with posim. There was no guest Wolfram installation or activation.

The [report](support/verification/sandbox-5cd91c3/README.md) includes the [2,328 printed command lines](support/verification/sandbox-5cd91c3/commands.csv), [twelve interactive runs](support/verification/sandbox-5cd91c3/runs.csv), [118 numerical answers](support/verification/sandbox-5cd91c3/answers.csv), six sheets of browser captures, [playback records](support/verification/sandbox-5cd91c3/playback.csv) and [decoded picture fingerprints](support/verification/sandbox-5cd91c3/decoded.csv). It distinguishes the one shared installation from the individual commands and the unused WinGet alternative. All 244 replies, 60 images and 24 videos passed. No tracked lesson notebook changed.

The report also records a host Defender warning on an automation command line, the separate file scans, additional test-only folder mappings and the correction to Windows PowerShell process monitoring. I left Defender enabled. The test program now verifies the first launch from the student's setup session and checks that a new PowerShell process can reopen the saved lesson using the final page's instructions.

## Twelve notebooks in a clean Windows 11 Sandbox

On 19 December 2026 I started with a Windows 11 Enterprise guest in which all 22 tested developer commands were absent. I used one installation for twelve new project checkouts. The [test report](support/verification/sandbox-be9a162/README.md) records the [starting inventory](support/verification/sandbox-be9a162/baseline.csv), [manual commands](support/verification/sandbox-be9a162/commands.csv), software versions, failures, corrections, browser captures and [frame measurements](support/verification/sandbox-be9a162/scientific.csv). The revised [PDF](instructions.pdf) has twelve complete Sandbox procedures on pages 262–417.

The first builds exposed a C3 library discovery error. [The CMake correction](https://github.com/once-ere/kelvin-wave/commit/fc884edc7671da8d09527fd0c15a6c2879221ffa) let the guest use the installed Microsoft libraries. All six C3 projects compiled and linked. No guest Wolfram activation was available. Licensed WolframScript 15.0.1 on the physical computer generated the [six publications](support/windows/published/README.md). The guest executed all twelve notebooks with posim in JupyterLab and checked their media. This test does not establish that WolframScript can be installed or activated in the guest.

All [244 replies](support/verification/sandbox-be9a162/runs.csv), [118 numerical answers](support/verification/sandbox-be9a162/answers.csv), 60 still images and 24 videos passed. A separate checkout of [168ae33](https://github.com/once-ere/kelvin-wave/tree/168ae333e236b7353917892c2d3338cacff7088a) in the same guest [verified the saved results again](support/verification/sandbox-be9a162/recheck.csv). No tracked notebook was changed.

## Twelve Windows lessons tested from the printed manual

On 19 December 2026 I tested the twelve C3 and WolframScript procedures on pages 176–260 in new local checkouts on an existing Windows 11 development computer. I executed 654 printed PowerShell lines and followed the explicit skip instructions for 24 Python and FFmpeg installer lines. All six C3 lessons compiled and linked through CMake. All twelve notebooks ran in JupyterLab with posim, saved and reopened successfully. The separate Shift+Enter and kernel restart checks also passed.

The [test report](support/verification/pdf-4456034/README.md) records the original failures, the Wolfram process reader correction and the revised PDF launch instructions. It includes the [line-by-line record](support/verification/pdf-4456034/commands.csv), [saved results](support/verification/pdf-4456034/runs.csv), [118 printed answers](support/verification/pdf-4456034/numbers.csv), browser captures and [media measurements](support/verification/pdf-4456034/media.csv). All 244 replies, 60 still images and 24 videos passed. Every generated video frame was decoded and checked.

## Notebook 01 restored and six original JupyterLab runs verified

On 19 December 2026 I restored the local `01-shallow-water/rust/lesson.ipynb` from GitHub `main` at `cb9bb6b`. The local copy had selected Python for posim instructions. All six original notebooks now match their published file digests. No change to the published lesson files was necessary.

The [verification report](support/verification/posim-cb9bb6b/README.md) contains screenshots, file digests, results and repeatable commands. In a separate checkout, the [Windows browser test](ports/browser/windows-projects.cjs) operated the JupyterLab menus in visible Chrome. It cleared all saved outputs and confirmed the live posim kernel for each session. All 20 code cells produced the 122 expected replies, all 59 numerical comparisons passed and all six servers shut down cleanly. The 25 lesson tests and eight shared Rust tests passed. The browser displayed 30 matching images and played all 12 movies to the end.

## CMake builds and language instructions on Windows

On 19 December 2026 I tested all 16 C3 ports through CMake script mode and separate CMake configuration and Ninja builds. All four additional Windows lab programs now use CMake and passed CTest. The [build report](support/verification/cmake-windows/README.md) records the two local test copies, 104 C3 and WolframScript command results, both Sandbox packages, twelve JupyterLab launcher checks, the correction for spaces in WolframScript paths and the independent check of the local Notebook 01 kernel.

Page 176 of the [updated manual](instructions.pdf) indexes twelve new procedures. I checked the 678 new command lines against the Markdown and LaTeX sources and tested the project commands using the installed tools. The [Windows lab guide](windows-build-lab/Guide.pdf) now preserves straight quotes in PowerShell commands. Its Python, C3 and Wolfram Language converters produced identical LaTeX.

## Twelve interactive JupyterLab runs on Windows

On 19 December 2026 I followed the instructions for all six C3 and six WolframScript lessons at `4847bf0` in a separate local checkout. I used the installed Windows tools. The publishers generate notebooks that run calculations with the posim kernel. A browser test operated the JupyterLab menus and video players in visible Chrome. After clearing and saving all the old outputs, I ran all 40 code cells. The 244 new replies matched the references. All twelve servers shut down cleanly.

The [interactive test record](support/verification/interactive-4847bf0/README.md) includes screenshots, measurements, reproduction commands and the limits of browser timing reports. All 60 displayed images matched the local files pixel for pixel. All 24 videos played for eight seconds. Chrome reported zero dropped frames and omitted some frame notifications. Separate decoding and numerical checks covered all 2,304 frames.

A normal JupyterLab save changed the way the notebook stored text. The [corrected verifier](support/verification/c3-wolfram/Verify.cmake) accepted all twelve saves and verified the complete set of 216 files and two guide conversions. [Ten regression checks](support/verification/c3-wolfram/TestSaves.cmake) distinguish formatting changes from altered answers, missing output, edited code and the wrong kernel.

## Initial tests of the C3 and Wolfram Language ports on local Windows

On 19 December 2026 I built and tested [16 C3 projects and 16 WolframScript projects](C3-WOLFRAM.md) against the original inputs at `1b6c13a`. The [test record](support/verification/c3-wolfram/README.md) identifies the local tools, separate notebook inputs, numerical criteria, frame checks and Sandbox packaging test. It includes a [register of 216 generated files](support/verification/c3-wolfram/outputs.sha256) and repeatable CMake checks for the lesson publications and calculator reports. The notebook execution tests used Jupyter's local posim kernel. The JupyterLab checks used the server interface with browser opening disabled.

## Clean Windows 11 Sandbox test of the PDF

On 19 December 2026 I tested the [Windows procedures at `a611084`](https://github.com/once-ere/kelvin-wave/tree/a61108432de23ba0766674b247f8486e17f66236) in Windows Sandbox. The first guest exposed missing Microsoft Store, App Installer, WinGet and Python support. The second empty guest completed the corrected installation with Microsoft Build Tools and separately installed Windows SDK libraries. The [test report](support/verification/sandbox-a611084/README.md) distinguishes the two guests, command execution, automation, installation order and checks that were limited to syntax or layout.

The [PDF](instructions.pdf) now has a **Sandbox** column on page 1. Pages 110–175 contain six independent procedures including the Python package registration, both tested FFmpeg installation options, compiler and linker configuration, expected outputs and reopening inside the guest. The [Markdown](instructions.md) and [LaTeX](instructions.tex) contain the same commands. The original Windows, Apple silicon and Ubuntu page ranges are unchanged.

[All 25 Cargo tests](support/verification/sandbox-a611084/builds.csv) passed. [All six notebooks](support/verification/sandbox-a611084/notebooks.csv) ran in JupyterLab with the live posim kernel in Microsoft Edge, reproduced 122 replies, passed 59 distinct numerical comparisons and reopened successfully. The [media record](support/verification/sandbox-a611084/media.csv) covers 30 still images and 12 complete eight-second playbacks. The [model checks](support/verification/sandbox-a611084/samples.csv) cover all 1,152 decoded video frames. The [command record](support/verification/sandbox-a611084/commands.csv) maps each of the original 276 printed Windows command lines to the corresponding pages and records the shared installation separately. No tracked lesson files were changed for this test.

## Earlier standalone installation manuals and notebook tests

On 19 December 2026 [revision `5b13d40`](https://github.com/once-ere/kelvin-wave/commit/5b13d40f541c33c83bab2f071f38346abd2cc318) added the [Markdown manual](instructions.md), [LaTeX source](instructions.tex) and [printable manual](instructions.pdf). The six tracked notebooks each have a complete six-page procedure for Windows 11, Apple silicon macOS and Ubuntu Linux. The manuals contain all 18 procedures in full. The repository's Rust calculator ZIP contains no other notebooks. No lesson, notebook, calculator or media file changed.

### Reproduce the PDF

With MiKTeX installed, open a terminal in the folder containing `instructions.tex`. Run each line once. The second pass resolves the navigation links.

```text
pdflatex -interaction=nonstopmode -halt-on-error instructions.tex
pdflatex -interaction=nonstopmode -halt-on-error instructions.tex
```

I used MiKTeX 26.5 with the installed packages, directing intermediate files to a temporary folder. I checked all 109 rendered pages and all 18 index destinations. I compared the Markdown command blocks with the LaTeX blocks and extracted PDF text. All 924 shell command lines, including the repeated instructions, agreed exactly. The six PowerShell procedures passed the PowerShell syntax parser. The 12 Mac and Ubuntu procedures passed the Bash syntax check. These checks cannot verify an installer dialog.

### What ran

The [24 notebook results](support/verification/instructions-50503238781.csv) are from [the lesson revision tested](https://github.com/once-ere/kelvin-wave/tree/c2f8aff50171e56a4be77ca8b385e00c25110b18). For each lesson the tests started with a disposable copy containing no saved replies. The browser ran all cells, saved the copy and shut down. The lesson program checked each saved file. Each system reproduced 122 replies across six lessons and passed 59 numerical checks. The check used the full numbers before rounding them in the manual.

* **Windows 11 x64.** In a separate clone I built the pinned Windows calculator and all six Rust programs using the Microsoft target, Rust 1.100.1 and a new Python 3.14.5 environment with JupyterLab 4.7.0. I ran the Cargo tests, `check`, `execute`, `media` and the six plain text calculations. A Windows adaptation of the [browser test](ports/browser/lessons.cjs) used Chrome 159.0.8154.108 and Playwright 1.56.1. In the first concurrent attempt one connection reached the server before it was listening. I repeated all six sequentially, waiting for the server to respond. The live kernel before and after each run and the saved kernel were all `posim`. The Windows browser run concerned the calculations and saving. The blank browser media fields indicate that the Rust media checks were run separately.
* **Other systems.** The [native browser workflow](.github/workflows/native-browser.yml) ran on [macOS 15.8.3, Apple silicon](https://github.com/once-ere/kelvin-wave/actions/runs/50503238781/job/155830997896), [Ubuntu 24.04.5](https://github.com/once-ere/kelvin-wave/actions/runs/50503238781/job/155830997645) and [Ubuntu 26.04.1](https://github.com/once-ere/kelvin-wave/actions/runs/50503238781/job/155830997789). All 90 browser image comparisons passed. All 36 video playbacks reached eight seconds. The Mac browser reported two dropped frames in the first map movie. The separate decoded-frame checks passed.

These runs used computers with developer tools already present. They verified the program builds, calculations and JupyterLab operation using isolated copies. They did not repeat installation on a new operating system. Browser automation cleared outputs in temporary copies before opening them. The published manual describes the equivalent action through JupyterLab's Edit menu.

## Gemini calculators and Notebook 01

### First installations on Ubuntu and reinstallation on Apple silicon

On 19 December 2026 I tested [revision `6af8cfa`](https://github.com/once-ere/kelvin-wave/tree/6af8cfaba005b4419d7969a8a0032644a70a681b) including the two PDFs and updated ZIP. [Ubuntu 24.04.5 and 26.04.1](https://github.com/once-ere/kelvin-wave/actions/runs/50498816535) each passed 34 absence checks on a new Minimal installation before any development tools were installed. The [Apple silicon machine](https://github.com/once-ere/kelvin-wave/actions/runs/50498814487) began with Xcode 16.4. It passed after reinstalling the tools. **A first installation on macOS remains unverified.** The [M5 guest procedure](ports/m5-mac/TEST.md#optional-comparison-with-geminis-rust-and-python-calculators) now includes this comparison.

All three machines reproduced all 14 Notebook 01 replies in a new `posim` kernel. Rust and Python each matched the six numerical answers exactly, and all 20 supplementary checks passed. The [installation record](gemini/verification/installation-50498816535/README.md) links the original inventories, compiler versions, tests and checks of every downloaded report. The [comparison program](gemini/verify.py) now supports saving a new table separately from the published one. No calculator formulas or notebook files required changes.

### Supplied PDFs and current Rust download

On 19 December 2026 the contributor requested publication of both original files, including the email header. They are background material. The tests below use the notebook and executable programs. A SHA-256 fingerprint identifies the exact bytes of a file.

| File | Pages | SHA-256 |
| --- | ---: | --- |
| [Gmail printout](gemini/coastal_kelvin_wave/Gmail%20-%20gemini_%20kelvin%20wave.pdf) | 18 | `c43cfffe96287e0ddd2a99d326592e09f7251ffe3cbd20372494ade7a3ee8ac2` |
| [Kelvin wave](gemini/coastal_kelvin_wave/Kelvin%20wave.pdf) | 10 | `8ae8cefd6f1fc8c2774e920a83885e6d24f9add4067c6d0405158caa77e7472a` |
| [Rust ZIP](gemini/coastal_kelvin_wave.zip) | — | `10d70c1dc47b7f25fec78a1b8ec5ef8c38e6d8d022d0f16cb6c2fe9adf27dcf4` |

I rendered all 28 pages, checked all nine archive entries against the source files byte for byte and verified the Rust attribution against the original import. I extracted the ZIP into an empty Windows directory and ran the [four Cargo commands](gemini/coastal_kelvin_wave/README.md). Compilation, linking, five tests and both examples succeeded.

### Verification on Apple silicon and Linux

On 19 December 2026, [three native jobs](https://github.com/once-ere/kelvin-wave/actions/runs/50496104822) tested revision [`1bd419c`](https://github.com/once-ere/kelvin-wave/tree/1bd419c26476872b1fc9612ab741c0bd7a425413) on macOS 15.8.3 with Apple silicon and Ubuntu 24.04.5 and 26.04.1 on x86-64. On each system a fresh `posim` kernel reproduced all 14 replies from Notebook 01. Both calculators matched its six numerical answers exactly. All nine inputs agreed in each example. All 26 rows passed the existing comparison limits and the complete table matched the Windows record byte for byte. The Rust ZIP also passed a separate build, test and output comparison on each system. No calculator or notebook corrections were needed.

The [native verification record](gemini/verification/native-50496104822/README.md) links the job logs, retained reports, file fingerprints, independent numerical check and repeat instructions. The [manual workflow](.github/workflows/gemini-calculators.yml) can repeat the tests on a later revision of main.

### Original Windows verification

**19 December 2026, Windows 11 on x86-64.** Both the [Rust](gemini/coastal_kelvin_wave/src/lib.rs) and [Python](gemini/kelvin_wave_calculator.py) calculators matched all six numerical answers from [Notebook 01](01-shallow-water/rust/lesson.ipynb) with identical inputs. The [instructions and equations](gemini/README.md) give the build, execution and test commands. The [26-row record](gemini/verification/comparison.csv) separates published numbers from supplementary calculations and gives the absolute differences for each pair of programs.

### Origin and corrections

The supplied [Python attribution](gemini/AI_Attribution_Statement.txt) and [Rust attribution](gemini/coastal_kelvin_wave/AI_Attribution_Statement.txt) credit Google Gemini. Both remain byte-for-byte unchanged. They are unsigned templates. [Import `7a4c2c1`](https://github.com/once-ere/kelvin-wave/tree/7a4c2c1ed032af410d3b447e8b944316946b6a03/gemini) preserves the original Python and Rust source and the original ZIP. The extracted Cargo manifest had acquired a bare Windows path below `[workspace]` that prevented Cargo from parsing it. The archived manifest did not contain that line. The import removed the path, retained an empty workspace declaration to isolate this project from parent projects, disabled package publication and added a lockfile.

I built and ran the original Rust program from the supplied archive in a separate temporary folder. Its Cargo test command found zero tests. The supplied Python program ran successfully. I also checked the two original programs using the lesson values by changing only depth, amplitude and wavelength in a temporary Rust copy and passing those same three arguments to the original Python function. Their seven common outputs agreed with the reference within the original printed precision, allowing for rounding in the mass balance.

The revised programs retain Gemini’s 100 m example and add `--notebook-01` for the 40 m case. They distinguish amplitude from crest-to-trough height and the wall condition from the special Kelvin solution with zero cross-shore flow everywhere. They reject nonfinite inputs, negative offshore distances and nonpositive physical parameters for these examples. For this eastward wave with water to the north the Coriolis parameter must be positive. Taking its absolute value in the decay scale alone would give the wrong transverse force balance for a negative value.

### Calculation and acceptance checks

1. I used Rust and Cargo 1.100.1 for `x86_64-pc-windows-msvc`, Python 3.12.13 and the [Windows rustSolveIt revision](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/tree/266393f94aeae2f2bdc30c1062e0d3b69052a5ae). The lesson files were unchanged from [`924b0a0`](https://github.com/once-ere/kelvin-wave/tree/924b0a0492329849cbef1488072289befdcdb6c7/01-shallow-water). Its four Rust tests and the saved-file check passed. A fresh `posim` kernel reproduced all 14 lesson replies, including the six numerical comparisons.
2. The [comparison program](gemini/verify.py) checks that the notebook code equals `lesson.posim`, compares all 14 replies with a new calculator run and checks nine input values exactly in each case. It reads both calculators’ full-precision output. For Gemini’s default case it changes three assignments in memory and checks all 13 quantities against the same wave equations. No lesson file is rewritten.
3. The [seven extra evaluations](gemini/verification/observation.posim) use the lesson’s own height function. For the derivatives, moving a quarter wavelength west changes a cosine into the sine of the original phase. This supplies an independent way to evaluate the two nonzero terms in continuity. The two literal zeros represent the prescribed cross-shore velocity and the exact sum required by mass conservation. The calculators evaluate the sum from its terms. Both returned approximately $-3.39\times10^{-21}$ m/s for the notebook inputs and $+3.39\times10^{-21}$ m/s for Gemini’s inputs.
4. For a reference value $r$ each pair must differ by at most $10^{-15}+10^{-12}|r|$ in the reported units. The absolute term allows rounding near zero. All 26 comparisons per calculator passed. The six published numbers matched exactly at the precision read by the verifier. The [five Rust tests](gemini/coastal_kelvin_wave/tests/physics.rs) and [four Python tests](gemini/test_kelvin_wave_calculator.py) passed. Both suites estimate derivatives using nearby samples. Rust also checks both horizontal momentum equations.
5. The [seven-file ZIP tested on Windows](https://github.com/once-ere/kelvin-wave/blob/1bd419c26476872b1fc9612ab741c0bd7a425413/gemini/coastal_kelvin_wave.zip) contained seven files matching the Rust project, including its tests, lockfile and attribution. I extracted it to a separate directory, compiled and linked it, passed all five Cargo tests and ran both examples there. Its SHA-256 file fingerprint is `4140c05009436b4ee5dc33f0bc14faa4621a60a45987b56ffd2b6e0af91b278d`.

## Windows JupyterLab kernel verification after restoring lesson 01

**19 December 2026.** A **kernel** is the program that handles a notebook’s code cells. These lessons use the `posim` kernel to send the calculations to rustSolveIt. A local copy of [lesson 01](01-shallow-water/rust/lesson.ipynb) had selected `python3` while retaining all 14 previously saved results. Python raised a syntax error at `let depth = 40`. I restored just that file from [the verified main revision](https://github.com/once-ere/kelvin-wave/tree/79d01243b07c4d8b0c29920ab691ae7a6142c64b). All six local notebooks then matched the published files byte for byte. No published notebook required a change.

**All six passed.** The [per-lesson results](support/verification/kernel-check-79d0124.csv) distinguish the selection in the original file, the running kernel before execution and after saving, and the selection in the saved copy. All four checks returned `posim` for each lesson. The 20 code cells produced 122 matching outputs. All 59 numerical comparisons with the Rust models passed. Each server and kernel shut down cleanly. Each saved copy reproduced its answers in a new kernel.

### How the kernels were checked

1. On the Windows 11 development computer, I validated each notebook’s file structure and checked the kernel name `posim`, display name **posim (physical_object)**, language `posim`, extension `.posim` and companion file `lesson.posim`. I built each project with Cargo and ran its `check` command.
2. I used temporary copies with all calculated outputs removed and execution numbers cleared. A Windows adaptation of the [browser test](ports/browser/lessons.cjs) started each compiled lesson with `lab` and opened it in JupyterLab through Chrome in the background. Each lesson had a separate local server. I checked the kernel name in the server’s active session for `lesson.ipynb` before **Run → Run All Cells** and after **File → Save Notebook**. The browser also had to show **posim (physical_object) | Idle** before and after execution.
3. I compared every cell’s identifier, type and source, the execution order and all saved results with the original. After **File → Shut Down**, I checked the server exit, shutdown messages and removal of connection files. The [Rust checker](support/src/notebook.rs) checked each browser save. I then ran `cargo run --release --locked -- execute` against each saved copy to repeat the calculations in a fresh kernel.
4. A **SHA-256 fingerprint** is a value calculated from the bytes of a file. JupyterLab can change how it stores lines of text. The original and saved columns therefore describe different files. Each Windows save matched the corresponding saved fingerprint in all three [earlier hosted tests](ports/verification/hosted-50492130588.csv).

The test used Rust and Cargo 1.100.1 for `x86_64-pc-windows-msvc`, the [Windows calculator and Jupyter interface](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/tree/266393f94aeae2f2bdc30c1062e0d3b69052a5ae), Python 3.12.13, JupyterLab 4.7.0, Chrome 159.0.8154.108 and Playwright 1.56.1. This run checked the kernel, calculations, saving and shutdown. The [separate media verification](#separate-jupyterlab-test-on-computers-supplied-by-github) covers the pictures and videos.

## Testing a first macOS installation on an M5 development Mac

The [UTM setup guide](ports/m5-mac/README.md) starts with an empty virtual disk and an Apple restore image. The [lesson procedure](ports/m5-mac/TEST.md) puts the downloads, builds, JupyterLab and browser inside that new copy of macOS. The [blank worksheet](ports/m5-mac/RECORD.md) records the starting history separately from the results. The suggested memory and storage allowances are planning estimates. No installation on the owner's M5 has been observed.

On 19 December 2026, I checked the instructions against [UTM 5.0.9](https://github.com/utmapp/UTM/tree/v5.0.9-2/Platform) and the six notebooks at [`5d334a2`](https://github.com/once-ere/kelvin-wave/tree/5d334a2a03d3a98f52660d415a82741ef5283e12). On Windows I checked the syntax of the 26 command blocks with Bash, confirmed that the identity check rejected this computer, and tested the output-clearing command with nbconvert 7.18.0 on disposable copies. It removed the execution numbers and results while preserving every cell's source. I checked the lesson names, counts, rounded answers and all 42 media file fingerprints against the published files. FFprobe counted 96 frames at 12 frames per second in each video. These checks do not exercise the Apple installer or prove the starting state of a particular guest.

I also tested the guest identity check with six simulated inputs in Bash. It accepted the expected Apple virtual machine with the designated guest account and rejected a physical Mac model, a missing model, an Intel processor type, a different user and a different home folder in separate trials.

### Separate JupyterLab test on computers supplied by GitHub

On 19 December 2026, [run 50492130588](https://github.com/once-ere/kelvin-wave/actions/runs/50492130588) used the same lesson revision, `5d334a2`, on [Apple silicon](https://github.com/once-ere/kelvin-wave/actions/runs/50492130588/job/155796845613), [Ubuntu 24.04](https://github.com/once-ere/kelvin-wave/actions/runs/50492130588/job/155796845460) and [Ubuntu 26.04](https://github.com/once-ere/kelvin-wave/actions/runs/50492130588/job/155796845654). These machines had developer tools available at startup. The [workflow](.github/workflows/native-browser.yml) compiled the platform-specific calculator and six projects and ran the file checks, including fresh calculation and video decoding. The [browser test](ports/browser/lessons.cjs) cleared the code outputs in temporary copies, started the compiled programs directly and operated graphical JupyterLab through Chromium. It selected **Run All Cells**, used the save shortcut, checked each displayed picture, played both videos in each notebook, shut down the server and checked the saved file. The manual guide uses Chrome, starts each program through Cargo and also asks for a fresh execution after shutdown.

The [measurements by computer and lesson](ports/verification/hosted-50492130588.csv) give observed counts, playback times, frames dropped by the browser and a SHA-256 fingerprint computed from every byte of each saved notebook. On each machine all six lessons started with zero saved outputs, ran 20 code cells, returned 122 matching results and passed 59 numerical comparisons. All six servers shut down cleanly. I compared the screenshots against all 30 original still images on each machine. The saved file fingerprints agreed across all three machines for every lesson. All 12 videos on each system reached eight seconds. On the Mac, Chromium reported two dropped frames in the shallow-water map movie and zero in the other eleven videos. The independent decoder read all 96 frames of that file. Both Ubuntu players reported zero drops across all lessons.

## Installations from a system without developer tools

The [new installation record](ports/verification/clean-install-2026-12-19/README.md) distinguishes a [first installation](ports/clean-install/README.md#what-unprovisioned-means-for-this-test) from a reinstallation. On 19 December 2026 Ubuntu Minimal 24.04 and 26.04 each started from a new disk, passed the initial inspection and built all seven Rust programs. Each completed all six notebooks in graphical JupyterLab, matched 122 results and 59 numerical comparisons, displayed all 30 still images and played all 12 videos. The separate Apple silicon test began on an image that originally included developer tools. After a fresh download of Apple's Command Line Tools, the Mac also completed all six lessons and matched every result and still image. All 12 videos reached the end. The Mac browser dropped two frames in the first map video. The independent decoder found all 96 frames in the file. A first installation on an untouched Mac remains unverified.

## Rewritten notebooks on Apple silicon and Ubuntu

On 19 December 2026 in Coordinated Universal Time, all six rewritten notebooks passed on macOS 15.8.3 on Apple silicon and on Ubuntu 24.04.5 and 26.04.1 on x86-64. Each test started on a fresh GitHub machine with developer tools already available. Each machine built the matching rustSolveIt calculator and six Rust programs. An independent run also rebuilt the published calculations, graphs, figures and movies in temporary copies.

On each system the automated browser test opened JupyterLab in Chromium, ran all 20 code cells from cleared outputs, saved the notebooks and verified 122 results and 59 numerical comparisons. All 12 diagrams, 12 graphs and six maps matched the published images. All 12 videos played to the end. The [test record](ports/verification/native-2026-12-19/README.md) includes the exact revisions, correction to the browser test, individual playback measurements, checks of all encoded frames and reproduction instructions.

## Clean Windows 11 Sandbox test of the rewritten notebooks

On 18 December 2026 the [repeat test of main at `148eab7`](support/verification/sandbox-148eab7/README.md) passed. In a new Windows 11 guest the Visual Studio Build Tools installer completed the Microsoft C++ x64/x86 component. Microsoft’s two NuGet packages supplied the Windows development kit headers and libraries. Rust compiled the calculator and six lesson programs in the guest. The installed Microsoft linker produced all seven executables.

In Edge, all six JupyterLab notebooks ran from cleared outputs. All 122 results matched, as did 59 numerical comparisons. All 12 diagrams, 12 graphs and six maps displayed, and all 12 videos played. The server shutdown checks and fresh executions passed. The [build instructions and evidence](support/verification/sandbox-148eab7/README.md#repeat-the-test) distinguish this installation from the host package and earlier Sandbox runs.

The [verification record for the two treatments](support/verification/two-treatments.md) covers the six rewritten notebooks, their mathematical sources, the twelve explanatory diagrams and both videos in each lesson. The [test table](support/verification/two-treatments.csv) contains the results by lesson. The dated installation and browser records below describe the editions tested on those dates.

## What was used

- The base of this repository was `3ae33dc962201eb54ab355d2578eef466a132905`. Its [license](LICENSE) is retained.
- The notebook engine and interface are [once-ere, rustSolveIt for Windows 11, SUNDIALS 7.8.0](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/tree/266393f94aeae2f2bdc30c1062e0d3b69052a5ae). Commit `266393f94aeae2f2bdc30c1062e0d3b69052a5ae` was downloaded as a partial clone and built locally. Its [notebook protocol](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/blob/266393f94aeae2f2bdc30c1062e0d3b69052a5ae/jupyter/README.md) supplies the posim kernel. Its [grammar](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/blob/266393f94aeae2f2bdc30c1062e0d3b69052a5ae/grammar.md) defines expressions, variables and functions. The studies use that calculator directly. They do not call the engine's rigid-body or SUNDIALS time integrators.
- The numerical inputs are declared teaching examples. No measurement files, copied plots or downloaded footage enter the calculations. Each `chapter.md` gives the theory, assumptions, predictions and links for its scientific claims. Each `src/lib.rs` implements the model independently of the notebook expressions.
- The authored computation, tests, plotting, AV1 video compression and WebM packaging are Rust. The upstream Jupyter interface and the notebook execution program use Python. The terminal script and `check` need only the Rust executables. No Python science code is required.
- Tested on Windows x86-64 with Rust and Cargo 1.100.1, Python 3.14.5, JupyterLab 4.4.10, ipykernel 7.1.0, nbconvert 7.16.6 and nbformat 5.10.4. Each project's Cargo.lock fixes its Rust dependencies. Build the upstream binary from **inside** its root to apply its floating-point settings. The vendored spec_math crate issued two deprecation warnings.

## First build and execution on Windows

This notebook is a document you can run one block at a time. Each block is called a **cell**. The printed answers and images are already saved. **Already in JupyterLab?** Start at **Run the lesson** below. If the file list crowds the page, click the folder at the top left to hide it.

### First setup

1. Use Windows 11 on a 64-bit Intel or AMD processor with fused multiply-add, an instruction that multiplies and adds in one operation. Install [Git for Windows](https://git-scm.com/download/win) with the default choices to download the projects.
2. Install [Microsoft C++ Build Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/). Select **Desktop development with C++** and keep the recommended components. These include the linker, which joins compiled code into a program. Then install [Rust](https://rustup.rs/) with the default choices. Rust includes **Cargo**, the program that builds and tests the code. If Build Tools takes too long in Windows Sandbox, see the optional route below.
3. [Download the Python install manager for Windows](https://www.python.org/downloads/windows/). Open the downloaded `.msix` package and select **Install**. If Windows has no app to open it, open **Downloads** in File Explorer, right-click empty space and choose **Open in Terminal** or open PowerShell there. Run `Add-AppxPackage -Path .\python-manager-26.5.msix` with the actual downloaded file name. Open a new PowerShell window from Start. Run `py install 3.14` to install Python, which runs JupyterLab. If you already installed Python 3.14 using the standalone installer with **Add python.exe to PATH**, skip the manager and the `py install` command.
4. In a new PowerShell window, run `git --version`, `cargo --version` and `python --version` one at a time. Each should print a version number. If Windows cannot find one, check its installation and reopen PowerShell before continuing.

**Optional route for Windows Sandbox.** The Microsoft installer can spend several minutes on each component. To work while it finishes, install Rust first. If asked about missing C++ tools, choose to continue without installing them again. The following two lines install and select Rust's GNU tools, which supply their own linker. Run them before building anything. The second line applies only to this PowerShell window. Repeat it in each new window you use for this route.

```powershell
rustup toolchain install stable-x86_64-pc-windows-gnu --profile minimal --no-self-update
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-gnu'
```

**Download and build once.** Start in a folder you can write to. Copy the following lines in order, waiting for each to finish. If you already have this repository, start in its top folder and skip the first two lines. The folder `.upstream` holds rustSolveIt. Stop if a command reports an error.

```powershell
git clone https://github.com/once-ere/kelvin-wave.git
Set-Location kelvin-wave
git clone --filter=blob:none --no-checkout https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0.git .upstream
git -C .upstream sparse-checkout set .cargo posim quantum physical_object special_functions sundials_rs vendor jupyter
git -C .upstream checkout --detach 266393f94aeae2f2bdc30c1062e0d3b69052a5ae
Push-Location .upstream
cargo build --release -p posim --locked
Pop-Location
python -m pip install jupyterlab ipykernel nbconvert
python -m pip check
```

A warning that Python scripts are outside `PATH`, the list of places Windows searches for programs, is harmless here. These commands start Python directly. The last line should report **No broken requirements found**.

### Open this lesson

Start in the `kelvin-wave` folder. Repeat this block for each fresh session. Leave PowerShell open while JupyterLab runs. Wait for **PASS** from the check and then for the browser tab to appear.

```powershell
Set-Location 01-shallow-water/rust
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked -- check
cargo run --release --locked -- lab
```

### Run the lesson

1. Open `lesson.ipynb` from the file list if needed. **posim** is rustSolveIt's calculation engine. Its **kernel** connects code cells to that engine. **Check the kernel before running or saving.** Previously saved results can remain visible even when the wrong kernel is selected. If you see **Python 3 (ipykernel)**, click the kernel name and choose **posim (physical_object)**. If the choice is missing, shut down the server and restart with the project’s `lab` command from the rust subfolder. A missing executable usually means the build in `.upstream` failed. Wait for **Idle** at the bottom. Click inside the notebook and choose **Run → Run All Cells**, or select the first cell and press **Shift+Enter** repeatedly. Wait for numbers to appear beside the code.
2. A line beginning with `let` stores a value. A line beginning with `def` defines a function. An expression on its own prints its value. “set” and “defined” confirm setup. In code, `*` means multiply, `/` means divide, `sqrt` takes the nonnegative square root and `1e-4` means 0.0001. Read the expected results above each calculation. Scroll up to the expert derivation and its two diagrams, then read the independent high-school treatment. A graph and a colour map precede the first video. The second graph and video compare two solutions. Press the triangle in each player. Both clocks run for eight seconds. The label inside each picture measures time in the model. If a player is blank, drag `videos/wave.webm` or `videos/profiles.webm` from Windows File Explorer onto a new Chrome or Firefox tab. Opening a movie from JupyterLab’s file list can give a text encoding error.
3. To experiment, use **File → Save Notebook As** and choose a new name. Change one input and run all cells in order. The images, tables and videos show the published inputs. Cell edits affect printed results only. Use **Kernel → Restart Kernel and Run All Cells** on the original to start over. When finished, save any work you want to keep with **Ctrl+S**. In JupyterLab choose **File → Shut Down** and confirm **Shut Down**. The tab may close automatically. If it stays open and shows **Server stopped**, close it. Check the PowerShell window that started this lesson. Wait until you can type a command again. If you closed the tab yourself without using **Shut Down** and the server is still running, press **Ctrl+C** in that window and confirm if prompted.
4. After stopping the server, `cargo run --release --locked -- execute` runs the published cell sources through Jupyter and compares them with the saved lesson. `cargo run --release --locked -- build` regenerates the published files from `chapter.md` and `src/lib.rs`, replacing the notebook and media. Use a spare copy for that command. For a terminal-only run use `..\..\.upstream\target\release\posim.exe --script lesson.posim`. A successful Cargo check ends with **PASS**. To start another lesson in the same PowerShell window, use `Set-Location ../..` to return to `kelvin-wave`.

## Reproduce another project

From the repository root, enter the desired Rust directory instead of `01-shallow-water/rust`. The upstream clone can be reused. Only the first Cargo build needs network access once dependencies are cached. The shared Rust library in `support` is a relative path dependency. Keep the repository layout intact. Each numbered project has its own source, tests, manifest, dependency lock and local build directory. There is no top-level Cargo workspace.

Within that project run the following PowerShell commands. A successful test run reports passed tests with zero failures. The final command opens the interactive browser interface and waits until you stop it.

```powershell
cargo build --release --locked
cargo test --release --locked
cargo clippy --release --locked --all-targets -- -D warnings
cargo run --release --locked -- check
cargo run --release --locked -- execute
cargo run --release --locked -- lab
```

To recreate all outputs **in the current project**, run `cargo run --release --locked -- build` followed by `cargo run --release --locked -- check`. This rewrites the published artifacts. Use the included lockfile and Windows Arial Regular. If the font is elsewhere, set `$env:KELVIN_FONT` to the full path of that font. Font versions, processor math and encoders can affect regenerated bytes. Review `git diff` before accepting changes. For an independent video check install FFmpeg and run

```powershell
foreach ($movie in 'videos/wave.webm', 'videos/profiles.webm') {
    ffprobe -v error -count_frames -show_entries stream=codec_name,width,height,nb_read_frames:format=duration $movie
    if ($LASTEXITCODE) { throw "Could not inspect $movie" }
    ffmpeg -v error -xerror -i $movie -f null -
    if ($LASTEXITCODE) { throw "Could not decode $movie" }
}
cargo run --release --locked -- media
```

Expect AV1, 1000 by 560 pixels, 96 decoded frames and eight seconds, with no decoder errors. FFmpeg is used only for inspection.

## Audit trail

1. [Notebook assembly](support/src/notebook.rs) combines [common first-cell instructions](support/start.md) with each chapter. Each fenced posim block becomes one code cell. Their concatenation forms `lesson.posim`. The batch engine writes `verification/transcript.txt`. Build runs the generated notebook in a fresh upstream kernel via nbconvert. Only the temporary project directory under `target` receives the local kernel specification.
2. Every displayed reply must match the script. Every numerical result must match the separate Rust calculation within $10^{-15}+10^{-10}|r|$ where $r$ is the Rust result. The first term handles rounding near zero. The second permits small floating-point differences at larger scales. See `verification/comparisons.csv` and `calculations/scalars.csv`. A shared algebra error can survive agreement, so `tests/physics.rs` also checks physical identities or convergence. The study-specific experiment is in `calculations/experiment.csv`.
3. [Rendering](support/src/draw.rs) draws two curves at 481 points and evaluates the field at each of 832 by 328 positions per frame. `calculations/graph.csv` stores the plotted values in the units on the axes. `calculations/field.csv` samples every eighth pixel and both far edges at initial time. `figures/field.png` and `graphs/comparison.png` use those same functions. [Video encoding](support/src/video.rs) uses 12 frames per second. Frame index $j$ from 0 through 95 represents $j/95$ of the stated model interval. The colour range stays fixed. The neutral colour means zero.
4. `claims/README.md` and `hypotheses/README.md` extract the chapter's statements for review. `verification/SHA256SUMS` records SHA-256, a file fingerprint, for project source, tests, inputs and published results. `check` reruns the script, reconstructs the notebook using saved displays and checks the files. `execute` repeats the calculation in a fresh Jupyter kernel too. Both stop on discrepancies. Git records shared source and documentation separately.
5. The [comparison renderer](support/src/draw/profiles.rs) converts the two original vector drawings in each lesson's `src` folder to `figures/geometry.png` and `figures/balance.png`. Each lesson supplies its own two functions of position and time through `src/profiles.rs`. They drive `graphs/profiles.png`, `videos/profiles.webm` and `calculations/profiles.csv`. The still shows frame 38, counting from zero. The test checks both curves against their equations throughout the movie. Details and physical units are in the [new verification record](support/verification/two-treatments.md).

## Theory and test index

- **[01 · Shallow water](01-shallow-water/rust/chapter.md)**. Linearizing mass and momentum conservation around a resting layer gives a travelling wave with exponential offshore decay. The numerical check substitutes centered differences into all three equations. The energy test checks flux and the translation test checks direction. [Results](01-shallow-water/rust/verification/comparisons.csv).
- **[02 · Baroclinic ocean waves](02-baroclinic-ocean/rust/chapter.md)**. Eliminating the common lid pressure gives a two-layer long-wave speed. A depth sweep, independent pressure and transport checks and transverse force balances test the solution. The cited Pacific observations are a comparison only. [Results](02-baroclinic-ocean/rust/verification/comparisons.csv).
- **[03 · Rotating channels](03-rotating-channel/rust/chapter.md)**. Project the quadratic terms onto the linear transverse shape. Compare the first crossing with an inversion of the characteristic paths and test the solitary pulse by a three-point second derivative. This is a reduced channel calculation. [Results](03-rotating-channel/rust/verification/comparisons.csv).
- **[04 · Equatorial topology](04-equatorial-topology/rust/chapter.md)**. The positive-frequency polarization gives curvature on a sphere enclosing the three-band meeting point. Summing overlap phases on two families of grids checks the integer independently. The cited correspondence connects the sphere to the Kelvin and Yanai branches. [Results](04-equatorial-topology/rust/verification/comparisons.csv).
- **[05 · Warming and tropical rain](05-warming-climate/rust/chapter.md)**. Integrate the saturation relation, assume rapid conversion of converging moisture into rainfall and eliminate the pressure variable. Test the speed threshold and cycle variance. The 153 combinations are sensitivity cases. The climate studies cited in the lesson supply separate physical context. [Results](05-warming-climate/rust/verification/comparisons.csv).
- **[06 · Fjords and lakes](06-fjords-lakes/rust/chapter.md)**. A prescribed decay gives a flux divergence. A specified fraction of the lost wave pseudomomentum drives a local current. Subtract its work before partitioning turbulent energy into heat and mixing. Tests close the budget and integrate loss along each shore. [Results](06-fjords-lakes/rust/verification/comparisons.csv).

## Fresh-download verification

On 17 December 2026, Pacific time, the published studies at [40a1989](https://github.com/once-ere/kelvin-wave/commit/40a1989adeffff6b3e9779165deda6e6439cdb06) were cloned from GitHub into a separate directory. The specified sparse checkout of rustSolveIt was downloaded again. The release build of posim and all six independent projects succeeded with the locked versions and locally cached Cargo dependencies. Each project passed its physics tests, the saved-output check and the fresh Jupyter execution. Each numbered project also passed Clippy with warnings treated as errors in the authoring checkout.

| Study | Rust physics tests | Executed code cells | Matching script and kernel displays | Numerical comparisons | Decoded frames |
|---|---:|---:|---:|---:|---:|
| Shallow water | 3 | 3 | 14 | 6 | 96 |
| Baroclinic ocean | 3 | 3 | 19 | 9 | 96 |
| Rotating channel | 4 | 3 | 21 | 9 | 96 |
| Equatorial topology | 3 | 4 | 14 | 9 | 96 |
| Warming climate | 3 | 3 | 21 | 10 | 96 |
| Fjords and lakes | 3 | 4 | 33 | 16 | 96 |
| **Total** | **19** | **20** | **122** | **59** | **576** |

The display count includes confirmations for variables and functions. All 114 published file fingerprints matched on the fresh download. All local notebook links resolved. FFmpeg decoded the 12 PNG images and all six WebM recordings without errors. This initial test exercised the upstream kernel through nbconvert. The [subsequent browser tests](#jupyterlab-browser-verification) exposed problems in the interactive workflow and checked the corrections.

### Check the collection

After installing the prerequisites and FFmpeg, start in the repository root. These commands verify all six saved notebooks, repeat every calculation and check both movies per project. The shared package runs five unit tests and three [publication tests](support/tests/publication.rs) independently of the upstream engine and Python.

```powershell
$projects = Get-ChildItem -Directory | Where-Object { $_.Name -match '^0[1-6]-' }
foreach ($project in $projects) {
    Push-Location (Join-Path $project.FullName 'rust')
    try {
        cargo test --release --locked
        if ($LASTEXITCODE -ne 0) { throw "Physics tests failed in $project" }
        foreach ($action in 'check', 'execute', 'media') {
            cargo run --release --locked -- $action
            if ($LASTEXITCODE -ne 0) { throw "$action failed in $project" }
        }
    } finally {
        Pop-Location
    }
}
cargo test --release --locked --manifest-path support/Cargo.toml
```

The checks verify computation, packaging and reproducibility for the published inputs. Applying the models to an actual shore, basin or future climate requires observational constraints and an assessment of the neglected processes.

## JupyterLab browser verification

The interactive tests on 17 December 2026 used Windows, Chrome, JupyterLab 4.4.10 and the pinned posim engine. The first test used the separate download described above. The installed Python packages already met the requirements. Launch from the numbered project with `cargo run --release --locked -- lab`.

### Opening, running and saving

- An unrelated saved JupyterLab layout initially left only a sliver of notebook beside the file browser. The launcher now isolates workspaces under each project's `target/jupyter/workspaces`. The retest opened the introduction and the correct kernel without restoring unrelated tabs. Click the folder icon at the upper left to hide or show the file pane.
- One ocean tab showed a notebook but the **Run** commands were grey and the bottom bar lacked the kernel status. Refreshing the unedited tab with **Ctrl+R** restored **posim (physical_object) | Idle** and enabled **Run All Cells**. Allow the page to finish loading and select the notebook first. Save any edits before refreshing.
- **Run → Run All Cells** in the shallow-water notebook returned 0.8646647167633873 in the third cell. Saving that run changed notebook strings to arrays of lines. The old `check` command then crashed. The corrected command passed on the actual saved file, matching all 14 displays and six numerical results.
- The Rust checks accept Jupyter's choice of line representation, indentation, execution timestamps, execution counters and the additional language MIME field. They compare the complete lesson text, cell structure and displayed results in the publication format. A changed answer or source remains a failure. The notebook hash in these checks uses that normalized representation. To check the exact published bytes, run `Get-FileHash lesson.ipynb -Algorithm SHA256` before using Save and compare with `verification/SHA256SUMS`. Other files always use the raw bytes.
- On Windows, stop the server before recompiling the running project. A running executable can prevent Cargo from replacing it.
- After **Ctrl+C**, Cargo may print `STATUS_CONTROL_C_EXIT`. This is the Windows interruption status seen when stopping the launcher. Check that PowerShell has returned to its prompt before the next command.
- In the fjord notebook, **Compare 492 combinations** opened the table in JupyterLab. It also created a recovery copy in `calculations/.ipynb_checkpoints`. The file checker tried to read the directory as a file and Windows reported “Access is denied.” The [corrected checker](support/src/lib.rs) leaves this backup in place and skips only directories with this exact name when scanning for published files. The actual table remains covered by its fingerprint. A regression test distinguishes the directory from files and other folders. The saved fjord notebook passed all 33 display checks and 16 numerical comparisons with the backup present.

### Video playback

The first live test exposed a failure that decoding the files alone missed. Clicking a Markdown link to `wave.webm` opened JupyterLab's text editor. It reported “File Load Error” because the binary file was not UTF-8 text. The six chapters now use an HTML video element with browser controls and the same relative file path. Each includes a still image for readers whose viewer does not support video. The first working player showed the wave progressing from 0 to 5.609 model hours and stopped at 0:08.

The updated publication test requires one inline player and rejects a standalone Markdown link to the video in each notebook. The first cell explains how to distinguish the still figure from the movie and how to open the file outside JupyterLab if necessary. The sources were regenerated through the live kernel using the Rust `build` command. The plotted data, graphics and video files did not require a numerical or encoding change.

### Results in Chrome

On 17 December 2026 the separate test download was updated with the lesson files from [cf54ed3](https://github.com/once-ere/kelvin-wave/commit/cf54ed3). The published copies remained untouched during interactive use. All six launches used the individual Cargo projects, with one Chrome tab per project. The browser run used the installed toolchain and Jupyter packages. It did not test installation on an empty Windows machine.

1. For each project, follow **Open this lesson** above. Wait for the kernel to become idle. Select **Run → Run All Cells**, wait for the numbered answers and the idle indicator to return, then press **Ctrl+S**. Check for **Saving completed**. The numbers in the second column below count the replies in each successive code cell, including setup messages.
2. Scroll back to the comparison graph if the page jumps to the last answer. Inspect the axes, units and both lines. Compare the still picture with the initial frame, then press Play. Check for motion in the indicated direction, the time inside the picture and the return of the Play button at 0:08. Each of the six players reached the end in Chrome. The controls may cover the lower axis while the pointer is over the player.
3. Close the test tab and stop the server. In that project, run `cargo run --release --locked -- check` on the saved file. Use `cargo run --release --locked -- execute` to compare it with a fresh execution through the Jupyter kernel. Both commands preserve the saved notebook. Retain any JupyterLab recovery directories to exercise the fix in [6b86b80](https://github.com/once-ere/kelvin-wave/commit/6b86b80).

| Study | Replies by cell | Comparison graph | Initial colour figure | Motion and final model time |
|---|---|---|---|---|
| 1 · Shallow water | 9, 4, 1 | Energy density decreases faster offshore than height. | The largest surface changes are at the coast along the bottom. | The crest moves along the coast to the right. The clock reaches 5.609 hours. |
| 2 · Baroclinic ocean | 7, 6, 6 | At the equator the upper current is about +9.34 cm/s and the lower current −0.49 cm/s. | A blue centre lies between red edges. | The centre turns red near half a period and returns to blue at 49.554 days. |
| 3 · Rotating channel | 9, 5, 7 | The dashed curve descends more steeply near 2 m. | The solitary crest starts at 2 m and weakens across the channel. | Its centre reaches 10 m at 7.947 seconds. |
| 4 · Equatorial topology | 2, 3, 5, 4 | The straight Kelvin line and curved Yanai line both rise through the selected frequency. | Red crests and blue troughs are centred on the equator. | The pattern moves east by four scaled distance units in four scaled time units. |
| 5 · Warming climate | 5, 9, 7 | Both curves start at 15 m/s. The solid line falls and the dashed line rises. | The first positive rainfall anomaly is near 1,500 km. | Wet and dry regions move east and repeat at 4.309 days. |
| 6 · Fjords and lakes | 7, 9, 8, 9 | Both currents decrease alongshore. The fjord curve stays above the lake curve. | The strongest depression is near the mouth at the shore. | The disturbance travels into the fjord and weakens with distance. The cycle ends at 12 hours. |

The [browser save record](support/verification/jupyterlab-2026-12-17.csv) gives the local file modification time with its time zone, code cell and reply counts, the last displayed value and two SHA-256 fingerprints for each study. The first fingerprint covers the actual bytes saved by JupyterLab and can vary across runs. The second covers the published notebook. All cell sources and all 122 displayed replies from the 20 executed cells matched after joining Jupyter's lists of lines. The standalone posim scripts reproduced these replies. The numerical comparisons cover 59 numbers. The other 63 replies confirm variable assignments or function definitions.

### Checking the plotted values in the published media

Run `cargo run --release --locked -- media` inside each numbered directory with the FFmpeg executable on PATH. The test used FFmpeg 8.1.1. This optional check uses [Rust](support/src/draw/audit.rs) to read the two PNG files, call FFmpeg to decode the WebM video into red, green and blue intensities, and compare the delivered pixels with the functions in each project's `src/lib.rs`. FFmpeg is unnecessary for generating the media or viewing them in Chrome.

- For each of the two curves the check looks for the corresponding line colour within five pixels in each direction at 481 evenly spaced horizontal coordinates. At least 475 must match. Small gaps are expected where lines cross or a dashed line turns steeply.
- At every fourth interior pixel along each axis the initial figure must match the model colour exactly. That gives 16,767 positions per image. For each successive video frame the program samples the same positions at the time assigned to that frame, including both endpoints. It rejects missing or extra frames and identical consecutive sampled fields.
- Compression changes colours slightly. The check averages the absolute differences across positions and three colour channels for each frame. Every frame must stay below five levels on a scale of 0 to 255. The last column reports the largest of these 96 averages. This is a test of rendering and compression. The physics tests and numerical comparisons separately check the models.

| Study | Solid line hits | Dashed line hits | Exact initial positions | Frames checked | Largest mean error |
|---|---:|---:|---:|---:|---:|
| Shallow water | 481 | 481 | 16,767 | 96 | 1.3143 |
| Baroclinic ocean | 481 | 480 | 16,767 | 96 | 1.3610 |
| Rotating channel | 481 | 481 | 16,767 | 96 | 1.3011 |
| Equatorial topology | 481 | 481 | 16,767 | 96 | 1.3787 |
| Warming climate | 479 | 480 | 16,767 | 96 | 1.4411 |
| Fjords and lakes | 481 | 480 | 16,767 | 96 | 1.2981 |

The final rerun used [6b86b80](https://github.com/once-ere/kelvin-wave/commit/6b86b80) for the checker and the same six browser saves. All six builds, 19 physics tests, six `check` runs and six fresh `execute` runs passed. The two support unit tests and three publication tests passed. Formatting and Clippy checks passed for each project and the support library. The six published videos each decoded as 1000 by 560 pixel AV1 with 96 frames in 8.000 seconds. The original Chrome test tabs were closed and the six test servers stopped after the saves.

## Isolated dependency and build test on 17 December 2026

The test started from [125f506](https://github.com/once-ere/kelvin-wave/commit/125f50692e2288ab47da625edb27ea19903ecd61) in a newly created directory containing a space on an existing Windows 11 x64 installation. The host supplied Git 2.51.2, the Microsoft linker, rustup and Python 3.14.5. This test covers fresh project downloads and dependencies. It does not establish whether installation of those four prerequisites succeeds on a blank Windows system.

- The test used empty Cargo and rustup home directories, disabled the user's global Git configuration and cloned both repositories using the commands under **First setup**. The upstream checkout resolved to `266393f94aeae2f2bdc30c1062e0d3b69052a5ae`.
- Rust and Cargo 1.100.1 were freshly installed into the test directory. A new Python virtual environment initially contained only pip 26.1.1. With the pip cache disabled, the published installation command resolved JupyterLab 4.7.0, ipykernel 7.4.0, nbconvert 7.18.0 and nbformat 5.11.1. `python -m pip check` reported no broken requirements.
- The pinned upstream release built with the two previously noted warnings. Every project built with its own lockfile and build directory. All 19 physics tests, 122 comparisons of script replies against the saved notebooks and 59 numeric comparisons passed. This step did not launch JupyterLab. The earlier browser results above apply to JupyterLab 4.4.10.

## Clean Windows 11 installation

### Starting an empty Windows Sandbox

For a disposable test on a machine with [Windows Sandbox installed](https://learn.microsoft.com/en-us/windows/security/application-security/application-isolation/windows-sandbox/windows-sandbox-install/), save [Kelvin.wsb](support/windows/Kelvin.wsb) and open it on the host. This optional file requests 16 GiB of memory. Use it on a computer with enough spare memory. It starts no scripts, shares no folders and leaves networking available for the public downloads. In the guest, follow [First setup](#first-setup) from the beginning. Keep the window open until you have saved any evidence you need. Closing the sandbox discards its contents.

On 17 December 2026 the first test guest disconnected before sign-in. Its Application log showed repeated crashes of Desktop Window Manager (`dwm.exe`). A second guest started successfully after switching off virtual graphics in the sandbox configuration. [Microsoft's configuration reference](https://learn.microsoft.com/en-us/windows/security/application-security/application-isolation/windows-sandbox/windows-sandbox-configure-using-wsb-file) describes how this selects software rendering. The host graphics settings remained unchanged.

The host ran Windows 11 build 26300 and Windows Sandbox client 0.8.114.0. The new guest reported Windows 11 Enterprise x64 build 26100 on an Intel Core Ultra 9 275HX. Before downloading anything, the test checked for Git, Rust, Cargo, Python, Jupyter, the Microsoft compiler and linker, the Visual Studio installer and existing Rust caches. All were absent. The guest had Microsoft Edge. The [Sandbox command line](https://learn.microsoft.com/en-us/windows/security/application-security/application-isolation/windows-sandbox/windows-sandbox-cli) ran PowerShell under the signed-in guest account. A separate empty directory received logs. The guest downloaded both repositories from GitHub. It used no host source checkout, build outputs, tools or dependency caches.

### Windows toolchain comparison

The Microsoft C++ installer took about two minutes per Windows Installer package in the guest. During the installation a separate PowerShell session tested the Rust GNU toolchain for 64-bit Windows. All six rustSolveIt scripts produced exactly the same replies with both toolchains. The independent Rust calculation originally used system mathematics functions. [Rust's documentation](https://doc.rust-lang.org/std/primitive.f64.html#method.exp) explains that the precision of these functions can vary by platform.

In study 1, two of the six rows of `calculations/experiment.csv` differed. For example, at 512 samples per wavelength the first residual printed as 1.000226564 × 10⁻⁵ in the guest and 1.000226563 × 10⁻⁵ in the published table. Subtraction of close values in a derivative magnifies small rounding differences. The correction uses [libm 0.2.16](https://docs.rs/libm/0.2.16/libm/), a Rust implementation of the functions, for the exponential and cosine. The host rebuild reproduced the original numerical files, images and video byte for byte. The verification still checks the exact printed digits and file fingerprints.

Study 4 had one differing entry on the grid with 24 polar and 48 azimuthal intervals. With the changed phase and nonuniform spacing, the sum divided by 2π gave 2.00000000000001 on the original host and 2.00000000000002 on the guest. The implementation now uses the same Rust library for sine, cosine and the angle of each complex product. The rebuilt table prints 2.00000000000002 for that entry. This change of 10⁻¹⁴ in the displayed value is well below the stated 10⁻¹¹ bound. The integer is still two. All three topology tests passed without changing any tolerances. No other numerical file or illustration changed.

### Installation of prerequisites in the guest

The test used the signed Git for Windows installer (2.56.1.windows.2, default options), the [Microsoft Build Tools command line](https://learn.microsoft.com/en-us/visualstudio/install/use-command-line-parameters-to-install-visual-studio) with `--quiet --wait --norestart --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended`, and the Windows x64 rustup installer with `-y` to accept defaults. These unattended installer choices correspond to the selections above. Rust and Cargo reported 1.100.1. Microsoft tools remained the default. A process-specific setting selected GNU while the Microsoft installer was running.

The [Python install manager](https://docs.python.org/3/using/windows.html) and the standalone installer have different setup steps. The instructions now cover the manager. The guest installed the Python Software Foundation's signed `python-manager-26.5.msix` with `Add-AppxPackage`, then used `py install 3.14`. Python 3.14.11 initially had only pip 26.3. The first setup commands installed JupyterLab 4.7.0, ipykernel 7.4.0, nbconvert 7.18.0 and nbformat 5.11.1. The package check reported no broken requirements. The warning about script locations did not prevent the Rust launcher from invoking Python modules.

After [the shallow-water fix](https://github.com/once-ere/kelvin-wave/commit/7fd79f1) and [the topology fix](https://github.com/once-ere/kelvin-wave/commit/51afb76), both projects passed the release build, physics tests, saved-file checks and fresh kernel execution with the GNU tools in the guest. All 28 displayed results in these two notebooks matched the scripts.

### JupyterLab in the clean Windows 11 guest

On 17 December 2026, Pacific time, the guest updated its GitHub clone to [1d8fb87](https://github.com/once-ere/kelvin-wave/commit/1d8fb877e1408d113c6727a8549840d0116dc818) and used the optional GNU tools above for posim and the six separate projects. In each numbered folder the release build, tests and `check` passed before `lab` opened a local JupyterLab 4.7.0 tab in the guest's Microsoft Edge 159.0.4402.55. All six tabs used **posim (physical_object)**. The test used **Run → Run All Cells**, waited for the numbered answers and **Idle**, then saved with **Ctrl+S**. The browser zoom was reduced to fit the diagrams on the small guest screen.

The [Edge save record](support/verification/windows-sandbox-edge-2026-12-17.csv) gives each guest file's modification time, counts, final answer and raw SHA-256 fingerprints in the same order as the [earlier Chrome test](#results-in-chrome). The test preserved the six actual saves before further checks. JupyterLab changed the file formatting. After joining lists of lines, every cell source and all 122 replies in 20 code cells agreed with the published copies. Execution counts started at one in each notebook and increased by one per code cell. Each guest project passed `check` again on its browser save and `execute` with a fresh kernel. All 19 physics tests, 59 numerical comparisons and five support tests passed.

Each row below records observations in the guest. The middle and last columns of times are read from the model clock inside the picture. The separate playback control reached **0:08** in all six tabs.

| Study | Graph and still image | During playback | Last frame |
|---|---|---|---|
| Shallow water | Energy fell faster than height. The strongest colours were at the coast. | At 2.126 hours the crest starting at 400 km was near 550 km. | 5.609 hours |
| Ocean | The two layers flowed in opposite directions. The equatorial centre was blue. | At 18.257 days the red maximum had moved east from the left boundary. | 49.554 days |
| Channel | The later front was steeper near 2 m. The solitary crest began at 2 m. | At 3.012 seconds the crest was near 5 m. | 7.947 seconds, near 10 m |
| Topology | Both branches had positive slopes. The colour bands were centred on the equator. | At 1.474 time units the crest that started at 4 was near 5.5. | 4 time units |
| Warming | The two speed curves separated from 15 m/s. The first wet maximum was at 1,500 km. | At 1.587 days it was near 3,700 km. | 4.309 days |
| Fjord and lake | Both currents decreased alongshore. The initial field was strongest at the fjord mouth. | At 4.421 hours the first red maximum was near 9 km. | 12 hours |

The guest's file checks covered the exact graph, figure and video bytes. The independent frame-by-frame decoding and pixel checks described above ran on the host on these same files. Playback in the guest required no separately installed video player.

### Closing JupyterLab on Windows

Save first with **Ctrl+S**. Choose **File → Shut Down** at the bottom of JupyterLab's File menu, then confirm **Shut Down**. The tab may close automatically, as it did in the [Microsoft build test](#interactive-microsoft-build-in-edge-on-18-december-2026). If the tab stays open and shows **Server stopped**, close it. Wait for the PowerShell prompt to return. The earlier test showed the dialog and independently confirmed that the port was closed, the server's runtime record was gone and no Cargo or posim process remained.

For the first six browser runs the test used a separate maintenance command, `python -m jupyter_server stop`, specifying each project’s runtime directory and port. Jupyter Server 2.21.2 returned status 1 after its five-second process check on Windows. Each log recorded the shutdown request, all six ports closed, all six server records disappeared and the project processes exited. No forced termination was necessary. The menu above gives a visible confirmation.

The upstream kernel specification requests a message to interrupt a running cell. Jupyter also requests an interrupt during shutdown. The guest's ipykernel 7.4.0 reported that interrupt messages are unsupported on Windows. The [Rust launcher](support/src/notebook.rs) now selects [Jupyter's standard operating-system signal](https://jupyter-client.readthedocs.io/en/stable/kernels.html#kernel-specs) in the project-local Windows copy of the specification. The upstream checkout stays intact. A new unit test checks that this is the only field changed. In six pairs of guest executions, the warning appeared in all six message runs and none of the six signal runs. Both settings produced the expected reply counts. The updated launcher also passed all 19 physics tests, six support tests and six fresh host executions with matching replies.

A separate intermittent diagnostic from the ZeroMQ messaging library, Windows socket error 10038, occurred during kernel teardown after the results had been returned. In the paired test this happened once with messages and twice with signals. The test repeated all six notebooks twice for each of three isolated package substitutions. It recurred with ipykernel 7.1.0 (1 of 12 runs), ipykernel 6.31.0 (1 of 12) and pyzmq 27.1.0 (4 of 12). All 36 commands returned success with the expected reply counts. These trials used temporary directories and left the installed packages unchanged.

### Retest after the Windows launcher and first-cell updates

A new guest download of [60497aa](https://github.com/once-ere/kelvin-wave/commit/60497aaea4848e99744edaece2a31f76312a15ff) included the [interrupt correction](https://github.com/once-ere/kelvin-wave/commit/7988bb6) and the File menu instructions in every first cell. On 17 December the guest downloaded the pinned upstream source again and compiled it and all six projects into empty build directories using the GNU tools. This repeat reused the installed packages and the guest's Cargo download cache. The result was 19 passing physics tests, six passing support tests including the new interrupt test, 122 matching replies from fresh kernels and 59 passing numerical comparisons. Regeneration on the host changed only the introductory cell and its notebook fingerprint in each project. The six media checks revalidated every still and all 576 decoded frames.

The intermittent socket diagnostic also occurred in four of twelve separate executions under Python 3.13.17 in a temporary environment. The twelve commands still exited successfully with the expected reply counts. The published instructions retain Python 3.14. The tests continued with the original 3.14.11 environment. No diagnostic was used as a substitute for checking saved answers against freshly executed results.

### Default Microsoft build in the same guest

The [two Windows build records](support/verification/windows-sandbox-builds-2026-12-17.csv) cover [60497aa](https://github.com/once-ere/kelvin-wave/commit/60497aaea4848e99744edaece2a31f76312a15ff). The `msvc` rows use Rust's default Microsoft Visual C++ tools and the `gnu` rows use the optional tools. The last column identifies the published script tested. An exit code of zero means that the command reported success. The physics test counts exclude the six shared support tests, which passed separately with each build.

The Microsoft run used its own clone and empty build folders, a separate checkout of the pinned upstream source, Rust 1.100.1 for `x86_64-pc-windows-msvc`, Microsoft linker 14.52.37032.0 and the Windows software development kit 10.0.26100.0. It shared the guest's Git, Python 3.14.11, Jupyter packages and Cargo package cache with the GNU run. No GNU build products were copied. The installer was still adding optional components during these checks.

An early build attempt at 20:14 Pacific time failed with linker error LNK1181 for `dbghelp.lib`. The Microsoft installer had already installed some libraries by then. **Wait for the full Desktop development with C++ installation to finish** before building. The desktop library arrived by 20:39 and the engine linked. The waiting PowerShell process did not report the exit status, so a fresh shell repeated the build. Between 20:46 and 20:48 the engine build, all six project builds, tests, saved-file checks, fresh notebook executions and support tests returned zero. Each fresh execution matched the script. All six `lab` commands started JupyterLab and their server logs each recorded a kernel connection.

Windows recorded two Python application errors during the Microsoft fresh executions, at 20:47:19 and 20:47:38. The same periods included the end of the third and fourth notebook runs. These are process errors even though the commands returned success and the displayed answers matched. The event records alone do not identify their cause. The separate browser run with the GNU tools and the individual interactive playback observations are documented above.

### Completed installation and final repeat

Visual Studio Build Tools 2026 version 18.13.12514.329 finished with exit code 0 at 21:01:26 Pacific time on 17 December 2026. The guest started the installer at 18:19:11. Microsoft's `vswhere` utility reported that the C++ workload was installed, the installation was complete and no reboot was required. The elapsed time of 2 hours 42 minutes applies to this sandbox. The PowerShell process that had been waiting for the earlier engine build eventually returned zero. Its subsequent checks passed after installation too.

The final clone used [a7b959d](https://github.com/once-ere/kelvin-wave/commit/a7b959d661cf432e7e3db7b9e258b0464af64589) with the same lesson files and launcher as 60497aa. The test downloaded the pinned upstream revision and compiled with the default Microsoft tools in new folders. It repeated the commands directly in PowerShell. All six projects passed the build, physics tests, saved checks and fresh executions. The shared support tests also passed. The [selected final log](support/verification/windows-sandbox-msvc-2026-12-17.txt) records the repeat after a guest restart. It includes both revision identifiers, the test counts and the Windows application error observed during that repeat.

The Sandbox viewer stopped updating during the long installation. Reconnecting and restarting the guest's desktop window manager did not restore its picture. After saving the test evidence and stopping the servers, the test restarted only the disposable guest. [Windows Sandbox preserves data across in-guest restarts](https://learn.microsoft.com/en-us/windows/security/application-security/application-isolation/windows-sandbox/). The tools and files were still present. All six JupyterLab servers launched again and connected to their kernels. The viewer remained black. The Microsoft runs therefore establish successful builds, fresh Jupyter executions and JupyterLab connections. The six interactive **Run All Cells** operations, manual saves and visual playback checks were performed earlier in this same guest with the GNU build. The later automatic saves are excluded from the interactive results.

All six final servers received shutdown requests. The independent port and process check found zero remaining listeners on their ports, zero project server records and no Cargo or posim processes. In the last command-line repeat, Windows logged a Python application error at 21:10:47 during study 6. All 33 replies and 16 numerical checks for that study still matched. The intermittent process failure remains unresolved. A passing numerical check does not establish a clean process exit for every child kernel.

### Windows kernel shutdown repair, 18 December 2026

This retest supersedes the unresolved shutdown result above. A kernel is the process that connects the browser to the Rust engine. It uses ZeroMQ, a message library, to exchange requests and replies over communication endpoints called sockets. The Windows failure occurred when the session was closing. The program running the notebook could exit successfully even when its child process crashed.

The [launcher](support/src/notebook.rs) still runs the pinned upstream `posim_kernel` module. On Windows the Rust code supplies a short Python startup command to Jupyter. [Python's module runner](https://docs.python.org/3.14/library/runpy.html#runpy.run_module) runs the original entry point. When its event loop returns normally, the command [unregisters](https://docs.python.org/3.14/library/atexit.html#atexit.unregister) the kernel application's exit callback and invokes that same [close method](https://github.com/ipython/ipykernel/blob/main/ipykernel/kernelapp.py) immediately. This lets the kernel stop its worker threads and close its sockets while Python is still running. Startup errors leave the original callback registered. The command takes no code from the notebook. The calculations, plots, video generation and checks remain Rust. There is no change to the upstream files or installed packages.

This is a repair to the order of shutdown. The tests do not identify which individual socket failed. The launcher retains signal interrupts and now rejects captured native assertions and Python fatal errors during `execute`, even with a zero exit status from the parent. This check is a second line of defence. It cannot detect a child failure that emits no diagnostic.

The fresh Windows 11 guest used Python 3.14.11, JupyterLab 4.7.0, ipykernel 7.4.0, jupyter_client 8.10.0, nbconvert 7.18.0 and pyzmq 27.3.0. The initial attempt to run copied programs without the Visual C++ runtime failed at startup and is excluded. The following measurements use the working runtime.

* With the original launcher settings from [b24edb4](https://github.com/once-ere/kelvin-wave/commit/b24edb4), three rounds of all six notebooks returned the expected output counts and zero parent status. Four of the 18 runs reported the native socket assertion, once each in studies 1 and 4 and twice in study 6.
* A separate diagnostic used Jupyter's kernel manager to start a fresh process, wait for readiness, execute `sqrt(4)`, stop the client channels, request shutdown and read the process exit status. With the original command, 6 of 24 exited with zero, 15 with one and 3 with Windows status `0x40000015`. Only the last three are counted as native crashes. With the revised command all 60 exited with zero. No retries were discarded.
* On the host all 19 physics tests, the five shared unit tests and the three publication tests passed. Each project also passed formatting, Clippy with warnings denied, `check`, `execute` and `media`. The host used Rust 1.100.1 for `x86_64-pc-windows-msvc`, Python 3.14.5 and ipykernel 7.1.0.
* The [per-project results](support/verification/windows-shutdown-2026-12-18.csv) record six more rounds of the full notebooks in the guest, using the rebuilt programs. All 36 executions passed. Each round matched all 122 replies and all 59 numerical comparisons. No Windows Application event 1000, 1001 or 1002 for Python, posim or the desktop window manager appeared from 04:22:29 through 04:24:29 Pacific time. No Python or posim process was left. The error-byte column measures the Rust program's standard error stream. The launcher checks the separate output of nbconvert internally.

To repeat the full stress test, build as above, then run the following in the repository root. In Windows Event Viewer open **Windows Logs → Application** and check the same time interval for errors from `python.exe`. A finite run cannot exclude every timing-dependent failure.

```powershell
Get-Date
foreach ($round in 1..6) {
    foreach ($study in Get-ChildItem -Directory -Filter '0*') {
        Push-Location (Join-Path $study.FullName 'rust')
        try {
            cargo run --release --locked -- execute
            if ($LASTEXITCODE -ne 0) { throw "Failed in $study on round $round" }
        } finally { Pop-Location }
    }
}
Get-Date
```

## Short Windows Sandbox session with the Microsoft build

Use this route to run all six notebooks in a new Windows 11 desktop without waiting there for the C++ installer. The **host** is the physical computer. The **guest** is its disposable Windows Sandbox desktop. The **Microsoft build** here means Rust compiled for `x86_64-pc-windows-msvc` with Microsoft's Visual C++ tools. The C runtime supplies standard routines the compiled programs use. The default build expects a runtime file on the computer. The optional [packaging program](support/windows/src/main.rs) links that runtime into each executable. Both builds use the same Rust sources and pinned engine.

### Prepare on the host

1. Use a Windows 11 Intel or AMD computer with [Windows Sandbox installed](https://learn.microsoft.com/en-us/windows/security/application-security/application-isolation/windows-sandbox/windows-sandbox-install/), fused multiply-add and 16 GiB of spare memory. Follow [First setup](#first-setup) on the host through the Git downloads and checkout of rustSolveIt. Stop just before `Push-Location .upstream`. Use the default Microsoft tools. Python is needed only inside the guest for this route. Use a fresh clone if you have edited tracked files. Keep your original work.
2. In PowerShell at the top of `kelvin-wave`, run these commands. The helper is a separate Cargo project with its own source, lockfile, tests and build folder. It builds the six projects and the engine in their own directories, packages committed lessons with the required kernel files, and runs each copied executable's `check`.

```powershell
cargo test --manifest-path support/windows/Cargo.toml --release --locked
cargo run --manifest-path support/windows/Cargo.toml --release --locked
```

3. Wait for six **PASS** lines and **Open** followed by a path ending in `Lessons.wsb`. Paste that path into File Explorer's address bar and press Enter. Use one viewer window. The configuration uses [Microsoft's software renderer](https://learn.microsoft.com/en-us/windows/security/application-security/application-isolation/windows-sandbox/windows-sandbox-configure-using-wsb-file) by disabling the virtual graphics processor. It maps only the generated input directory, read-only, to `C:\Input`. It runs no logon command. Keep that folder in place.

### Run in the guest

1. Wait for the guest taskbar. Check that Start opens and closes. For a stale picture, bring the viewer to the foreground and press Escape. If the desktop stays black, preserve anything needed from the guest before discarding it. Reopen the same generated file in a fresh session. The host build remains available. Closing Windows Sandbox discards unsaved guest work and files saved only inside it.
2. In the guest install Python using step 3 of [First setup](#first-setup). Open a new PowerShell window **inside the guest** and run the following. The read-only package needs a writable copy so that Jupyter can save changes.

```powershell
python -m pip install jupyterlab ipykernel nbconvert
python -m pip check
Set-Location $env:USERPROFILE
Copy-Item -Recurse C:\Input\kelvin-wave .
Set-Location kelvin-wave\01-shallow-water/rust
.\target\release\shallow-water.exe check
.\target\release\shallow-water.exe lab
```

3. Expect **No broken requirements found**, **PASS**, and a browser tab with the notebook. Start at **Run the lesson** in the first cell. Use **Run → Run All Cells**, inspect the two still images and play the video through 0:08. Save with **Ctrl+S**, choose **File → Shut Down**, confirm and wait for the PowerShell prompt to return. The tab may close automatically. If it shows **Server stopped**, close it. From the same folder use `.\target\release\shallow-water.exe execute` to compare a fresh execution. Use the full host checkout for development or rebuilding.
4. For each next lesson run `Set-Location ../..` then enter its folder with `Set-Location`. Replace the program name in the three commands above with the corresponding name below.

| Guest folder | Executable in `target\release` |
|---|---|
| `01-shallow-water/rust` | `shallow-water.exe` |
| `02-baroclinic-ocean/rust` | `baroclinic-ocean.exe` |
| `03-rotating-channel/rust` | `rotating-channel.exe` |
| `04-equatorial-topology/rust` | `equatorial-topology.exe` |
| `05-warming-climate/rust` | `warming-climate.exe` |
| `06-fjords-lakes/rust` | `fjords-lakes.exe` |

### Display test on 18 December 2026

The earlier viewer froze during an installation that took 2 hours and 42 minutes. The package moves compilation outside that session and makes the guest replaceable. This is a workaround for the viewer failure. Its precise Windows cause is unknown. The test changed no host display, power or security settings.

The first diagnostic guest needed a [Microsoft Visual C++ Redistributable](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist) for the ordinary build. The installer had a valid Microsoft Corporation signature and reported version 14.44.35211.0. In a second fresh guest running Windows build 26100, the packaged Microsoft programs passed all six checks before installing Python, Rust, Build Tools or the redistributable. The system copy of `vcruntime140.dll` was absent. All seven executable hashes matched the host. The packaging tests passed and Clippy reported no warnings in the helper.

The test used the generated configuration through the [Windows Sandbox command line](https://learn.microsoft.com/en-us/windows/security/application-security/application-isolation/windows-sandbox/windows-sandbox-cli), with one additional empty writable folder for test records. The published configuration omits that extra folder. The controller used the same guest commands with hidden PowerShell windows and separate working directories for the six programs. This test covers software display and execution of host-built programs. The previous day's tests cover compiler installation and compilation inside the guest.

### Interactive Microsoft build in Edge on 18 December 2026

All six lessons ran in Microsoft Edge inside the second Windows 11 Sandbox described above. The installed Edge executable reported version 159.0.4402.55. This measures the file on disk. The first browser session was already running when the version was recorded. This completes the interactive test that the black viewer prevented on 17 December. The [packaging instructions](#prepare-on-the-host) reproduce the build. The host used Rust 1.100.1, Cargo's locked release build and the Microsoft target `x86_64-pc-windows-msvc`. The compiler option `+crt-static` includes the C runtime in each program. The engine also used `+fma` for fused multiply-add. The packaged lessons and launcher came from [219a8f1](https://github.com/once-ere/kelvin-wave/commit/219a8f1) and were identical in [27e22d4](https://github.com/once-ere/kelvin-wave/commit/27e22d4). The engine revision was [266393f](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/commit/266393f94aeae2f2bdc30c1062e0d3b69052a5ae).

The guest passed its initial six checks without the Visual C++ Redistributable. A separate exercise installed Microsoft's signed redistributable 14.52.37025.0 in this guest before the interactive test resumed. The seven program fingerprints still matched the host before and after playback. The guest used Python 3.14.11, JupyterLab 4.7.0, ipykernel 7.4.0, jupyter_client 8.10.0, nbconvert 7.18.0 and pyzmq 27.3.0. The package dependency check passed.

#### What appeared on screen

At 05:10 Pacific time the guest had six running servers, each with its own kernel. In each tab the tester selected **Run → Run All Cells**, checked the numbered results and **Idle**, saved with **Ctrl+S**, scrolled back to the graph, compared the colour figure to the player's first frame and clicked Play. All six players advanced to **0:08**. The table records observations during playback. Times inside the images refer to the simulated waves.

| Lesson | Graph and starting figure | Motion in Edge |
|---|---|---|
| 1 · Shallow water | Energy falls off faster than height. The coastal crest near 400 km fades offshore. | The crest passed about 550 km at 2.067 hours. The pattern repeated at 5.609 hours. |
| 2 · Baroclinic ocean | The two currents have opposite signs. Blue lies between red edges at the equator. | The red maximum moved from about 3,700 km at 18.257 days to 7,700 km at 38.078 days. The centre was blue again at 49.554 days. |
| 3 · Rotating channel | The dashed front is steeper near 2 m. The separate solitary pulse starts at 2 m. | The pulse passed about 5 m at 3.012 seconds and reached 10 m at 7.947 seconds. |
| 4 · Equatorial topology | Both branches slope up. The initial equatorial crest at 4 lies between troughs at 2 and 6. | The crest moved to about 5.5 at 1.516 time units and reached the right edge at 4 time units. |
| 5 · Warming climate | One speed falls and the other rises from 15 m/s. The first wet region centres on 1,500 km. | That region reached about 3,800 km at 1.633 days. The pattern repeated at 4.309 days. |
| 6 · Fjords and lakes | Both currents decrease alongshore, with the fjord above the lake. The strongest red is at the mouth near the shore. | A weaker red region travelled inland past about 9 km at 4.421 hours and 20 km at 9.347 hours. The cycle ended at 12 hours. |

#### Independent checks of the saves, media and shutdown

* The [six browser saves](support/verification/windows-sandbox-msvc-edge-2026-12-18.csv) were copied out and verified before shutdown. Each row gives the guest file time, code cell and result counts, last result, and SHA-256 fingerprints of the saved and published files. A fingerprint identifies the exact bytes. Earlier automatic saves at 04:30 were excluded. The comparison joined arrays of text lines, checked every cell type and source, required the posim kernel and consecutive execution numbers starting at one, and compared every displayed result in order. All 122 results across 20 code cells matched. JupyterLab's file formatting differs from the published formatting.
* The [media measurements](support/verification/windows-sandbox-msvc-media-2026-12-18.csv) include the fingerprints of the graph, figure and video in each guest project. All 18 matched the files checked on the host using the packaged programs and the [media procedure](#checking-the-plotted-values-in-the-published-media). Each of the 12 curves passed with 479 to 481 matches out of 481. All six initial pictures matched at all 16,767 sampled locations. The separate decoder checked all 576 frames. The largest frame average was 1.4411 out of 255. These measurements concern the files. The browser check established visible motion and completion in each player.
* After **File → Shut Down** and confirmation, Edge closed each tab automatically. At 05:20:36 no server or kernel records remained, no Python or posim process remained and no listener remained on ports 8888 through 8892 or 8954. All six logs contained shutdown messages. None contained the earlier socket error, a native assertion, a Python fatal error, an ignored exception, a traceback or a Jupyter error line.
* In the guest each project then passed `check` on its saved notebook and `execute` with a fresh kernel. Each pass matched all 122 results and all 59 numerical comparisons across the six projects. The guest Application log contained no events numbered 1000, 1001 or 1002 mentioning Python, posim or the desktop window manager from 04:27:18 through 05:21:28 Pacific time. The viewer stayed responsive. These observations do not rule out intermittent failures on other runs.

#### Correction to the shutdown instructions

The six automatic tab closures exposed an ambiguity in the original instructions. A reader could wait for a **Server stopped** message in a tab that had disappeared. The [first-cell template](support/start.md) now covers both outcomes and explains when to use **Ctrl+C**. The [publication test](support/tests/publication.rs) checks this guidance in all six notebooks.

The host rebuilt the six Microsoft executables and regenerated each project with its `build` command. A byte comparison with the package used in Edge found only the replacement of the shutdown sentences in each introductory cell. Each corresponding notebook fingerprint changed. The code, outputs, tables, scripts, figures, graphs and videos were unchanged. The original save record above refers to the version before this wording change. All 19 physics tests, eight shared tests and two packaging tests passed. The new executables passed `check` and `media` again with the same counts and errors shown in the media record.

#### Retest of the published correction

The host repackaged [f795368](https://github.com/once-ere/kelvin-wave/commit/f795368) with the same Cargo commands. The pinned upstream dependency `spec_math` emitted two deprecation warnings for its floating-point constants. The build succeeded. The test mapped only the new package as a further read-only input and copied it to a separate working folder in the same guest. The [program fingerprints and selected guest log](support/verification/windows-sandbox-msvc-retest-2026-12-18.txt) record the exact programs checked.

The revised instructions appeared under **Run the lesson**. All six lessons were run and saved again using **Run → Run All Cells** and **Ctrl+S** in Edge. The [revised save record](support/verification/windows-sandbox-msvc-revised-2026-12-18.csv) covers the notebooks now published. All sources and 122 results matched across 20 code cells. The 18 media fingerprints matched the first run. The visual observations above apply to those same files. The second pass tested the new text, execution, saves and shutdown.

All six tabs again closed automatically after **File → Shut Down** and confirmation. Before and after the six additional fresh executions, the test found no Python or posim process, no remaining server or kernel records and no listener on the six test ports. All six `check` and six `execute` commands passed. No matching Windows Application error or hang was recorded through 05:29:37 Pacific time.

## Clean Windows 11 Sandbox build and interactive test

On 18 December 2026 all seven Rust programs were compiled, linked and run inside a new Windows 11 Sandbox. All six lessons passed in JupyterLab there. The **guest** is the temporary Windows system inside Sandbox. The **host** is the computer running Sandbox. The guest downloaded all source code and tools itself.

| Evidence from this run | What to check |
|---|---|
| [Selected guest log](support/verification/windows-sandbox-native-2026-12-18-build.txt) | Starting state, software versions, signatures, compiler records, program fingerprints, running processes and shutdown |
| [JupyterLab saves](support/verification/windows-sandbox-native-2026-12-18-saves.csv) | Local save times, cell counts, number of results, final displayed values and file fingerprints |
| [Measurements by lesson](support/verification/windows-sandbox-native-2026-12-18-media.csv) | Rust tests, numerical checks, graph and frame measurements, movie format and fingerprints of all 18 media files |

### What the guest built

The [Sandbox configuration](support/windows/Kelvin.wsb) allocated 16,384 MB and disabled the virtual graphics processor, microphone and camera. This test added one empty writable folder for guest logs and saved notebooks. The host used the [Sandbox command line](https://learn.microsoft.com/en-us/windows/security/application-security/application-isolation/windows-sandbox/windows-sandbox-cli) to run PowerShell under the signed-in guest account. The interactive work used the visible Sandbox desktop.

At 05:33:24 Pacific time the guest reported 64-bit Windows 11 Enterprise, build 26100. The initial checks found no Git, Rust, Cargo, C++ compiler, linker, Python, Jupyter or FFmpeg commands. The standard Visual Studio, Windows Kits, Rust and project directories and the system copy of `vcruntime140.dll` were absent. All times in the records use the local offset UTC−08:00.

The **Microsoft build** here means that Rust's compiler, `rustc`, compiled the Rust source for `x86_64-pc-windows-msvc`. Microsoft's linker, `link.exe`, joined the compiled code and libraries into Windows programs. Microsoft Visual C++ supplied the linker and support libraries. The Windows software development kit supplied Windows headers and libraries. The six lesson programs each start JupyterLab and perform checks. The seventh program, `posim.exe`, evaluates the notebook expressions through the rustSolveIt kernel.

The **runtime** is support code that a running program calls. A dynamic-link library is a separate file Windows loads into a process. Here all seven programs imported `VCRUNTIME140.dll`. The preceding [host package test](#interactive-microsoft-build-in-edge-on-18-december-2026) built the runtime into the programs. A valid Windows digital signature identified its publisher as Microsoft Windows Software Compatibility Publisher, organization Microsoft Corporation. The signature applies to that library. The new Rust executables are local builds. A SHA-256 fingerprint is a value computed from all the bytes of a file. It lets us check which copy ran.

### How the guest obtained the tools

For ordinary use follow [First setup](#first-setup) and let Build Tools finish. The following details reproduce the specific tool selection in this test. **The complete Visual Studio Build Tools installation was still in progress at 05:51:01.** This run demonstrates compilation, linking, execution and shutdown with the files below. It does not measure a completed installation of the full workload.

1. The guest installed Git for Windows 2.56.1.windows.2, Rust and Cargo 1.100.1 with the default Microsoft target, and Python 3.14.11 via the Python install manager. Rust setup ran while Build Tools was installing. The Jupyter packages in the log passed `python -m pip check`.
2. The guest checked the SHA-256 fingerprint and Microsoft signature of the [Build Tools installer](https://download.visualstudio.microsoft.com/download/pr/9c7f87fc-cb71-46b9-8031-d25fdb20ff5a/dea6ceb162acfebec31d8e3b64f9e6b03dd7383cc43352061ea8d55217a71129/vs_BuildTools.exe). It started installation with [these options](https://learn.microsoft.com/en-us/visualstudio/install/use-command-line-parameters-to-install-visual-studio) `--quiet --wait --norestart --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended`. The installer reported version 18.13.12514.329.
3. In the guest, the installer downloaded the five archives listed under **Build Tools payload.vsix files** in the log. For each package identifier, the test located its versioned folder under `C:\ProgramData\Microsoft\VisualStudio\Packages`. It compared the SHA-256 value of `payload.vsix` with the matching package's payload entry in the installer's `catalog.json`. It then extracted the `Contents/VC/*` entries from each archive with `tar.exe -xf $file -C $output 'Contents/VC/*'`, where `$file` is the archive path and `$output` is the new folder `$HOME\build-tools\compiler`. This depends on this installer layout and the packages still being present. Windows reported valid Microsoft Corporation signatures for `link.exe`, `cl.exe` and `lib.exe`.
4. In `$HOME\build-tools`, the test used the Microsoft-signed [NuGet program](https://dist.nuget.org/win-x86-commandline/latest/nuget.exe) version 8.0.1 to obtain the [64-bit Windows kit](https://www.nuget.org/packages/Microsoft.Windows.SDK.CPP.x64/10.0.26100.9457) and its common files. Both packages passed the Microsoft author and NuGet repository signature checks. The commands below show the package selection and how to set the same search paths in a guest PowerShell window.

```powershell
$base = Join-Path $HOME 'build-tools'
Set-Location $base
.\nuget.exe install Microsoft.Windows.SDK.CPP.x64 -Version 10.0.26100.9457 -Source https://api.nuget.org/v3/index.json -OutputDirectory sdk -NonInteractive -DirectDownload -NoHttpCache
if ($LASTEXITCODE) { throw 'Windows kit download failed' }
foreach ($package in Get-ChildItem sdk -Recurse -Filter '*.nupkg') {
    .\nuget.exe verify -Signatures $package.FullName
    if ($LASTEXITCODE) { throw $package.FullName }
}

# The compiler folder name and the link.exe file version differ.
$vc = Join-Path $base 'compiler\Contents\VC\Tools\MSVC\14.52.37025'
$bin = Join-Path $vc 'bin\Hostx64\x64'
$sdk = Join-Path $base 'sdk\Microsoft.Windows.SDK.CPP.x64.10.0.26100.9457\c'
$include = Join-Path $base 'sdk\Microsoft.Windows.SDK.CPP.10.0.26100.9457\c\Include\10.0.26100.0'
$env:Path = "$bin;$env:Path"
$env:LIB = "$vc\lib\x64;$sdk\ucrt\x64;$sdk\um\x64"
$env:INCLUDE = "$vc\include;$include\ucrt;$include\shared;$include\um;$include\winrt"
$env:VCINSTALLDIR = "$base\compiler\Contents\VC\"
$env:VCToolsInstallDir = "$vc\"
$env:VSCMD_ARG_TGT_ARCH = 'x64'
$env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = Join-Path $bin 'link.exe'
$env:RUSTC_LOG = 'rustc_codegen_ssa::back::link=info'
```

### Compiling and checking the seven programs

In an initial checkout, a PowerShell command using `Start-Process -Wait` stayed open after Cargo reported completion. A separate status check returned an empty exit code. Both trials were excluded. After the verified run, the stalled PowerShell process was stopped once it had no children and no compilation was active. The recorded run used a second download into `$HOME\confirmed\kelvin-wave` in the same clean guest. Each project had its own new `target` directory. Cargo could reuse dependency downloads made inside the guest. The test read both output streams concurrently with `System.Diagnostics.Process`, waited for each program and checked its numeric exit code.

To repeat the builds, keep the environment above. Use a new `confirmed` folder. These commands show the equivalent steps in an interactive PowerShell window. The [lesson revision](https://github.com/once-ere/kelvin-wave/tree/f53c87e732d8df63f04eb3bdb1d3d493343a1303) and [engine revision](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/tree/266393f94aeae2f2bdc30c1062e0d3b69052a5ae) are fixed. Stop on any error. The option `--locked` requires the recorded dependency versions. The option `-vv` prints detailed build commands.

```powershell
Set-Location $HOME
New-Item -ItemType Directory -Name confirmed -ErrorAction Stop
Set-Location confirmed
git clone https://github.com/once-ere/kelvin-wave.git
Set-Location kelvin-wave
git checkout --detach f53c87e732d8df63f04eb3bdb1d3d493343a1303
git clone --filter=blob:none --no-checkout https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0.git .upstream
git -C .upstream sparse-checkout set .cargo posim quantum physical_object special_functions sundials_rs vendor jupyter
git -C .upstream checkout --detach 266393f94aeae2f2bdc30c1062e0d3b69052a5ae

# Start in the engine directory so Cargo reads its fused multiply-add setting.
Push-Location .upstream
cargo build --release -p posim --locked -vv
if ($LASTEXITCODE) { throw 'Engine build failed' }
Pop-Location
$lessons = Get-ChildItem -Directory -Filter '0*'
foreach ($lesson in $lessons) {
    Push-Location (Join-Path $lesson.FullName 'rust')
    cargo build --release --locked -vv
    if ($LASTEXITCODE) { throw $lesson.Name }
    Pop-Location
}
$env:RUSTC_LOG = ''
```

All seven builds returned zero. The upstream `spec_math` dependency used two deprecated Rust constants, `std::f64::NAN` and `std::f64::INFINITY`. Each final compiler trace named the same Microsoft linker, version 14.52.37032.0. Its `/dump /headers` and `/dump /dependents` reports showed a 64-bit x86 program, linker version 14.52 and the runtime import for each executable. At 05:42:14 the six launchers and six engine processes had the expected executable fingerprints. All twelve had loaded the signed `VCRUNTIME140.dll` from the guest's linker directory, version 14.52.37032.0. Keep that directory on the search path when starting the lessons this way.

The guest used FFmpeg 8.1.1 Essentials for decoding and its companion `ffprobe` to count frames. The archive fingerprint matched the [Windows Package Manager record](https://github.com/microsoft/winget-pkgs/blob/master/manifests/g/Gyan/FFmpeg/Essentials/8.1.1/Gyan.FFmpeg.Essentials.installer.yaml). Extract the archive under `$base` for the commands below. Run them in the repository root. Each program name is its folder name without the number and hyphen.

```powershell
$env:Path = "$base\ffmpeg-8.1.1-essentials_build\bin;$env:Path"
cargo test --manifest-path support/Cargo.toml --release --locked
if ($LASTEXITCODE) { throw 'Shared tests failed' }
cargo test --manifest-path support/windows/Cargo.toml --release --locked
if ($LASTEXITCODE) { throw 'Packaging tests failed' }
foreach ($lesson in $lessons) {
    Push-Location (Join-Path $lesson.FullName 'rust')
    $exe = '.\target\release\' + $lesson.Name.Substring(3) + '.exe'
    cargo test --release --locked
    if ($LASTEXITCODE) { throw $lesson.Name }
    foreach ($action in 'check','media') {
        & $exe $action
        if ($LASTEXITCODE) { throw "$action failed in $lesson" }
    }
    ffprobe -v error -count_frames -select_streams v:0 -show_entries stream=codec_name,width,height,nb_read_frames,avg_frame_rate:format=duration -of json videos/wave.webm
    if ($LASTEXITCODE) { throw 'Movie inspection failed' }
    Pop-Location
}
```

### What happened in the six JupyterLab tabs

To run the lessons one at a time, stay in this PowerShell session. From the repository root, enter the Rust folder of a numbered lesson, for example `Set-Location 01-shallow-water/rust`. Run `.\target\release\shallow-water.exe lab`, substituting the corresponding program name for each study. Follow [Run the lesson](#run-the-lesson). After shutdown, run that same executable with `check` and then `execute` in place of `lab`. Return with `Set-Location ../..` before starting the next lesson.

For this test the six launchers ran concurrently in their respective folders. Each opened a distinct server in Microsoft Edge inside the guest. The Edge file version was 159.0.4402.55. In each tab I chose **Run → Run All Cells**, checked the numbered results and **Idle**, saved with **Ctrl+S**, viewed the graph and figure, then played the embedded video from **0:00 to 0:08**. The times inside the pictures describe the model. Positions estimated from the axes are approximate.

| Lesson and server port | Graph and initial figure | Motion observed in the player |
|---|---|---|
| 1 · Shallow water · 8888 | Energy declined faster offshore than crest height. The crest near 400 km faded away from the shore. | It passed about 550 km at 2.126 hours and 710 km at 4.369 hours. The pattern repeated at 5.609 hours. |
| 2 · Baroclinic ocean · 8889 | Currents at the equator had opposite signs, about +9.34 and −0.49 cm/s. A blue centre separated red edges. | The red maximum reached about 3,700 km at 18.257 days and 7,800 km near 39 days. The centre was blue again at 49.554 days. |
| 3 · Rotating channel · 8890 | The dashed front was steeper near 2 m. The separate solitary crest started at 2 m and weakened across the channel. | It passed 5 m near 3.012 seconds, then 8.2 m near 6.19 seconds, and reached 10 m at 7.947 seconds. |
| 4 · Equatorial topology · 8891 | The straight Kelvin and curved Yanai branches rose. The equatorial crest at 4 lay between troughs at 2 and 6. | In the scaled coordinates the crest passed 5.5 at time 1.516 and 7.1 at 3.116. It reached the right edge at time 4. |
| 5 · Warming climate · 8892 | The two speeds diverged from 15 m/s toward 6.61 and 16.12 m/s. Wet regions started near 1,500 and 7,500 km. | The first moved to about 3,700 km at 1.587 days and 6,100 km at 3.311 days. The pattern repeated at 4.309 days. |
| 6 · Fjords and lakes · 8786 | Both currents weakened with distance. The fjord current exceeded the lake current. Red was strongest at the mouth near the shore. | The red band travelled inland to about 10 km at 4.547 hours and 20 km at 9.221 hours. The cycle ended at 12 hours. |

### Cross-checks and shutdown

* **Numerical results.** All 19 physics tests, eight shared tests and two packaging tests passed inside the guest. The six checks before launch passed all 59 numerical comparisons.
* **Browser saves.** Before shutdown I copied out the six saved notebooks and verified their fingerprints against the guest. The comparison required the `posim` kernel, matching cell types and source text, consecutive execution counts from one and exactly the expected results in order. It joined text stored as arrays of lines before comparing. All 20 code cells and 122 displayed results matched. Saving in JupyterLab changed the file representation, which explains the separate saved and published fingerprints.
* **Media.** The 18 guest files matched the published files byte for byte by SHA-256. The guest ran the [Rust media checks](support/src/draw/audit.rs) on those files. On each of 12 curves, 479 to 481 of 481 predicted locations had the expected colour within five pixels along each axis. The required minimum was 475. All six still figures matched the model exactly at 16,767 sampled field locations each.
* **Video frames.** Each movie was an eight-second AV1 video, 1,000 by 560 pixels at 12 frames per second. The decoder read all 96 frames per movie, 576 in total. The test sampled the same 16,767 locations in every frame. No two consecutive sampled fields were identical. For each frame the test averaged the absolute differences from predicted red, green and blue values, each on a scale from 0 to 255. The largest frame average was 1.4411, below the limit of 5. The sampling excludes borders and labels. The interactive check covered the visible labels and playback.
* **Shutdown.** I chose **File → Shut Down** and confirmed separately for each server. All six tabs closed automatically. At 05:50:07 all six logs contained shutdown messages and no matching Python fatal error, assertion, traceback, ignored exception, socket error 10038 or Jupyter error line. No Python or posim processes, Jupyter server or kernel records, or listeners on the six ports remained.
* **Repeat after shutdown.** All six `check` and six `execute` commands returned zero. The fresh kernels reproduced all 122 results and the 59 numerical checks passed again. Each execution's error stream was empty. The shutdown checks still passed and all seven executable fingerprints were unchanged. From 05:33:24 to 05:50:56 the Windows Application log showed no event numbered 1000, 1001 or 1002 mentioning `python.exe`, `posim.exe` or `dwm.exe` (Desktop Window Manager). The viewer stayed responsive throughout the interactive test. These observations cover this run only.

## Apple silicon and Ubuntu ports

The [installation guide](ports/README.md) and [port notes](ports/PORTING.md) cover the two native builds. The initial [code change](https://github.com/once-ere/kelvin-wave/commit/72db98076822f60c7812cea042ff8d8888e9bbea) selects the platform executable and interpreter and registers the actual font family for new plots. It keeps each lesson's own Cargo project and output directory. No scientific model or notebook expression changed. Only the first cell and its associated file fingerprint changed in each published lesson.

Both project names use **rustSolveIt** with a capital I. The downloaded [Apple silicon source](https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0/tree/f656982a9eed262f5d99a7dba1753f3f19171f87) and [Linux source](https://github.com/once-ere/rustSolveIt_linux_SUNDIALS_7_8_0/tree/c5eb83d9e27a7b3c7fc98823a87686e001121b2c) each supply a Cargo lock file, the calculator, the kernel module and the kernel specification. The [setup script](ports/engine.sh) fixes the two revisions and checks the processor and Rust host before building.

### Ubuntu under Windows on 18 December 2026

A separate Ubuntu 24.04 environment under Windows Subsystem for Linux 2 used the x86-64 Linux engine, Rust 1.93.1, Python 3.12.3, JupyterLab 4.7.0, ipykernel 7.4.0, nbconvert 7.18.0 and FFmpeg 6.1.1. The engine was built from a full Linux clone with `cargo build --release --locked -p posim`. All six terminal transcripts agreed with the published transcripts. The revised first cells passed [the verification script](ports/verify.sh) in that checkout. All 19 physics tests, eight shared tests, 59 numerical comparisons and 122 displays passed. The 12 curves, six initial figures and 576 decoded frames passed. The largest mean absolute colour difference in one frame was 1.4411 out of 255. This was a command-line test including fresh kernel execution.

### Native runs on 18 December 2026

The [first run](https://github.com/once-ere/kelvin-wave/actions/runs/50315326707) tested [72db980](https://github.com/once-ere/kelvin-wave/commit/72db98076822f60c7812cea042ff8d8888e9bbea). A [second run](https://github.com/once-ere/kelvin-wave/actions/runs/50316867130) tested [f908f5b](https://github.com/once-ere/kelvin-wave/commit/f908f5b449b20ff0d5922bb06ae39bb9666e887e), including all six revised first cells. All six jobs passed. The [workflow](.github/workflows/native-ports.yml) used GitHub-hosted machines with development tools preinstalled. Each machine used Rust and Cargo 1.100.1, JupyterLab 4.7.0, ipykernel 7.4.0 and nbconvert 7.18.0.

| Second run and processor | Python | FFmpeg | Worst frame average, published | Worst frame average, regenerated |
|---|---|---|---:|---:|
| [macOS 15.8.3, Apple silicon](https://github.com/once-ere/kelvin-wave/actions/runs/50316867130/job/155209124265) | 3.13.17 | 9.1 | 1.5992 | 1.5992 |
| [Ubuntu 24.04.5, x86-64](https://github.com/once-ere/kelvin-wave/actions/runs/50316867130/job/155209123895) | 3.13.18 | 6.1.1 | 1.4411 | 1.4338 |
| [Ubuntu 26.04.1, x86-64](https://github.com/once-ere/kelvin-wave/actions/runs/50316867130/job/155209124371) | 3.13.18 | 8.0.1 | 1.4411 | 1.4338 |

Each job compiled its pinned engine and six independent lesson programs. The 19 physics and eight shared Rust tests passed. Each machine checked the saved notebooks and executed all six through fresh kernels. Across the six lessons, 122 displayed results matched the terminal scripts and 59 numerical comparisons passed. The server test then started JupyterLab separately for each study, confirmed the posim kernel specification and notebook, requested the Lab page and shut the server down. The runner regenerated all six notebooks, tables, graphs, figures and movies in its own copy and repeated the checks, including fresh execution and all eight shared tests.

The [per-lesson record](ports/verification/2026-12-18.csv) contains 72 rows. Each combination of run, machine and lesson has one row for the published files and one for the regenerated files. Display and numerical counts describe one execution or check. Each set of six movies passed the model comparison at 16,767 field locations in every one of 576 frames. The frame average measures absolute colour differences on the 0 to 255 scale. Every average was below 5. Every rebuilt movie also reported AV1, 1,000 by 560 pixels, 96 frames at 12 frames per second and 8 seconds duration.

In the separate local Ubuntu checkout I inspected all six regenerated graphs and six regenerated field pictures. The titles, legends, units and axes were visible without clipping. The native jobs tested JupyterLab servers, kernels, decoded movies and label presence automatically. They did not exercise browser controls or test installation on a bare Mac. The Windows visual records describe separate interactive runs.

## Windows Sandbox installer delay on 18 December 2026

**Historical record of the morning attempt.** The follow-up was skipped in that guest. The [earlier interactive run](#clean-windows-11-sandbox-build-and-interactive-test) used tools extracted in that guest. A [separate evening test in a new guest](support/verification/sandbox-148eab7/README.md) completed the selected Build Tools installation and ran the rewritten notebooks interactively.

In the same Windows 11 build 26100 guest, the Visual Studio installer was waiting for Windows Software Development Kit (SDK) packages. The main setup log stayed on one line while the individual Windows Installer logs advanced. At 07:11:49 Pacific time, [36 completed SDK packages](support/verification/windows-sandbox-sdk-timing-2026-12-18.csv) each showed a delay of 120.151 to 120.247 seconds between **Verifying package** and **has a digital signature** in the software restriction policy check. Together these intervals accounted for 72 minutes and 7.206 seconds. Each selected package subsequently reported success code zero.

The table uses local time on 18 December, UTC−08:00. For each numbered package log under the guest's temporary folder, the first interval is the difference between those two timestamps. The second runs from the signature message to the success message. Both durations are in milliseconds. These measurements locate the wait in the log. They do not identify the internal operation responsible for every second of it.

The symptom matches [Windows Sandbox issue 68](https://github.com/microsoft/Windows-Sandbox/issues/68). The reported workaround changes Smart App Control. This test left the security settings alone and ended the monitoring command while the installer continued in the guest. No completed installation, subsequent build or additional Windows playback result is inferred.
