//! Compare two exact pulses of the same projected equation.
use kelvin_support::Profiles;
use rotating_channel::{AMPLITUDE, WIDTH, dispersion, nonlinear};

fn height_mm(amplitude: f64, position: f64, seconds: f64) -> f64 {
    let correction = nonlinear(WIDTH) * amplitude / 3.;
    // In a frame translating at the linear speed, the crest moves
    // only by the amplitude-dependent excess over that speed.
    let length = (4. * dispersion() / correction).sqrt();
    1000. * amplitude / ((position - correction * seconds) / length).cosh().powi(2)
}
pub fn experiment() -> Profiles {
    Profiles {
        title: "Amplitude changes the speed and width of a pulse",
        cases: ["Initial peak 4 mm", "Initial peak 2 mm"],
        distance: ("Position relative to the linear wave (m)", -3., 6.),
        ordinate: ("Wall elevation (mm)", 0., 5.),
        time: ("s", 120.),
        values: |x, t| [height_mm(AMPLITUDE, x, t), height_mm(AMPLITUDE / 2., x, t)],
    }
}
#[test]
fn half_amplitude_doubles_the_squared_length_and_halves_the_speed_increment() {
    use rotating_channel::{pulse, pulse_speed, scale, speed};
    let travel = 120. * (pulse_speed() - speed());
    let [large, _] = (experiment().values)(travel, 120.);
    let [_, small] = (experiment().values)(travel / 2., 120.);
    assert!((large - 4.).abs() < 1e-11 && (small - 2.).abs() < 1e-11);
    let offset = scale();
    assert!(
        (height_mm(AMPLITUDE / 2., offset * 2_f64.sqrt(), 0.) - 500. * pulse(offset)).abs() < 1e-11
    );
}
