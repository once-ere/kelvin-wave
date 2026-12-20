"""Reproduce the comparison without editing any notebook or reference answers.

Use the project Python environment. All three programs run as subprocesses.
Only --write replaces the recorded comparison table, after every check passes.
Use --output to keep a new run separate from that record.
"""
import argparse
import csv
import io
import json
import math
from pathlib import Path
import re
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
LESSON = HERE.parent / "01-shallow-water" / "rust"
RUST = HERE / "coastal_kelvin_wave"
EVIDENCE = HERE / "verification"
POSIM = HERE.parent / ".upstream/target/release" / ("posim.exe" if sys.platform == "win32" else "posim")

# Order follows the numerical replies of lesson.posim and observation.posim.
LESSON_KEYS = (
    "speed_m_s", "radius_km", "period_hours", "crest_at_radius_m",
    "wall_velocity_m_s", "energy_fraction_inside_radius",
)
POINT_KEYS = (
    "sea_surface_elevation_m", "pressure_anomaly_pa", "u_alongshore_m_s",
    "v_cross_shore_m_s", "d_eta_dt_m_s", "H_du_dx_m_s", "mass_conservation_residual",
)
INPUTS = {
    "gravity_m_s2": "gravity", "depth_m": "depth", "rotation_per_s": "rotation",
    "amplitude_m": "amplitude", "wavelength_m": "wavelength", "density_kg_m3": "density",
    "east_m": "eastward", "north_m": "offshore", "time_s": "elapsed",
}


def require(condition, message):
    # Keep checks enabled even if someone invokes Python with -O.
    if not condition:
        raise ValueError(message)


def run(args, directory):
    return subprocess.run(args, cwd=directory, check=True, stdout=subprocess.PIPE,
                          encoding="utf-8").stdout


def read_table(text):
    rows = csv.reader(io.StringIO(text))
    require(next(rows) == ["quantity", "value"], "unexpected calculator header")
    values = {}
    for name, number in rows:
        require(name not in values, f"repeated quantity {name}")
        values[name] = float(number)
    require(set(values) == set(INPUTS).union(LESSON_KEYS, POINT_KEYS), "wrong quantity list")
    return values


def notebook_source():
    notebook = json.loads((LESSON / "lesson.ipynb").read_text(encoding="utf-8"))
    require(notebook["metadata"]["kernelspec"]["name"] == "posim", "wrong notebook kernel")
    cells = [cell for cell in notebook["cells"] if cell["cell_type"] == "code"]
    script = "".join("".join(cell["source"]).strip() + "\n" for cell in cells)
    require(script == (LESSON / "lesson.posim").read_text(encoding="utf-8"),
            "the notebook and its companion script disagree")
    saved = ["".join(out["data"]["text/plain"]) for cell in cells for out in cell["outputs"]]
    require(len(saved) == 14, "expected all 14 Notebook 01 outputs")
    return script, saved


def compare(script, saved, use_lesson):
    label = "notebook_01" if use_lesson else "gemini_default"
    if not use_lesson:
        # Substitute only these three inputs in memory. This second run is
        # an application of the lesson equations, not a published notebook result.
        for name, value in (("depth", 100), ("amplitude", 0.5), ("wavelength", 500000)):
            script, count = re.subn(rf"^let {name} = .+$", f"let {name} = {value}",
                                    script, flags=re.MULTILINE)
            require(count == 1, f"cannot locate {name}")

    script += (EVIDENCE / "observation.posim").read_text(encoding="utf-8")
    given = dict(re.findall(r"^let (\w+) = ([\d.]+)$", script, re.MULTILINE))
    flags = ["--notebook-01", "--csv"] if use_lesson else ["--csv"]
    rust = read_table(run(["cargo", "run", "--quiet", "--release", "--locked", "--", *flags], RUST))
    python = read_table(run([sys.executable, "-B", "kelvin_wave_calculator.py", *flags], HERE))
    for key, name in INPUTS.items():
        require(rust[key] == python[key] == float(given[name]), f"{label}: unequal input {key}")

    with tempfile.TemporaryDirectory() as folder:
        path = Path(folder) / "comparison.posim"
        path.write_text(script, encoding="utf-8")
        transcript = run([str(POSIM), "--script", str(path)], HERE)
    replies = re.findall(r"^Out\[\d+\]= (.*)$", transcript, re.MULTILINE)
    require("Err[" not in transcript and len(replies) == 25, "unexpected posim output")
    if use_lesson:
        require(replies[:14] == saved, "fresh posim output differs from Notebook 01")
    # The other replies acknowledge variable assignments and the function definition.
    numbered = [7, 8, 9, 12, 13, 14, 19, 20, 21, 22, 23, 24, 25]
    results = []
    for key, line in zip(LESSON_KEYS + POINT_KEYS, numbered, strict=True):
        ref = float(replies[line - 1])
        # Use an absolute bound near zero, including when the model predicts
        # exact mass conservation. A relative error alone is undefined there.
        limit = 1e-15 + 1e-12 * abs(ref)
        errors = [abs(rust[key] - ref), abs(python[key] - ref), abs(rust[key] - python[key])]
        require(all(math.isfinite(e) and e <= limit for e in errors),
                f"{label}: {key} failed, errors {errors}, limit {limit}")
        source = "notebook" if use_lesson and line <= 14 else "supplement"
        results.append([label, source, key, ref, rust[key], python[key], *errors, limit])
    print(f"PASS {label}: 9 identical inputs and {len(results)} quantities")
    return results


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    destination = parser.add_mutually_exclusive_group()
    destination.add_argument("--write", action="store_true", help="update the verified CSV")
    destination.add_argument("--output", type=Path, help="save as a new CSV without overwriting a file")
    options = parser.parse_args()
    if not POSIM.is_file():
        raise SystemExit("Build the repository's posim calculator first. See gemini/README.md.")
    source, saved = notebook_source()
    rows = compare(source, saved, True) + compare(source, saved, False)
    if options.write or options.output:
        path = EVIDENCE / "comparison.csv" if options.write else options.output
        with path.open("w" if options.write else "x", encoding="utf-8", newline="") as file:
            writer = csv.writer(file, lineterminator="\n")
            writer.writerow(["case", "source", "quantity", "reference", "rust", "python",
                             "abs_rust_reference", "abs_python_reference", "abs_rust_python", "limit"])
            writer.writerows(rows)


if __name__ == "__main__":
    main()
