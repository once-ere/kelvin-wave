//! Hold moisture, wavelength and wind fixed. Only the assumed
//! temperature dependence of the dry squared speed differs.
use kelvin_support::Profiles;
use std::f64::consts::TAU;
use warming_climate::{LENGTH, RESPONSE, WIND, rain, speed};

fn profile(km: f64, days: f64, b: f64) -> f64 {
    let c = speed(4., b).expect("the two chosen examples have positive squared speed");
    // Differentiate a cosine wind in space. The minus sign in the
    // convergence restores a positive sine one quarter wavelength east.
    let phase = TAU * (km * 1000. - days * 86400. * c) / LENGTH;
    rain(4., WIND) * phase.sin()
}
pub fn experiment() -> Profiles {
    Profiles {
        title: "Two warm atmospheres with equal wind amplitudes",
        cases: [
            "Dry squared speed fixed",
            "Dry squared speed rises by 6% of baseline per K",
        ],
        distance: ("Eastward distance (km)", 0., 12000.),
        ordinate: ("Rain anomaly (mm/day)", -5., 5.),
        time: ("days", LENGTH / speed(4., RESPONSE).unwrap() / 86400.),
        values: |x, t| [profile(x, t, 0.), profile(x, t, RESPONSE)],
    }
}
#[test]
fn same_initial_maximum_but_different_arrival_times() {
    let end = experiment().time.1;
    let peak = rain(4., WIND);
    for v in (experiment().values)(1500., 0.) {
        assert!((v - peak).abs() < 1e-12)
    }
    let [slow, fast] = (experiment().values)(7500., end);
    assert!((fast - peak).abs() < 1e-12 && slow < 0.);
    assert!(
        (profile(2800., 1., RESPONSE) - warming_climate::anomaly(2.8e6, 0., 86400.)).abs() < 1e-12
    );
}
