module kelvin;
import std::math, std::io;

const String STUDY = "05-warming-climate";
const String PORT = "c3-05-warming-climate";
const String EXPERIMENT = "warming_K,dry_squared_response_per_K,wind_m_s,moisture_ratio,speed_m_s,rain_amplitude_mm_day,variance_mm2_day2";
const String GRAPH = "Warming from 300 K (K),Fixed dry restoring term,Dry term rises 6% per K";
const String FIELD = "Eastward distance (km),North of equator (km),Rainfall anomaly (mm/day)";
const String[10] NAMES = {"moisture_ratio","baseline_m_s","fixed_dry_m_s","increasing_dry_m_s","threshold_per_K","baseline_rain_mm_day","warm_rain_mm_day","warm_weak_wind_mm_day","warm_period_days","width_km"};
const double[2] GX = {0,4};
const double[2] MX = {0,12000};
const double[2] MY = {-2000,2000};
const double[2] PX = {0,12000};
const double[2] GY = {4,20};
const double[2] PY = {-5,5};
const double LIMIT = 5;
const double EXPERIMENT_ERROR = 6e-10;

const double LENGTH = 6000000.0;
const double RESPONSE = 0.06;
const double BETA = 2.3e-11;
fn double moisture_ratio(double d) => math::exp(2.5e6/461*d/(300*(300+d)));
excuse { INVALID_RESTORING_FORCE }
// A negative squared speed has no travelling wave in this model.
fn double? speed(double d,double response)
{
    double c2 = 900*(1+response*d)-16.875*40*moisture_ratio(d);
    if (!(c2>0)) return INVALID_RESTORING_FORCE~;
    return math::sqrt(c2);
}
fn double threshold(double d) => 16.875*40*(moisture_ratio(d)-1)/(d*900);
fn double rain(double d,double wind) => 40*moisture_ratio(d)*wind*TAU/LENGTH*86400;
fn double map_duration() => LENGTH/(speed(4,RESPONSE)!! * 86400);
fn double duration() => LENGTH/speed(4,RESPONSE)!! /86400;
fn double[10] scalars()
{
    return {moisture_ratio(4),speed(0,0)!!,speed(4,0)!!,speed(4,RESPONSE)!!,threshold(4),
        rain(0,1),rain(4,1),rain(4,0.7),map_duration(),math::sqrt(speed(4,RESPONSE)!! /BETA)/1000};
}
fn void experiment(DString* rows)
{
    double[3] cases={0,0.03,RESPONSE};
    double[3] winds={0.7,1,1.2};
    for (int i=0;i<=16;i++)
    {
        double d=i/4.0;
        foreach (b : cases)
        {
            foreach (w : winds)
            {
                double a=rain(d,w);
                rows.appendf("%.5f,%.5f,%.5f,%.9f,%.9f,%.9f,%.9f\n",d,b,w,moisture_ratio(d),
                    speed(d,b)!!,a,a*a/2)!!;
            }
        }
    }
}
fn double[2] curves(double d) => {speed(d,0)!!,speed(d,RESPONSE)!!};
fn double anomaly(double x,double y,double t)
{
    double c=speed(4,RESPONSE)!!;
    return rain(4,1)*math::exp(-BETA*y*y/(2*c))*math::sin(TAU*(x-c*t)/LENGTH);
}
fn double field(double x,double y,double t) => anomaly(1000*x,1000*y,86400*t);
fn double profile(double x,double t,double b)
    => rain(4,1)*math::sin(TAU*(1000*x-t*86400*speed(4,b)!!)/LENGTH);
fn double[2] profiles(double x,double t) => {profile(x,t,0),profile(x,t,RESPONSE)};
