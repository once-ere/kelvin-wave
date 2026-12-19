# JupyterLab on Apple silicon and Ubuntu, 19 December 2026

**All six rewritten notebooks passed on each of three systems.** [JupyterLab](../../README.md) is the program that opens the notebooks in a web browser. In these tests software operated Chromium, the browser. It selected the same menus and players a student uses.

Each row covers a separate installation. Rust compiled the calculator and all six lesson programs on the computer that would run them. Each lesson contains five still images (two diagrams, two graphs and a map) and two videos. The browser tests used the published files. A second set of computers generated the files again in disposable copies and checked those results separately.

| Operating system and processor | Python in the browser test | Notebook saves | Matching results | Matching stills | Videos completed |
|---|---|---:|---:|---:|---:|
| [macOS 15.8.3 on Apple silicon](https://github.com/once-ere/kelvin-wave/actions/runs/50449381264/job/155663786700) | 3.13.18 | 6/6 | 122/122 | 30/30 | 12/12 |
| [Ubuntu 24.04.5 on x86-64](https://github.com/once-ere/kelvin-wave/actions/runs/50449381264/job/155663786559) | 3.12.3 | 6/6 | 122/122 | 30/30 | 12/12 |
| [Ubuntu 26.04.1 on x86-64](https://github.com/once-ere/kelvin-wave/actions/runs/50449381264/job/155663786377) | 3.14.4 | 6/6 | 122/122 | 30/30 | 12/12 |

**Scope of a clean installation.** A **job** is one sequence of commands on a single computer. Each GitHub job started on a new temporary computer with a fresh copy of the repository. The three browser jobs confirmed that no project calculator, Python environment or compiled lesson folder was present. Each used new folders for the Rust compiler and its packages, created a private Python environment and built the native programs from source. The system's `file` command confirmed the processor architecture of all seven executables. GitHub supplies developer tools including Git for downloading source code, rustup for installing Rust and, on the Mac, Apple's developer tools. The test did not install the operating systems or exercise those first-time installers. The Ubuntu jobs used a virtual display, which draws the desktop in memory. This was automated interaction in graphical Chromium, with no testing in Safari or Firefox.

## What the numbers mean

A **cell** is one block of text or code in a notebook. The **kernel** is the running program that evaluates the code. Here it calls the rustSolveIt calculator, `posim`. A single code cell can return several results. The six lessons contain 98 cells, including 20 code cells with a total of 122 results. The 59 numerical comparisons check selected quantities against separate Rust calculations.

| Lesson | All cells | Code cells | Results | Numerical comparisons | Last result, rounded |
|---|---:|---:|---:|---:|---:|
| 1 · Shallow water | 18 | 3 | 14 | 6 | 0.864665 |
| 2 · Baroclinic ocean | 15 | 3 | 19 | 9 | 49.55372 |
| 3 · Rotating channel | 15 | 3 | 21 | 9 | 2.41446 |
| 4 · Equatorial topology | 17 | 4 | 14 | 9 | 0.606531 |
| 5 · Warming climate | 16 | 3 | 21 | 10 | 837.09481 |
| 6 · Fjords and lakes | 17 | 4 | 33 | 16 | 0.736403 |

The [Rust publication tests](../../../support/tests/publication.rs) locate the explanatory diagrams between the expert and student headings and read the pictures back from disk. Each installation ran 19 physics tests, six tests of the comparisons and eight shared tests. The regeneration jobs repeated the eight shared tests after rebuilding. That gives 33 distinct tests and 41 test executions in each regeneration job.

### Graphs and moving pictures

A **frame** is one picture in a video. Each of the twelve videos contains 96 frames, each 1,000 pixels wide and 560 pixels high. The file specifies 12 frames per second for eight seconds. The last picture starts at about 7.917 seconds. Time on the axes or inside a video represents the physical model and can be much longer.

* The [first graph check](../../../support/src/draw/audit.rs) calculates 481 points on each curve. It looks for the intended colour within five pixels horizontally and vertically, allowing for dashes and intersections. At least 475 points must match. The smallest observed count was 479.
* A **colour channel** is the red, green or blue part of a pixel, on a scale from 0 to 255. At 16,767 locations on each map the Rust program checks all three channels against the model. In the initial still every sampled colour matched exactly. In a video, compression changes some colours. The program averages the absolute channel differences across the sampled locations for each frame. The largest frame average in the tests was 1.5992, below the limit of 5. Individual pixels may have larger differences. Consecutive sampled maps had to differ.
* The [second graph check](../../../support/src/draw/profiles.rs) tests 480 positions along each of two curves, both in the still and in every frame. It requires at least 475 matches per curve and a change in each panel between frames. Both curves reached 480 in every check.
* FFmpeg decoded the videos for the Rust tests. Its companion program `ffprobe` measured frame count, dimensions, frame rate, duration and the AV1 video compression format in the regenerated files. For each published video in the browser test, it also checked the 96 frame times against the multiples of one twelfth of a second rounded to milliseconds. A millisecond is one thousandth of a second.

## What the browser test did

The [browser program](../../browser/lessons.cjs) launched each compiled lesson with the `lab` option in its own temporary directory. It cleared all code outputs and execution numbers **before** starting the server. It opened the authenticated notebook in a graphical Chromium window, waited for the expected kernel to become idle, clicked **Run → Run All Cells** and used the operating system's save shortcut.

After saving, the program read the file that JupyterLab wrote. It required the same ordered cell types and source text, consecutive code-cell numbers starting at 1, and identical text for every result. It scrolled to each picture, compared the decoded pixels with a second decode of the checked-in file, and clicked each video. It measured a complete playback without taking screenshots. Only then did it replay the same video to capture a picture, pausing after the capture. After **File → Shut Down** and confirmation, the server and kernel had to shut down cleanly. The test checked the server's exit, shutdown messages and removal of its connection files. It then ran the compiled lesson's `check` command on the saved notebook and compared the cell contents again.

**Reading the video measurements.** The browser calls a test function as it sends video frames for display. The test records distinct picture times from those calls. It requires at least 90 of the 96 expected times, an observation within the first 100 milliseconds and another after 7.8 seconds, and an end time of exactly eight seconds. The `missing_ms` column lists times absent from these observations. A blank means all 96 were observed. The first picture can be on screen before observation begins. A missing observation alone does not establish a dropped frame. The `browser_dropped` and `browser_total` columns are Chromium's own playback counters. They describe the player, so the independent count of frames in the file comes from `ffprobe`.

**Final result.** All 36 uninterrupted playbacks reached eight seconds, with zero dropped frames reported by Chromium. Every comparison video produced 96 distinct times. Each map video produced 95, starting at 83 milliseconds. Only time zero was absent. All 36 files contained all 96 encoded times, including zero. The browser's total counter was 96 for the maps and 100 for the comparisons. The latter does not imply four extra encoded pictures. The independent checks decoded precisely 3,456 frames across the three sets of published files.

## Review of the browser captures

The test took one picture of each still and one during each playback. I checked each of the 90 still captures against its source using a second image decoder on the review computer. Every capture contained all 1,000 × 560 pixels in their original positions relative to one another. Fractional placement by the browser sometimes included one extra row on the top or bottom. The check tried both possible starting rows without rescaling the image. No image pixels were cropped or covered.

I reviewed the pictures side by side, comparing the diagrams with their captions, the graphs with the stated quantities and the video images with the corresponding stills. All axes, legends, scales, arrows and simulation clocks were visible. No empty player, clipped label or missing picture appeared.

| Lesson | Two explanatory diagrams | Graphs, map and motion |
|---|---|---|
| 1 | A and B share one elevation. The taller water column is over B. The horizontal force points toward lower pressure. | The energy fraction falls faster than the height fraction. At 2.598 model hours the red coastal band has moved east. The 10 m case gives a smaller offshore amplitude than the 40 m case. |
| 2 | The upper and lower flows oppose each other. The two red arrows point toward the equator. | The layer velocities have opposite signs. At 22.951 model days the centre of the map has changed from blue to red. The equal-depth and unequal-depth crests occupy different positions. |
| 3 | Elevation decreases from 4.00 to 2.41 mm across the channel. The paths approach each other on the descending face. | The dashed curve steepens. The solitary crest has moved from 2 m to about 5.7 m at 3.681 model seconds. The 4 mm pulse is narrower and farther ahead than the 2 mm pulse. |
| 4 | The sphere and oriented cell have labelled axes and directions. The line at frequency 0.5 intersects the two branches at −1.5 and 0.5. | The straight and curved branches are distinct. The equatorial crest advances east. Between the still and the video capture, the Kelvin crest shifts right while the Yanai crest shifts left. |
| 5 | Arrows converge in the region of increased rainfall and diverge in the other half. The two bars at 304 K share the same moisture contribution. | The speed curves start together and separate. Both bands of increased rain shift east. The two rainfall profiles differ in position while their amplitudes agree. |
| 6 | A fjord with a mouth and a closed lake have different wave paths. The flow chart separates work on the current from dissipation and mixing. | Both mean currents decrease along shore. At 5.558 model hours the red band has moved into the fjord. The two panels show weaker oscillations farther from the source. |

The simulation times in this table refer to the Ubuntu 24.04 captures. The images of the videos sample playback at about 3.5 seconds on replay. The numerical checks above covered **every** encoded frame.

Three original browser captures are kept here with their file fingerprints in the tables. [The pressure forces in lesson 1](ubuntu-pressure.png) came from Ubuntu 24.04. [The moving crest in lesson 3](macos-channel.png) came from the Mac. [The two rainfall profiles in lesson 5](ubuntu-rain.png) came from Ubuntu 26.04. The remaining captures are in the temporary test archives.

## What changed during testing

The [first browser run](https://github.com/once-ere/kelvin-wave/actions/runs/50446147298) passed on both Ubuntu machines. On the [first Mac](https://github.com/once-ere/kelvin-wave/actions/runs/50446147298/job/155653564259), the program checked the first visible heading immediately. Its text did not contain the name of lesson 1. The other five lessons completed, but a Python process remained after the failure. I stopped the stalled job. Its partial results are excluded from the totals.

The [intermediate revision](https://github.com/once-ere/kelvin-wave/commit/932ee7ffc6c58203f72ac4017b99ed88702aae7f) identified the active operation, limited waits and kept the temporary Mac display awake while testing. Its [diagnostic run](https://github.com/once-ere/kelvin-wave/actions/runs/50447862764) passed on all three machines. In that run the Mac player reported two dropped frames in the first map video. The [correction](https://github.com/once-ere/kelvin-wave/commit/580b9839c365a06360d59295f549ea29312a0d8e) waits for the title containing the exact project name and for each player to report its duration. The test now starts each launcher and its child processes in a separate group. If the test fails and the local shutdown request does not close the server, it can stop that group together. A separate check starts a waiting child process to exercise this cleanup. Normal notebook runs still have to close via the JupyterLab menu.

The [run after that correction](https://github.com/once-ere/kelvin-wave/actions/runs/50448166084) passed on all three systems. The Mac player reported two dropped frames in lesson 3's map video. Two intermediate picture times, 3.583 and 3.667 seconds, were absent from the observations near the time of the screenshot. The file had all 96 frames. To keep screenshot work out of the timing measurement, the [last test change](https://github.com/once-ere/kelvin-wave/commit/57fa0caac84816742c1e8e9537a7df8d9040ebce) separates playback from capture. This change tests a possible source of interference. The earlier observations alone do not prove its cause.

The calculator dependency `spec_math` emitted two warnings about the older Rust names `std::f64::NAN` and `std::f64::INFINITY`. The builds and numerical checks passed with the pinned upstream versions. The changes were confined to the test software and documentation. No lesson, expected value, media file or numerical tolerance changed.

## Test records

A **revision** identifies a saved state of the repository. Both the [native build and regeneration run](https://github.com/once-ere/kelvin-wave/actions/runs/50449420566) and the [JupyterLab browser run](https://github.com/once-ere/kelvin-wave/actions/runs/50449381264) used [`57fa0ca`](https://github.com/once-ere/kelvin-wave/tree/57fa0caac84816742c1e8e9537a7df8d9040ebce) on `main`. The final documentation commit adds the records below. The [original test of main](https://github.com/once-ere/kelvin-wave/actions/runs/50445769042) also passed the native build and regeneration checks at `5bac315`. The [difference between these tested revisions](https://github.com/once-ere/kelvin-wave/compare/5bac315320d480392e5d61fd0784e0c3fb5f7faf...57fa0caac84816742c1e8e9537a7df8d9040ebce) consists of browser test software. The six lessons, shared Rust library, calculator selection and published media were identical.

The following tables use comma-separated values (CSV), which can be opened in a spreadsheet or as text. A **SHA-256 fingerprint** is a number calculated from a file's bytes to identify the file that was checked. A different saved notebook fingerprint can result from new execution times or changes in the way JupyterLab writes the document. The test compares the actual cell sources and output values in order.

| Record | Contents |
|---|---|
| [Installations](environments.csv) | Six job identifiers, start and end times in Coordinated Universal Time (UTC), operating systems, processor targets, calculator revisions and tool versions. Blank browser fields indicate a job without a browser. |
| [Rust and media checks](checks.csv) | 54 rows. Each of three systems checked six published and six rebuilt lessons in the regeneration run and six published lessons in the browser run. The numbers after `graph` and `profile` identify the two curves. The minimum counts are over all 96 frames. |
| [Browser saves](reports.csv) | 18 notebooks. The number of results before execution is `prior`. The last result is recorded without rounding. Each line also identifies the original file, browser save and lesson program. |
| [Images](views.csv) | 90 comparisons of the decoded image in JupyterLab with a separate decode of the named file. The height of the browser capture is in `capture_rows`. Its first row of image content is `first_row`, counting from zero. The last two columns identify the repository file and the browser capture. |
| [Playback](movies.csv) | 36 videos. The last two columns identify the published video and an image captured on replay. The columns ending in `_ms` give milliseconds. The columns `replay_before_s` and `replay_after_s` give the player times in seconds immediately before and after that capture. |
| [Original measurements](measurements) | The 18 files returned by the browser jobs, including the exact sequence of distinct playback times for each video. Each folder name identifies the test machine. Each file number identifies the lesson. |

## How to repeat the browser test

A **runner** is a temporary computer GitHub starts for a test. The [browser workflow](../../../.github/workflows/native-browser.yml) starts a separate runner for each operating system. The [runner specifications](https://docs.github.com/en/actions/reference/runners/github-hosted-runners) describe the machines. The test also checks what the operating system and Rust compiler actually report.

1. A project maintainer can open [Native JupyterLab browser tests](https://github.com/once-ere/kelvin-wave/actions/workflows/native-browser.yml), choose **Run workflow**, select **main** and run it. The workflow has read access to the repository. It writes only to the runner and its test results. To check regeneration as well, run [Native Kelvin lessons](https://github.com/once-ere/kelvin-wave/actions/workflows/native-ports.yml) on the same revision.
2. For a manual run, follow [steps 1–5 of the port guide](../../README.md#1-choose-your-computer) on each platform. The [engine selection](../../engine.sh) checks the Rust target, downloads the corresponding calculator source and builds inside its own folder. [The verification commands](../../verify.sh) build each numbered project separately. Each lesson runs its Rust tests, checks the published results, executes the notebook in a new kernel, then checks its media.
3. Use [step 6](../../README.md#6-open-and-run-a-lesson) in each lesson. To rule out old results, use a disposable copy. Before launching the lesson use the following commands from its numbered folder in the active Python environment. The first line removes any saved results from that copy. The second opens JupyterLab.

   ```sh
   python3 -m nbconvert --ClearOutputPreprocessor.enabled=True --inplace --to notebook lesson.ipynb
   cargo run --release --locked -- lab
   ```

4. Confirm **posim (physical_object) | Idle**, select **Run → Run All Cells**, wait for **Idle** again and save. Use **Command+S** on macOS or **Ctrl+S** on Ubuntu. Compare the numbered results with the table. Scroll from the first expert section through the worked calculations. In each player, click the picture and move the pointer away. Expect a changing picture and an eight-second playback clock. Choose **File → Shut Down**, confirm, and wait for the terminal prompt. In the same lesson folder run `cargo run --release --locked -- check` on the browser save. Use `cargo run --release --locked -- execute` to repeat it in a new kernel.
5. For the automated version, [Playwright](https://playwright.dev/docs/ci) operates a normal Chromium window. Ubuntu uses Xvfb, which provides a graphical display in memory. Node.js runs the JavaScript that controls the browser and collects evidence. The lesson programs, models and checks of decoded pictures are written in Rust. Browser testing adds no dependency to a student's notebook. The [browser test](../../browser/lessons.cjs) shows the exact sequence. To inspect the pictures during the 14-day retention period, open the completed workflow run and download the archive named `lessons-` followed by the runner label. Each lesson has a numbered measurement file and seven browser captures. Access codes and raw Jupyter server logs are excluded.

The [mathematical descriptions and lesson sources](../../../support/verification/two-treatments.md) and [project provenance](../../../PROVENANCE.md) explain what each calculation tests. The run establishes software behaviour on these machines. It cannot validate the scientific assumptions against a particular ocean or climate.
