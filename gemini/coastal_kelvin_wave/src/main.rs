//! Command-line interface for the Google Gemini coastal Kelvin wave calculator.
//! Run without options for the supplied example. Use --notebook-01 for lesson 01.
use coastal_kelvin_wave::{GEMINI, NOTEBOOK_01};
use std::{env, process::ExitCode};

fn run() -> Result<(), &'static str> {
    let mut wave = GEMINI;
    let mut csv = false;
    for argument in env::args().skip(1) {
        match argument.as_str() {
            "--notebook-01" => wave = NOTEBOOK_01,
            "--csv" => csv = true,
            "--help" | "-h" => {
                println!("coastal_kelvin_wave [--notebook-01] [--csv]");
                return Ok(());
            }
            _ => return Err("expected --notebook-01, --csv or --help"),
        }
    }

    // Both calculators evaluate the same extra point, away from a crest.
    // The notebook itself samples two other points at time zero.
    let (east, north, time) = (100_000.0, 50_000.0, 3600.0);
    let point = wave.sample(east, north, time)?;
    let crest = wave.sample(0.0, point.radius, 0.0)?;
    let wall = wave.sample(0.0, 0.0, 0.0)?;

    // Print the actual inputs alongside the results. The comparison checks
    // metres versus kilometres and seconds versus hours at these boundaries.
    let rows = [
        (
            "gravity_m_s2",
            "Gravitational acceleration (m/s^2)",
            wave.gravity,
        ),
        ("depth_m", "Mean depth (m)", wave.mean_depth),
        (
            "rotation_per_s",
            "Coriolis parameter (1/s)",
            wave.coriolis_param,
        ),
        ("amplitude_m", "Coastal amplitude (m)", wave.amplitude),
        ("wavelength_m", "Wavelength (m)", wave.wavelength),
        ("density_kg_m3", "Density (kg/m^3)", wave.density),
        ("east_m", "Distance east (m)", east),
        ("north_m", "Distance offshore (m)", north),
        ("time_s", "Elapsed time (s)", time),
        ("speed_m_s", "Wave speed (m/s)", point.speed),
        (
            "radius_km",
            "Deformation radius (km)",
            point.radius / 1000.0,
        ),
        (
            "period_hours",
            "Period (h)",
            wave.wavelength / point.speed / 3600.0,
        ),
        (
            "crest_at_radius_m",
            "Crest elevation one radius offshore (m)",
            crest.elevation,
        ),
        (
            "wall_velocity_m_s",
            "Velocity at the coastal crest (m/s)",
            wall.alongshore_velocity,
        ),
        (
            "energy_fraction_inside_radius",
            "Energy fraction within one radius",
            point.energy_fraction(point.radius)?,
        ),
        (
            "sea_surface_elevation_m",
            "Surface elevation (m)",
            point.elevation,
        ),
        (
            "pressure_anomaly_pa",
            "Pressure anomaly (Pa)",
            point.pressure_anomaly,
        ),
        (
            "u_alongshore_m_s",
            "Alongshore velocity (m/s)",
            point.alongshore_velocity,
        ),
        (
            "v_cross_shore_m_s",
            "Cross-shore velocity (m/s)",
            point.cross_shore_velocity,
        ),
        (
            "d_eta_dt_m_s",
            "Surface rise rate (m/s)",
            point.elevation_rate,
        ),
        (
            "H_du_dx_m_s",
            "Depth times alongshore velocity gradient (m/s)",
            point.depth_times_velocity_gradient,
        ),
        (
            "mass_conservation_residual",
            "Mass conservation residual (m/s)",
            point.mass_conservation_residual(),
        ),
    ];
    if csv {
        println!("quantity,value");
        for (name, _, value) in rows {
            println!("{name},{value:.17e}");
        }
    } else {
        println!("Coastal Kelvin wave inputs");
        for (name, label, value) in rows {
            match name {
                "speed_m_s" => println!("\nWave properties"),
                "sea_surface_elevation_m" => println!("\nAt the observation point and time"),
                _ => {}
            }
            if value != 0.0 && value.abs() < 0.001 {
                println!("{label:46} {value:>20.10e}");
            } else {
                println!("{label:46} {value:>20.10}");
            }
        }
    }
    Ok(())
}

fn main() -> ExitCode {
    match run() {
        Ok(()) => ExitCode::SUCCESS,
        Err(message) => {
            eprintln!("{message}");
            ExitCode::FAILURE
        }
    }
}
