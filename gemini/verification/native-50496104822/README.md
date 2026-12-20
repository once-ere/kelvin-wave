# Native checks of the Gemini calculators and Notebook 01

**19 December 2026. All three computers passed.** The Rust and Python calculators reproduced the six numerical answers in [Notebook 01](../../../01-shallow-water/rust/lesson.ipynb) exactly at the precision stored in the notebook. They also agreed on seven additional quantities calculated from the lesson equations. The [full numerical table](../comparison.csv) is identical, byte for byte, on Windows, Apple silicon and both Linux systems.

## What ran

Each link in the first column opens the individual GitHub test log. A **job** is the set of commands run on one temporary computer. The processor column names the instruction set used by the compiled programs.

| GitHub job | Processor | Python | Rust tests | Python tests | Lesson tests | Direct matches per calculator |
|---|---|---|---:|---:|---:|---:|
| [macOS 15.8.3, build 24H241](https://github.com/once-ere/kelvin-wave/actions/runs/50496104822/job/155809141203) | Apple silicon, arm64 | 3.13.18 | 5/5 | 4/4 | 4/4 | 6/6 |
| [Ubuntu 24.04.5 LTS](https://github.com/once-ere/kelvin-wave/actions/runs/50496104822/job/155809141254) | x86-64 | 3.12.3 | 5/5 | 4/4 | 4/4 | 6/6 |
| [Ubuntu 26.04.1 LTS](https://github.com/once-ere/kelvin-wave/actions/runs/50496104822/job/155809141020) | x86-64 | 3.14.4 | 5/5 | 4/4 | 4/4 | 6/6 |

[Run 50496104822](https://github.com/once-ere/kelvin-wave/actions/runs/50496104822) checked out [`1bd419c`](https://github.com/once-ere/kelvin-wave/tree/1bd419c26476872b1fc9612ab741c0bd7a425413). The only addition since [`4a5f540`](https://github.com/once-ere/kelvin-wave/tree/4a5f540d0388a97784ec462af58584a6c266fb6b) was the [test workflow](../../../.github/workflows/gemini-calculators.yml). The calculators, ZIP, notebook and reference answers were unchanged. The later documentation commit records the results.

Each job used Rust and Cargo 1.100.1, JupyterLab 4.7.0, ipykernel 7.4.0 and nbconvert 7.18.0. The [build script](../../../ports/engine.sh) selected the [Apple silicon rustSolveIt revision](https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0/tree/f656982a9eed262f5d99a7dba1753f3f19171f87) or the [Linux rustSolveIt revision](https://github.com/once-ere/rustSolveIt_linux_SUNDIALS_7_8_0/tree/c5eb83d9e27a7b3c7fc98823a87686e001121b2c). The operating system, Rust compiler target and executable file descriptions all agreed on the processor.

The computers already had development tools. The tests used fresh project copies and Python environments. Each job ran the notebook through a new `posim` kernel, the program that handles code cells, using `cargo run --release --locked -- execute`. All 14 replies matched, including eight setup confirmations and six numerical answers. This run covered calculations and saved-file checks. The [separate browser run](../../../PROVENANCE.md#separate-jupyterlab-test-on-computers-supplied-by-github) covers interactive playback and the displayed images.

Each machine also extracted [the Rust ZIP](https://github.com/once-ere/kelvin-wave/blob/1bd419c26476872b1fc9612ab741c0bd7a425413/gemini/coastal_kelvin_wave.zip), compared its contents with the source directory and built it separately. The extracted copy passed the same five tests again. It produced byte-identical output to the directory build for each example.

## Inputs and observations

The [comparison program](../../verify.py) required all nine inputs to agree before evaluating the differences. The first five come from the lesson. Density and the location and time of the extra observation come from Gemini’s original example.

| Input | Notebook 01 | Gemini’s original example |
|---|---:|---:|
| Gravitational acceleration | 9.81 m/s² | 9.81 m/s² |
| Resting depth | 40 m | 100 m |
| Coriolis parameter | 0.0001 per second | 0.0001 per second |
| Coastal amplitude | 0.20 m | 0.50 m |
| Wavelength | 400,000 m | 500,000 m |
| Density | 1,025 kg/m³ | 1,025 kg/m³ |
| Distance east | 100,000 m | 100,000 m |
| Distance offshore | 50,000 m | 50,000 m |
| Elapsed time | 3,600 s | 3,600 s |

For the notebook case, the two programs calculated the same speed of **19.809088823063014 metres per second**. They also matched the deformation radius, period, elevation one radius offshore, alongshore velocity at the coastal crest and energy fraction inside one radius. The [lesson comparison guide](../../README.md#how-to-check-the-six-answers) explains these quantities and the two sampling points at time zero.

The seven [additional calculations](../observation.posim) include pressure and flow at the observation point. For the original Gemini case the verifier changed just depth, amplitude and wavelength in a temporary copy of the equations. The `source` column in the [results](../comparison.csv) marks only the six numbers printed by the original notebook as `notebook`. The remaining 20 rows are marked `supplement`.

For a reference value $r$, the permitted absolute difference was $10^{-15}+10^{-12}|r|$ in the stated unit. All 26 rows passed each of the three pairwise checks on every system. Rust and Python returned equal numerical values throughout. Small differences from the supplementary reference arose in the rates of change and their sum. For example, the mass conservation residual for the notebook inputs was $-3.3881\times10^{-21}$ metres per second in both calculators. The mathematical value is zero.

## Evidence and reproduction

The four original reports below each contain nine inputs followed by 13 quantities. Each report was the same on all three tested systems, so one copy of each is retained. The [file register](files.csv) records all 15 reports, including the three copies of the comparison table. A **SHA-256 fingerprint** is a number computed from all the bytes in a file and printed here as 64 hexadecimal characters.

| Case | Rust report | Python report |
|---|---|---|
| Notebook 01 | [Rust](notebook_01-rust.csv) | [Python](notebook_01-python.csv) |
| Gemini default | [Rust](gemini_default-rust.csv) | [Python](gemini_default-python.csv) |

To repeat the calculations on one computer, follow [Run the two examples](../../README.md#run-the-two-examples). To repeat all three jobs, a repository maintainer can open **Actions → Gemini calculators and Notebook 01 → Run workflow**, choose **main** and start the run. Download the three `calculators-` result archives from the completed run within 14 days. Each archive includes the reports, software versions and test output. The workflow never commits its temporary files.

For an independent numerical check I used [review.py](review.py) on Windows with Python 3.14.5 and mpmath 1.3.0. This optional check uses 60 decimal digits for its intermediate calculations. It integrates the squared elevation to determine the energy fraction and differentiates the wave fields to check the two terms in mass conservation. All values passed. To repeat that check in an environment that has mpmath 1.3.0, run the following command from the repository root. Expect four lines beginning with **PASS**.

```text
python gemini/verification/native-50496104822/review.py
```
