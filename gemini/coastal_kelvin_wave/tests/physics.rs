//! Independent checks for both examples. The lesson's displayed values are
//! recorded here so that this project can also be tested after unzipping it.
use coastal_kelvin_wave::{Wave, GEMINI, NOTEBOOK_01};

fn close(actual: f64, expected: f64) {
    let tolerance = 1e-15 + 1e-12 * expected.abs();
    assert!(
        (actual - expected).abs() <= tolerance,
        "{actual} versus {expected}"
    );
}

#[test]
fn six_numerical_outputs_of_notebook_01() {
    let wall = NOTEBOOK_01.sample(0.0, 0.0, 0.0).unwrap();
    let crest = NOTEBOOK_01.sample(0.0, wall.radius, 0.0).unwrap();
    close(wall.speed, 19.809088823063014);
    close(wall.radius / 1000.0, 198.09088823063013);
    close(
        NOTEBOOK_01.wavelength / wall.speed / 3600.0,
        5.609097526068358,
    );
    close(crest.elevation, 0.07357588823428847);
    close(wall.alongshore_velocity, 0.09904544411531507);
    close(
        wall.energy_fraction(wall.radius).unwrap(),
        0.8646647167633873,
    );
}

#[test]
fn original_gemini_example_is_preserved() {
    let point = GEMINI.sample(100_000.0, 50_000.0, 3600.0).unwrap();
    close(point.speed, 31.32091952673165);
    close(point.radius, 313_209.1952673165);
    close(point.elevation, 0.4207626434174402);
    close(point.pressure_anomaly, 4230.873570223215);
    close(point.alongshore_velocity, 0.1317867289433253);
    close(point.cross_shore_velocity, 0.0);
    close(point.mass_conservation_residual(), 0.0);
}

#[test]
fn translation_decay_and_trough_pressure() {
    for wave in [GEMINI, NOTEBOOK_01] {
        let wall = wave.sample(0.0, 0.0, 0.0).unwrap();
        let t = 3600.0;
        let crest = wave.sample(wall.speed * t, wall.radius, t).unwrap();
        close(crest.elevation, wave.amplitude / std::f64::consts::E);
        let trough = wave.sample(wave.wavelength / 2.0, 0.0, 0.0).unwrap();
        close(
            trough.pressure_anomaly,
            -wave.density * wave.gravity * wave.amplitude,
        );
        close(trough.alongshore_velocity, -wall.alongshore_velocity);
        close(crest.cross_shore_velocity, 0.0);
        close(wall.energy_fraction(0.0).unwrap(), 0.0);
        close(
            wall.energy_fraction(2.0 * wall.radius).unwrap(),
            1.0 - (-4.0_f64).exp(),
        );
    }
}

#[test]
fn measured_slopes_satisfy_both_momentum_equations_and_continuity() {
    // Estimate each derivative from nearby values of the calculated fields.
    // The two mass terms are individually nonzero at this point. Checking
    // only their sum would miss a calculator returning zero for both.
    for wave in [GEMINI, NOTEBOOK_01] {
        let (x, y, t) = (100_000.0, 50_000.0, 3600.0);
        let sample = |x, y, t| wave.sample(x, y, t).unwrap();
        let p = sample(x, y, t);
        let (dx, dy, dt) = (1.0, 1.0, 0.05);
        let right = sample(x + dx, y, t);
        let left = sample(x - dx, y, t);
        let later = sample(x, y, t + dt);
        let earlier = sample(x, y, t - dt);
        let eta_t = (later.elevation - earlier.elevation) / (2.0 * dt);
        let eta_x = (right.elevation - left.elevation) / (2.0 * dx);
        let eta_y = (sample(x, y + dy, t).elevation - sample(x, y - dy, t).elevation) / (2.0 * dy);
        let u_t = (later.alongshore_velocity - earlier.alongshore_velocity) / (2.0 * dt);
        let u_x = (right.alongshore_velocity - left.alongshore_velocity) / (2.0 * dx);
        assert!(eta_t.abs() > 1e-5);
        assert!((eta_t - p.elevation_rate).abs() < 1e-12);
        assert!((wave.mean_depth * u_x - p.depth_times_velocity_gradient).abs() < 1e-12);
        assert!((eta_t + wave.mean_depth * u_x).abs() < 1e-12);
        assert!((u_t + wave.gravity * eta_x).abs() < 1e-12);
        assert!((wave.coriolis_param * p.alongshore_velocity + wave.gravity * eta_y).abs() < 1e-12);
    }
}

#[test]
fn reject_inputs_outside_this_geometry_or_number_range() {
    for wave in [
        Wave {
            gravity: 0.0,
            ..GEMINI
        },
        Wave {
            mean_depth: -1.0,
            ..GEMINI
        },
        Wave {
            density: f64::NAN,
            ..GEMINI
        },
        Wave {
            amplitude: -1.0,
            ..GEMINI
        },
        Wave {
            wavelength: 0.0,
            ..GEMINI
        },
        Wave {
            coriolis_param: 0.0,
            ..GEMINI
        },
        Wave {
            coriolis_param: -1e-4,
            ..GEMINI
        },
    ] {
        assert!(wave.sample(0.0, 0.0, 0.0).is_err());
    }
    assert!(GEMINI.sample(0.0, -1.0, 0.0).is_err());
    assert!(GEMINI.sample(f64::INFINITY, 0.0, 0.0).is_err());
    assert!(GEMINI.sample(0.0, 0.0, f64::NAN).is_err());
    assert!(GEMINI
        .sample(0.0, 0.0, 0.0)
        .unwrap()
        .energy_fraction(-1.0)
        .is_err());
}
