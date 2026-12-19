#!/usr/bin/env python3
"""
Coastal Kelvin Wave Calculator
Computes wave speed, Rossby radius of deformation, hydrostatic pressure anomaly,
velocity components, and verifies mass conservation for a linear coastal Kelvin wave.
"""

import math


def calculate_kelvin_wave(
    gravity: float = 9.81,
    mean_depth: float = 100.0,
    density: float = 1025.0,
    coriolis_param: float = 1.0e-4,
    amplitude: float = 0.5,
    wavelength: float = 500_000.0,
    x_pos: float = 100_000.0,
    y_dist_from_coast: float = 50_000.0,
    time: float = 3600.0,
) -> dict:
    """
    Calculate key physical properties of a coastal Kelvin wave (Northern Hemisphere).

    Parameters:
        gravity (float): Acceleration due to gravity g in m/s^2 (default: 9.81)
        mean_depth (float): Undisturbed ocean depth H in meters (default: 100.0)
        density (float): Seawater density rho in kg/m^3 (default: 1025.0)
        coriolis_param (float): Coriolis parameter f in rad/s (default: 1.0e-4)
        amplitude (float): Sea surface height amplitude eta_0 at the coast in meters (default: 0.5)
        wavelength (float): Alongshore wavelength lambda in meters (default: 500,000.0)
        x_pos (float): Alongshore position x in meters (default: 100,000.0)
        y_dist_from_coast (float): Offshore distance y in meters, y >= 0 (default: 50,000.0)
        time (float): Time t in seconds (default: 3600.0)

    Returns:
        dict: Calculated wave speed, Rossby radius, sea surface height, pressure anomaly,
              alongshore velocity, cross-shore velocity, and mass conservation residual.
    """
    # 1. Wave Phase Speed (c = sqrt(g * H))
    phase_speed = math.sqrt(gravity * mean_depth)

    # 2. Rossby Radius of Deformation (R = c / |f|)
    rossby_radius = phase_speed / abs(coriolis_param)

    # Wavenumber k = 2*pi / lambda, Angular frequency omega = c * k
    wavenumber = 2.0 * math.pi / wavelength
    angular_freq = phase_speed * wavenumber

    # Phase angle theta = k * x - omega * t
    phase = wavenumber * x_pos - angular_freq * time

    # 3. Sea Surface Elevation eta(x, y, t) = eta_0 * exp(-y / R) * cos(k*x - omega*t)
    offshore_decay = math.exp(-y_dist_from_coast / rossby_radius)
    eta = amplitude * offshore_decay * math.cos(phase)

    # 4. Hydrostatic Pressure Anomaly p'(x, y, t) = rho * g * eta(x, y, t)
    pressure_anomaly = density * gravity * eta

    # 5. Velocity Components (u alongshore, v cross-shore)
    # For a coastal Kelvin wave, cross-shore velocity v is identically zero everywhere.
    v_cross_shore = 0.0
    u_alongshore = math.sqrt(gravity / mean_depth) * eta

    # 6. Mass Conservation Check: d(eta)/dt + H * (du/dx + dv/dy) = 0
    # Analytical derivatives:
    d_eta_dt = amplitude * offshore_decay * angular_freq * math.sin(phase)
    du_dx = (
        -math.sqrt(gravity / mean_depth)
        * amplitude
        * offshore_decay
        * wavenumber
        * math.sin(phase)
    )
    dv_dy = 0.0
    mass_conservation_residual = d_eta_dt + mean_depth * (du_dx + dv_dy)

    return {
        "phase_speed_m_s": phase_speed,
        "rossby_radius_km": rossby_radius / 1000.0,
        "sea_surface_elevation_m": eta,
        "pressure_anomaly_pa": pressure_anomaly,
        "u_alongshore_m_s": u_alongshore,
        "v_cross_shore_m_s": v_cross_shore,
        "d_eta_dt_m_s": d_eta_dt,
        "H_du_dx_m_s": mean_depth * du_dx,
        "mass_conservation_residual": mass_conservation_residual,
    }


def main():
    print("=== Coastal Kelvin Wave Physics Calculator ===\n")
    results = calculate_kelvin_wave()

    print(f"1. Wave Phase Speed (c):            {results['phase_speed_m_s']:.4f} m/s")
    print(f"2. Rossby Radius of Deformation (R): {results['rossby_radius_km']:.2f} km")
    print(f"3. Sea Surface Elevation (eta):      {results['sea_surface_elevation_m']:.4f} m")
    print(f"4. Pressure Anomaly (p'):            {results['pressure_anomaly_pa']:.2f} Pa")
    print(f"5. Alongshore Velocity (u):          {results['u_alongshore_m_s']:.4f} m/s")
    print(f"6. Cross-Shore Velocity (v):         {results['v_cross_shore_m_s']:.4f} m/s")
    print("\n--- Mass Conservation Verification ---")
    print(f"   d(eta)/dt:                        {results['d_eta_dt_m_s']:.6e} m/s")
    print(f"   H * (du/dx + dv/dy):              {results['H_du_dx_m_s']:.6e} m/s")
    print(f"   Residual (should be ~0):          {results['mass_conservation_residual']:.6e} m/s")


if __name__ == "__main__":
    main()
