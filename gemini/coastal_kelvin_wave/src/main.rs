//! Coastal Kelvin Wave Calculator
//! Pure Rust implementation using Cargo.
//! Each physical quantity is computed by a pure function and returned to `main`.

use std::f64::consts::PI;

/// 1. Computes the non-dispersive shallow-water wave phase speed: c = sqrt(g * H)
pub fn wave_phase_speed(gravity: f64, mean_depth: f64) -> f64 {
    (gravity * mean_depth).sqrt()
}

/// 2a. Computes the Rossby radius of deformation: R = c / |f|
pub fn rossby_radius(phase_speed: f64, coriolis_param: f64) -> f64 {
    phase_speed / coriolis_param.abs()
}

/// 2b. Computes the sea surface elevation eta(x, y, t) = eta_0 * exp(-y / R) * cos(k*x - omega*t)
pub fn sea_surface_elevation(
    amplitude: f64,
    y_offshore: f64,
    rossby_r: f64,
    wavenumber: f64,
    x_alongshore: f64,
    angular_freq: f64,
    time: f64,
) -> f64 {
    let offshore_decay = (-y_offshore / rossby_r).exp();
    let phase = wavenumber * x_alongshore - angular_freq * time;
    amplitude * offshore_decay * phase.cos()
}

/// 3. Computes the hydrostatic pressure anomaly: p'(x, y, t) = rho * g * eta(x, y, t)
pub fn hydrostatic_pressure_anomaly(density: f64, gravity: f64, eta: f64) -> f64 {
    density * gravity * eta
}

/// 4a. Computes the alongshore velocity: u(x, y, t) = sqrt(g / H) * eta(x, y, t)
pub fn alongshore_velocity(gravity: f64, mean_depth: f64, eta: f64) -> f64 {
    (gravity / mean_depth).sqrt() * eta
}

/// 4b. Computes the cross-shore velocity: v = 0 everywhere due to the solid coastal wall
pub fn cross_shore_velocity() -> f64 {
    0.0
}

/// 4c. Computes the mass conservation residual: d(eta)/dt + H * (du/dx + dv/dy)
/// For an exact coastal Kelvin wave solution, this residual equals 0.0.
pub fn mass_conservation_residual(
    amplitude: f64,
    y_offshore: f64,
    rossby_r: f64,
    wavenumber: f64,
    x_alongshore: f64,
    angular_freq: f64,
    time: f64,
    gravity: f64,
    mean_depth: f64,
) -> f64 {
    let offshore_decay = (-y_offshore / rossby_r).exp();
    let phase = wavenumber * x_alongshore - angular_freq * time;

    let d_eta_dt = amplitude * offshore_decay * angular_freq * phase.sin();
    let du_dx = -(gravity / mean_depth).sqrt()
        * amplitude
        * offshore_decay
        * wavenumber
        * phase.sin();
    let dv_dy = 0.0;

    d_eta_dt + mean_depth * (du_dx + dv_dy)
}

fn main() {
    // Physical parameters (Northern Hemisphere mid-latitude coastal ocean)
    let gravity: f64 = 9.81;          // m/s^2
    let mean_depth: f64 = 100.0;      // m
    let density: f64 = 1025.0;        // kg/m^3
    let coriolis_param: f64 = 1.0e-4; // rad/s
    let amplitude: f64 = 0.5;         // m (wave height at coast y = 0)
    let wavelength: f64 = 500_000.0;  // m (500 km)
    let x_alongshore: f64 = 100_000.0;// m (100 km along coast)
    let y_offshore: f64 = 50_000.0;   // m (50 km offshore)
    let time: f64 = 3600.0;           // s (1 hour)

    let wavenumber: f64 = 2.0 * PI / wavelength;

    // Call pure functions to compute each wave quantity
    let c = wave_phase_speed(gravity, mean_depth);
    let angular_freq = c * wavenumber;
    let r = rossby_radius(c, coriolis_param);
    let eta = sea_surface_elevation(
        amplitude,
        y_offshore,
        r,
        wavenumber,
        x_alongshore,
        angular_freq,
        time,
    );
    let p_prime = hydrostatic_pressure_anomaly(density, gravity, eta);
    let u = alongshore_velocity(gravity, mean_depth, eta);
    let v = cross_shore_velocity();
    let residual = mass_conservation_residual(
        amplitude,
        y_offshore,
        r,
        wavenumber,
        x_alongshore,
        angular_freq,
        time,
        gravity,
        mean_depth,
    );

    println!("=== Coastal Kelvin Wave Pure Rust Calculator ===\n");
    println!("1. Wave Phase Speed (c):             {:.4} m/s", c);
    println!("2. Rossby Radius of Deformation (R): {:.2} km", r / 1000.0);
    println!("3. Sea Surface Elevation (eta):      {:.4} m", eta);
    println!("4. Hydrostatic Pressure Anomaly (p'): {:.2} Pa", p_prime);
    println!("5. Alongshore Velocity (u):          {:.4} m/s", u);
    println!("6. Cross-Shore Velocity (v):         {:.4} m/s", v);
    println!("7. Mass Conservation Residual:       {:.6e} m/s", residual);
}
