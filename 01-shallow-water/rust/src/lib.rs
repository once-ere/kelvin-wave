//! A linear shallow-water solution with the coast at y = 0.
//! Use metres and seconds internally. Convert only at the plot boundary.
use kelvin_support::{Axes, Graph, Map, Study};
use std::f64::consts::TAU;

pub const DEPTH: f64 = 40.;
pub const GRAVITY: f64 = 9.81;
pub const ROTATION: f64 = 0.0001;
pub const WAVELENGTH: f64 = 400_000.;
pub const AMPLITUDE: f64 = 0.20;

pub fn speed() -> f64 {
    (GRAVITY * DEPTH).sqrt()
}
pub fn radius() -> f64 {
    speed() / ROTATION
}
pub fn elevation(x: f64, y: f64, t: f64) -> f64 {
    // Nearby samples are subtracted in the derivative test. Even a one-bit
    // change in a sample can survive rounding in the final residual table.
    // Use the same Rust implementations on both Windows toolchains.
    AMPLITUDE * libm::exp(-y / radius()) * libm::cos(TAU * (x - speed() * t) / WAVELENGTH)
}
pub fn velocity(x: f64, y: f64, t: f64) -> f64 {
    speed() * elevation(x, y, t) / DEPTH
}

/// Approximate derivatives with symmetric pairs of samples. Dividing each
/// residual by its natural leading scale lets us compare different units.
/// The chosen point is away from both a node and a crest.
pub fn residuals(n: usize) -> [f64; 3] {
    let (x, y, t) = (0.19 * WAVELENGTH, 0.7 * radius(), 0.);
    let (dx, dy, dt) = (
        WAVELENGTH / n as f64,
        radius() / n as f64,
        0.37 * WAVELENGTH / (n as f64 * speed()),
    );
    let slope_x = (elevation(x + dx, y, t) - elevation(x - dx, y, t)) / (2. * dx);
    let slope_y = (elevation(x, y + dy, t) - elevation(x, y - dy, t)) / (2. * dy);
    let accel = (velocity(x, y, t + dt) - velocity(x, y, t - dt)) / (2. * dt);
    let rise = (elevation(x, y, t + dt) - elevation(x, y, t - dt)) / (2. * dt);
    let stretch = (velocity(x + dx, y, t) - velocity(x - dx, y, t)) / (2. * dx);
    let k = TAU / WAVELENGTH;
    [
        (accel + GRAVITY * slope_x).abs() / (GRAVITY * k * AMPLITUDE),
        (ROTATION * velocity(x, y, t) + GRAVITY * slope_y).abs() * radius() / (GRAVITY * AMPLITUDE),
        (rise + DEPTH * stretch).abs() / (k * speed() * AMPLITUDE),
    ]
}
pub fn study() -> Study {
    let mut experiment = String::from("samples_per_wavelength,x_momentum,y_momentum,continuity\n");
    for n in [16, 32, 64, 128, 256, 512] {
        let [a, b, c] = residuals(n);
        experiment += &format!("{n},{a:.9e},{b:.9e},{c:.9e}\n");
    }
    Study {
        chapter: include_str!("../chapter.md"),
        experiment,
        results: vec![
            ("speed_m_s", speed()),
            ("radius_km", radius() / 1000.),
            ("period_hours", WAVELENGTH / speed() / 3600.),
            ("crest_at_radius_m", elevation(0., radius(), 0.)),
            ("wall_velocity_m_s", velocity(0., 0., 0.)),
            ("energy_fraction_inside_radius", 1. - libm::exp(-2.)),
        ],
        graph: Graph {
            axes: Axes {
                title: "How much of the wave reaches offshore?",
                x: ("Distance from shore (km)", 0., 800.),
                y: ("Fraction of wall value", 0., 1.),
            },
            keys: ["Crest height", "Wave energy per area"],
            curves: |km| {
                let a = elevation(0., km * 1000., 0.) / AMPLITUDE;
                [a, a * a]
            },
        },
        map: Map {
            axes: Axes {
                title: "A surface crest moves east along the coast",
                x: ("Eastward distance (km)", 0., 800.),
                y: ("Offshore distance (km)", 0., 600.),
            },
            unit: "Surface elevation (m)",
            limit: AMPLITUDE,
            time: ("hours", WAVELENGTH / speed() / 3600.),
            field: |x, y, t| elevation(1000. * x, 1000. * y, 3600. * t),
        },
    }
}
