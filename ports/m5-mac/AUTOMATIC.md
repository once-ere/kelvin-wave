# Install and test all 18 notebooks inside a new macOS virtual machine

A **notebook** contains text, pictures and commands arranged in blocks called **cells**. **JupyterLab** opens and runs notebooks in a browser.

Start with a **new installation of macOS** in a virtual machine on the M5. The physical Mac is the **host**. The window containing a separate macOS desktop is the **guest**. Use the [virtual machine setup guide](README.md) through **Inspect the starting state once**. Stop before installing software. If the guest is already running and meets the conditions below, start at step 1 here.

This procedure uses [install.sh](install.sh) in the guest. You do not need Git, Xcode, Python, Homebrew, Rust or a separate browser to download it. The default installation builds all six C3 projects with CMake and regenerates all six WolframScript editions from source. You need permission to install and activate Wolfram software inside this guest. You perform that sign-in yourself. Keep the activation on the physical Mac separate. Keep the Mac awake and connected to power and the internet. The first few steps require you at the keyboard.

**Source test status — FAIL.** The [hosted Apple silicon test](../verification/mac-source-6679fd8/HANDOFF-MAC-50631782558.md) was cancelled under the 360-second rule after 13 complete browser checks. The Wolfram publications in that test came from licensed Windows. A native Wolfram rebuild in a new M5 guest remains unverified. The full unattended procedure exceeds six minutes. Do not start it as a single stage under that limit.

**Earlier test of the published editions.** The [Apple silicon rehearsal and measurements](../verification/mac-script-122acc8/README.md) cover all 18 notebooks. That machine had been provisioned before the rehearsal. The first installation on a new M5 guest and the interactive Apple prompts still require a real guest run.

## 1. Check the guest

* Use a new virtual disk with macOS installed from Apple, a local administrator account and no transferred accounts, shared host folders, host disks or development software. The [setup guide](README.md) uses the account name `kelvinlab`. Another ordinary local administrator account with a home directory under `/Users` also works. The installation history matters. A computer where tools have been removed cannot qualify as a first installation.
* Inside **guest Finder**, open Applications and check for any copy of Xcode, including a renamed copy. Stop if present. Open **Go → Utilities → Terminal** in the guest. Terminal lets you type commands. Keep this window open. Do not use the host Terminal or run the script with `sudo`.
* Use guest Safari to open this page. With clipboard sharing off you can type the address once in guest Safari, then copy each command block from that page into the guest Terminal. Press **Return** after each block.

~~~text
https://github.com/once-ere/kelvin-wave/blob/main/ports/m5-mac/AUTOMATIC.md
~~~

~~~bash
uname -sm
/usr/sbin/sysctl -n hw.model
sw_vers
~~~

The first line of output must be `Darwin arm64`, meaning macOS running directly on Apple silicon. The model must begin with `VirtualMac`. A physical Mac does not pass this test. The remaining lines give your macOS version and build. Save those results and the history of the new disk in the [blank worksheet](RECORD.md). Keep passwords and serial numbers out of the worksheet.

## 2. Download the installer and check its contents

A **SHA-256 fingerprint** is a 64-digit hexadecimal number calculated from the contents of a file. The following box downloads the script from this repository, checks the fingerprint for this edition of the guide and runs a read-only inspection. It refuses to replace an existing copy. It creates only the downloaded script before inspection. If interrupted during the download, check the file before trying again.

~~~bash
cd "$HOME" &&
test "$(uname -sm)" = "Darwin arm64" &&
[[ "$(/usr/sbin/sysctl -n hw.model)" == VirtualMac* ]] &&
test ! -e Kelvin-Install.sh && test ! -L Kelvin-Install.sh &&
/usr/bin/curl --proto '=https' --proto-redir '=https' -fsSL --retry 3 \
  https://raw.githubusercontent.com/once-ere/kelvin-wave/main/ports/m5-mac/install.sh \
  -o Kelvin-Install.sh &&
