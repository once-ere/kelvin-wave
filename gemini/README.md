# Compare the calculators with Notebook 01

[Notebook 01](../01-shallow-water/rust/lesson.ipynb) studies a wave travelling along a coast. This folder contains two additional calculators for that wave. The [Rust program](coastal_kelvin_wave/src/lib.rs) and [Python program](kelvin_wave_calculator.py) retain the supplied Gemini example. The option `--notebook-01` selects the values in the lesson.

**Result on 19 December 2026.** Both programs matched all six numerical results from the notebook. Seven further checks used the equations in the [lesson](../01-shallow-water/rust/chapter.md). The [comparison table](verification/comparison.csv) records the values before rounding them for display. The [verification record](../PROVENANCE.md#gemini-calculators-and-notebook-01) explains the corrections, software versions and tests.

**Installation tests.** [Two first installations on Ubuntu and one reinstallation on Apple silicon](verification/installation-50498816535/README.md) reproduced all six answers. A first installation on macOS remains unverified. The [earlier tests](verification/native-50496104822/README.md) used machines with developer tools already installed.

**Supplied documents.** The [Gmail printout](coastal_kelvin_wave/Gmail%20-%20gemini_%20kelvin%20wave.pdf) and [Kelvin wave printout](coastal_kelvin_wave/Kelvin%20wave.pdf) are also included unchanged in the [Rust ZIP](coastal_kelvin_wave.zip).

## Run the two examples

**Cargo** is the program that compiles and tests Rust code. **Python** runs the other calculator. For just the Rust version, extract [the Rust ZIP](coastal_kelvin_wave.zip) and follow [its instructions](coastal_kelvin_wave/README.md). For the complete comparison use the whole repository. The commands below assume you have finished [Windows setup](../PROVENANCE.md#first-build-and-execution-on-windows) or [Mac or Ubuntu setup through step 5](../ports/README.md). You need the project’s Python environment, Cargo and the rustSolveIt calculator called `posim`.

1. Open PowerShell on Windows or Terminal on Mac or Linux in the `kelvin-wave` folder. You should see `01-shallow-water`, `gemini`, `ports` and `support`. Activate the project’s Python environment in this window. Choose just one command.

   **Windows PowerShell**

   ```powershell
   .\.venv\Scripts\Activate.ps1
   ```

   **Mac or Ubuntu**

   ```sh
   . .venv/bin/activate
   ```

2. Check `python --version`. Use Python 3.10 or later for the comparison. Run each line separately. Wait for each command to finish and stop if it reports an error. The first two commands build and test Rust. The third tests Python.

   ```text
   cargo build --release --locked --manifest-path gemini/coastal_kelvin_wave/Cargo.toml
   cargo test --release --locked --manifest-path gemini/coastal_kelvin_wave/Cargo.toml
   python -m unittest discover -s gemini -v
   ```

   Expect five passing Rust tests in `tests/physics.rs` and four passing Python tests. The Rust project has no external software libraries. The Python calculator uses only Python’s standard library.

3. Run Gemini’s supplied example first, then repeat using the notebook inputs. The separate `--` in the Cargo command passes the remaining option to the program. Each pair should agree to the digits shown, allowing for how the programs print powers of ten.

   ```text
   cargo run --release --locked --manifest-path gemini/coastal_kelvin_wave/Cargo.toml
   python gemini/kelvin_wave_calculator.py
   cargo run --release --locked --manifest-path gemini/coastal_kelvin_wave/Cargo.toml -- --notebook-01
   python gemini/kelvin_wave_calculator.py --notebook-01
   ```

4. Run the lesson in a fresh **kernel**, the program that handles the notebook’s calculation requests. Return to the project folder and run the comparison.

   ```text
   cd 01-shallow-water/rust
   cargo run --release --locked -- execute
   cd ..
   python gemini/verify.py
   ```

   Expect 14 matching notebook outputs, including eight confirmations and six numbers. The verification program should print **PASS** for `notebook_01` and `gemini_default`, each with nine identical inputs and 13 checked quantities. If `posim` is missing, return to the calculator build in the setup guide. The comparison leaves the notebook and its stored answers unchanged.

   If you see **wrong notebook kernel**, the notebook file selects a different program. The code cells require **posim (physical_object)**. To make it available, open a terminal with the project environment active in `01-shallow-water` and run `cargo run --release --locked -- lab`. Open `lesson.ipynb` in that JupyterLab window, choose **Kernel → Change Kernel → posim (physical_object)**, save and shut down JupyterLab. Repeat step 4. Previously displayed numbers alone cannot confirm the kernel selection.

5. To inspect the full numbers use `--csv` after `--notebook-01` with either calculator. **CSV** means a table of comma-separated values. Run `python gemini/verify.py --output my-comparison.csv` to save your results in a new file. Choose another name if the file already exists. The default verification command leaves the [published table](verification/comparison.csv) in place. Only `python gemini/verify.py --write` replaces that table after a successful comparison.

## What stays fixed and what changes

The coast is a straight line. Distance $x$ increases east along it. Distance $y$ increases north into the water. Time is $t$. Subscripts such as $\eta_t$ mean a partial derivative, here the rate of change of surface elevation $\eta$ with time at a fixed point. See [the two pressure diagrams and derivation](../01-shallow-water/rust/chapter.md) for the assumptions.

The **amplitude** is the crest’s elevation above still water at the coast. The **wavelength** is the distance between successive crests. The **Coriolis parameter** measures the effect of planetary rotation on horizontal motion. A **metre** is abbreviated m, a **kilometre** km, a **second** s and an **hour** h.

| Input | Notebook 01 | Gemini default |
|---|---:|---:|
| Gravitational acceleration $g$ | 9.81 m/s² | 9.81 m/s² |
| Resting water depth $H$ | 40 m | 100 m |
| Coriolis parameter $f$ | 0.0001 per second | 0.0001 per second |
| Coastal amplitude $A$ | 0.20 m | 0.50 m |
| Wavelength $\lambda$ | 400 km | 500 km |

The extra observation in both reports uses Gemini’s water density of 1,025 kilograms per cubic metre and the point $x=100$ km, $y=50$ km, $t=3{,}600$ s. These four values supplement the five lesson inputs. The notebook keeps density symbolic. Its six numerical answers do not require a density value. The observation location does not replace either of the two points sampled by the lesson.

## How to check the six answers

The **phase speed** $c$ is the speed of a crest. The **deformation radius** $R$ is the offshore distance at which the crest elevation has fallen to $1/e$ of its coastal value, where $e$ is the base of the natural logarithm. The **period** $T$ is the time between successive crests. Write $u$ for the velocity along the coast and $v$ for the velocity across it. The wall requires $v(x,0,t)=0$. The Kelvin wave considered here has $v=0$ throughout the water.

$$
c=\sqrt{gH},\qquad R=\frac{c}{f},\qquad T=\frac{\lambda}{c},
\qquad \eta=A\exp(-y/R)\cos\left(\frac{2\pi(x-ct)}{\lambda}\right),
\qquad u=\frac{c}{H}\eta .
$$

For example, the 40 m depth gives $\sqrt{9.81\times40}=19.8091$ m/s. Dividing that speed by $0.0001$ per second gives about 198,091 m. At that distance the 0.20 m crest has fallen to $0.20/e$, about 7.36 centimetres.

| Quantity | Notebook 01 and both calculators | Both calculators at Gemini’s defaults |
|---|---:|---:|
| Phase speed | 19.809089 m/s | 31.320920 m/s |
| Deformation radius | 198.090888 km | 313.209195 km |
| Period | 5.609098 h | 4.434381 h |
| Elevation at $x=0$, $y=R$, $t=0$ | 0.07357589 m | 0.18393972 m |
| Alongshore velocity at $x=y=t=0$ | 0.09904544 m/s | 0.15660460 m/s |
| Fraction of wave energy within one radius | 0.86466472 | 0.86466472 |

Why does the last number agree at different depths? The energy per unit area averaged over one period decreases with distance in proportion to $\exp(-2y/R)$. Divide its integral from the coast to a distance $Y$ by its integral over the whole offshore domain. The fraction is $1-\exp(-2Y/R)$. At $Y=R$ this gives $1-\exp(-2)$ for both depths even though the distances differ.

## Seven additional checks at the observation point

**Pressure anomaly** means the change in pressure from still water at the same submerged elevation. Let $\rho$ be the water density. With constant atmospheric pressure and hydrostatic balance the anomaly is $\rho g\eta$. Pressure is measured in pascals (Pa). The **mass conservation residual** is the sum on the left of the linear continuity equation $\eta_t+H(u_x+v_y)=0$. Here $v_y=0$. The two remaining terms should cancel.

| Quantity | Notebook inputs | Gemini defaults |
|---|---:|---:|
| Surface elevation | 0.13987442 m | 0.42076264 m |
| Pressure anomaly | 1,406.47223 Pa | 4,230.87357 Pa |
| Alongshore velocity | 0.06926962 m/s | 0.13178673 m/s |
| Cross-shore velocity | 0 m/s | 0 m/s |
| Local rise rate $\eta_t$ | $2.105742\times10^{-5}$ m/s | $-2.677468\times10^{-5}$ m/s |
| Depth times alongshore velocity gradient $Hu_x$ | $-2.105742\times10^{-5}$ m/s | $2.677468\times10^{-5}$ m/s |
| Mass conservation residual in both programs | $-3.388132\times10^{-21}$ m/s | $3.388132\times10^{-21}$ m/s |

These are additional evaluations of the lesson equations. The small residuals arise from rounding in computer arithmetic. The point was chosen away from a crest, so each of the two terms is measurable separately. The [Rust tests](coastal_kelvin_wave/tests/physics.rs) and [Python tests](test_kelvin_wave_calculator.py) also estimate rates of change from nearby samples.

## Attribution

The supplied [Python statement](AI_Attribution_Statement.txt) and [Rust statement](coastal_kelvin_wave/AI_Attribution_Statement.txt) credit Google Gemini. Both are preserved verbatim as unsigned templates. Their first-person declarations describe what a student would need to confirm independently. The [original Python source, Rust source and ZIP](https://github.com/once-ere/kelvin-wave/tree/7a4c2c1ed032af410d3b447e8b944316946b6a03/gemini) remain available. The new options, corrections, tests, packaging, comparison and documentation are later project work.
