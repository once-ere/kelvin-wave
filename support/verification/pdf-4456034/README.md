# Testing the twelve Windows procedures in the printed manual

On 19 December 2026 all six C3 builds and all six WolframScript publications passed. Each produced a separate notebook, five still images and two videos. JupyterLab sent the notebook calculations to **posim**, the calculator supplied by rustSolveIt. Every saved answer agreed with the corresponding original lesson. The six original notebooks were left unchanged.

## What was tested

The [manual](../../../instructions.pdf) has 260 pages. Page 176 indexes the twelve Windows procedures on pages 177–260. This test covered those procedures. The earlier Rust, Python, macOS, Linux and Windows Sandbox procedures have separate records.

The links in the first column open images captured in the browser. Each sheet shows C3 above WolframScript. Read each half from left to right, first across the diagrams and comparison graph, then across the initial colour map, map video, profile graph and profile video. Each video image is a sample taken during replay. The counts in the last three columns apply to **one** implementation.

| Browser captures | C3 pages | WolframScript pages | Code cells | Replies | Numerical answers |
|---|---:|---:|---:|---:|---:|
| [01 Shallow water](01-shallow-water.jpg) | 177–183 | 184–190 | 3 | 14 | 6 |
| [02 Baroclinic ocean](02-baroclinic-ocean.jpg) | 191–197 | 198–204 | 3 | 19 | 9 |
| [03 Rotating channel](03-rotating-channel.jpg) | 205–211 | 212–218 | 3 | 21 | 9 |
| [04 Equatorial waves](04-equatorial-topology.jpg) | 219–225 | 226–232 | 4 | 14 | 9 |
| [05 Warming and rainfall](05-warming-climate.jpg) | 233–239 | 240–246 | 3 | 21 | 10 |
| [06 Fjords and lakes](06-fjords-lakes.jpg) | 247–253 | 254–260 | 4 | 33 | 16 |

### Installation and command record

