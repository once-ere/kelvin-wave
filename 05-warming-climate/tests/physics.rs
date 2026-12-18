use warming_climate::*;
#[test]
fn saturation_slope_and_sign_change() {
    let h = 0.001;
    let derivative = (moisture_ratio(h) - moisture_ratio(-h)) / (2. * h);
    assert!((derivative - LATENT_HEAT / VAPOUR_CONSTANT / BASE_TEMPERATURE.powi(2)).abs() < 1e-9);
    assert!((speed(4., threshold(4.)).unwrap() - 15.).abs() < 1e-12);
    assert!(speed(4., 0.).unwrap() < 15. && speed(4., RESPONSE).unwrap() > 15.);
    assert!(speed(8., 0.).is_none());
}
#[test]
fn one_cycle_has_zero_anomaly_and_the_expected_variance() {
    let cycle = LENGTH / speed(4., RESPONSE).unwrap();
    let values: Vec<_> = (0..256)
        .map(|j| anomaly(0., 0., cycle * j as f64 / 256.))
        .collect();
    assert!(values.iter().sum::<f64>().abs() < 1e-12);
    let variance = values.iter().map(|p| p * p).sum::<f64>() / 256.;
    assert!((variance - rain(4., 1.).powi(2) / 2.).abs() < 1e-12);
    assert!(rain(4., 0.7) < rain(0., 1.));
}
#[test]
fn rain_tracks_wind_convergence() {
    let x = LENGTH / 7.;
    let u = |x: f64| WIND * (std::f64::consts::TAU * x / LENGTH).cos();
    let convergence = (u(x - 1.) - u(x + 1.)) / 2.;
    assert!((anomaly(x, 0., 0.) - 86400. * WATER * moisture_ratio(4.) * convergence).abs() < 1e-8);
}
