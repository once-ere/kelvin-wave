//! A linear equatorial mode with instantaneous conversion of moisture
//! convergence into a precipitation anomaly. Sensitivities are prescribed,
//! so this is a mechanism experiment rather than a climate projection.
use kelvin_support::{Axes, Graph, Map, Study};
use std::f64::consts::TAU;
pub const BASE_TEMPERATURE: f64 = 300.;
pub const LATENT_HEAT: f64 = 2.5e6;
pub const VAPOUR_CONSTANT: f64 = 461.;
pub const LENGTH: f64 = 6e6;
pub const WIND: f64 = 1.;
pub const WATER: f64 = 40.;
pub const DRY_SQUARED: f64 = 900.;
pub const HEATING: f64 = 16.875;
pub const BETA: f64 = 2.3e-11;
pub const RESPONSE: f64 = 0.06;

pub fn moisture_ratio(warming: f64) -> f64 {
    // Algebraically equivalent to 1/T0 - 1/T, with better small-step accuracy.
    (LATENT_HEAT / VAPOUR_CONSTANT * warming / (BASE_TEMPERATURE * (BASE_TEMPERATURE + warming)))
        .exp()
}
pub fn speed(warming: f64, response: f64) -> Option<f64> {
    let restoring =
        DRY_SQUARED * (1. + response * warming) - HEATING * WATER * moisture_ratio(warming);
    // A nonpositive coefficient invalidates this travelling-wave solution.
    (restoring > 0.).then(|| restoring.sqrt())
}
pub fn threshold(warming: f64) -> f64 {
    HEATING * WATER * (moisture_ratio(warming) - 1.) / (warming * DRY_SQUARED)
}
pub fn rain(warming: f64, wind: f64) -> f64 {
    // One kg of water per square metre is one mm of liquid water.
    WATER * moisture_ratio(warming) * wind * TAU / LENGTH * 86400.
}
pub fn anomaly(x: f64, y: f64, t: f64) -> f64 {
    let c = speed(4., RESPONSE).unwrap();
    rain(4., WIND) * (-BETA * y * y / (2. * c)).exp() * (TAU * (x - c * t) / LENGTH).sin()
}
pub fn study() -> Study {
    let warm = speed(4., RESPONSE).unwrap();
    let mut experiment = String::from(
        "warming_K,dry_squared_response_per_K,wind_m_s,moisture_ratio,speed_m_s,rain_amplitude_mm_day,variance_mm2_day2\n",
    );
    for i in 0..=16 {
        let delta = i as f64 / 4.;
        for response in [0., 0.03, RESPONSE] {
            for wind in [0.7, WIND, 1.2] {
                let amplitude = rain(delta, wind);
                experiment += &format!(
                    "{delta},{response},{wind},{:.9},{:.9},{amplitude:.9},{:.9}\n",
                    moisture_ratio(delta),
                    speed(delta, response).unwrap(),
                    amplitude.powi(2) / 2.
                );
            }
        }
    }
    Study {
        chapter: include_str!("../chapter.md"),
        experiment,
        results: vec![
            ("moisture_ratio", moisture_ratio(4.)),
            ("baseline_m_s", speed(0., 0.).unwrap()),
            ("fixed_dry_m_s", speed(4., 0.).unwrap()),
            ("increasing_dry_m_s", warm),
            ("threshold_per_K", threshold(4.)),
            ("baseline_rain_mm_day", rain(0., WIND)),
            ("warm_rain_mm_day", rain(4., WIND)),
            ("warm_weak_wind_mm_day", rain(4., 0.7)),
            ("warm_period_days", LENGTH / (86400. * warm)),
            ("width_km", (warm / BETA).sqrt() / 1000.),
        ],
        graph: Graph {
            axes: Axes {
                title: "One moisture increase, two speed responses",
                x: ("Warming from 300 K (K)", 0., 4.),
                y: ("Eastward speed (m/s)", 4., 20.),
            },
            keys: ["Fixed dry restoring term", "Dry term rises 6% per K"],
            curves: |d| [speed(d, 0.).unwrap(), speed(d, RESPONSE).unwrap()],
        },
        map: Map {
            axes: Axes {
                title: "Rainfall departures in the warmer atmosphere",
                x: ("Eastward distance (km)", 0., 12000.),
                y: ("North of equator (km)", -2000., 2000.),
            },
            unit: "Rainfall anomaly (mm/day)",
            limit: 5.,
            time: ("days", LENGTH / (warm * 86400.)),
            field: |x, y, t| anomaly(1000. * x, 1000. * y, 86400. * t),
        },
    }
}
