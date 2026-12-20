use shallow_water::*;
#[test]
fn refinement_quarters_all_three_errors() {
    for (coarse, fine) in residuals(128).into_iter().zip(residuals(256)) {
        assert!((3.99..4.01).contains(&(coarse / fine)));
        assert!(fine < 0.00005);
    }
}
#[test]
fn translation_and_offshore_trapping() {
    let time = 4200.;
    assert!(
        (elevation(speed() * time, radius(), time) - AMPLITUDE / std::f64::consts::E).abs() < 1e-14
    );
    assert!((speed() - 19.809088823063014).abs() < 1e-11);
}
#[test]
fn energy_flux_equals_speed_times_total_energy() {
    let h = elevation(23000., 2300., 300.);
    let u = velocity(23000., 2300., 300.);
    let energy = (DEPTH * u * u + GRAVITY * h * h) / 2.;
    assert!((GRAVITY * DEPTH * h * u - speed() * energy).abs() < 1e-12);
}
