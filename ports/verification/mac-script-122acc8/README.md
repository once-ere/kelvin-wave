# Verification of the macOS guest installer

**20 December 2026, Coordinated Universal Time.** The [Apple silicon rehearsal](https://github.com/once-ere/kelvin-wave/actions/runs/50584040532/job/156083252703) ran the [installer at revision 122acc8](https://github.com/once-ere/kelvin-wave/blob/122acc89e54dacbbbd6001cc2947034e00d3a056/ports/m5-mac/install.sh). All 18 notebooks passed. The job took 30 minutes and 26 seconds, including setup and evidence collection. Actual installation time in a new guest will depend on the computer, downloads and user prompts.

**Scope.** The available computer was a GitHub virtual Mac with macOS 15.8.3, model `VirtualMac2,1`. [Its original inventory](before.txt) showed Xcode 16.4 with a working compiler and linker. The [disposable machine workflow](../../../.github/workflows/macos-reinstall.yml) set the supplied tools aside before running the same installer with a separate rehearsal option. Its [inspection](initial.txt) records this as a reinstallation. The available machine could not verify a first installation in a newly created macOS guest on a physical M5.

For a new guest use the [installation guide](../../m5-mac/AUTOMATIC.md). The installer guards against running on a physical Mac. No machine preparation commands from the GitHub workflow are needed on an M5. During the actual desktop installation, the user confirms the history of the disk, responds to [Apple’s interactive installer](https://developer.apple.com/documentation/xcode/installing-the-command-line-tools) and approves the Homebrew prompts. During rehearsal, Homebrew obtained the Apple tools through Software Update noninteractively. Those interactive prompts remain untested. The test cannot establish the history of a future guest or the model of its host.

## Results and evidence

| Check | Result | Record |
|---|---|---|
| Main notebook runs | 18 passed on the first attempt | [Attempts](attempts.csv) and [saved notebook fingerprints](sessions.csv) |
| Answer comparison | 60 code cells, 366 exact replies, 177 numerical comparisons | [Replies](replies.csv) and [generated summary](RESULTS.md) |
| Still images | 36 diagrams, 36 graphs, 18 maps | [File and playback checks](media.csv) |
| Video playback | 36 videos reached eight seconds, two frames reported dropped in one player | [Time notifications](playback.csv) |
| Decoded pictures | 90 still images and 3,456 video frames matched the Mac reference | [Picture fingerprints](decoded.csv) |
| Model checks | Curve positions, profile positions and field colours passed the numerical tests | [Per-notebook measurements](models.csv) |
| Installation | Native Apple silicon builds, JupyterLab 4.7.0 and Chromium 161.0.8219.4 | [Versions](versions.txt), [Homebrew inventory](brew-packages.txt) and [Python inventory](python-packages.txt) |

The Rust programs and the [Mac rustSolveIt calculator](https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0/tree/f656982a9eed262f5d99a7dba1753f3f19171f87) were compiled in the guest. The C3 and WolframScript editions used their published notebooks and media. These tests exercise the posim kernel in all 18 directories. Regenerating C3 or WolframScript publications requires the separate [publisher build procedure](../../../C3-WOLFRAM.md).

Playwright operated visible Chromium windows. The browser cleared the old answers, saved, ran all cells, saved again and played both movies. After shutdown the driver checked the saved notebook, executed a fresh calculation and verified the media. A second server displayed the saved answer. Each test ran a practice copy cell by cell with **Shift+Enter** and used **Restart Kernel and Run All Cells**. All 36 server shutdowns passed the error checks. Totals count each notebook once.

### Visual comparisons

The following sheets were produced by the guest from its browser captures. I reviewed all 126 panels. The pressure arrows and equal-elevation points, opposite layer currents, steepening wave front, equatorial frequency branches, separated rainfall profiles and weakening fjord and lake currents were present in their respective lessons. No panels were missing or exchanged. Video screenshots were made during a separate replay.

| Lesson | Comparison of all three editions |
|---|---|
| 01 | [Shallow water](01.jpg) |
| 02 | [Baroclinic ocean](02.jpg) |
| 03 | [Rotating channel](03.jpg) |
| 04 | [Equatorial topology](04.jpg) |
| 05 | [Warming climate](05.jpg) |
| 06 | [Fjords and lakes](06.jpg) |

**Playback exception.** In [the C3 profile movie for lesson 05](../../../05-warming-climate/c3/videos/profiles.webm), Chromium reported two dropped frames and 94 distinct frame times. The two missing notifications were at 250 and 500 milliseconds. The other 35 players reported no dropped frames. Each video had to reach eight seconds and supply at least 90 different notifications spanning the movie. A browser notification is an observation during playback. An independent decoder reads every stored picture. FFmpeg decoded all 96 pictures in this movie, including pictures 4 and 7 at the two times, counting the first picture as 1. Their fingerprints matched the [earlier Apple silicon measurements](../first-install-66c79bf/decoded.csv). The file was complete. The reason for the two dropped frames during playback was not established.

## Reproduce and audit

1. Use the [automatic guest procedure](../../m5-mac/AUTOMATIC.md) on a new guest. For the separate GitHub reinstallation test, run **Actions → Apple silicon reinstall and JupyterLab → Run workflow**, choose **main** and select **guest-script**. Keep the branch unchanged until cloning finishes. The workflow checks the revision and marks the result as a reinstallation. It is restricted to a disposable GitHub machine.
2. The installer’s SHA-256 fingerprint was `bc75c598680b28e9b5a834e4ba2c39bbef2272851774d950c1647aab7485b358`. A SHA-256 fingerprint is a 64-digit hexadecimal value calculated from the bytes. I downloaded the public script, checked its fingerprint against the printed command and checked the syntax of all ten command blocks in the guide. The installer checks its own contents against the cloned script. It checks the Homebrew and Rust installer downloads before running them. The [browser setup](../../clean-install/inspect.sh) also checks the Node.js archive.
3. [The report generator](../../m5-mac/report.py) checked the deposited notebook files and separate practice copies, all 126 media paths and the 3,546 decoded pictures. It wrote a ZIP archive with 202 measured or generated files and an internal list of their fingerprints. After downloading the [workflow archive](https://github.com/once-ere/kelvin-wave/actions/runs/50584040532), I checked [the ZIP fingerprint](archive.sha256), confirmed all 203 entries, reread each file and matched every entry in the internal list. I reran the comparisons against the downloaded evidence and reproduced the five generated CSV tables byte for byte. All 366 replies matched the earlier Mac run. GitHub was asked to retain the original archive for 14 days. This folder holds the public measurements and comparison sheets.
4. The [offline tests](../../m5-mac/test_guest.py) passed on Windows using Git Bash, Python and the downloaded Mac evidence. The nine tests include simulated fresh and previously used machines, cancellation, interruption and recovery, publication and readback with simulated GitHub responses, and deliberate notebook and media errors. The shell simulations replace the operating system probes and installers. They cannot test Apple’s installation dialog. The optional [publication helper](../../m5-mac/publish.py) excludes GitHub rehearsal records. No fabricated guest result was sent to GitHub.

After completing the installer in the guest, run the following from its Terminal to repeat the offline tests. The tests read existing evidence and use temporary folders for the negative cases. No sign-in is required.

~~~bash
cd "$HOME/kelvin-wave" &&
.venv/bin/python3 ports/m5-mac/test_guest.py
~~~

Expect nine tests and **OK**. Skipped evidence tests indicate missing captures. Retain the folder `support/target/native-browser` for this check. To verify an exported archive, use the [archive instructions](../../m5-mac/AUTOMATIC.md#4-recognize-a-successful-test). The public summary is optional. It contains the archive fingerprint, not the archive itself.
