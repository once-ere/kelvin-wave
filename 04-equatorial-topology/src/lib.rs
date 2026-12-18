//! Positive-frequency polarization on an oriented sphere in (ckx, cky, f).
//! Complex numbers are pairs [real, imaginary]. The overlap product around
//! each cell cancels arbitrary phase choices at its four corners.
use kelvin_support::{Axes, Graph, Map, Study};
use std::f64::consts::{FRAC_1_SQRT_2, PI, TAU};

type Complex = [f64; 2];
pub type State = [Complex; 3];
pub fn multiply([a, b]: Complex, [c, d]: Complex) -> Complex {
    [a * c - b * d, a * d + b * c]
}
pub fn mode(theta: f64, phi: f64, phase: f64) -> State {
    // The mesh study prints fourteen decimal places. Use the same Rust
    // trigonometric functions on every grid, including the phase rotation.
    let (s, r) = libm::sincos(theta);
    let (y, x) = libm::sincos(phi);
    let (sine, cosine) = libm::sincos(phase);
    let factor = [cosine * FRAC_1_SQRT_2, sine * FRAC_1_SQRT_2];
    [[x, r * y], [y, -r * x], [s, 0.]].map(|z| multiply(z, factor))
}
fn overlap(a: State, b: State) -> Complex {
    let mut out = [0., 0.];
    for ([x, y], z) in a.into_iter().zip(b) {
        let [real, imag] = multiply([x, -y], z);
        out[0] += real;
        out[1] += imag;
    }
    out
}

/// Vary the grid in latitude and apply an independent phase at each vertex.
/// The same integer should emerge without differentiating a singular gauge.
pub fn chern(n: usize, warp: f64, twist: f64) -> f64 {
    assert!(n >= 4 && warp.abs() < 1.);
    let vertex = |j: usize, k: usize| {
        let t = PI * j as f64 / n as f64;
        let p = PI * k as f64 / n as f64;
        mode(
            t + warp * libm::sin(t),
            p,
            twist * libm::sin(2. * p + 3. * t),
        )
    };
    let mut total = 0.;
    for j in 0..n {
        for k in 0..2 * n {
            let corners = [
                vertex(j, k),
                vertex(j + 1, k),
                vertex(j + 1, k + 1),
                vertex(j, k + 1),
            ];
            let mut product = [1., 0.];
            for i in 0..4 {
                product = multiply(product, overlap(corners[i], corners[(i + 1) % 4]));
            }
            assert!(product[0].hypot(product[1]) > 1e-10);
            // atan2 retains the quadrant. Rounding any individual angle
            // before summing it would bias the finer grids.
            total -= libm::atan2(product[1], product[0]);
        }
    }
    total / TAU
}
pub fn yanai(k: f64) -> f64 {
    0.5 * (k + k.hypot(2.))
}
pub fn study() -> Study {
    let mut experiment = String::from(
        "polar_intervals,azimuth_intervals,uniform_mesh,warped_mesh_with_phase_change\n",
    );
    for n in [6, 12, 24, 48, 96] {
        experiment += &format!(
            "{n},{},{:.14},{:.14}\n",
            2 * n,
            chern(n, 0., 0.),
            chern(n, 0.35, 7.)
        );
    }
    Study {
        chapter: include_str!("../chapter.md"),
        experiment,
        results: vec![
            ("positive_frequency", 3_f64.sqrt()),
            ("north_to_equator_flux", 1.),
            ("full_charge", chern(24, 0., 0.)),
            ("kelvin_frequency", 1.),
            ("yanai_frequency", yanai(1.)),
            ("yanai_group_speed", yanai(1.) / 5_f64.sqrt()),
            ("kelvin_crossing", 0.5),
            ("yanai_crossing", -1.5),
            ("amplitude_at_unit_latitude", (-0.5_f64).exp()),
        ],
        graph: Graph {
            axes: Axes {
                title: "Two eastward crossings of a positive frequency",
                x: ("Eastward wavenumber (scaled)", -4., 4.),
                y: ("Frequency (scaled)", -5., 5.),
            },
            keys: ["Kelvin", "Yanai, positive frequency"],
            curves: |k| [k, yanai(k)],
        },
        map: Map {
            axes: Axes {
                title: "The equatorial Kelvin mode travels east",
                x: ("Eastward distance (scaled)", 0., 8.),
                y: ("Northward distance (scaled)", -4., 4.),
            },
            unit: "Relative height",
            limit: 1.,
            time: ("time units", 4.),
            field: |x, y, t| (-0.5 * y * y).exp() * (TAU * (x - t) / 4.).cos(),
        },
    }
}
