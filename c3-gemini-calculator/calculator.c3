module kelvin;

// Preserve the nine named fields returned by calculate_kelvin_wave.
// The public radius here is in kilometres. The physical model works in metres.
struct Observation
{
    double phase_speed_m_s, rossby_radius_km;
    double sea_surface_elevation_m, pressure_anomaly_pa;
    double u_alongshore_m_s, v_cross_shore_m_s;
    double d_eta_dt_m_s, depth_times_du_dx_m_s, mass_conservation_residual;
}
fn Observation? calculate_kelvin_wave(double gravity=9.81,double mean_depth=100,double density=1025,
    double coriolis_param=1e-4,double amplitude=0.5,double wavelength=500000,
    double x_pos=100000,double y_dist_from_coast=50000,double time=3600)
{
    Wave inputs={gravity,mean_depth,density,coriolis_param,amplitude,wavelength};
    Sample s=sample(inputs,x_pos,y_dist_from_coast,time,true)!;
    return {s.speed,s.radius/1000,s.height,s.pressure,s.alongshore,s.offshore,s.rise,s.stretch,s.rise+s.stretch};
}
