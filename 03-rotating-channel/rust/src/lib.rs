//! Single-mode projection in a laboratory channel. The dispersed pulse is
//! exact for the projected equation. Transverse modes are deliberately omitted.
use kelvin_support::{Axes, Graph, Map, Study};
use std::f64::consts::TAU;
pub const DEPTH: f64 = 0.10;
pub const WIDTH: f64 = 2.;
pub const AMPLITUDE: f64 = 0.004;
pub const PERIOD_LENGTH: f64 = 8.;
pub fn speed() -> f64 {
    (9.81 * DEPTH).sqrt()
}
pub fn radius() -> f64 {
    speed() / 0.25
}
pub fn nonlinear(width: f64) -> f64 {
    let q = width / radius();
    // exp_m1 evaluates exp(x)-1 accurately in the narrow-channel limit.
    speed() / DEPTH * (-3. * q).exp_m1() / (-2. * q).exp_m1()
}
pub fn dispersion() -> f64 {
    speed() * DEPTH * DEPTH / 6.
}
pub fn crossing() -> f64 {
    PERIOD_LENGTH / (TAU * AMPLITUDE * nonlinear(WIDTH))
}
pub fn scale() -> f64 {
    (12. * dispersion() / (nonlinear(WIDTH) * AMPLITUDE)).sqrt()
}
pub fn pulse_speed() -> f64 {
    speed() + nonlinear(WIDTH) * AMPLITUDE / 3.
}
pub fn pulse(z: f64) -> f64 {
    AMPLITUDE / (z / scale()).cosh().powi(2)
}

/// Solve X = s + alpha*t*A*cos(k*s) for initial position s.
/// Before crossing the map is monotone and the maximum displacement
/// brackets the root, so interval halving is sufficient.
pub fn steepening(x: f64, t: f64) -> f64 {
    assert!(t >= 0. && t < crossing());
    let distance = nonlinear(WIDTH) * AMPLITUDE * t;
    let (mut lo, mut hi) = (x - distance, x + distance);
    let wave = |s: f64| (TAU * s / PERIOD_LENGTH).cos();
    for _ in 0..60 {
        let s = (lo + hi) / 2.;
        if s + distance * wave(s) < x {
            lo = s;
        } else {
            hi = s;
        }
    }
    AMPLITUDE * wave((lo + hi) / 2.)
}

/// The residual of the travelling-wave equation after one integration.
/// Divide by the amplitude times the speed correction.
pub fn residual(n: usize) -> f64 {
    let h = scale() / n as f64;
    let z = 0.3 * scale();
    let a = pulse(z);
    let second = (pulse(z + h) - 2. * a + pulse(z - h)) / (h * h);
    ((speed() - pulse_speed()) * a + 0.5 * nonlinear(WIDTH) * a * a + dispersion() * second).abs()
        / (AMPLITUDE * (pulse_speed() - speed()))
}
pub fn study() -> Study {
    let mut experiment = String::from("samples_per_pulse_scale,relative_residual\n");
    for n in [8, 16, 32, 64, 128, 256] {
        experiment += &format!("{n},{:.10e}\n", residual(n));
    }
    Study {
        chapter: include_str!("../chapter.md"),
        experiment,
        results: vec![
            ("linear_speed_m_s", speed()),
            ("radius_m", radius()),
            ("nonlinearity_per_s", nonlinear(WIDTH)),
            ("crossing_s", crossing()),
            ("steepening_factor", 1. / (1. - 0.85)),
            ("dispersion_m3_s", dispersion()),
            ("pulse_speed_m_s", pulse_speed()),
            ("pulse_scale_m", scale()),
            (
                "far_wall_peak_mm",
                1000. * AMPLITUDE * (-WIDTH / radius()).exp(),
            ),
        ],
        graph: Graph {
            axes: Axes {
                title: "The descending face steepens before crossing",
                x: (
                    "Distance in a frame moving at the linear speed (m)",
                    -4.,
                    4.,
                ),
                y: ("Wall elevation (mm)", -4., 4.),
            },
            keys: ["Initial wave", "85% of crossing time"],
            curves: |x| {
                [
                    1000. * steepening(x, 0.),
                    1000. * steepening(x, 0.85 * crossing()),
                ]
            },
        },
        map: Map {
            axes: Axes {
                title: "A solitary crest in the reduced channel model",
                x: ("Distance along the channel (m)", 0., 12.),
                y: ("Across channel (m)", 0., WIDTH),
            },
            unit: "Surface elevation (mm)",
            limit: 4.,
            time: ("seconds", 8. / pulse_speed()),
            field: |x, y, t| 1000. * pulse(x - 2. - pulse_speed() * t) * (-y / radius()).exp(),
        },
    }
}
