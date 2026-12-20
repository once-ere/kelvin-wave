module kelvin;
import std::math, std::io;

const String STUDY = "01-shallow-water";
const String PORT = "01-shallow-water/c3";
const String EXPERIMENT = "samples_per_wavelength,x_momentum,y_momentum,continuity";
const String GRAPH = "Distance from shore (km),Crest height,Wave energy per area";
const String FIELD = "Eastward distance (km),Offshore distance (km),Surface elevation (m)";
const String[6] NAMES = {"speed_m_s","radius_km","period_hours","crest_at_radius_m","wall_velocity_m_s","energy_fraction_inside_radius"};
const double[2] GX = {0,800};
const double[2] MX = {0,800};
const double[2] MY = {0,600};
const double[2] PX = {0,800};
const double[2] GY = {0,1};
const double[2] PY = {-15,15};
const double LIMIT = 0.2;
const double EXPERIMENT_ERROR = 1e-13;

// Gravity in m/s^2, mean depth in metres, rotation in 1/s.
const double G = 9.81;
const double H = 40.0;
const double ROTATION = 0.0001;
const double LENGTH = 400000.0;
const double AMPLITUDE = 0.20;
fn double speed() => math::sqrt(G*H);
fn double radius() => speed()/ROTATION;
fn double elevation(double x, double y, double t)
    => AMPLITUDE*math::exp(-y/radius())*math::cos(TAU*(x-speed()*t)/LENGTH);
fn double velocity(double x, double y, double t) => speed()*elevation(x,y,t)/H;
fn double duration() => LENGTH/speed()/3600.0;
fn double map_duration() => duration();

fn double[6] scalars()
{
    return {speed(),radius()/1000.0,duration(),elevation(0,radius(),0),
        velocity(0,0,0),1.0-math::exp(-2.0)};
}

// Symmetric differences approximate the two momentum balances and continuity.
fn double[3] residuals(double n)
{
    double x = 0.19*LENGTH;
    double y = 0.7*radius();
    double dx = LENGTH/n;
    double dy = radius()/n;
    double dt = 0.37*LENGTH/(n*speed());
    double sx = (elevation(x+dx,y,0)-elevation(x-dx,y,0))/(2*dx);
    double sy = (elevation(x,y+dy,0)-elevation(x,y-dy,0))/(2*dy);
    double du = (velocity(x,y,dt)-velocity(x,y,-dt))/(2*dt);
    double dh = (elevation(x,y,dt)-elevation(x,y,-dt))/(2*dt);
    double ux = (velocity(x+dx,y,0)-velocity(x-dx,y,0))/(2*dx);
    double k = TAU/LENGTH;
    return {math::abs(du+G*sx)/(G*k*AMPLITUDE),
            math::abs(ROTATION*velocity(x,y,0)+G*sy)*radius()/(G*AMPLITUDE),
            math::abs(dh+H*ux)/(k*speed()*AMPLITUDE)};
}
fn void experiment(DString* rows)
{
    for (int n=16; n<=512; n*=2)
    {
        double[3] r = residuals(n);
        rows.appendf("%d,%.9e,%.9e,%.9e\n",n,r[0],r[1],r[2])!!;
    }
}
fn double[2] curves(double x)
{
    double a = elevation(0,1000*x,0)/AMPLITUDE;
    return {a,a*a};
}
fn double field(double x,double y,double t) => elevation(1000*x,1000*y,3600*t);
fn double height_cm(double h,double x,double t)
{
    double c = math::sqrt(G*h);
    return 100*AMPLITUDE*math::exp(-100000*ROTATION/c)*math::cos(TAU*(x*1000-c*3600*t)/LENGTH);
}
fn double[2] profiles(double x,double t) => {height_cm(H,x,t),height_cm(10,x,t)};
