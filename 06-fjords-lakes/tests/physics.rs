use fjords_lakes::*;
#[test]
fn power_closes_for_every_partition() {
    for b in [FJORD, LAKE] {
        for fraction in [0., 0.5, 1.] {
            for ratio in [0., 0.05, 0.2] {
                let v = b.budget(0., 0., fraction, ratio);
                let mixing = v.diffusivity * b.reduced / b.thickness;
                let drag = b.density * b.thickness * v.mean.powi(2) / DRAG_TIME;
                let total = drag + b.density * b.thickness * (v.dissipation + mixing);
                assert!((total / v.loss - 1.).abs() < 1e-13);
                if fraction == 0. {
                    assert_eq!(v.mean, 0.);
                }
                if ratio == 0. {
                    assert_eq!(v.diffusivity, 0.);
                }
            }
        }
    }
}
#[test]
fn integrated_loss_equals_incoming_minus_outgoing_flux() {
    for b in [FJORD, LAKE] {
        let dx = PATH / 4096.;
        let integral: f64 = (0..4096)
            .map(|i| {
                dx * b
                    .budget(dx * (i as f64 + 0.5), 0., FRACTION, FLUX_RATIO)
                    .loss
            })
            .sum();
        let incoming = b.speed() * b.budget(0., 0., FRACTION, FLUX_RATIO).energy;
        let outgoing = b.speed() * b.budget(PATH, 0., FRACTION, FLUX_RATIO).energy;
        assert!((integral / (incoming - outgoing) - 1.).abs() < 1.1e-8);
    }
}
#[test]
fn decay_changes_mean_quadratically_and_vanishes_without_damping() {
    for mut b in [FJORD, LAKE] {
        let mean = b.budget(0., 0., FRACTION, FLUX_RATIO).mean;
        assert!(
            (b.budget(0., b.radius(), FRACTION, FLUX_RATIO).mean / mean - (-2_f64).exp()).abs()
                < 1e-14
        );
        b.decay = f64::INFINITY;
        let v = b.budget(0., 0., FRACTION, FLUX_RATIO);
        assert!(v.energy > 0. && v.mean == 0. && v.diffusivity == 0.);
    }
}
