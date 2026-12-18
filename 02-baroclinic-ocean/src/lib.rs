//! A downward displacement thickens the upper layer. This sign convention
//! makes the upper current eastward under a positive travelling depression.
use kelvin_support::{Axes, Graph, Map, Study};
use std::f64::consts::TAU;
pub const UPPER: f64 = 200.;
pub const LOWER: f64 = 3800.;
pub const BETA: f64 = 2.3e-11;
pub const GRAVITY: f64 = 9.81;
pub const CONTRAST: f64 = 3.;
pub const REFERENCE: f64 = 1025.;
pub const AMPLITUDE: f64 = 8.;
pub const LENGTH: f64 = 10_000_000.;
pub fn reduced_gravity() -> f64 {
    GRAVITY * CONTRAST / REFERENCE
}
// Add the inverse layer depths because both layers must accelerate.
pub fn speed(upper: f64, lower: f64) -> f64 {
    (reduced_gravity() / (upper.recip() + lower.recip())).sqrt()
}
pub fn width() -> f64 {
    (speed(UPPER, LOWER) / BETA).sqrt()
}

pub fn depression(x: f64, y: f64, t: f64) -> f64 {
    AMPLITUDE
        * (-0.5 * (y / width()).powi(2)).exp()
        * (TAU * (x - speed(UPPER, LOWER) * t) / LENGTH).cos()
}
pub fn currents(d: f64) -> [f64; 2] {
    let transport = speed(UPPER, LOWER) * d;
    [transport / UPPER, -transport / LOWER]
}

pub fn study() -> Study {
    let c = speed(UPPER, LOWER);
    let [u, v] = currents(AMPLITUDE);
    let mut experiment =
        String::from("upper_m,lower_m,speed_m_s,infinite_lower_depth_m_s,relative_excess\n");
    for i in 1..=39 {
        let top = 100. * i as f64;
        let bottom = 4000. - top;
        let finite = speed(top, bottom);
        let deep = (reduced_gravity() * top).sqrt();
        experiment += &format!(
            "{top},{bottom},{finite:.10e},{deep:.10e},{:.10e}\n",
            deep / finite - 1.
        );
    }
    Study {
        chapter: include_str!("../chapter.md"),
        experiment,
        results: vec![
            ("reduced_gravity_m_s2", reduced_gravity()),
            ("speed_m_s", c),
            ("deep_limit_m_s", (reduced_gravity() * UPPER).sqrt()),
            ("upper_m_s", u),
            ("lower_m_s", v),
            ("net_transport_m2_s", UPPER * u + LOWER * v),
            ("width_km", width() / 1000.),
            ("depression_at_width_m", depression(0., width(), 0.)),
            ("transit_days", LENGTH / c / 86400.),
        ],
        graph: Graph {
            axes: Axes {
                title: "Opposing layer currents under a depression",
                x: ("Northward distance from equator (km)", -800., 800.),
                y: ("Eastward velocity (cm/s)", -2., 10.),
            },
            keys: ["Upper 200 m", "Lower 3800 m"],
            curves: |y| currents(depression(0., 1000. * y, 0.)).map(|u| 100. * u),
        },
        map: Map {
            axes: Axes {
                title: "A subsurface wave crosses the equatorial ocean",
                x: ("Eastward distance (km)", 0., 10000.),
                y: ("North of equator (km)", -800., 800.),
            },
            unit: "Interface depression (m)",
            limit: AMPLITUDE,
            time: ("days", LENGTH / c / 86400.),
            field: |x, y, t| depression(1000. * x, 1000. * y, 86400. * t),
        },
    }
}
