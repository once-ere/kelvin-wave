"""Tests for the Python calculator. Run with python -m unittest discover -s gemini."""
import math
import unittest

from kelvin_wave_calculator import calculate_kelvin_wave, report


class KelvinWaveTests(unittest.TestCase):
    def test_notebook_numbers(self):
        expected = {
            "speed_m_s": 19.809088823063014,
            "radius_km": 198.09088823063013,
            "period_hours": 5.609097526068358,
            "crest_at_radius_m": 0.07357588823428847,
            "wall_velocity_m_s": 0.09904544411531507,
            "energy_fraction_inside_radius": 0.8646647167633873,
        }
        observed = report(True)
        for name, reference in expected.items():
            with self.subTest(name=name):
                self.assertTrue(math.isclose(observed[name], reference, rel_tol=1e-12))

    def test_default_point_and_translation(self):
        point = calculate_kelvin_wave()
        self.assertAlmostEqual(point["sea_surface_elevation_m"], 0.4207626434174402, places=13)
        self.assertAlmostEqual(point["pressure_anomaly_pa"], 4230.873570223215, places=9)
        # Moving at the wave speed keeps the crest at the observation point.
        crest = calculate_kelvin_wave(
            x_pos=point["phase_speed_m_s"] * 3600,
            y_dist_from_coast=point["rossby_radius_km"] * 1000,
        )
        self.assertAlmostEqual(crest["sea_surface_elevation_m"], 0.5 / math.e, places=13)

    def test_continuity_away_from_a_crest(self):
        for inputs in ({}, dict(mean_depth=40, amplitude=0.20, wavelength=400_000)):
            p = calculate_kelvin_wave(**inputs)
            # Measure slopes with nearby samples instead of reusing the derivative formula.
            def field(**changes):
                return calculate_kelvin_wave(**inputs, **changes)

            rate = (field(time=3600.05)["sea_surface_elevation_m"]
                    - field(time=3599.95)["sea_surface_elevation_m"]) / 0.1
            gradient = (field(x_pos=100001)["u_alongshore_m_s"]
                        - field(x_pos=99999)["u_alongshore_m_s"]) / 2
            stretch = inputs.get("mean_depth", 100.0) * gradient
            self.assertGreater(abs(rate), 1e-5)
            self.assertAlmostEqual(rate, p["d_eta_dt_m_s"], delta=1e-12)
            self.assertAlmostEqual(stretch, p["H_du_dx_m_s"], delta=1e-12)
            self.assertAlmostEqual(rate + stretch, 0.0, delta=1e-12)
            self.assertAlmostEqual(p["mass_conservation_residual"], 0.0, delta=1e-15)

    def test_reject_invalid_inputs(self):
        for name, value in (("mean_depth", 0), ("gravity", -1), ("density", math.nan),
                            ("amplitude", -1), ("coriolis_param", 0), ("coriolis_param", -1e-4),
                            ("wavelength", 0), ("time", math.inf), ("x_pos", math.nan),
                            ("y_dist_from_coast", -1)):
            with self.subTest(name=name, value=value), self.assertRaises(ValueError):
                calculate_kelvin_wave(**{name: value})


if __name__ == "__main__":
    unittest.main()
