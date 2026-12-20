//! Hold total depth and density contrast fixed while moving the interface.
use baroclinic_ocean::{AMPLITUDE, LENGTH, LOWER, UPPER, speed};
use kelvin_support::Profiles;
use std::f64::consts::TAU;
fn wave(upper: f64, x: f64, t: f64) -> f64 {
    let c = speed(upper, UPPER + LOWER - upper);
    AMPLITUDE * (TAU * (1000. * x - c * t * 86400.) / LENGTH).cos()
}
pub fn experiment() -> Profiles {
    Profiles {
        title: "How layer thickness changes travel time",
        cases: ["Upper 200 m, lower 3,800 m", "Upper 2,000 m, lower 2,000 m"],
        distance: ("Eastward distance (km)", 0., 12000.),
        ordinate: ("Interface depression (m)", -9., 9.),
        time: ("days", 20.),
        values: |x, t| [wave(UPPER, x, t), wave(2000., x, t)],
    }
}
#[test]
fn larger_effective_depth_shortens_the_period() {
    let days = LENGTH / speed(2000., 2000.) / 86400.;
    assert!((wave(2000., 0., days) - AMPLITUDE).abs() < 1e-12);
    assert!(wave(UPPER, 0., days) < 0.);
    assert!(
        (wave(UPPER, 400., 2.) - baroclinic_ocean::depression(400000., 0., 172800.)).abs() < 1e-12
    );
}
