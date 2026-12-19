"""Optional, independent review of the numerical evidence from run 50496104822.

Use mpmath 1.3.0 to evaluate the lesson equations at 60 decimal digits.
The calculators and GitHub workflow do not import or require mpmath.
"""
import csv
import hashlib
from pathlib import Path

from mpmath import mp

HERE = Path(__file__).resolve().parent
mp.dps = 60


def read_rows(path):
    with path.open(encoding="utf-8", newline="") as file:
        return list(csv.DictReader(file))


def require(condition, detail):
    if not condition:
        raise ValueError(detail)


def model(inputs):
    """Use derivatives and an integral computed directly from the height field."""
    g, h, f, amplitude, wavelength, density, east, north, time = map(mp.mpf, inputs)
    speed = mp.sqrt(g * h)
    radius = speed / f

    def height(x, y, t):
        phase = 2 * mp.pi * (x - speed * t) / wavelength
        return amplitude * mp.exp(-y / radius) * mp.cos(phase)

    def velocity(x, y, t):
        return speed * height(x, y, t) / h

    # At the coastal crest's longitude the energy density is proportional
    # to height squared. Express offshore distance in units of one radius.
    def energy(q):
        return height(0, q * radius, 0) ** 2

    fraction = mp.quad(energy, [0, 1]) / mp.quad(energy, [0, mp.inf])
    rate = mp.diff(lambda t: height(east, north, t), time)
    stretch = h * mp.diff(lambda x: velocity(x, north, time), east)
    elevation = height(east, north, time)
    return {
        "speed_m_s": speed,
        "radius_km": radius / 1000,
        "period_hours": wavelength / speed / 3600,
        "crest_at_radius_m": height(0, radius, 0),
        "wall_velocity_m_s": velocity(0, 0, 0),
        "energy_fraction_inside_radius": fraction,
        "sea_surface_elevation_m": elevation,
        "pressure_anomaly_pa": density * g * elevation,
        "u_alongshore_m_s": velocity(east, north, time),
        "v_cross_shore_m_s": 0,
        "d_eta_dt_m_s": rate,
        "H_du_dx_m_s": stretch,
        "mass_conservation_residual": rate + stretch,
    }


def review():
    # Each job produced the same five files. Check each retained byte sequence
    # against all three of its recorded fingerprints before reading the values.
    records = read_rows(HERE / "files.csv")
    machines = {"macos-15", "ubuntu-24.04", "ubuntu-26.04"}
    cases = {"notebook_01": ("40", "0.20", "400000"),
             "gemini_default": ("100", "0.5", "500000")}
    reports = {f"{case}-{lang}.csv" for case in cases for lang in ("rust", "python")}
    reports.add("comparison.csv")
    pairs = {(r["machine"], r["report"]) for r in records}
    require(len(records) == len(pairs) == 15 and
            pairs == {(m, r) for m in machines for r in reports}, "incomplete file register")
    for row in records:
        folder = HERE.parent if row["report"] == "comparison.csv" else HERE
        data = (folder / row["report"]).read_bytes()
        require(hashlib.sha256(data).hexdigest() == row["sha256"], row["report"])
    comparison = read_rows(HERE.parent / "comparison.csv")
    require(len(comparison) == 26, "comparison table size")
    names = ("gravity_m_s2", "depth_m", "rotation_per_s", "amplitude_m", "wavelength_m",
             "density_kg_m3", "east_m", "north_m", "time_s")
    for case, (depth, amplitude, wavelength) in cases.items():
        inputs = ("9.81", depth, "0.0001", amplitude, wavelength, "1025", "100000", "50000", "3600")
        expected = model(inputs)
        table = {r["quantity"]: r for r in comparison if r["case"] == case}
        require(table.keys() == expected.keys(), case)
        for lang in ("rust", "python"):
            rows = read_rows(HERE / f"{case}-{lang}.csv")
            data = {r["quantity"]: float(r["value"]) for r in rows}
            require(len(rows) == 22 and set(data) == set(names) | set(expected), case)
            require([data[k] for k in names] == list(map(float, inputs)), "input mismatch")
            for key, value in expected.items():
                entry = table[key]
                require(data[key] == float(entry[lang]), f"report mismatch for {key}")
                limit = mp.mpf("1e-15") + mp.mpf("1e-12") * abs(value)
                for observed in (data[key], float(entry["reference"])):
                    require(abs(mp.mpf(observed) - value) <= limit, f"{case} {lang} {key}")
            print(f"PASS {case} {lang} (9 inputs, 13 quantities)")


if __name__ == "__main__":
    review()
