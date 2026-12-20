module kelvin;
import std::math, std::io;

const String STUDY = "04-equatorial-topology";
const String PORT = "04-equatorial-topology/c3";
const String EXPERIMENT = "polar_intervals,azimuth_intervals,uniform_mesh,warped_mesh_with_phase_change";
const String GRAPH = "Eastward wavenumber (scaled),Kelvin,Yanai, positive frequency";
const String FIELD = "Eastward distance (scaled),Northward distance (scaled),Relative height";
const String[9] NAMES = {"positive_frequency","north_to_equator_flux","full_charge","kelvin_frequency","yanai_frequency","yanai_group_speed","kelvin_crossing","yanai_crossing","amplitude_at_unit_latitude"};
const double[2] GX = {-4,4};
const double[2] MX = {0,8};
const double[2] MY = {-4,4};
const double[2] PX = {-6,6};
const double[2] GY = {-5,5};
const double[2] PY = {-1.2,1.2};
const double LIMIT = 1;
const double EXPERIMENT_ERROR = 2e-12;

// Each pair stores real and imaginary parts. A mode has three components.
struct State { double[2][3] z; }
fn double[2] multiply(double[2] a,double[2] b)
    => {a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]};
fn State mode(double theta,double phi,double phase)
{
    double x=math::cos(phi);
    double y=math::sin(phi);
    double r=math::cos(theta);
    double[2] factor={math::cos(phase)*math::sqrt(0.5), math::sin(phase)*math::sqrt(0.5)};
    State a;
    a.z[0]=multiply({x,r*y},factor);
    a.z[1]=multiply({y,-r*x},factor);
    a.z[2]=multiply({math::sin(theta),0},factor);
    return a;
}
fn State vertex(int j,int k,int n,double warp,double twist)
{
    double t=TAU/2*j/n;
    double p=TAU/2*k/n;
    return mode(t+warp*math::sin(t),p,twist*math::sin(2*p+3*t));
}
fn double[2] overlap(State a, State b)
{
    double[2] sum;
    for (int i=0;i<3;i++)
    {
        double[2] z=multiply({a.z[i][0],-a.z[i][1]},b.z[i]);
        sum[0]+=z[0];
        sum[1]+=z[1];
    }
    return sum;
}
fn double chern(int n,double warp,double twist)
{
    require(n>=4 && math::abs(warp)<1,"invalid spherical mesh");
    double total=0;
    for (int j=0;j<n;j++)
    {
        for (int k=0;k<2*n;k++)
        {
            State[4] corners = {vertex(j,k,n,warp,twist),vertex(j+1,k,n,warp,twist),
                vertex(j+1,k+1,n,warp,twist),vertex(j,k+1,n,warp,twist)};
            double[2] product={1,0};
            for (int i=0;i<4;i++) product=multiply(product,overlap(corners[i],corners[(i+1)%4]));
            require(math::hypot(product[0],product[1])>1e-10,"degenerate overlaps");
            total-=math::atan2(product[1],product[0]);
        }
    }
    return total/TAU;
}
fn double yanai(double k) => 0.5*(k+math::sqrt(k*k+4));
fn double[9] scalars()
{
    return {math::sqrt(3.0),1,chern(24,0,0),1,yanai(1),yanai(1)/math::sqrt(5.0),0.5,-1.5,math::exp(-0.5)};
}
fn void experiment(DString* rows)
{
    for (int n=6;n<=96;n*=2)
    {
        rows.appendf("%d,%d,%.14f,%.14f\n",n,2*n,chern(n,0,0),chern(n,0.35,7))!!;
    }
}
fn double[2] curves(double x) => {x,yanai(x)};
fn double field(double x,double y,double t) => math::exp(-0.5*y*y)*math::cos(TAU*(x-t)/4);
fn double map_duration() => 4;
fn double duration() => TAU/0.5;
fn double[2] profiles(double x,double t) => {math::cos(0.5*(x-t)),math::cos(-1.5*x-yanai(-1.5)*t)};