printf '%s  Kelvin-Install.sh\n' '771ae8b8fdad149eaa7b7f9a6aba2a4dd01ab52c49b9d67d146667f2defffba2' | /usr/bin/shasum -a 256 -c - &&
/bin/bash "$HOME/Kelvin-Install.sh" --check
~~~

Look for **Kelvin-Install.sh: OK**, the guest model, a list of absent programs and **Inspection only. No installation requested.** If a check stops, read step 6. You can inspect an existing download again with this box.

~~~bash
cd "$HOME" &&
printf '%s  Kelvin-Install.sh\n' '771ae8b8fdad149eaa7b7f9a6aba2a4dd01ab52c49b9d67d146667f2defffba2' | /usr/bin/shasum -a 256 -c - &&
/bin/bash "$HOME/Kelvin-Install.sh" --check
~~~

The checks cover the selected Apple developer directory, the installation receipt, common locations for tools and caches, command names and prior project folders. Apple supplies some launchers under `/usr/bin` even on a new Mac. The script leaves them alone until you request installation. A successful inspection cannot prove a machine’s history. Do not proceed if you imported software or previously used the guest for development.

## 3. Install, rebuild and run

A **publisher** is a program that computes the tables, constructs the notebook and draws the images and movies. **CMake** reads the instructions for building a program. Here it runs the **C3 compiler** to translate the C3 source and links the result into a program the Mac can run. A **kernel** is the program that evaluates commands for a notebook or script. **WolframScript** starts the Wolfram Language program with a local Wolfram kernel. This kernel evaluates the source while publishing. The **posim kernel** later executes the calculation cells in JupyterLab.

Use the following command for the full source test. A different option, `--published`, is available only for reading and testing the supplied editions without the source builds. Choose exactly one mode before you start. The installer remembers that choice after an interruption. It never substitutes published files when a requested build fails.

~~~bash
/bin/bash "$HOME/Kelvin-Install.sh" --install
~~~

