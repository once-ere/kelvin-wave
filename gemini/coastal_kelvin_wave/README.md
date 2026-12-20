# Coastal Kelvin wave calculator in Rust

This is the revised Rust calculator from the [Kelvin wave project](https://github.com/once-ere/kelvin-wave/tree/main/gemini). The original author credited Google Gemini in the enclosed [attribution statement](AI_Attribution_Statement.txt). The project added the second example, input checks, tests and comparison with [Notebook 01](https://github.com/once-ere/kelvin-wave/blob/main/01-shallow-water/rust/lesson.ipynb). The unsigned statement is preserved as supplied.

## Build and run this copy

1. If you downloaded the ZIP, extract it into a new folder. Open the extracted `coastal_kelvin_wave` folder containing `Cargo.toml`. This file tells **Cargo**, Rust’s build and test program, what to compile.
2. Use a computer with [Rust and Cargo](https://rust-lang.org/tools/install/) and a working linker, the tool that combines compiled code into a program. This calculator needs only Rust’s standard library.
3. Open PowerShell or Terminal in that folder. Run each command separately. Stop on an error.

```text
cargo build --release --locked
cargo test --release --locked
cargo run --release --locked
cargo run --release --locked -- --notebook-01
```

`--release` enables compiler optimizations. `--locked` keeps the dependency versions recorded in `Cargo.lock`. The separate `--` passes the following option to the calculator.

The test group `tests/physics.rs` must report **5 passed, 0 failed**. Other groups can report zero tests. Cargo places the compiled programs in `target/release`.

The first run uses a water depth of 100 metres. Expect a speed of about 31.3209 metres per second. The second uses Notebook 01’s depth of 40 metres. Expect about 19.8091 metres per second. Both use an eastward wave with water north of the coast. Each report separates the wave properties from measurements 100 kilometres east and 50 kilometres offshore after one hour. The remaining error in mass conservation should be very close to zero.

For numbers suitable for further calculations append `--csv` after the notebook option. This prints a table of comma-separated values. The [complete comparison](https://github.com/once-ere/kelvin-wave/tree/main/gemini#compare-the-calculators-with-notebook-01) also requires the Python calculator, Notebook 01 and rustSolveIt, which are in the full project.

## Supplied documents

The [Kelvin wave printout](Kelvin%20wave.pdf) has 10 pages. The [Gmail printout](Gmail%20-%20gemini_%20kelvin%20wave.pdf) has 18 pages and includes the original email header. Both are reproduced as supplied. Use the commands above to build and test this version of the calculator.
