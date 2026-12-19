#!/usr/bin/env python3
"""
Coastal Kelvin Wave Calculator
Original Google Gemini assistance is disclosed in AI_Attribution_Statement.txt.
The Notebook 01 option, validation and comparison outputs are project additions.
Computes wave speed, Rossby radius of deformation, hydrostatic pressure anomaly,
velocity components, and verifies mass conservation for a linear coastal Kelvin wave.
"""

import argparse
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
        coriolis_param (float): Coriolis parameter f in inverse seconds (default: 1.0e-4)
        amplitude (float): Sea surface height amplitude eta_0 at the coast in meters (default: 0.5)
        wavelength (float): Alongshore wavelength lambda in meters (default: 500,000.0)
        x_pos (float): Alongshore position x in meters (default: 100,000.0)
        y_dist_from_coast (float): Offshore distance y in meters, y >= 0 (default: 50,000.0)
        time (float): Time t in seconds (default: 3600.0)

    Returns:
        dict: Calculated wave speed, Rossby radius, sea surface height, pressure anomaly,
              alongshore velocity, cross-shore velocity, and mass conservation residual.
    """
    # Use the same eastward wave, with water to the north, as Notebook 01.
    # Merely taking abs(f) for a negative f would violate transverse balance.
    positive = (gravity, mean_depth, density, coriolis_param, amplitude, wavelength)
    if not all(math.isfinite(p) and p > 0 for p in positive):
        raise ValueError("gravity, depth, density, f, amplitude and wavelength must be finite and positive")
    if not all(map(math.isfinite, (x_pos, y_dist_from_coast, time))) or y_dist_from_coast < 0:
        raise ValueError("coordinates and time must be finite, with y >= 0")

    # 1. Wave Phase Speed (c = sqrt(g * H))
    phase_speed = math.sqrt(gravity * mean_depth)

    # 2. Rossby Radius of Deformation (R = c / f for this orientation)
    rossby_radius = phase_speed / coriolis_param

    if not all(math.isfinite(x) and x > 0 for x in (phase_speed, rossby_radius)):
        raise ValueError("wave speed or radius outside the numerical range")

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
    # The wall enforces v = 0 at the coast. This Kelvin solution has v = 0 everywhere.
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

    results = {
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

    if not all(map(math.isfinite, results.values())):
        raise ValueError("wave quantities outside the numerical range")
    return results


def report(notebook_01: bool) -> dict:
    """Use Gemini's observation point plus the two time-zero points in lesson 01."""
    depth, amplitude, wavelength = (
        (40.0, 0.20, 400_000.0) if notebook_01 else (100.0, 0.50, 500_000.0)
    )
    wave = dict(gravity=9.81, mean_depth=depth, coriolis_param=1.0e-4,
                amplitude=amplitude, wavelength=wavelength, density=1025.0)
    east, north, seconds = 100_000.0, 50_000.0, 3600.0
    point = calculate_kelvin_wave(**wave, x_pos=east, y_dist_from_coast=north, time=seconds)
    radius_m = point["rossby_radius_km"] * 1000.0
    wall = calculate_kelvin_wave(**wave, x_pos=0.0, y_dist_from_coast=0.0, time=0.0)
    crest = calculate_kelvin_wave(**wave, x_pos=0.0, y_dist_from_coast=radius_m, time=0.0)
    speed = point["phase_speed_m_s"]
    # The energy density decays as the square of the crest elevation.
    # Integrating that exponential beyond one radius gives this tail fraction.
    tail = (crest["sea_surface_elevation_m"] / wall["sea_surface_elevation_m"]) ** 2
    return {
        "gravity_m_s2": wave["gravity"],
        "depth_m": depth,
        "rotation_per_s": wave["coriolis_param"],
        "amplitude_m": amplitude,
        "wavelength_m": wavelength,
        "density_kg_m3": wave["density"],
        "east_m": east,
        "north_m": north,
        "time_s": seconds,
        "speed_m_s": speed,
        "radius_km": point["rossby_radius_km"],
        "period_hours": wavelength / speed / 3600.0,
        "crest_at_radius_m": crest["sea_surface_elevation_m"],
        "wall_velocity_m_s": wall["u_alongshore_m_s"],
        "energy_fraction_inside_radius": 1.0 - tail,
        **{key: value for key, value in point.items()
           if key not in ("phase_speed_m_s", "rossby_radius_km")},
    }


def main():
    parser = argparse.ArgumentParser(description="Coastal Kelvin wave calculator")
    parser.add_argument("--notebook-01", action="store_true", help="use lesson 01 inputs")
    parser.add_argument("--csv", action="store_true", help="print comma-separated values")
    args = parser.parse_args()
    rows = report(args.notebook_01)
    if args.csv:
        print("quantity,value")
        for name, value in rows.items():
            print(f"{name},{value:.17e}")
    else:
        labels = {
            "gravity_m_s2": "Gravitational acceleration (m/s^2)",
            "depth_m": "Mean depth (m)",
            "rotation_per_s": "Coriolis parameter (1/s)",
            "amplitude_m": "Coastal amplitude (m)",
            "wavelength_m": "Wavelength (m)",
            "density_kg_m3": "Density (kg/m^3)",
            "east_m": "Distance east (m)",
            "north_m": "Distance offshore (m)",
            "time_s": "Elapsed time (s)",
            "speed_m_s": "Wave speed (m/s)",
            "radius_km": "Deformation radius (km)",
            "period_hours": "Period (h)",
            "crest_at_radius_m": "Crest elevation one radius offshore (m)",
            "wall_velocity_m_s": "Velocity at the coastal crest (m/s)",
            "energy_fraction_inside_radius": "Energy fraction within one radius",
            "sea_surface_elevation_m": "Surface elevation (m)",
            "pressure_anomaly_pa": "Pressure anomaly (Pa)",
            "u_alongshore_m_s": "Alongshore velocity (m/s)",
            "v_cross_shore_m_s": "Cross-shore velocity (m/s)",
            "d_eta_dt_m_s": "Surface rise rate (m/s)",
            "H_du_dx_m_s": "Depth times alongshore velocity gradient (m/s)",
            "mass_conservation_residual": "Mass conservation residual (m/s)",
        }
        print("Coastal Kelvin wave inputs")
        for name, value in rows.items():
            if name == "speed_m_s":
                print("\nWave properties")
            if name == "sea_surface_elevation_m":
                print("\nAt the observation point and time")
            number = f"{value:.10e}" if 0 < abs(value) < 0.001 else f"{value:.10f}"
            print(f"{labels[name]:46} {number:>20}")


if __name__ == "__main__":
    main()
