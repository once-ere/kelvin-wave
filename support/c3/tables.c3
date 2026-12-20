module kelvin;
import std::math, std::io;

// Compare labels, dimensions, row ordering and every generated number.
// The reference is read only after the corresponding row was computed.
fn void table(String name, String data, double atol, double rtol)
{
    String path = string::tformat("%s/rust/calculations/%s.csv", STUDY, name);
    String[] reference = read_text(path).trim_right().tsplit("\n");
    String[] rows = data.trim_right().tsplit("\n");
    require(reference.len == rows.len && reference[0] == rows[0], path);
    for (sz i = 1; i < rows.len; i++)
    {
        String[] a = rows[i].tsplit(",");
        String[] b = reference[i].tsplit(",");
        require(a.len == b.len, path);
        foreach (j, part : a)
        {
            if (part == b[j]) continue;
            double x = part.to_double()!!;
            double y = b[j].to_double()!!;
            if (!close_to(x,y,atol,rtol))
            {
                io::eprintfn("%s row %d field %d: %s versus %s", name, i, j, part, b[j]);
                require(false, path);
            }
        }
    }
    save_text(string::tformat("%s/build/calculations/%s.csv", PORT, name), data);
    io::printfn("%s %s: %d rows agree", STUDY, name, rows.len-1);
}

fn double axis(double start, double end, int i, int intervals)
{
    return start + (end-start)*((double)i/(double)intervals);
}

fn void compute()
{
    DString values, comparison, maps, panels, sweep;
    values.append_string("quantity,value\n");
    double[NAMES.len] v = scalars();
    require(v.len == NAMES.len, "scalar count");
    foreach (i, name : NAMES) values.appendf("%s,%.12e\n", name, v[i])!!;
    table("scalars", values.str_view(), 1e-15, 1e-12);
    sweep.appendfn("%s", EXPERIMENT)!!;
    experiment(&sweep);
    table("experiment", sweep.str_view(), EXPERIMENT_ERROR, 7e-10);
    comparison.appendfn("%s", GRAPH)!!;
    for (int i = 0; i <= 480; i++)
    {
        double x = axis(GX[0], GX[1], i, 480);
        double[2] y = curves(x);
        comparison.appendf("%.10e,%.10e,%.10e\n", x, y[0], y[1])!!;
    }
    table("graph", comparison.str_view(), 1e-12, 1e-10);
    // Sample the same pixel centres as the 832 by 328 map, retaining both boundaries.
    maps.appendfn("%s", FIELD)!!;
    for (int j=0; j<=327; j++)
    {
        if (j%8 != 0 && j != 327) continue;
        double y = axis(MY[0], MY[1], j, 327);
        for (int i=0; i<=831; i++)
        {
            if (i%8 != 0 && i != 831) continue;
            double x = axis(MX[0], MX[1], i, 831);
            maps.appendf("%.10e,%.10e,%.10e\n",x,y,field(x,y,0.0))!!;
        }
    }
    table("field", maps.str_view(), 2e-12, 1e-10);
    panels.append_string("frame,model_time,position,upper_panel,lower_panel\n");
    for (int frame=0; frame<96; frame++)
    {
        double time = duration() * (double)frame / 95.0;
        for (int i=0; i<=480; i+=10)
        {
            double x = axis(PX[0], PX[1], i, 480);
            double[2] y = profiles(x,time);
            panels.appendf("%d,%.12e,%.12e,%.12e,%.12e\n",frame,time,x,y[0],y[1])!!;
        }
    }
    table("profiles", panels.str_view(), 2e-12, 2e-12);
}
fn int main(String[] args)
{
    String action = args.len > 1 ? args[1] : "check";
    compute();
    publish(action);
    return 0;
}
