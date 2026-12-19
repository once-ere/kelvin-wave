module kelvin;
import std::math, std::io;
const String DIR="gemini/verification/native-50496104822/";
const String TABLE="gemini/verification/comparison.csv";
const String[3] SYSTEMS={"macos-15","ubuntu-24.04","ubuntu-26.04"};
const String[5] FILES={"notebook_01-rust.csv","notebook_01-python.csv","gemini_default-rust.csv","gemini_default-python.csv","comparison.csv"};
fn int main()
{
    String[] records=read_text(DIR.tconcat("files.csv")).trim().tsplit("\n");
    require(records.len==16,"file register length");
    foreach (machine : SYSTEMS)
    {
        foreach (file : FILES)
        {
            int matches=0;
            foreach (i,row : records)
            {
                if (!i) continue;
                String[] cols=row.tsplit(",");
                if (cols[0]!=machine || cols[2]!=file) continue;
                matches++;
                require(fingerprint(file=="comparison.csv" ? TABLE : DIR.tconcat(file))==cols[4],file);
            }
            require(matches==1,"incomplete or repeated register entry");
        }
    }
    String[] comparison=read_text(TABLE).trim().tsplit("\n");
    require(comparison.len==27,"26 comparisons required");
    DString evidence;
    evidence.append_string("case,quantity,reference\n");
    for (int i=0;i<4;i++)
    {
        String[] data=read_text(DIR.tconcat(FILES[i])).trim().tsplit("\n");
        String name=i<2 ? "notebook_01" : "gemini_default";
        require(data.len==23,"22 entries");
        double[22] parameters=report(i<2,false);
        Decimal[13] expected=reference(i<2);
        foreach (j,key : KEYS)
        {
            String[] pair=data[j+1].tsplit(",");
            require(pair[0]==key,key);
            double x=pair[1].to_double()!!;
            if (j<9) { require(x==parameters[j],key); continue; }
            int n=0;
            foreach (k,row : comparison)
            {
                if (!k) continue;
                String[] t=row.tsplit(",");
                if (t[0]!=name || t[2]!=key) continue;
                n++;
                double y=approximate(expected[j-9]);
                require(x==t[4+i%2].to_double()!! && close_to(x,y) && close_to(t[3].to_double()!!,y),key);
                if (i%2==0) evidence.appendfn("%s,%s,%s",name,key,decimal_text(expected[j-9]))!!;
            }
            require(n==1,key);
        }
        io::printfn("PASS %s (9 inputs, 13 quantities)",FILES[i]);
    }
    save_text("gemini/verification/c3-native-50496104822-review/build/reference.csv",evidence.str_view());
    return 0;
}
