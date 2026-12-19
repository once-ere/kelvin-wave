//! Sample height, divided by each mode's local amplitude at y = 1.
//! Independent phase origins put one crest of each mode at x = 0 initially.
use equatorial_topology::yanai;
use kelvin_support::Profiles;
use std::f64::consts::TAU;

const LEVEL: f64 = 0.5;
fn profiles(x: f64, t: f64) -> [f64; 2] {
    let k = LEVEL - 1. / LEVEL;
    // The positive Yanai root has negative wavenumber at this level.
    // Preserve its sign when reconstructing the physical oscillation.
    [(LEVEL * (x - t)).cos(), (k * x - yanai(k) * t).cos()]
}
pub fn experiment() -> Profiles {
    Profiles {
        title: "Crest motion at a common angular frequency",
        cases: [
            "Kelvin, eastward wavenumber 0.5",
            "Yanai, eastward wavenumber -1.5",
        ],
        distance: ("Eastward distance (scaled)", -6., 6.),
        ordinate: ("Relative height", -1.2, 1.2),
        time: ("time units", TAU / LEVEL),
        values: profiles,
    }
}
#[test]
fn crests_separate_despite_two_positive_group_velocities() {
    let t = 3.;
    assert!((profiles(t, t)[0] - 1.).abs() < 1e-14);
    assert!((profiles(-t / 3., t)[1] - 1.).abs() < 1e-14);
    assert!((profiles(0., experiment().time.1 / 2.)[1] + 1.).abs() < 1e-14);
    let h = 1e-5;
    let slope = (yanai(-1.5 + h) - yanai(-1.5 - h)) / (2. * h);
    assert!((slope - 0.2).abs() < 1e-9);
}
