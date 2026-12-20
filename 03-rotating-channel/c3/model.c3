module kelvin;
import std::math, std::io;

const String STUDY = "03-rotating-channel";
const String PORT = "03-rotating-channel/c3";
const String EXPERIMENT = "samples_per_pulse_scale,relative_residual";
const String GRAPH = "Distance in a frame moving at the linear speed (m),Initial wave,85% of crossing time";
const String FIELD = "Distance along the channel (m),Across channel (m),Surface elevation (mm)";
const String[9] NAMES = {"linear_speed_m_s","radius_m","nonlinearity_per_s","crossing_s","steepening_factor","dispersion_m3_s","pulse_speed_m_s","pulse_scale_m","far_wall_peak_mm"};
const double[2] GX = {-4,4};
const double[2] MX = {0,12};
const double[2] MY = {0,2};
const double[2] PX = {-3,6};
const double[2] GY = {-4,4};
const double[2] PY = {0,5};
const double LIMIT = 4;
const double EXPERIMENT_ERROR = 3e-10;

const double AMPLITUDE = 0.004;
const double DEPTH = 0.1;
fn double speed() => math::sqrt(9.81*DEPTH);
fn double radius() => speed()/0.25;
// Avoid subtracting nearly equal numbers for a narrow channel.
fn double exp_minus_one(double x)
{
    if (math::abs(x) > 0.001) return math::exp(x)-1;
    return x*(1+x*(0.5+x*(1.0/6+x*(1.0/24+x*(1.0/120+x/720)))));
}
fn double nonlinear(double width=2.0)
{
    double q = width/radius();
    return speed()/DEPTH*exp_minus_one(-3*q)/exp_minus_one(-2*q);
}
fn double dispersion() => speed()*DEPTH*DEPTH/6;
fn double crossing() => 8/(TAU*AMPLITUDE*nonlinear());
fn double scale() => math::sqrt(12*dispersion()/(nonlinear()*AMPLITUDE));
fn double pulse_speed() => speed()+nonlinear()*AMPLITUDE/3;
fn double pulse(double z) => AMPLITUDE/square(math::cosh(z/scale()));
fn double steepening(double x,double t)
{
    require(t>=0 && t<crossing(),"characteristics already intersect");
    double d = nonlinear()*AMPLITUDE*t;
    double low = x-d;
    double high = x+d;
    // The initial position is unique until first crossing. Bisect its bracket.
    for (int i=0;i<60;i++)
    {
        double mid = (low+high)/2;
        if (mid+d*math::cos(TAU*mid/8)<x) { low=mid; } else { high=mid; }
    }
    return AMPLITUDE*math::cos(TAU*((low+high)/2)/8);
}
fn double residual(double n)
{
    double h=scale()/n;
    double z=0.3*scale();
    double a=pulse(z);
    double second=(pulse(z+h)-2*a+pulse(z-h))/(h*h);
    return math::abs((speed()-pulse_speed())*a+0.5*nonlinear()*a*a+dispersion()*second)
        /(AMPLITUDE*(pulse_speed()-speed()));
}
fn double[9] scalars()
{
    return {speed(),radius(),nonlinear(),crossing(),1.0/(1.0-0.85),dispersion(),pulse_speed(),
        scale(),1000*AMPLITUDE*math::exp(-2/radius())};
}
fn void experiment(DString* rows)
{
    for (int n=8;n<=256;n*=2) rows.appendf("%d,%.10e\n",n,residual(n))!!;
}
fn double[2] curves(double x) => {1000*steepening(x,0),1000*steepening(x,0.85*crossing())};
fn double field(double x,double y,double t) => 1000*pulse(x-2-pulse_speed()*t)*math::exp(-y/radius());
fn double map_duration() => 8/pulse_speed();
fn double duration() => 120;
fn double height_mm(double a,double x,double t)
{
    double correction=nonlinear()*a/3;
    double length=math::sqrt(4*dispersion()/correction);
    return 1000*a/square(math::cosh((x-correction*t)/length));
}
fn double[2] profiles(double x,double t) => {height_mm(AMPLITUDE,x,t),height_mm(AMPLITUDE/2,x,t)};
