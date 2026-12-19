module kelvin;
import std::math, std::io;

const String STUDY = "06-fjords-lakes";
const String PORT = "c3-06-fjords-lakes";
const String EXPERIMENT = "basin,x_m,fraction,flux_ratio,energy_J_m2,loss_W_m2,force_N_m2,current_m_s,dissipation_W_kg,diffusivity_m2_s";
const String GRAPH = "Distance along the shore (km),Fjord,Lake";
const String FIELD = "Distance from the mouth (km),Offshore distance (km),Interface depression (m)";
const String[16] NAMES = {"fjord_speed_m_s","lake_speed_m_s","fjord_radius_km","lake_radius_km","fjord_energy_J_m2","lake_energy_J_m2","fjord_loss_W_m2","lake_loss_W_m2","fjord_current_mm_s","lake_current_mm_s","fjord_dissipation_W_kg","lake_dissipation_W_kg","fjord_diffusivity_m2_s","lake_diffusivity_m2_s","fjord_lost_fraction","lake_lost_fraction"};
const double[2] GX = {0,40};
const double[2] MX = {0,40};
const double[2] MY = {0,8};
const double[2] PX = {0,40};
const double[2] GY = {0,8};
const double[2] PY = {-1.2,1.2};
const double LIMIT = 1.5;
const double EXPERIMENT_ERROR = 1e-14;

struct Basin
{
    String name;
    double upper, lower, reduced, rotation, density, amplitude, decay, thickness;
}
const Basin FJORD = {"fjord",20,180,0.02,0.00012,1025,1.5,40000,8};
const Basin LAKE = {"lake",10,40,0.01,0.0001,1000,0.6,60000,4};
struct Budget { double energy, loss, force, mean, dissipation, diffusivity; }
fn double speed(Basin b) => math::sqrt(b.reduced*b.upper*b.lower/(b.upper+b.lower));
fn double radius(Basin b) => speed(b)/b.rotation;
fn double envelope(Basin b,double x,double y)
    => b.amplitude*math::exp(-x/b.decay-y/radius(b));
// Subtract work on the current before dividing the remaining power
// between irreversible mixing and dissipation.
fn Budget budget(Basin b,double x,double y=0.0,double fraction=0.5,double ratio=0.2)
{
    require(fraction>=0 && fraction<=1 && ratio>=0,"invalid partition");
    double mass=b.density*b.thickness;
    Budget v;
    v.energy=0.5*b.density*b.reduced*square(envelope(b,x,y));
    v.loss=2*speed(b)*v.energy/b.decay;
    v.force=fraction*v.loss/speed(b);
    v.mean=v.force*86400/mass;
    double remaining=v.loss-v.force*v.mean;
    require(remaining>=0 && v.mean<0.1*speed(b),"weak-current assumption failed");
    v.dissipation=remaining/(mass*(1+ratio));
    v.diffusivity=ratio*v.dissipation/(b.reduced/b.thickness);
    return v;
}
fn double[16] scalars()
{
    Budget a=budget(FJORD,0);
    Budget b=budget(LAKE,0);
    return {speed(FJORD),speed(LAKE),radius(FJORD)/1000,radius(LAKE)/1000,a.energy,b.energy,a.loss,b.loss,
        a.mean*1000,b.mean*1000,a.dissipation,b.dissipation,a.diffusivity,b.diffusivity,
        1-math::exp(-80000/FJORD.decay),1-math::exp(-80000/LAKE.decay)};
}
fn void experiment(DString* rows)
{
    Basin[2] basins={FJORD,LAKE};
    double[3] fractions={0,0.5,1};
    double[2] ratios={0.05,0.2};
    foreach (b : basins)
    {
        for (int x=0;x<=40000;x+=1000)
        {
            foreach (f : fractions)
            {
                foreach (r : ratios)
                {
                    Budget v=budget(b,x,0,f,r);
                    rows.appendf("%s,%d,%.1f,%.2f,%.9e,%.9e,%.9e,%.9e,%.9e,%.9e\n",
                        b.name,x,f,r,v.energy,v.loss,v.force,v.mean,v.dissipation,v.diffusivity)!!;
                }
            }
        }
    }
}
fn double[2] curves(double x) => {1000*budget(FJORD,1000*x).mean,1000*budget(LAKE,1000*x).mean};
fn double field(double x,double y,double t)
    => envelope(FJORD,1000*x,1000*y)*math::cos(TAU*(1000*x/speed(FJORD)-3600*t)/43200);
fn double map_duration() => 12;
fn double duration() => 12;
fn double relative(Basin b,double x,double t,double period)
    => envelope(b,1000*x,0)/b.amplitude*math::cos(TAU*(1000*x/speed(b)-3600*t)/period);
fn double[2] profiles(double x,double t)
    => {relative(FJORD,x,t,43200),relative(LAKE,x,t,40000/speed(LAKE))};
