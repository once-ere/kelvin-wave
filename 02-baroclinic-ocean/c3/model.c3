module kelvin;
import std::math, std::io;

const String STUDY = "02-baroclinic-ocean";
const String PORT = "02-baroclinic-ocean/c3";
const String EXPERIMENT = "upper_m,lower_m,speed_m_s,infinite_lower_depth_m_s,relative_excess";
const String GRAPH = "Northward distance from equator (km),Upper 200 m,Lower 3800 m";
const String FIELD = "Eastward distance (km),North of equator (km),Interface depression (m)";
const String[9] NAMES = {"reduced_gravity_m_s2","speed_m_s","deep_limit_m_s","upper_m_s","lower_m_s","net_transport_m2_s","width_km","depression_at_width_m","transit_days"};
const double[2] GX = {-800,800};
const double[2] MX = {0,10000};
const double[2] MY = {-800,800};
const double[2] PX = {0,12000};
const double[2] GY = {-2,10};
const double[2] PY = {-9,9};
const double LIMIT = 8;
const double EXPERIMENT_ERROR = 1e-14;

// A positive depression increases the thickness of the upper layer.
const double AMPLITUDE = 8.0;
const double LENGTH = 1e7;
fn double reduced_gravity() => 9.81*3/1025.0;
fn double speed(double upper=200.0, double lower=3800.0)
    => math::sqrt(reduced_gravity()/(1.0/upper+1.0/lower));
fn double width() => math::sqrt(speed()/2.3e-11);
fn double depression(double x,double y,double t)
    => AMPLITUDE*math::exp(-0.5*square(y/width()))*math::cos(TAU*(x-speed()*t)/LENGTH);
fn double[2] currents(double d)
{
    double flux = speed()*d;
    return {flux/200,-flux/3800};
}
fn double map_duration() => LENGTH/speed()/86400;
fn double[9] scalars()
{
    double[2] u = currents(AMPLITUDE);
    return {reduced_gravity(),speed(),math::sqrt(reduced_gravity()*200),u[0],u[1],
        200*u[0]+3800*u[1],width()/1000,depression(0,width(),0),map_duration()};
}
fn void experiment(DString* rows)
{
    for (int i=1;i<=39;i++)
    {
        double h = 100.0*i;
        double c = speed(h,4000-h);
        double deep = math::sqrt(reduced_gravity()*h);
        rows.appendf("%d,%d,%.10e,%.10e,%.10e\n",100*i,4000-100*i,c,deep,deep/c-1)!!;
    }
}
fn double[2] curves(double y)
{
    double[2] u = currents(depression(0,1000*y,0));
    return {100*u[0],100*u[1]};
}
fn double field(double x,double y,double t) => depression(1000*x,1000*y,86400*t);
fn double duration() => 20.0;
fn double wave(double h,double x,double t)
    => AMPLITUDE*math::cos(TAU*(1000*x-speed(h,4000-h)*t*86400)/LENGTH);
fn double[2] profiles(double x,double t) => {wave(200,x,t),wave(2000,x,t)};
