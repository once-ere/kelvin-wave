use rotating_channel::*;
#[test]
fn narrow_and_wide_channel_limits() {
    assert!((nonlinear(1e-8) * DEPTH / speed() - 1.5).abs() < 1e-8);
    assert!((nonlinear(100.) * DEPTH / speed() - 1.).abs() < 1e-12);
}
#[test]
fn predicted_slope_matches_characteristics() {
    let h = 1e-6;
    let slope = |t| (steepening(2. + h, t) - steepening(2. - h, t)) / (2. * h);
    assert!((slope(0.85 * crossing()) / slope(0.) - 1. / 0.15).abs() < 1e-6);
}
#[test]
fn pulse_residual_is_second_order() {
    assert!((3.98..4.02).contains(&(residual(64) / residual(128))));
    assert!(residual(256) < 1e-5);
}
#[test]
#[should_panic]
fn rejects_multiple_characteristic_values() {
    steepening(0., 1.01 * crossing());
}
