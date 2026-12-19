//! Two forced travelling waves, each scaled by its own initial amplitude.
//! Position at the end of the lake path means just before the local source.
use fjords_lakes::{Basin, FJORD, LAKE, PATH};
use kelvin_support::Profiles;
use std::f64::consts::TAU;

fn relative(b: Basin, km: f64, hours: f64, period_s: f64) -> f64 {
    let position = km * 1000.;
    let delay = position / b.speed();
    b.envelope(position, 0.) / b.amplitude * (TAU * (delay - hours * 3600.) / period_s).cos()
}
pub fn experiment() -> Profiles {
    Profiles {
        title: "Attenuation along a fjord and a lake shore",
        cases: [
            "Fjord, 12 h forcing period",
            "Lake, one wavelength around the shore",
        ],
        distance: ("Distance along the shore (km)", 0., 40.),
        ordinate: ("Relative depression", -1.2, 1.2),
        time: ("h", 12.),
        values: |x, t| {
            [
                relative(FJORD, x, t, 43200.),
                relative(LAKE, x, t, PATH / LAKE.speed()),
            ]
        },
    }
}
#[test]
fn return_phase_and_energy_fraction_at_the_lake_source() {
    let sample = experiment().values;
    assert!((sample(0., 12.)[0] - 1.).abs() < 1e-12);
    let factor = (-PATH / LAKE.decay).exp();
    for t in [0., 3., 9., 12.] {
        assert!((sample(40., t)[1] - sample(0., t)[1] * factor).abs() < 1e-12);
    }
    // Energy is proportional to the square of the displacement amplitude.
    let energy = |x| LAKE.budget(x, 0., 0.5, 0.2).energy;
    assert!((energy(PATH) / energy(0.) - factor * factor).abs() < 1e-12);
}
