module kelvin;
import std::collections::object, std::encoding::json, std::io::file, std::io::path, std::io;

fn void verify_inventory(String study,String book)
{
    String manifest=read_text(study.tconcat("/verification/SHA256SUMS"));
    String[5] required={"lesson.ipynb","lesson.posim","chapter.md","Cargo.toml","Cargo.lock"};
    int count=5;
    foreach (name : required) require(manifest.count("  ".tconcat(name).tconcat("\n"))==1,name);
    foreach (line : manifest.trim().tsplit("\n"))
    {
        String[] parts=line.tsplit("  ",2);
        String file=parts[1];
        if (file=="lesson.ipynb")
        {
            require(digest((char[])canonical_saved(book))==parts[0],book);
            continue;
        }
        require(fingerprint(study.tconcat("/").tconcat(file))==parts[0],file);
    }
    String[9] dirs={"src","tests","figures","graphs","videos","claims","hypotheses","calculations","verification"};
    foreach (dir : dirs)
    {
        String prefix=study.tconcat("/").tconcat(dir);
        PathList entries=path::ls(tmem,(Path)prefix)!!;
        foreach (item : entries)
        {
            String name=(String)item;
            String rel=dir.tconcat("/").tconcat(name);
            if (name==".ipynb_checkpoints" && path::is_dir((Path)prefix.tconcat("/").tconcat(name))) continue;
            if (rel=="verification/SHA256SUMS") continue;
            count++;
            require(manifest.count("  ".tconcat(rel).tconcat("\n"))==1,rel);
        }
    }
    require(manifest.count("\n")==count,"file register size");
}
fn void write_inventory(String prefix)
{
    DString buf;
    String[18] files={"calculations/experiment.csv","calculations/field.csv","calculations/graph.csv",
        "calculations/profiles.csv","calculations/scalars.csv","claims/README.md","figures/balance.png",
        "figures/field.png","figures/geometry.png","graphs/comparison.png","graphs/profiles.png",
        "hypotheses/README.md","lesson.ipynb","lesson.posim","verification/comparisons.csv",
        "verification/transcript.txt","videos/profiles.webm","videos/wave.webm"};
    foreach (f : files) buf.appendfn("%s  %s",fingerprint(prefix.tconcat(f)),f)!!;
    save_text(prefix.tconcat("verification/SHA256SUMS"),buf.str_view());
}

// Match the sorted keys and two-space indentation of serde_json. Normalize
// only the multiline fields and the runtime metadata allowed by the lessons.
fn void indent_json(DString* buf,int depth)
{
    buf.append_char('\n');
    for (int i=0;i<depth;i++) buf.append_string("  ");
}
fn void pretty_json(DString* buf,Object* node,int depth)
{
    if (node.is_string()) { buf.append_string(quote(node.s)); return; }
    if (!node.is_map() && !node.is_array()) { buf.appendf("%s",*node)!!; return; }
    bool array=node.is_array();
    buf.append_char(array ? '[' : '{');
    if (node.len()>0)
    {
        String[] keys;
        if (!array)
        {
            keys=node.map.keys(tmem);
            for (sz i=1;i<keys.len;i++)
            {
                String key=keys[i];
                sz j=i;
                while (j && keys[j-1].compare_to(key)>0) { keys[j]=keys[j-1]; j--; }
                keys[j]=key;
            }
        }
        for (sz i=0;i<node.len();i++)
        {
            if (i) buf.append_char(',');
            indent_json(buf,depth+1);
            if (!array) buf.appendf("%s: ",quote(keys[i]))!!;
            pretty_json(buf,array ? node.get_at(i) : node.get(keys[i])!!,depth+1);
        }
        indent_json(buf,depth);
    }
    buf.append_char(array ? ']' : '}');
}
fn String canonical_saved(String file)
{
    Object* book=json::tparse(read_text(file))!!;
    Object* meta=book.get("metadata")!!;
    require(meta.get("kernelspec")!!.get_string("name")!! =="posim" && book.get_int("nbformat")!! ==4,"posim notebook");
    Object* language=meta.get("language_info")!!;
    if (language.has_key("mimetype")) language.map.remove("mimetype")!!;
    Object* cells=book.get("cells")!!;
    int n=0;
    for (sz i=0;i<cells.len();i++)
    {
        Object* cell=cells.get_at(i);
        cell.set("source",multiline(cell.get("source")!!));
        Object* info=cell.get("metadata")!!;
        if (info.has_key("execution")) info.map.remove("execution")!!;
        if (cell.get_string("cell_type")!! !="code") continue;
        require(cell.get("execution_count")!!.is_int(),"run all cells and save");
        cell.set("execution_count",++n);
        Object* outputs=cell.get("outputs")!!;
        for (sz j=0;j<outputs.len();j++)
        {
            Object* entry=outputs.get_at(j);
            require(entry.get_string("output_type")!! =="execute_result","unexpected output");
            entry.set("execution_count",n);
            Object* data=entry.get("data")!!;
            data.set("text/plain",multiline(data.get("text/plain")!!));
        }
    }
    DString buf;
    pretty_json(&buf,book,0);
    buf.append_char('\n');
    return buf.str_view();
}
