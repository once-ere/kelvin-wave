module kelvin;
import std::math, std::io;
excuse { INVALID_FLOW }
// Input pairs contain seconds and discharge in cubic metres per second.
fn double? excess(double[2][] samples,double limit)
{
    if (samples.len<2 || !math::is_finite(limit)) return INVALID_FLOW~;
    double total=0;
    for (sz i=1;i<samples.len;i++)
    {
        double dt=samples[i][0]-samples[i-1][0];
        double a=samples[i-1][1]-limit;
        double b=samples[i][1]-limit;
        if (dt<=0 || !math::is_finite(dt) || !math::is_finite(a) || !math::is_finite(b)) return INVALID_FLOW~;
        double high=a>b ? a : b;
        double low=a<b ? a : b;
        // A crossing leaves just a triangle above the horizontal threshold.
        if (high<=0) continue;
        total+=low>=0 ? dt*(0.5*a+0.5*b) : dt*(1.0/(1.0-low/high))*(0.5*high);
    }
    if (!math::is_finite(total)) return INVALID_FLOW~;
    return total;
}
fn int main()
{
    double[2][4] s={{0,0},{3,4},{8,2},{10,0}};
    double volume=excess(s[..],2)!!;
    require(volume==6.5 && excess(s[..],0)!! ==23 && excess(s[..],4)!! ==0,"uneven samples");
    require(excess({{0,1},{4,5}},2)!! ==4.5 && excess({{0,5},{4,1}},2)!! ==4.5,"crossing");
    require(!@ok(excess({},0)) && !@ok(excess({{2,1},{2,2}},1)) && !@ok(excess({{2,1},{1,2}},1))
        && !@ok(excess({{0,1},{1,double::nan}},0)) && !@ok(excess(s[..],double::inf)),"invalid data");
    io::printfn("pulse: %.2f cubic metres above the limit",volume);
    return 0;
}
