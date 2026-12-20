module kelvin;
import std::os::process, std::os::env, std::io::file, std::io::path, std::io;
import std::hash::sha256, std::encoding::hex, std::encoding::json, std::collections::object;

// Pass a vector of arguments directly. Never interpret a notebook as a shell command.
fn String capture(String[] command,bool combine=false)
{
    Process child=process::spawn(command,SpawnOptions.INHERIT_ENV|(combine ? SpawnOptions.STDERR_TO_STDOUT : (SpawnOptions)0),
        {},process::INHERIT,process::CAPTURE,process::INHERIT)!!;
    defer (void)child.destroy();
    char[16384] block;
    DString result;
    while (true)
    {
        sz n=child.read_stdout(&block[0],block.len) ?? 0;
        if (n<=0) break;
        result.append_bytes(block[:n]);
    }
    require(child.join()!! ==0,command[0]);
    return result.str_view().treplace("\r\n","\n");
}
fn int run(String[] command)
{
    return process::run(command,SpawnOptions.INHERIT_ENV|SpawnOptions.INHERIT_STDIO)!!;
}
fn String digest(char[] bytes)
{
    char[32] value=sha256::hash(bytes);
    return hex::tencode(value[..]).to_lower_tcopy();
}
fn String fingerprint(String path)
{
    return digest(file::load_temp(path)!!);
}
fn String quote(String s)
{
    return string::tformat("\"%s\"",s.treplace("\\","\\\\").treplace("\"","\\\"")
        .treplace("\n","\\n").treplace("\r","\\r").treplace("\t","\\t"));
}
fn String multiline(Object* obj)
{
    if (obj.is_string()) return obj.s;
    require(obj.is_array(),"expected notebook lines");
    DString s;
    for (sz i=0;i<obj.len();i++) s.append_string(obj.get_string_at(i)!!);
    return s.str_view();
}
fn String absolute(String rel) @feat(WIN32) => ((String)path::tcwd()!!).tconcat("\\").tconcat(rel.treplace("/","\\"));
fn String python() @feat(WIN32) => absolute(".venv/Scripts/python.exe");
fn String engine() @feat(WIN32) => absolute(".upstream/target/release/posim.exe");
fn String absolute(String rel) @feat(POSIX) => ((String)path::tcwd()!!).tconcat("/").tconcat(rel);
fn String python() @feat(POSIX) => absolute(".venv/bin/python3");
fn String engine() @feat(POSIX) => absolute(".upstream/target/release/posim");
fn String source_book(String study)
{
    // An optional clean Git copy permits testing without modifying a student's notebook.
    String folder=env::tget_var("KELVIN_REFERENCE") ?? ".";
    return string::tformat("%s/%s/rust/lesson.ipynb",folder,study);
}
fn Object* checked_book(String file)
{
    Object* book=json::tparse(read_text(file))!!;
    require(book.get_int("nbformat")!! ==4 &&
        book.get("metadata")!!.get("kernelspec")!!.get_string("name")!! =="posim","select the posim kernel");
    return book.get("cells")!!;
}
fn String replies(String log)
{
    require(!log.contains("Err["),"calculator error");
    DString result;
    int n=0;
    foreach (line : log.tsplit("\n"))
    {
        if (!line.starts_with("Out[")) continue;
        String prefix=string::tformat("Out[%d]= ",++n);
        require(line.starts_with(prefix),"reply order");
        result.appendfn("%s",line[prefix.len..])!!;
    }
    require(n>0,"calculator returned no results");
    return result.str_view();
}
fn void copy_file(String from,String to)
{
    file::save(to,file::load_temp(from)!!)!!;
}