1. The script checks the guest again. When it asks for confirmation, type **NEW** and press Return only if the guest really is new. Other answers cancel. The script saves its first inspection and the guest’s package receipts before it attempts to install anything.
2. In the guest, Apple’s [Command Line Tools installer](https://developer.apple.com/documentation/xcode/installing-the-command-line-tools) opens. These tools include a compiler, a linker and Git. A compiler translates program text for the processor. A linker combines compiled parts into a working program. Git obtains a versioned copy of this project. Choose **Install**, read the terms, accept only if you agree, and wait for **Done**. A notification that installation was requested is insufficient. Only after it finishes, return to Terminal and press Return.
3. [Homebrew](https://docs.brew.sh/Installation) installs Python, CMake and [FFmpeg with the extra video and text features](https://formulae.brew.sh/formula/ffmpeg-full). FFmpeg encodes and decodes the movies. Review its list of changes. Expect `/opt/homebrew` in the guest. If asked for an administrator password, enter the **guest account’s password** at the operating system prompt. Terminal does not show the characters. Press Return to confirm the installation if requested. You can skip suggestions to edit login files.
4. The script checks the fingerprints of the Homebrew installer and the [Apple silicon Rust installer](https://rust-lang.github.io/rustup/installation/other.html) before running them. It installs the stable Rust compiler and Cargo, the Rust build program. It pauses for the local Wolfram installation.
5. Leave Terminal open. Use guest Safari to follow [Wolfram’s macOS setup](https://support.wolfram.com/46070). Use a license that allows this installation and intended use. Obtain the Apple silicon package from Wolfram. For Wolfram Engine, open the downloaded disk image, drag **Wolfram Engine.app** into **Applications**, then double-click **wolframscript.pkg** in the disk image. Complete installation with the default location. Open **Wolfram Engine** from Applications and finish activation in Wolfram’s own window. For a [licensed Wolfram desktop product](https://support.wolfram.com/65634), open the Wolfram installer, drag **Wolfram** into **Applications** and open it to activate your product. Return to the installer and install **wolframscript.pkg**. Although Wolfram calls the command optional, this test uses it for every lesson. The publisher needs graphics support for Wolfram’s [Rasterize function](https://reference.wolfram.com/language/ref/Rasterize.html) to turn a drawing into an image. Never enter credentials into the Kelvin installer.
6. Back in the original Terminal, type **READY** and press Return. Wait for **MacOSX-ARM64**, Wolfram’s identifier for a native Apple silicon kernel. If activation is unavailable, stop and use the recovery procedure after activation. The installer downloads `main` into `~/kelvin-wave`. Here `~` means the guest account’s home folder. Git records the exact revision used. The downloaded script must match the copy in the project.
7. Python 3.13 creates a private environment inside the project. It installs JupyterLab, the software that connects it to the calculator, a tool for running notebooks from Terminal and Pillow for making comparison pictures. FFmpeg reads the videos. Cargo builds the Mac version of the rustSolveIt calculator and the six programs that check the lessons. Each edition gets a separate check of the answers and media. Look for three lines beginning with **PASS  All six**, one each for Rust, C3 and WolframScript.
8. The installer downloads the [Apple silicon C3 compiler, version 0.8.7](https://github.com/c3lang/c3c/releases/tag/v0.8.7), verifies its fingerprint and checks that FFmpeg can draw text and encode AV1 video. It configures six separate CMake builds. Look for six lines identifying `build/kelvin` as an arm64 executable. Each program checks five tables. Each source publisher writes a notebook, script, tables, diagrams, graphs, field map and two movies to its own `build` folder. C3 independently checks the WolframScript plots and movies. Each folder has a list of fingerprints in `build/verification/SHA256SUMS`. Expect twelve lines beginning with **Reviewing 197 pictures**. Each covers five still images and 192 movie frames.
9. The script downloads Node.js, checks its fingerprint and installs Playwright and Chromium. Playwright operates Chromium to open JupyterLab, run the notebooks and test the players. Leave the guest desktop unlocked and visible. Do not close the windows, move the pointer into them or use the guest keyboard until testing finishes. The script makes temporary copies so the published notebook files remain unchanged.

All three editions run the posim calculator. Each of the six subjects has three notebooks. In the full test JupyterLab uses copies of the twelve newly generated publications and the six Rust lessons. GitHub sign-in is unnecessary for the test.

## 4. Recognize a successful test

Wait until Terminal prints **PASS. All 18 notebooks verified.** The installation is incomplete if the prompt returns without this message. The script also prints the location of the summary. In guest Finder select **Go → Go to Folder**, type `~/Kelvin-Verification` and press Return. The small file named `completed` contains the name of the successful attempt folder. Or type the following in guest Terminal.

~~~bash
cd "$HOME/Kelvin-Verification" &&
cd "$(cat completed)" &&
/usr/bin/shasum -a 256 -c archive.sha256 &&
open -a TextEdit RESULTS.md &&
open .
~~~

Require **evidence.zip: OK**. In this folder you will find the following records.

| File | What to check |
|---|---|
| `RESULTS.md` | Guest history label, project and calculator revisions, software versions, retries, final answers, number of replies and numerical comparisons. |
| `01.jpg` through `06.jpg` | Open each in Preview. The three columns show the Rust, C3 and WolframScript editions. Each column should show two diagrams, two graphs, one map and a picture from each movie. Compare the [specific physical predictions](TEST.md#c-inspect-all-seven-visual-items). |
| `sessions.csv`, `replies.csv`, `attempts.csv` | One session per notebook, each reply and any repeated attempts. A CSV file is a table with values separated by commas. |
| `media.csv`, `decoded.csv` | Every file’s fingerprint, video timing, browser notifications, dropped frames and a fingerprint for each decoded picture. |
| `evidence.zip`, `archive.sha256` | The detailed archive and a fingerprint for checking that it has not changed. The archive includes saved and practice notebooks, per-notebook measurements, browser views, package versions and an internal `SHA256SUMS` list. |
| `builds.txt`, `outputs.csv`, `rendered.csv` | The full build records its order and times, fingerprints of the 228 publication files and six C3 programs, and measurements of 2,364 regenerated pictures. The archive includes the twelve complete output sets under `rebuilt/`. |
| `course.log` | Private build and test output for diagnosing errors. The log, detailed installation receipts and Jupyter server settings are excluded from the archive. |

For each of 18 notebooks the browser clears existing answers, saves the empty outputs, runs all cells, saves and closes the server. The test verifies a fresh execution, checks the media, reopens the saved notebook and checks the last answer. A separate copy is used for **Shift+Enter** and **Restart Kernel and Run All Cells**. It checks both server shutdowns. It permits at most three attempts for a kernel readiness timeout or missing playback notifications. Every attempt is recorded.

The main runs should total **60 code cells, 366 replies and 177 numerical comparisons**. The test checks all **90 still images** and **36 videos**. A **frame** is one picture in a movie. Each video lasts eight seconds and contains 96 frames. The test requires playback to finish and at least 90 distinct browser time notifications spanning the movie. It checks the Rust pictures against the [earlier Apple silicon measurements](../verification/first-install-66c79bf/decoded.csv). The regenerated C3 and WolframScript pictures must match independent decodes of their new files exactly. The test also compares all of them with their published counterparts. Different fonts and video compression can change pixels. On a colour scale from 0 to 255, the mean absolute difference over the three colour channels and all pixels must be at most 6 per picture. In each of 20 columns and 14 rows of 50 by 40 pixel blocks the difference between average channel values must be at most 55. These are regression thresholds. Independent checks compare the plotted positions and field colours with the equations. Browser notifications may omit a time even when the file is complete. Review the dropped-frame count and the pictures. Automatic checks cannot certify what a person sees on a particular display.

### Confirm the twelve source builds

For the full source test, use this box in the same guest Terminal. It checks the record of which programs ran. The final three commands count rows including the column headings.

~~~bash
cd "$HOME/Kelvin-Verification" &&
cd "$(cat completed)" &&
test "$(cat ../mode)" = source &&
test "$(grep -c ' C3 build$' builds.txt)" -eq 6 &&
test "$(grep -c ' WolframScript local build$' builds.txt)" -eq 6 &&
test "$(grep -c ' both completed$' builds.txt)" -eq 6 &&
echo "Six local C3 and six local WolframScript builds" &&
wc -l outputs.csv &&
wc -l rendered.csv &&
wc -l sessions.csv
~~~

Require the printed confirmation followed by **235**, **2,365** and **19**. The first count covers 228 publication files and six C3 executables. The second covers sixty still pictures and 2,304 movie frames. The third covers the eighteen JupyterLab sessions. Each count includes one extra line for its headings. In `RESULTS.md` require the sentence **WolframScript rebuilt six projects locally on Apple silicon.** A result from `--published` or a GitHub rehearsal cannot pass these checks.

To check every archived file again, use the following box. It creates a separate temporary folder for the contents of this guest’s own archive. It does not replace project files.

~~~bash
cd "$HOME/Kelvin-Verification" &&
cd "$(cat completed)" &&
/usr/bin/shasum -a 256 -c archive.sha256 &&
review=$(mktemp -d) &&
/usr/bin/unzip -q evidence.zip -d "$review" &&
(cd "$review" && /usr/bin/shasum -a 256 -c SHA256SUMS) &&
echo "All listed files verified"
~~~

Every listed file should say **OK**. The archive holds data and pictures. It omits executable programs, activation details and raw logs. Preserve the original experiment before trying another installation. The two kinds of fingerprints for each video answer different questions. The file fingerprint covers the encoded movie, including its identifying information. Each picture fingerprint covers the decoded red, green and blue values.

## 5. Save the results and optionally publish the summary

Keep the guest and its evidence folder until you have reviewed the results. The installer **does not upload guest data**. Keep the detailed archive private. Do not post logs, package receipts, login links, tokens, private paths or the complete results directory.

The optional [publication helper](publish.py) prepares a small public Markdown file with the measured counts, final answers, software versions and the archive fingerprint. Previewing it needs no GitHub account and makes no network request.

~~~bash
cd "$HOME/kelvin-wave" &&
.venv/bin/python3 ports/m5-mac/publish.py --preview
~~~

If you have permission to publish to the public repository `once-ere/kelvin-wave`, you may choose to publish **only this summary**. GitHub records the publishing account. If you prefer to keep the guest signed out, stop here. For publication install the [GitHub command line program](https://cli.github.com/manual/gh_auth_login) inside the guest. Complete the browser sign-in only in your own trusted guest.

~~~bash
eval "$(/opt/homebrew/bin/brew shellenv)" &&
brew install gh &&
gh auth login --hostname github.com --git-protocol https --web --skip-ssh-key
~~~

Review the summary again. Type **PUBLISH** only if the public content and destination are correct. Any other response cancels before the helper contacts GitHub. This creates a new file directly on `main` and reads it back to confirm the bytes. The helper supplies no existing file identifier, so [GitHub refuses to overwrite an existing record](https://docs.github.com/en/rest/repos/contents#create-or-update-file-contents). If the network fails after submission, inspect the printed destination before retrying.

~~~bash
cd "$HOME/kelvin-wave" &&
.venv/bin/python3 ports/m5-mac/publish.py --publish
~~~

Expect **Verified** and a link to the commit. If you signed in only for this test, sign out in the guest browser and use the following command. Follow [GitHub’s sign-out guidance](https://cli.github.com/manual/gh_auth_logout) if you also want to revoke the authorization.

~~~bash
gh auth logout --hostname github.com
~~~

## 6. If something stops

| Observation | What to do |
|---|---|
| A command ends without the requested message | Stop at that step. Check that Terminal belongs to the guest, that the internet connection works and that the downloaded file has the right name. |
| The fingerprint fails | Do not run that file. Verify that the guide and script came from the same revision. Keep the suspect download separate and check the source before retrying. |
| The initial inspection finds previous tools, a project or a prior record | Do not hide or remove tools to pass the check. For a true first installation create a new guest. If this is an interrupted installation, see the resume box below. |
| Apple’s dialog does not finish | Wait for it to finish. If needed inspect **System Settings → General → Software Update** inside the guest. Finish installing the Command Line Tools before resuming. |
| Terminal reports a failed build or notebook | Keep the first error, `initial.txt`, the attempt folder and any `course.log` private. A failed browser run can leave measurements in `~/kelvin-wave/support/target/native-browser`. A subsequent attempt preserves that folder. |
| The Wolfram prompt or a publisher fails | Keep the original guest and attempt. Finish the local installation and activation before resuming. The source test requires a native kernel. Check the first failure in the Terminal window. Verify that the Arial and Arial Bold fonts are installed in the guest and that the Wolfram application can open a notebook window. |
| The Mac reference comparison fails | Preserve the failed record. A changed decoder or a changed file can affect pixels. Investigate the first reported picture before claiming success. |
| The installation already passed | Open the results in step 4. The installer refuses to resume a completed run. For ordinary study use the [return instructions](../README.md#7-return-another-day). |

To resume after an interruption **in the same guest**, use the same downloaded file. First confirm the previous process has stopped. Preserve the project files and the original inspection. The installer checks its fingerprint and the recorded project revision, repeats setup as necessary and runs the tests again. It creates a separate attempt folder. A resume continues the original installation history.

~~~bash
/bin/bash "$HOME/Kelvin-Install.sh" --resume
~~~

If installation stopped before recording the initial inspection, or left a partially created or edited project that cannot be verified, keep the diagnostic evidence and start a new guest for a new first installation. When finished, [shut down the guest](README.md#shut-down-the-guest) using its own Apple menu.
