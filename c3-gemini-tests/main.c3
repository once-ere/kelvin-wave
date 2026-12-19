module kelvin;
import std::math, std::io;
// Compare successive positions, then differentiate independently of the analytic rates.
fn int main()
{
    double[6] expected={19.809088823063014,198.09088823063013,5.609097526068358,
        0.07357588823428847,0.09904544411531507,0.8646647167633873};
    double[22] r=report(true,true);
    foreach (i,val : expected) require(close_to(r[i+9],val),"Notebook 01");
    Sample p=sample(GEMINI,100000,50000,3600,true)!!;
    require(close_to(p.height,0.4207626434174402) && close_to(p.pressure,4230.873570223215),"default");
    Sample crest=sample(GEMINI,p.speed*3600,p.radius,3600,true)!!;
    require(close_to(crest.height,0.5/math::exp(1.0)),"moving crest");
    Wave[2] cases={GEMINI,NOTEBOOK};
    foreach (w : cases)
    {
        Sample s=sample(w,100000,50000,3600,true)!!;
        double a=sample(w,100000,50000,3600.05,true)!!.height;
        double b=sample(w,100000,50000,3599.95,true)!!.height;
        double u=sample(w,100001,50000,3600,true)!!.alongshore;
        double v=sample(w,99999,50000,3600,true)!!.alongshore;
        double rate=(a-b)/0.1;
        double stretch=w.depth*(u-v)/2;
        require(math::abs(rate)>1e-5 && close_to(rate,s.rise,1e-12) &&
                close_to(stretch,s.stretch,1e-12) && close_to(rate+stretch,0,1e-12) &&
                close_to(s.rise+s.stretch,0),"continuity");
        require(close_to(energy_fraction(s,s.radius)!!,expected[5]),"integrated energy");
        require(!@ok(energy_fraction(s,-1)),"negative limit");
    }
    for (int i=0;i<6;i++)
    {
        Wave w=GEMINI;
        switch (i)
        {
            case 0: w.gravity=-1;
            case 1: w.depth=0;
            case 2: w.density=double::nan;
            case 3: w.rotation=0;
            case 4: w.amplitude=-1;
            case 5: w.wavelength=0;
        }
        require(!@ok(sample(w,0,0,0)),"invalid parameter");
    }
    Wave south=GEMINI;
    south.rotation=-1e-4;
    require(!@ok(sample(south,0,0,0)) && !@ok(sample(GEMINI,0,-1,0))
        && !@ok(sample(GEMINI,double::nan,0,0)) && !@ok(sample(GEMINI,0,0,double::inf)),"invalid position");
    io::printn("PASS notebook, default, moving crest, continuity and invalid inputs");
    return 0;
}
