module kelvin;
import std::math, std::io;
// Port of the supplied Google Gemini calculator. Units and the original
// attribution are preserved in gemini/AI_Attribution_Statement.txt.
const String[22] KEYS = {"gravity_m_s2","depth_m","rotation_per_s","amplitude_m","wavelength_m","density_kg_m3","east_m","north_m","time_s","speed_m_s","radius_km","period_hours","crest_at_radius_m","wall_velocity_m_s","energy_fraction_inside_radius","sea_surface_elevation_m","pressure_anomaly_pa","u_alongshore_m_s","v_cross_shore_m_s","d_eta_dt_m_s","H_du_dx_m_s","mass_conservation_residual"};
const String[22] LABELS = {"Gravitational acceleration (m/s^2)","Mean depth (m)","Coriolis parameter (1/s)","Coastal amplitude (m)","Wavelength (m)","Density (kg/m^3)","Distance east (m)","Distance offshore (m)","Elapsed time (s)","Wave speed (m/s)","Deformation radius (km)","Period (h)","Crest elevation one radius offshore (m)","Velocity at the coastal crest (m/s)","Energy fraction within one radius","Surface elevation (m)","Pressure anomaly (Pa)","Alongshore velocity (m/s)","Cross-shore velocity (m/s)","Surface rise rate (m/s)","Depth times alongshore velocity gradient (m/s)","Mass conservation residual (m/s)"};
struct Wave { double gravity, depth, density, rotation, amplitude, wavelength; }
const Wave GEMINI={9.81,100,1025,0.0001,0.5,500000};
const Wave NOTEBOOK={9.81,40,1025,0.0001,0.2,400000};
struct Sample { double speed,radius,height,pressure,alongshore,offshore,rise,stretch; }
excuse { BAD_PARAMETER, BAD_COORDINATE, OUT_OF_RANGE }

fn Sample? sample(Wave w,double x,double y,double seconds,bool python=false)
{
    double[6] inputs={w.gravity,w.depth,w.density,w.rotation,w.amplitude,w.wavelength};
    foreach (a : inputs) if (!math::is_finite(a) || a<=0) return BAD_PARAMETER~;
    if (!math::is_finite(x)||!math::is_finite(y)||!math::is_finite(seconds)||y<0) return BAD_COORDINATE~;
    double c=math::sqrt(w.gravity*w.depth);
    double r=c/w.rotation;
    if (c<=0 || r<=0 || !math::is_finite(r)) return OUT_OF_RANGE~;
    double k=TAU/w.wavelength;
    double omega=c*k;
    double phase=k*x-omega*seconds;
    double decay=math::exp(-y/r);
    double envelope=w.amplitude*decay;
    double h=envelope*math::cos(phase);
    double u=math::sqrt(w.gravity/w.depth);
    // Carry both derivatives through arithmetic. Parentheses match the two sources.
    double flux=python ? (-u*w.amplitude*decay) : (-u*envelope);
    Sample s={c,r,h,w.density*w.gravity*h,u*h,0,envelope*omega*math::sin(phase),
              w.depth*(flux*k*math::sin(phase))};
    double[6] results={s.height,s.pressure,s.alongshore,s.rise,s.stretch,s.rise+s.stretch};
    foreach (a : results) if (!math::is_finite(a)) return OUT_OF_RANGE~;
    return s;
}
fn double? energy_fraction(Sample s,double distance)
{
    if (!math::is_finite(distance)||distance<0) return BAD_COORDINATE~;
    double z=2*(distance/s.radius);
    if (z<0.001) return z*(1-z*(0.5-z*(1.0/6-z*(1.0/24-z/120))));
    return 1-math::exp(-z);
}
fn double[22] report(bool notebook,bool python)
{
    Wave w=notebook ? NOTEBOOK : GEMINI;
    Sample s=sample(w,100000,50000,3600,python)!!;
    Sample a=sample(w,0,0,0,python)!!;
    Sample b=sample(w,0,python ? s.radius/1000*1000 : s.radius,0,python)!!;
    double fraction=python ? 1-square(b.height/a.height) : energy_fraction(s,s.radius)!!;
    return {w.gravity,w.depth,w.rotation,w.amplitude,w.wavelength,w.density,100000,50000,3600,
        s.speed,s.radius/1000,w.wavelength/s.speed/3600,b.height,a.alongshore,fraction,s.height,
        s.pressure,s.alongshore,s.offshore,s.rise,s.stretch,s.rise+s.stretch};
}
fn int calculator(String[] args,bool python)
{
    bool notebook=false;
    bool csv=false;
    foreach (i,arg : args)
    {
        if (!i) continue;
        switch (arg)
        {
            case "--notebook-01": notebook=true;
            case "--csv": csv=true;
            case "-h":
            case "--help":
                io::printn(python ? "usage: kelvin_wave_calculator.py [-h] [--notebook-01] [--csv]\n\nCoastal Kelvin wave calculator\n\noptions:\n  -h, --help     show this help message and exit\n  --notebook-01  use lesson 01 inputs\n  --csv          print comma-separated values" : "coastal_kelvin_wave [--notebook-01] [--csv]");
                return 0;
            default:
                io::eprintfn("expected --notebook-01, --csv or --help");
                return python ? 2 : 1;
        }
    }
    double[22] values=report(notebook,python);
    io::printn(csv ? "quantity,value" : "Coastal Kelvin wave inputs");
    foreach (i,v : values)
    {
        if (csv)
        {
            String number=string::tformat("%.17e",v);
            if (!python) number=number.treplace("e+0","e").treplace("e-0","e-").treplace("e+","e");
            io::printfn("%s,%s",KEYS[i],number);
            continue;
        }
        if (i==9) io::printn("\nWave properties");
        if (i==15) io::printn("\nAt the observation point and time");
        String display=(v!=0 && math::abs(v)<0.001) ? string::tformat("%.10e",v) : string::tformat("%.10f",v);
        if (!python) display=display.treplace("e-0","e-");
        io::printfn("%-46s %20s",LABELS[i],display);
    }
    return 0;
}
