//! Offshore elevation for two still-water depths, evaluated at the same time.
use kelvin_support::Profiles;
use shallow_water::{AMPLITUDE, DEPTH, GRAVITY, ROTATION, WAVELENGTH, speed};
use std::f64::consts::TAU;

fn elevation_cm(depth: f64, km: f64, hours: f64) -> f64 {
    let c = (GRAVITY * depth).sqrt();
    // At a fixed 100 km offshore, a change of depth affects trapping as
    // well as the distance covered by a crest in one hour.
    100. * AMPLITUDE
        * (-100_000. * ROTATION / c).exp()
        * (TAU * (km * 1000. - c * 3600. * hours) / WAVELENGTH).cos()
}
pub fn experiment() -> Profiles {
    Profiles {
        title: "Depth changes speed and offshore amplitude",
        cases: ["40 m depth, 100 km offshore", "10 m depth, 100 km offshore"],
        distance: ("Eastward distance (km)", 0., 800.),
        ordinate: ("Surface elevation (cm)", -15., 15.),
        time: ("h", WAVELENGTH / speed() / 3600.),
        values: |x, t| [elevation_cm(DEPTH, x, t), elevation_cm(10., x, t)],
    }
}
#[test]
fn quarter_depth_halves_speed_and_radius() {
    let end = experiment().time.1;
    let [deep, shallow] = (experiment().values)(0., end);
    assert!((deep - 100. * shallow_water::elevation(0., 100_000., 0.)).abs() < 1e-12);
    assert!((shallow + deep * deep / (100. * AMPLITUDE)).abs() < 1e-12);
}
