# Kelvin waves in rustSolveIt

**Local C3 and WolframScript projects.** The [project index and build commands](C3-WOLFRAM.md) cover all ten Rust projects and six Python programs. The [verification record](support/verification/c3-wolfram/README.md) includes the numerical and media checks. The [interactive JupyterLab report](support/verification/interactive-4847bf0/README.md) shows all twelve notebook runs with screenshots and playback measurements.

**Start here before opening a notebook.** Read the [installation manual](instructions.md) or [download the printable PDF](https://github.com/once-ere/kelvin-wave/raw/refs/heads/main/instructions.pdf). Use the first table for the original Rust and Python installation. For the twelve Windows projects, use the [C3 and WolframScript table](instructions.md#windows-11-lessons-built-with-c3-or-wolframscript) on page 176. Each choice gives a complete procedure from installing the tools to checking your saved answers. The [LaTeX source](instructions.tex) is also available.

**Using Windows Sandbox?** For the six original lessons choose **Sandbox** on page 1 of the PDF. For the twelve C3 and Wolfram lessons open the [Sandbox index](instructions.md#sandbox-publications) on page 261. Both routes start with a temporary Windows 11 desktop without developer tools or Microsoft Store. The guest builds C3 lessons and runs the supplied WolframScript publications. Generating a new Wolfram publication requires a licensed Wolfram installation. Keep the manual on the physical computer and record your results before closing Sandbox.

A Kelvin wave is a travelling disturbance confined near a coast or the equator by rotation and a pressure difference. These experiments follow what changes when the water has layers, the wave becomes large, or the surrounding fluid exchanges energy with the wave.

The **expert treatment** states the assumptions and derives the equations. The **high-school treatment** develops the same physical problem with measurements and arithmetic. The worked calculations that follow serve both readers. Each numbered folder contains its own Rust project. Cargo is the program that builds and tests it.

The **map video** shows motion over an area. The **comparison video** shows two solutions on matching scales. Use a local copy to run the cells and play both videos. [Build, verification and sources](PROVENANCE.md) explain how to reproduce the results.

| Study | Question | Files |
|---|---|---|
| 1 · [Shallow water](01-shallow-water/lesson.ipynb) | Why does a sloping surface accelerate water, and how does a coast confine a wave? | [Text](01-shallow-water/chapter.md) · [Map video](01-shallow-water/videos/wave.webm) · [Comparison video](01-shallow-water/videos/profiles.webm) |
| 2 · [Baroclinic ocean waves](02-baroclinic-ocean/lesson.ipynb) | How can a fast upper current coexist with zero net transport? | [Text](02-baroclinic-ocean/chapter.md) · [Map video](02-baroclinic-ocean/videos/wave.webm) · [Comparison video](02-baroclinic-ocean/videos/profiles.webm) |
| 3 · [Rotating channels](03-rotating-channel/lesson.ipynb) | When does the front steepen and what can preserve a pulse? | [Text](03-rotating-channel/chapter.md) · [Map video](03-rotating-channel/videos/wave.webm) · [Comparison video](03-rotating-channel/videos/profiles.webm) |
| 4 · [Equatorial topology](04-equatorial-topology/lesson.ipynb) | How can a crest move west while a group of waves moves east? | [Text](04-equatorial-topology/chapter.md) · [Map video](04-equatorial-topology/videos/wave.webm) · [Comparison video](04-equatorial-topology/videos/profiles.webm) |
| 5 · [Warming and tropical rain](05-warming-climate/lesson.ipynb) | Does more water vapour require faster waves or stronger rain? | [Text](05-warming-climate/chapter.md) · [Map video](05-warming-climate/videos/wave.webm) · [Comparison video](05-warming-climate/videos/profiles.webm) |
| 6 · [Fjords and lakes](06-fjords-lakes/lesson.ipynb) | Where does the energy of an attenuating internal wave go? | [Text](06-fjords-lakes/chapter.md) · [Map video](06-fjords-lakes/videos/wave.webm) · [Comparison video](06-fjords-lakes/videos/profiles.webm) |

## Run a lesson

**Companion to lesson 01** · [Run the Gemini Rust and Python calculators](gemini/README.md) with the notebook inputs or the original 100-metre example. See the [measured differences](gemini/verification/comparison.csv) and [attribution and verification record](PROVENANCE.md#gemini-calculators-and-notebook-01).

**M5 Mac with existing development tools** · [Create a separate macOS virtual machine and test all six notebooks](ports/m5-mac/README.md). The [blank test record](ports/m5-mac/RECORD.md) keeps the first installation and the notebook results separate.

For evidence about starting without developer tools, see the [first installation checklist](ports/clean-install/README.md) and [installation and browser results](ports/verification/clean-install-2026-12-19/README.md).

**Apple silicon Mac or Ubuntu Linux** · Start with the [step-by-step setup and six worked checks](ports/README.md). Each system builds its own version of rustSolveIt. See the [port notes](ports/PORTING.md) and [JupyterLab results for all six rewritten notebooks](ports/verification/native-2026-12-19/README.md).

Start with the first cell of any notebook or follow the [Windows setup instructions](PROVENANCE.md#first-build-and-execution-on-windows). Keep the six project folders beside the shared `support` library. Build and run Cargo from the individual project folder. Every project includes a terminal script, an executed notebook, tables, two explanatory diagrams, two graphs, a colour map, two eight-second videos and numerical checks.

For a fresh Windows Sandbox desktop, [prepare the Microsoft build on the host](PROVENANCE.md#short-windows-sandbox-session-with-the-microsoft-build). This lets you open a new guest and run every lesson without installing a compiler there.

In JupyterLab, wait for **posim (physical_object) | Idle** at the bottom. If the **Run** commands stay grey on a newly opened page, click the notebook and allow it to finish loading. If you have made no edits, refresh the tab with **Ctrl+R**. Choose **Run → Run All Cells**. The page may jump to the last answer. Scroll back to the first technical section and follow its two diagrams. Play each video below the corresponding map or graph. Move the pointer outside the player during playback to uncover the horizontal axis.

The [repeat test in a clean Windows 11 Sandbox](support/verification/sandbox-148eab7/README.md) built the calculator and all six lesson programs inside the guest. It covers the rewritten notebooks, all 122 results saved from JupyterLab, all 30 still images and playback of all 12 videos. See also the [verification of the two treatments](support/verification/two-treatments.md) for the mathematical sources. The following historical results concern the earlier edition.

The [clean Windows 11 Sandbox test](PROVENANCE.md#clean-windows-11-sandbox-build-and-interactive-test) compiled and linked all seven programs inside the guest. It records the six JupyterLab runs, graphs, figures, videos and shutdown checks. The [host package test](PROVENANCE.md#interactive-microsoft-build-in-edge-on-18-december-2026) covers programs built before starting Sandbox. Earlier tests used [Edge in a clean guest](PROVENANCE.md#jupyterlab-in-the-clean-windows-11-guest) and [Chrome on the host](PROVENANCE.md#results-in-chrome).

The ocean, channel, atmosphere and basin inputs are illustrative. Each chapter separates the physical assumptions, calculations and literature comparisons. See the [fresh-download verification record](PROVENANCE.md#fresh-download-verification) for the checks performed.
