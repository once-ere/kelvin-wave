use baroclinic_ocean::*;
#[test]
fn layer_transport_cancels_and_shear_satisfies_momentum() {
    for d in [-8., 0., 1., 8.] {
        let [a, b] = currents(d);
        assert!((UPPER * a + LOWER * b).abs() < 1e-13);
        assert!((speed(UPPER, LOWER) * (a - b) - reduced_gravity() * d).abs() < 1e-14);
    }
}
#[test]
fn fixed_total_depth_maximum_and_deep_limit() {
    let maximum = speed(2000., 2000.);
    for i in 1..40 {
        let top = 100. * i as f64;
        assert!(speed(top, 4000. - top) <= maximum);
    }
    assert!((speed(200., 1e12) / (reduced_gravity() * 200.).sqrt() - 1.).abs() < 2e-10);
}
#[test]
fn meridional_balance_on_both_sides() {
    for y in [-300000., 300000.] {
        let slope = (depression(0., y + 1., 0.) - depression(0., y - 1., 0.)) / 2.;
        let [a, b] = currents(depression(0., y, 0.));
        assert!((BETA * y * (a - b) + reduced_gravity() * slope).abs() < 1e-14);
    }
}
