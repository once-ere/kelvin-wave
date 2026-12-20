# Install the tools and test six Kelvin wave notebooks

**Start inside Kelvin-Test.** Finish [creating and inspecting the guest](README.md) first. A guest is the copy of macOS in the UTM window. Keep your [test record](RECORD.md) and the guest Terminal window from that inspection. All commands here belong to the guest. Do not run the automated machine preparation in `ports/clean-install` or in the GitHub workflows on your Mac.

A **notebook** is a document made of blocks called **cells**. Some cells contain explanations and pictures. A **code cell** contains instructions for a calculation. **JupyterLab** displays notebooks in a browser. A **kernel** connects the cell to the program that evaluates it. This project uses **posim**, the rustSolveIt calculator. Python runs JupyterLab and the connection to posim. Rust is the language used to write the calculator and the six programs that check the lessons.

Use one command box at a time. Wait for the prompt to return, except while JupyterLab is serving a notebook. Stop at an error or a missing confirmation. If you closed Terminal, see [section 8](#8-finish-or-resume). The words `kelvin_guest` call the check you defined at the end of the [setup guide](README.md#confirm-the-computer-and-account). Each `&&` requires success before the next command runs.

## 1. Install Apple’s developer tools in the guest

The [Command Line Tools](https://developer.apple.com/documentation/xcode/installing-the-command-line-tools) include the compiler, the linker and **Git**, which downloads a versioned collection of project files. This step ends the unprovisioned starting state. Record the time.

```bash
kelvin_guest && xcode-select --install
```

In the **guest** dialog choose **Install**, read the terms, accept if you agree, and wait for **Done**. A message that installation was requested only confirms the request. If the first attempt says the tools are already installed, record the discrepancy before going further.

```bash
kelvin_guest && xcode-select -p &&
/usr/sbin/pkgutil --pkg-info com.apple.pkg.CLTools_Executables &&
xcrun --find clang && xcrun --find ld && git --version
```

Expect `/Library/Developer/CommandLineTools`, an installation receipt with a version, locations of `clang` (compiler) and `ld` (linker), then a Git version. Record the results. You do not need the full Xcode application.

## 2. Install a browser, Python and the video tools

1. In guest Safari go to [Google Chrome](https://www.google.com/chrome/), choose **Download Chrome** for Mac and select Apple silicon if asked. Open the downloaded disk image. Drag Chrome to the **guest** Applications folder, eject the image and open Chrome. Skip signing in, importing and syncing. This browser will play the two WebM video files in each lesson.
2. In **guest System Settings → Desktop & Dock → [Default web browser](https://support.apple.com/en-us/102362)** select **Google Chrome**. This determines where JupyterLab opens. Keep this page open in guest Safari. Leave the host browser settings alone.
3. **Homebrew** is a program that installs software. The next command downloads and runs [Homebrew’s official installer](https://brew.sh/) using **Bash**, a program that reads commands. Read the proposed changes. Expect `/opt/homebrew` in the guest. If it asks for administrator permission via `sudo`, type the **guest** password and press Return. No characters appear while you type. Press Return to confirm the installation if asked.

```bash
kelvin_guest && /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Wait for installation to finish. The next box makes Homebrew available in this window, then installs [Python 3.13](https://formulae.brew.sh/formula/python@3.13) and [FFmpeg](https://formulae.brew.sh/formula/ffmpeg). FFmpeg reads the pictures stored in video files. Its companion `ffprobe` reports properties of those files. You can skip Homebrew’s suggestion to edit login files.

```bash
kelvin_guest && eval "$(/opt/homebrew/bin/brew shellenv)" &&
brew --version && brew install python@3.13 ffmpeg &&
python3.13 --version && ffmpeg -version && ffprobe -version
```

Check for Python **3.13** and versions for both video programs. Record them.

## 3. Install Rust in the guest account

**rustup** installs the Rust compiler and related tools. **Cargo** builds Rust programs, links them and runs their tests. The next box downloads and runs the [official Rust installer](https://rust-lang.org/tools/install/). Select the default installation when prompted. Run as `kelvinlab` without `sudo`.

```bash
kelvin_guest && curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

The dot followed by a space loads settings into the current Terminal window. `$HOME` means your personal folder inside the guest. `export` passes a setting to programs started here. Select the stable release and check the compiler and Cargo.

```bash
kelvin_guest && . "$HOME/.cargo/env" &&
rustup toolchain install stable --profile minimal &&
export RUSTUP_TOOLCHAIN=stable && rustc -vV && cargo --version
```

Record both versions. Expect `host: aarch64-apple-darwin`. In this compiler report, **host** describes where the compiler itself runs. Here that is macOS on the guest’s Apple silicon processor architecture. Stop if the line describes an Intel processor.

## 4. Download the lessons and set up JupyterLab

A **repository** stores the project and its revision history. A **clone** is a local copy. The name **main** identifies the published line of development. A **revision** is one saved version identified by a string of letters and digits. The commands below copy the current main once. Record the full revision printed by Git and use this same copy for all six lessons.

```bash
kelvin_guest && cd "$HOME" &&
git clone --branch main https://github.com/once-ere/kelvin-wave.git &&
cd "$HOME/kelvin-wave" && pwd && git rev-parse HEAD
```

`cd` changes folders and `pwd` shows the current one. Expect `/Users/kelvinlab/kelvin-wave`. This is the **project root**, the folder containing `ports`, `support` and six numbered folders. If a folder already existed, stop. Never overwrite your work. GitHub should not need a sign-in.

A **Python virtual environment** is a private folder of Python programs for this project. It lives inside the guest. Activate it before using **pip**, Python’s package installer. A leading dot in a name usually hides that folder in Finder.

```bash
kelvin_guest && cd "$HOME/kelvin-wave" &&
python3.13 -m venv .venv && . .venv/bin/activate && command -v python3
```

Require exactly `/Users/kelvinlab/kelvin-wave/.venv/bin/python3`. Install [JupyterLab](https://jupyterlab.readthedocs.io/en/stable/getting_started/installation.html), `ipykernel` for communication with the calculator, and `nbconvert` for working with notebooks from Terminal.

```bash
kelvin_guest && python3 -m pip install jupyterlab ipykernel nbconvert &&
python3 -m pip check && python3 -m jupyterlab --version
```

Expect **No broken requirements found** and a JupyterLab version. Keep the environment active.

## 5. Build and check the published files

From the project root, run the [calculator setup](../engine.sh). It downloads only the required parts of [rustSolveIt for Apple silicon](https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0/tree/f656982a9eed262f5d99a7dba1753f3f19171f87) into `.upstream`, checks its revision and builds the calculator.

```bash
kelvin_guest && cd "$HOME/kelvin-wave" && bash ports/engine.sh &&
git -C .upstream rev-parse HEAD && file .upstream/target/release/posim
```

Expect **Engine ready in .upstream/target/release/posim**, revision `f656982a9eed262f5d99a7dba1753f3f19171f87` and an executable described as `arm64`.

### Optional comparison with Gemini’s Rust and Python calculators

For a **first installation**, keep the [initial inspection](README.md#inspect-the-starting-state-once) from this same guest. Its history matters. An existing installation can reproduce the numbers but cannot supply that evidence. Use the same guest Terminal window with the project’s Python environment active.

The [comparison script](../../gemini/check-install.sh) checks the two PDFs and the other files in the Rust download, builds both copies of the Rust calculator, tests the Python calculator and runs Notebook 01 in a new kernel. The two examples use different water depths. Within each example, all three programs must use the [same inputs](../../gemini/README.md#what-stays-fixed-and-what-changes).

```bash
kelvin_guest && cd "$HOME/kelvin-wave" && bash gemini/check-install.sh
```

Expect five tests to pass for each Rust copy, four for Python and four for Notebook 01. Look for **14 posim outputs match the freshly executed notebook** and these two lines.

```text
PASS notebook_01: 9 identical inputs and 13 quantities
PASS gemini_default: 9 identical inputs and 13 quantities
```

Keep the folder `support/target/calculator-evidence` inside the guest. The script refuses to overwrite it. In guest Finder use **Go → Go to Folder** and enter `~/kelvin-wave/support/target/calculator-evidence`. Record the software versions in `system.txt`, the test counts and any differences from the published table. In `comparison.csv` the six rows marked `notebook` are the lesson’s numerical answers. The other rows test additional calculations. A message about a difference between files requires inspection even if all numerical checks passed.

For a calculator-only test, finish with the [shutdown instructions](README.md#shut-down-the-guest) after saving the results. To test all six notebooks, continue below.

### Check all six lessons

Run the [project checks](../verify.sh) **before clearing any results**.

```bash
kelvin_guest && cd "$HOME/kelvin-wave" && bash ports/verify.sh
```

Allow all six builds to finish. Each numbered folder has its own Rust project and its own `target` folder for compiled files. Cargo tests these programs and the shared code. The programs check the saved answers, execute the calculations again, and examine the graphs, maps and both video files. Some individual test groups contain zero tests. Require this final line.

```text
PASS  All six rust lessons passed the saved, fresh execution and media checks.
```

This checks the files. You still need to see what the browser displays and confirm that you can run and save the cells yourself.

## 6. Run each notebook in JupyterLab

Do **one row at a time**. Start with 01. Complete A through D for it before moving to 02. Continue through 06. The last answers are rounded. A **result** is one displayed calculator response. A **comparison** is a separate numerical check against the Rust model. One code cell can return many results.

| Lesson folder | Code cells | Results | Comparisons | Last answer |
|---|---:|---:|---:|---:|
| `01-shallow-water/rust` | 3 | 14 | 6 | 0.864665 |
| `02-baroclinic-ocean/rust` | 3 | 19 | 9 | 49.55372 |
| `03-rotating-channel/rust` | 3 | 21 | 9 | 2.41446 |
| `04-equatorial-topology/rust` | 4 | 14 | 9 | 0.606531 |
| `05-warming-climate/rust` | 3 | 21 | 10 | 837.09481 |
| `06-fjords-lakes/rust` | 4 | 33 | 16 | 0.736403 |
| **Total** | **20** | **122** | **59** | |

### A. Select one lesson

Copy just **one** of these lines. The path must end with the folder in the chosen row.

```bash
kelvin_guest && cd "$HOME/kelvin-wave/01-shallow-water/rust" && pwd
```

```bash
kelvin_guest && cd "$HOME/kelvin-wave/02-baroclinic-ocean/rust" && pwd
```

```bash
kelvin_guest && cd "$HOME/kelvin-wave/03-rotating-channel/rust" && pwd
```

```bash
kelvin_guest && cd "$HOME/kelvin-wave/04-equatorial-topology/rust" && pwd
```

```bash
kelvin_guest && cd "$HOME/kelvin-wave/05-warming-climate/rust" && pwd
```

```bash
kelvin_guest && cd "$HOME/kelvin-wave/06-fjords-lakes/rust" && pwd
```

### B. Remove the published answers and start JupyterLab

The published notebook already contains correct answers. The next box changes **only the selected guest copy** of `lesson.ipynb`. It first requires the file to match the downloaded revision. It then clears the answers and execution numbers, leaving the questions, code and links to the pictures. Never use it on work you wish to preserve. If **Ready to run** does not appear, stop. The file may contain earlier work.

```bash
kelvin_guest && git diff --quiet HEAD -- lesson.ipynb &&
python3 -m nbconvert --ClearOutputPreprocessor.enabled=True --inplace --to notebook lesson.ipynb &&
echo "Ready to run"
```

Start the lesson program. `--release` uses the optimized build. `--locked` requires the versions listed in `Cargo.lock`. The separate `--` sends the word after it to the lesson program. `lab` starts a **server**, a program that answers browser requests. Leave Terminal running.

```bash
kelvin_guest && cargo run --release --locked -- lab
```

1. In guest Chrome, wait for JupyterLab. If needed, copy the complete local address printed in Terminal into **guest Chrome**. Use the address beginning with `http://localhost:` or `http://127.0.0.1:`. Both refer to this guest. The `token` in the address is a private login code. Do not send it, photograph it or paste it into a search engine.
2. Double-click **lesson.ipynb** in the left file list if needed. Confirm the lesson number at the top. Ignore the Windows setup instructions. Verify the code cells have empty execution brackets and no calculated outputs. Static text, expected answers and pictures remain visible.
3. Wait for **posim (physical_object) | Idle** at the bottom. **Idle** means the kernel is ready. Click in the notebook, choose **Run → Run All Cells** once, and let it return to **Idle**. A star indicates work in progress. Require consecutive cell numbers starting at 1, no errors and the final answer in the table to the precision shown.
4. Choose **File → Save Notebook** in JupyterLab. Wait for saving to finish. Use the original filename. Leave the tab open for C.

### C. Inspect all seven visual items

Scroll slowly back through the entire lesson. Check both explanatory diagrams, the first graph, the colour map and the second graph. Require legible labels, arrows, units where applicable and all panels. Check that equations display as mathematics. Scroll a little further if a picture has yet to load.

Play the **map video** and then the **comparison video** in the notebook. Start each at zero, keep it visible, move the pointer away from the controls and watch it reach **0:08** without skipping ahead. The clock drawn inside the picture is the time in the mathematical model. Eight seconds of playback can represent days. Each comparison shows two **profiles**, values along a line at the same moment. Check both panels. A **crest** is a local high point. The **amplitude** is the size of the departure from equilibrium at a peak.

| Lesson | Two diagrams and first graph | Map and map video | Second graph and comparison video |
|---|---|---|---|
| 01 | Two columns have marked points at equal elevation. The horizontal force points toward lower pressure. Energy decreases faster with distance than height. | The crest stays near the coast and travels from 400 to 800 kilometres. | Compare water depths of 40 and 10 metres. The deeper case travels faster. The shallower wave has a smaller amplitude 100 kilometres offshore. |
| 02 | Inspect the two layer thicknesses and arrows toward the equator. The two layers flow in opposite directions. | At the centre the colour changes from blue to red and back over about 49.55 model days. | Upper layers of 200 and 2,000 metres give different crest positions at the same time. |
| 03 | Water is higher at the right wall. Paths for equal elevations converge. The dashed front is steeper. | A separate single crest moves from 2 to 10 metres. | The 4-millimetre pulse is narrower and advances farther than the 2-millimetre pulse. |
| 04 | Inspect the sphere and directed boundary. Two branches cross the horizontal line at 0.5 with positive slopes. One branch is straight. | Follow the central crest east from 4 to 8 on the horizontal scale. | Follow one peak in each panel. The Kelvin peak moves east and the Yanai peak moves west. |
| 05 | The wind arrows approach one another in one region and separate in another. The moisture contributions are equal in the two warm cases. The speed curves separate. | Two wet regions move east. The pattern repeats in about 4.31 model days. | The two rainfall curves begin together and reach equal peak heights at different positions as time advances. |
| 06 | Compare the fjord and lake paths. The power diagram separates energy lost to heat from energy used for mixing. Both mean currents decrease along the shore. | A red band moves inland and weakens during a 12-hour cycle. | The magnitudes of the peaks diminish with distance along both shores. Compare the two curves on the same distance scale. |

Record each of the seven observations separately. A file that opens in a separate tab is useful for diagnosis. It does not pass the in-notebook playback test.

### D. Shut down and verify the saved answers

Choose **File → Shut Down** in JupyterLab and confirm **Shut Down**. Wait for the guest Terminal prompt. Closing the browser tab alone can leave the server running. Check for a clean shutdown without an error report. In that same numbered folder run the next box.

```bash
kelvin_guest && cargo run --release --locked -- check &&
cargo run --release --locked -- execute &&
cargo run --release --locked -- media &&
echo "All three checks finished"
```

* `check` must report the row’s result count matching the **saved** notebook and a **PASS** with its comparison count. A message about normalized Jupyter text means the checker accounts for how Jupyter formats the file.
* `execute` must report the same number matching the **freshly executed** notebook and a second **PASS**. It uses a new kernel.
* `media` compares plotted positions with the equations and samples both videos in every frame. A **frame** is one stored picture. Look for the graph samples, **96 frames** in the map check and the profile samples across **96 frames**. Small differences can occur where lines cross or video compression changes colours. Require **All three checks finished**. The decoder reading 96 frames does not establish how many frames the browser displayed.

Record the numbers and any playback interruptions. Return to [A](#a-select-one-lesson) with the next row. After 06 require **six** successful saves and shutdowns, **20** executed code cells, **122** results, **59** comparisons, **12** diagrams, **12** graphs, **6** maps and **12** completed videos. Count each lesson once. Mark any skipped or failed check separately.

## 7. If something goes wrong

| Observation | Action inside the guest |
|---|---|
| The guest check fails or you cannot tell which desktop is active | Stop. Locate the UTM window and use its Finder. Repeat the [account check](README.md#confirm-the-computer-and-account). Never remove the check to make a command run. |
| Apple tools are unavailable or the installation stops | Check the guest’s internet access and free space. Inspect **guest System Settings → General → Software Update** for a compatible Command Line Tools package. Record any deviation. Keep the host as it is. |
| A program is missing after opening another Terminal | Reload the settings in section 8 for the steps already completed. Check the Python path. |
| The notebook has answers before Run All Cells or the ready message is missing | Verify the folder and filename. Keep the existing copy. For a new attempt use a separate fresh guest if the history or saved work is uncertain. |
| No posim, or the kernel stays disconnected | Shut down the server. Check the environment and calculator path from steps 4 and 5. Use the lesson’s `lab` command from its numbered folder. A separately launched JupyterLab lacks the lesson settings. |
| The tab closed and no prompt returned | In the guest Terminal running this server press **Control+C** once and confirm shutdown if asked. Record that the normal menu shutdown was missed. |
| A picture or player is blank | Keep the numbered folder intact. In guest Finder open its `videos` folder. Drag `wave.webm` or `profiles.webm` to a new guest Chrome tab. Check `media` in D and retry in the notebook. Record which display failed. |
| A check fails | Write down the lesson, command and first error without the login address. Keep the guest for diagnosis. Do not publish new reference answers or discard your copy. |

## 8. Finish or resume

After shutting down JupyterLab for the last time, type `deactivate` in the guest Terminal to leave the Python environment. Keep the record outside the virtual machine on paper. Return to [guest shutdown](README.md#shut-down-the-guest).

To resume in a new guest Terminal, first repeat [Confirm the computer and account](README.md#confirm-the-computer-and-account). The initial absence inspection applies only before installing the tools. Run the boxes below in order **only for components you have already installed**. Resume at the first unfinished step.

```bash
kelvin_guest && eval "$(/opt/homebrew/bin/brew shellenv)"
```

```bash
kelvin_guest && . "$HOME/.cargo/env" && export RUSTUP_TOOLCHAIN=stable
```

```bash
kelvin_guest && cd "$HOME/kelvin-wave" && . .venv/bin/activate && command -v python3
```

With the environment restored, choose the next untouched row in [section 6](#6-run-each-notebook-in-jupyterlab). If you stopped after clearing the answers, select that same folder and restart at the `lab` command without clearing again. For ordinary study of a completed lesson, select the folder and go directly to `lab`. A return visit is not a new first installation.
