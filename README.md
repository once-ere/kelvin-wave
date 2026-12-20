# Kelvin waves in rustSolveIt

**Start here before opening a notebook.** Read the [installation manual](instructions.md) or [download the printable PDF](https://github.com/once-ere/kelvin-wave/raw/refs/heads/main/instructions.pdf). Use the first table for the original Rust and Python installation. For the twelve Windows projects, use the [C3 and WolframScript table](instructions.md#windows-11-lessons-built-with-c3-or-wolframscript) on page 176. Each choice gives a complete procedure from installing the tools to checking your saved answers. The [LaTeX source](instructions.tex) is also available.

**Using Windows Sandbox?** For the six original lessons choose **Sandbox** on page 1 of the PDF. For the twelve C3 and Wolfram lessons open the [Sandbox index](instructions.md#sandbox-publications) on page 261. Both routes start with a temporary Windows 11 desktop without developer tools or Microsoft Store. The guest builds C3 lessons and runs the supplied WolframScript publications. Generating a new Wolfram publication requires a licensed Wolfram installation. Keep the manual on the physical computer and record your results before closing Sandbox. See the [test results for all 18 notebooks](support/verification/sandbox-8825fd5/README.md) for installation times, sample answers and images from JupyterLab.

A Kelvin wave is a travelling disturbance confined near a coast or the equator by rotation and a pressure difference. These experiments follow what changes when the water has layers, the wave becomes large, or the surrounding fluid exchanges energy with the wave.

The **expert treatment** states the assumptions and derives the equations. The **high-school treatment** develops the same physical problem with measurements and arithmetic. The worked calculations that follow serve both readers. Each numbered folder contains three projects. Cargo builds and tests Rust. CMake runs the C3 compiler. WolframScript runs the Wolfram Language program. All three editions use **posim**, the calculator that executes the notebook cells.

The **map video** shows motion over an area. The **comparison video** shows two solutions on matching scales. Use a local copy to run the cells and play both videos. [Local Windows 11 verification](support/verification/host-41a06ee/README.md) shows the three editions side by side after rebuilding all six WolframScript projects with licensed Wolfram 15.0.1. [Build, verification and sources](PROVENANCE.md) explain how to reproduce the results.

## Choose a lesson and language

Select a lesson title for its files and build instructions. Select a language for its published notebook. For an editable C3 or WolframScript copy, use the publisher to create `build/lesson.ipynb` inside that language folder. The Rust launcher opens `rust/lesson.ipynb` directly. Keep a separate copy of your own edits before rebuilding.

| Lesson | Question | Rust | C3 | WolframScript |
|---|---|---|---|---|
| [01 · Shallow water](01-shallow-water/README.md) | Why does a sloping surface accelerate water, and how does a coast confine a wave? | [Rust](01-shallow-water/rust/lesson.ipynb) | [C3](01-shallow-water/c3/lesson.ipynb) | [WolframScript](01-shallow-water/wolframscript/lesson.ipynb) |
| [02 · Baroclinic ocean waves](02-baroclinic-ocean/README.md) | How can a fast upper current coexist with zero net transport? | [Rust](02-baroclinic-ocean/rust/lesson.ipynb) | [C3](02-baroclinic-ocean/c3/lesson.ipynb) | [WolframScript](02-baroclinic-ocean/wolframscript/lesson.ipynb) |
| [03 · Rotating channels](03-rotating-channel/README.md) | When does the front steepen and what can preserve a pulse? | [Rust](03-rotating-channel/rust/lesson.ipynb) | [C3](03-rotating-channel/c3/lesson.ipynb) | [WolframScript](03-rotating-channel/wolframscript/lesson.ipynb) |
| [04 · Equatorial topology](04-equatorial-topology/README.md) | How can a crest move west while a group of waves moves east? | [Rust](04-equatorial-topology/rust/lesson.ipynb) | [C3](04-equatorial-topology/c3/lesson.ipynb) | [WolframScript](04-equatorial-topology/wolframscript/lesson.ipynb) |
| [05 · Warming and tropical rain](05-warming-climate/README.md) | Does more water vapour require faster waves or stronger rain? | [Rust](05-warming-climate/rust/lesson.ipynb) | [C3](05-warming-climate/c3/lesson.ipynb) | [WolframScript](05-warming-climate/wolframscript/lesson.ipynb) |
| [06 · Fjords and lakes](06-fjords-lakes/README.md) | Where does the energy of an attenuating internal wave go? | [Rust](06-fjords-lakes/rust/lesson.ipynb) | [C3](06-fjords-lakes/c3/lesson.ipynb) | [WolframScript](06-fjords-lakes/wolframscript/lesson.ipynb) |

The [JupyterLab test report](support/verification/layout-985f3d9/README.md) covers all 18 editions. The [project index](C3-WOLFRAM.md) also lists the supporting programs and calculators.

## Run a lesson

**Companion to lesson 01** · [Run the Gemini Rust and Python calculators](gemini/README.md) with the notebook inputs or the original 100-metre example. See the [measured differences](gemini/verification/comparison.csv) and [attribution and verification record](PROVENANCE.md#gemini-calculators-and-notebook-01).

**M5 Mac with existing development tools** · [Create a separate macOS virtual machine and test all 18 notebooks](ports/m5-mac/README.md). Once the new guest desktop is ready, use the [source installer and automated JupyterLab test](ports/m5-mac/AUTOMATIC.md) for six CMake builds and six local WolframScript rebuilds. This needs Wolfram activation in the guest. The [manual procedure](ports/m5-mac/TEST.md) tests the published editions. The [blank test record](ports/m5-mac/RECORD.md) keeps the first installation and the notebook results separate. The [installation results for all 18 notebooks](ports/verification/first-install-66c79bf/README.md) cover two new Ubuntu guests and a separate Mac reinstallation. A first installation in a new Mac guest remains unverified.

For evidence about starting without developer tools, see the [first installation checklist](ports/clean-install/README.md) and [installation and browser results](ports/verification/clean-install-2026-12-19/README.md).

**Apple silicon Mac or Ubuntu Linux** · The [setup guide for all 18 notebooks](ports/README.md) shows how to build rustSolveIt and open the Rust, C3 or WolframScript edition of each lesson. See the [port notes](ports/PORTING.md) and [JupyterLab results with pictures from all three systems](ports/verification/native-9dce15e/README.md).

Start with the first cell of any notebook or follow the [Windows setup instructions](PROVENANCE.md#first-build-and-execution-on-windows). Keep the six project folders beside the shared `support` library. Build and run Cargo from the chosen lesson’s `rust` folder. Run the printed CMake and WolframScript commands from the repository root. Every project includes a terminal script, an executed notebook, tables, two explanatory diagrams, two graphs, a colour map, two eight-second videos and numerical checks.

For a fresh Windows Sandbox desktop, [prepare the Microsoft build on the host](PROVENANCE.md#short-windows-sandbox-session-with-the-microsoft-build). This lets you open a new guest and run every lesson without installing a compiler there.

In JupyterLab, wait for **posim (physical_object) | Idle** at the bottom. If the **Run** commands stay grey on a newly opened page, click the notebook and allow it to finish loading. If you have made no edits, refresh the tab with **Ctrl+R**. Choose **Run → Run All Cells**. The page may jump to the last answer. Scroll back to the first technical section and follow its two diagrams. Play each video below the corresponding map or graph. Move the pointer outside the player during playback to uncover the horizontal axis.

The [repeat test in a clean Windows 11 Sandbox](support/verification/sandbox-148eab7/README.md) built the calculator and all six lesson programs inside the guest. It covers the rewritten notebooks, all 122 results saved from JupyterLab, all 30 still images and playback of all 12 videos. See also the [verification of the two treatments](support/verification/two-treatments.md) for the mathematical sources. The following historical results concern the earlier edition.

The [clean Windows 11 Sandbox test](PROVENANCE.md#clean-windows-11-sandbox-build-and-interactive-test) compiled and linked all seven programs inside the guest. It records the six JupyterLab runs, graphs, figures, videos and shutdown checks. The [host package test](PROVENANCE.md#interactive-microsoft-build-in-edge-on-18-december-2026) covers programs built before starting Sandbox. Earlier tests used [Edge in a clean guest](PROVENANCE.md#jupyterlab-in-the-clean-windows-11-guest) and [Chrome on the host](PROVENANCE.md#results-in-chrome).

The ocean, channel, atmosphere and basin inputs are illustrative. Each chapter separates the physical assumptions, calculations and literature comparisons. See the [fresh-download verification record](PROVENANCE.md#fresh-download-verification) for the checks performed.
