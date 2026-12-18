# Kelvin waves in rustSolveIt

A Kelvin wave is a travelling disturbance confined near a coast or the equator by rotation and a pressure difference. These experiments follow what changes when the water has layers, the wave becomes large, or the surrounding fluid exchanges energy with the wave.

Open a saved notebook for instructions, worked equations and computed answers. Use a local copy to run cells and play the videos. Each numbered folder is a separate Cargo project. [Build, verification and sources](PROVENANCE.md) explain how to reproduce it.

| Study | Question | Files |
|---|---|---|
| 1 · [Shallow water](01-shallow-water/lesson.ipynb) | How much energy stays within one deformation radius of shore? | [Text](01-shallow-water/chapter.md) · [Video](01-shallow-water/videos/wave.webm) |
| 2 · [Baroclinic ocean waves](02-baroclinic-ocean/lesson.ipynb) | How can a fast upper current coexist with zero net transport? | [Text](02-baroclinic-ocean/chapter.md) · [Video](02-baroclinic-ocean/videos/wave.webm) |
| 3 · [Rotating channels](03-rotating-channel/lesson.ipynb) | When does the front steepen and what can preserve a pulse? | [Text](03-rotating-channel/chapter.md) · [Video](03-rotating-channel/videos/wave.webm) |
| 4 · [Equatorial topology](04-equatorial-topology/lesson.ipynb) | Why are there two net eastward branches? | [Text](04-equatorial-topology/chapter.md) · [Video](04-equatorial-topology/videos/wave.webm) |
| 5 · [Warming and tropical rain](05-warming-climate/lesson.ipynb) | Does more water vapour require faster waves or stronger rain? | [Text](05-warming-climate/chapter.md) · [Video](05-warming-climate/videos/wave.webm) |
| 6 · [Fjords and lakes](06-fjords-lakes/lesson.ipynb) | Where does the energy of an attenuating internal wave go? | [Text](06-fjords-lakes/chapter.md) · [Video](06-fjords-lakes/videos/wave.webm) |

## Run a lesson

**Apple silicon Mac or Ubuntu Linux** · Start with the [step-by-step setup and six worked checks](ports/README.md). Each system builds its own version of rustSolveIt. See the [port notes](ports/PORTING.md) for the changes and verification.

Start with the first cell of any notebook or follow the [Windows setup instructions](PROVENANCE.md#first-build-and-execution-on-windows). Keep the six project folders beside the shared `support` library. Build and run Cargo from the individual project folder. Every project includes a terminal script, an executed notebook, tables, a graph, a field figure, an eight-second video and the evidence behind its calculations.

For a fresh Windows Sandbox desktop, [prepare the Microsoft build on the host](PROVENANCE.md#short-windows-sandbox-session-with-the-microsoft-build). This lets you open a new guest and run every lesson without installing a compiler there.

In JupyterLab, wait for **posim (physical_object) | Idle** at the bottom. If the **Run** commands stay grey on a newly opened page, click the notebook and allow it to finish loading. If you have made no edits, refresh the tab with **Ctrl+R**. Choose **Run → Run All Cells**. The page may jump to the last answer. Scroll up to find the graph, then down past the still picture to play the video. Move the pointer outside the player during playback to uncover the horizontal axis.

The [clean Windows 11 Sandbox test](PROVENANCE.md#clean-windows-11-sandbox-build-and-interactive-test) compiled and linked all seven programs inside the guest. It records the six JupyterLab runs, graphs, figures, videos and shutdown checks. The [host package test](PROVENANCE.md#interactive-microsoft-build-in-edge-on-18-december-2026) covers programs built before starting Sandbox. Earlier tests used [Edge in a clean guest](PROVENANCE.md#jupyterlab-in-the-clean-windows-11-guest) and [Chrome on the host](PROVENANCE.md#results-in-chrome).

The ocean, channel, atmosphere and basin inputs are illustrative. Each chapter separates the physical assumptions, calculations and literature comparisons. See the [fresh-download verification record](PROVENANCE.md#fresh-download-verification) for the checks performed.
