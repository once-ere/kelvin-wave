use equatorial_topology::*;
#[test]
fn polarization_solves_the_matrix_equation() {
    for t in [0., 0.2, 1.5, 2.9, std::f64::consts::PI] {
        let p: f64 = 1.22;
        let [u, v, h] = mode(t, p, 0.75);
        let (x, y, r) = (t.sin() * p.cos(), t.sin() * p.sin(), t.cos());
        let hu = [-r * v[1] + x * h[0], r * v[0] + x * h[1]];
        let hv = [r * u[1] + y * h[0], -r * u[0] + y * h[1]];
        for j in 0..2 {
            assert!((hu[j] - u[j]).abs() < 1e-14);
            assert!((hv[j] - v[j]).abs() < 1e-14);
            assert!((x * u[j] + y * v[j] - h[j]).abs() < 1e-14);
        }
    }
}
#[test]
fn phase_and_mesh_independence() {
    for n in [6, 12, 24, 48, 96] {
        for (warp, twist) in [(0., 0.), (0.35, 7.), (-0.2, -9.)] {
            assert!((chern(n, warp, twist) - 2.).abs() < 1e-11);
        }
    }
}
#[test]
fn positive_branch_and_eastward_group_velocity() {
    for i in -40..=40 {
        let k = i as f64 / 10.;
        let w = yanai(k);
        let slope = (yanai(k + 1e-5) - yanai(k - 1e-5)) / 2e-5;
        assert!(w > 0. && (w * (w - k) - 1.).abs() < 1e-13);
        assert!((0.0..1.0).contains(&slope));
        assert!((slope - w / (2. * w - k)).abs() < 1e-9);
    }
}
