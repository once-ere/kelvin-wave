# 01 · Shallow water

Why does a sloping surface accelerate water, and how does a coast confine a wave?

[Read the chapter](rust/chapter.md) or [open the installation manual](../instructions.md) before starting JupyterLab. The manual gives each platform and language its own complete procedure. Keep the entire repository together. These projects use a shared calculator and drawing tools.

## Choose the program that prepares the lesson

| Language and instructions | Program | Published notebook | Calculations | Checks and file fingerprints |
|---|---|---|---|---|
| [Rust](rust/README.md) | [Cargo.toml](rust/Cargo.toml) | [lesson.ipynb](rust/lesson.ipynb) | [Tables](rust/calculations/) | [Comparisons](rust/verification/comparisons.csv) · [SHA-256](rust/verification/SHA256SUMS) |
| [C3](c3/README.md) | [CMakeLists.txt](c3/CMakeLists.txt) | [lesson.ipynb](c3/lesson.ipynb) | [Tables](c3/calculations/) | [Comparisons](c3/verification/comparisons.csv) · [SHA-256](c3/verification/SHA256SUMS) |
| [WolframScript](wolframscript/README.md) | [main.wls](wolframscript/main.wls) | [lesson.ipynb](wolframscript/lesson.ipynb) | [Tables](wolframscript/calculations/) | [Comparisons](wolframscript/verification/comparisons.csv) · [SHA-256](wolframscript/verification/SHA256SUMS) |

The **kernel** is the program that receives the code cells from JupyterLab. All three editions use the posim kernel for the same mathematical calculations. Rust runs the published notebook in place. C3 and WolframScript each create a working notebook under their own `build` directory. Save personal changes separately before rebuilding.

## Inspect the results

| Language | Diagrams | Map | Graphs | Videos |
|---|---|---|---|---|
| Rust | [Geometry](rust/figures/geometry.png) · [Balance](rust/figures/balance.png) | [Field](rust/figures/field.png) | [Comparison](rust/graphs/comparison.png) · [Profiles](rust/graphs/profiles.png) | [Map](rust/videos/wave.webm) · [Profiles](rust/videos/profiles.webm) |
| C3 | [Geometry](c3/figures/geometry.png) · [Balance](c3/figures/balance.png) | [Field](c3/figures/field.png) | [Comparison](c3/graphs/comparison.png) · [Profiles](c3/graphs/profiles.png) | [Map](c3/videos/wave.webm) · [Profiles](c3/videos/profiles.webm) |
| WolframScript | [Geometry](wolframscript/figures/geometry.png) · [Balance](wolframscript/figures/balance.png) | [Field](wolframscript/figures/field.png) | [Comparison](wolframscript/graphs/comparison.png) · [Profiles](wolframscript/graphs/profiles.png) | [Map](wolframscript/videos/wave.webm) · [Profiles](wolframscript/videos/profiles.webm) |

The [claims](rust/claims/README.md) and [hypothesis](rust/hypotheses/README.md) are identical across the three editions. A **SHA-256 fingerprint** is a value calculated from the contents of a file to detect changes. Each list gives paths relative to the language folder that contains the corresponding `verification` directory. See [the JupyterLab test record](../support/verification/layout-985f3d9/README.md) for the checks on this edition.
