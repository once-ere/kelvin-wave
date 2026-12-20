module kelvin;
import std::math, std::io;
import std::io::file, std::collections::object, std::io::path, std::os::env;
const String LAB="01-shallow-water";
const String HERE="c3-gemini-verify/build/";
const String[9] PARAMS={"gravity","depth","rotation","amplitude","wavelength","density","eastward","offshore","elapsed"};
const int[13] LINES={7,8,9,12,13,14,19,20,21,22,23,24,25};

fn double[22] parse_report(String table)
{
    String[] rows=table.trim().tsplit("\n");
    require(rows.len==23 && rows[0]=="quantity,value","calculator schema");
    double[22] result;
    bool[22] found;
    foreach (i,row : rows)
    {
        if (!i) continue;
        String[] pair=row.tsplit(",");
        require(pair.len==2,"calculator values");
        foreach (j,key : KEYS)
        {
            if (pair[0]!=key) continue;
            require(!found[j],"duplicate key");
            found[j]=true;
            result[j]=pair[1].to_double()!!;
        }
    }
    foreach (flag : found) require(flag,"missing value");
    return result;
}
fn void compare_case(bool lesson,String original,String saved,DString* csv)
{
    String name=lesson ? "notebook_01" : "gemini_default";
    String script=original;
    if (!lesson)
    {
        String[3] before={"let depth = 40\n","let amplitude = 0.20\n","let wavelength = 400000\n"};
        String[3] after={"let depth = 100\n","let amplitude = 0.5\n","let wavelength = 500000\n"};
        foreach (i,s : before)
        {
            require(script.count(s)==1,"input definition");
            script=script.treplace(s,after[i]);
        }
    }
    script=script.tconcat(read_text("gemini/verification/observation.posim"));
    String[] cargo={"cargo","run","--manifest-path","gemini/coastal_kelvin_wave/Cargo.toml","--quiet","--release","--locked","--","--csv","--notebook-01"};
    String[] py={python(),"-B","gemini/kelvin_wave_calculator.py","--csv","--notebook-01"};
    double[22] rust=parse_report(capture(cargo[:cargo.len-(lesson ? 0 : 1)]));
    double[22] python_values=parse_report(capture(py[:py.len-(lesson ? 0 : 1)]));
    foreach (i,param : PARAMS)
    {
        String key=string::tformat("let %s = ",param);
        require(script.count(key)==1,"input count");
        double value=script.tsplit(key,2)[1].tsplit("\n",2)[0].to_double()!!;
        require(rust[i]==value && python_values[i]==value,key);
    }
    String input=HERE.tconcat("comparison.posim");
    save_text(input,script);
    String text=replies(capture({engine(),"--script",absolute(input)}));
    String[] lines=text.trim().tsplit("\n");
    require(lines.len==25 && (!lesson || text.starts_with(saved)),"saved answer or reply count");
    foreach (j,n : LINES)
    {
        sz i=j+9;
        double ref=lines[n-1].to_double()!!;
        double a=math::abs(rust[i]-ref);
        double b=math::abs(python_values[i]-ref);
        double c=math::abs(rust[i]-python_values[i]);
        double eps=1e-15+1e-12*math::abs(ref);
        require(a<=eps && b<=eps && c<=eps,KEYS[i]);
        csv.appendf("%s,%s,%s,%.17e,%.17e,%.17e,%.17e,%.17e,%.17e,%.17e\n",name,
            lesson && n<=14 ? "notebook" : "supplement",KEYS[i],ref,rust[i],python_values[i],a,b,c,eps)!!;
    }
    io::printfn("PASS %s: 9 identical inputs and 13 quantities",name);
}
fn int main(String[] args)
{
    String dest="";
    if (args.len==2 && args[1]=="--write") { dest="gemini/verification/comparison.csv"; }
    else if (args.len==3 && args[1]=="--output") { dest=args[2]; require(!file::exists(dest),"output exists"); }
    else { require(args.len==1,"choose --write or --output FILE"); }
    Object* cells=checked_book(source_book(LAB));
    DString script,saved,table;
    for (sz i=0;i<cells.len();i++)
    {
        Object* cell=cells.get_at(i);
        if (cell.get_string("cell_type")!! !="code") continue;
        script.appendfn("%s",multiline(cell.get("source")!!).trim())!!;
        Object* values=cell.get("outputs")!!;
        for (sz j=0;j<values.len();j++) saved.appendfn("%s",multiline(values.get_at(j).get("data")!!.get("text/plain")!!))!!;
    }
    require(script.str_view()==read_text("01-shallow-water/rust/lesson.posim") && saved.str_view().count("\n")==14,"Notebook 01");
    table.append_string("case,source,quantity,reference,rust,python,abs_rust_reference,abs_python_reference,abs_rust_python,limit\n");
    compare_case(true,script.str_view(),saved.str_view(),&table);
    compare_case(false,script.str_view(),saved.str_view(),&table);
    if (dest.len) save_text(dest,table.str_view());
    return 0;
}