The starting revision was [4456034](https://github.com/once-ere/kelvin-wave/tree/44560340a59c8de9ed866b5221fe4eac8537834c). I made twelve new Git clones in the home folders printed in the PDF, `KelvinC01` through `KelvinC06` and `KelvinW01` through `KelvinW06`. Each received its own Python environment, JupyterLab installation, rustSolveIt checkout and Cargo release build of posim at [266393f](https://github.com/once-ere/rustSolveIt_Win11_SUNDIALS_7_8_0/tree/266393f94aeae2f2bdc30c1062e0d3b69052a5ae). Each C3 executable was compiled and linked through CMake. WolframScript evaluated the Wolfram Language files directly.

The [command record](commands.csv) lists each PowerShell line in order, including duplicates. There are 58 per C3 procedure and 55 per WolframScript procedure. Of 678 printed lines, 654 were executed. Step 4 explicitly skips installing Python and FFmpeg when present, accounting for 24 installer lines. I used the existing Windows 11 installation and installed developer tools. I did not repeat the graphical installers, a reboot or the first activation of Wolfram. I checked the host and tools by command and tested the installed versions. This run supplies no first-install evidence for a bare Windows system.

I extracted the PDF with `pdftotext -layout`, matched full lines in order against both source documents and ran the reviewed commands in Windows PowerShell processes with failure checks. They were scripted, including extra checks on the selected Python, both Git revisions, processor support and exit status. I limited Cargo to six build jobs per process, used a separate Rust toolchain directory for the test and reused local download caches. Some projects ran concurrently. Setup, publication and launch used separate processes with the printed working folder and variables restored where needed. The first launch and post-shutdown checks shared a PowerShell process. Step 19 ran in another process.

### Browser tests and evidence

I used Playwright to operate visible Microsoft Edge windows. The test suppressed automatic opening of the default browser and used a private local connection to each JupyterLab server. It verified the project directory, heading, kernel name and idle state. It selected **Edit → Clear Outputs of All Cells**, saved, checked that the outputs and execution numbers were empty, chose **Run → Run All Cells** and saved again. It checked the order of execution, cell sources, output types and full text of all 244 replies across 40 code cells. An independent check read the active Jupyter session's kernel name.

After the media inspection the test saved, selected **File → Shut Down** and confirmed shutdown. The printed CMake verifier compared each saved document in a consistent representation that allows harmless differences in how Jupyter stores lines. It also checked the 17 other generated files and both videos. The publisher repeated its media checks. On reopening, the test scrolled to the last answer, checked all answers and confirmed that the saved file was byte-for-byte unchanged. It also opened the lesson through Jupyter's private HTML launch file in Edge. The test used that file directly, without driving File Explorer or relying on a default file association.

For step 14, I also used disposable sibling notebooks with the same cells and initially empty results. The browser selected each code cell in order, pressed **Shift+Enter** and saved. It then cleared the results and selected **Kernel → Restart Kernel and Run All Cells**, confirmed and saved again. Both methods produced the same replies in every project. These additional runs are excluded from the totals above.

* [Run record](runs.csv) gives the selected kernel, counts, last reply, original and saved file fingerprints, reopening and optional exercise results.
* [Printed answers](numbers.csv) gives each of the 118 numerical comparisons by page, cell and quantity. The check rounded the saved answer to six significant digits and compared that number with the printed value.
* [Image and video measurements](media.csv) include the file fingerprints, sizes, playback end times and replay capture intervals. A SHA-256 fingerprint identifies the bytes of a file.
* [Presentation times](playback.csv) records when Edge reported displaying frames. In 12 videos the first callback was at 83 milliseconds instead of zero. All later frame times were reported. Edge recorded zero dropped frames. The 2,292 recorded times are distinct within each video.
* [Scientific checks](checks.csv) distinguish original and generated files. For both versions, the publisher decoded every video frame, checked the initial map, tested the curves and required the two profile panels and the map to change between successive frames.

### Media review

All 60 still images were 1,000 by 560 pixels. The browser compared every decoded pixel with the corresponding local PNG. I reviewed the paired captures for the pressure and force diagrams, two-layer velocities, steepening and pulse width, Kelvin and Yanai branches, rainfall patterns, and the fjord and lake energy budget. The two plotted curves must each pass through at least 475 predicted sample locations, allowing for line thickness and rasterization. The smallest count was 479 across the original and generated checks.

All 24 generated videos reached eight seconds in their embedded players. FFprobe independently confirmed 96 frames at 12 frames per second in each file, with the prescribed timestamps. The scientific checks tested all 2,304 generated frames. Each map frame was sampled at 16,767 sites. For each site the test compared the red, green and blue values with the model prediction. The largest frame average of the absolute channel errors was 1.547 or less on a scale from 0 to 255, below the limit of 5. Each profile frame was checked against 480 predicted positions per curve. A screenshot alone cannot establish these results.

## Failures, corrections and retests

1. During Wolfram lesson 05, the `media` command reported missing temporary process output streams while FFprobe inspected `field.png`. The image matched the repository copy and the same command succeeded on retry before any code change. The cause of the missing streams was not established. [443e568](https://github.com/once-ere/kelvin-wave/commit/443e5684ca6602e5836599636d1f8a17edf0a036) permits up to three attempts only when a successful read-only FFprobe invocation reports these stream errors. Other commands and nonzero exit statuses are never retried. All [eight process-reader checks](../c3-wolfram/TestStreams.wls) passed. I updated all six Wolfram test clones to this revision and repeated steps 10–19, including publication, media inspection and both launches.
2. The initial Wolfram lesson 04 profile player reached eight seconds but reported frame times only through 7.167 seconds. I rejected that run. The complete rerun passed the original timing criteria and reported all 96 times for that player. No video or acceptance threshold was changed.
3. The original fallback depended on an address being visible in PowerShell. A launcher can capture that text. The new instructions give a separate runtime folder for every lesson. I tested all twelve local launch files in Edge. I also corrected two hyphens that the PDF typesetter combined into a dash in explanations of command options. The [revised manual](https://github.com/once-ere/kelvin-wave/commit/b2764ad77f32a659b2eae08a5e3b86d0fc14fc71) was typeset twice. Text extraction confirmed the same 678 command lines before and after. The only other text changes beyond the dash correction were the twelve step 12 paragraphs.
4. While developing the optional keyboard check, the first C3 practice copy timed out on clearing its existing outputs. The test now creates each practice file with no results. C3 lessons 03 and 05 also timed out on the first single-cell operation. I added checks for the selected editor and its visible outputs and repeated those tests successfully. The ordinary full-run tests still require clearing the actual published results and saving an empty document before execution.

The initial PDF had SHA-256 `b0df6e8907ea929518ad3770bdfeac811c041b6af7cde6cc47e6f606548d4355`. The revised PDF has SHA-256 `6df7aadf17a69155c7805b8c71bb46f7aa598048ac9c5bfeb194c723bee78d20`.

## Reproducing the checks

The host was Windows 11 Pro for Workstations x64, build 26300. I used Windows PowerShell 5.1.26100.10248, Git 2.51.2.windows.1, Rust and Cargo 1.100.1 for the Microsoft x64 target, Python 3.14.5, JupyterLab 4.7.0, CMake 4.1.2, C3 0.8.7, Wolfram 15.0.1 and FFmpeg with FFprobe 8.1.1. The browser test used Edge 159.0.4402.55, Node.js 24.13.0 and Playwright Core 1.66.1. The PDF was built locally with MiKTeX pdfLaTeX.

For ordinary use, start on page 176 of the [PDF](../../../instructions.pdf). To return to an existing saved lesson, use step 19 on its last page. Running the publisher's build action replaces the generated lesson.

For a repeatable browser test use a **new, disposable copy** for each procedure. Finish steps 1–11 in each of the twelve folders named in the PDF. Keep the original notebooks unchanged. The following commands run from a **separate** repository checkout containing these test programs. Install Node.js with npm and make sure Edge, FFmpeg and `pdftotext` are available. The first command installs the test library at its locked version. The PDF reader checks text without executing any command it extracts.

```powershell
npm.cmd ci --prefix ports/browser
node ports/browser/printed-lessons.cjs
& 'C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe' -script .\support\verification\c3-wolfram\TestStreams.wls
```

Run the block below in the same window. The first browser pass executes the notebook, tests the media, verifies the saved lesson and opens it again. The second uses the HTML launch file and exercises both optional execution methods. To test only the fallback after a successful first pass, replace `--practice` with `--fallback`. The final command checks the saved results against the PDF.

```powershell
$studies = '01-shallow-water','02-baroclinic-ocean','03-rotating-channel',
           '04-equatorial-topology','05-warming-climate','06-fjords-lakes'
foreach ($study in $studies) {
    foreach ($language in 'c3','wolfram') {
        $prefix = if ($language -eq 'c3') { 'KelvinC' } else { 'KelvinW' }
        $copy = Join-Path $HOME ($prefix + $study.Substring(0,2))
        $project = "$language-$study"
        node ports/browser/windows-projects.cjs $copy --manual $project
        if ($LASTEXITCODE) { throw "Run failed for $project" }
        node ports/browser/windows-projects.cjs $copy --practice $project
        if ($LASTEXITCODE) { throw "Practice failed for $project" }
    }
}
node ports/browser/printed-lessons.cjs --saved
```

Expect 678 lines, 40 code cells, 244 replies and 118 numerical answers. Local browser evidence is under `support/target/windows-browser` in each test copy. The public record omits private launch files, session credentials, home-directory logs and executable files.
