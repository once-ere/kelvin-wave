module kelvin;
import std::math, std::io, std::io::file, std::io::path, std::os::env, std::collections::object, std::encoding::json;

struct Cell { bool code; String source; }
struct Lesson { Cell[128] cells; int count; }

// The reference data and drawings belong to the sibling Rust project.
fn String reference_dir() => STUDY.tconcat("/rust");
fn String source(String rel) => string::tformat("%s/rust/%s",STUDY,rel);
fn String output(String rel) => string::tformat("%s/build/%s",PORT,rel);

fn void add_cell(Lesson* lesson,bool code,String text)
{
    if (!text.trim().len) return;
    lesson.cells[lesson.count++]={code,text.trim()};
}
fn void markdown(Lesson* lesson,String part)
{
    foreach (i,s : part.tsplit("\n## ")) add_cell(lesson,false,i==0 ? s : "## ".tconcat(s));
}
fn Lesson parse_chapter(String text)
{
    Lesson lesson;
    add_cell(&lesson,false,read_text("support/start.md").treplace("@project@",STUDY));
    foreach (i,part : text.tsplit("```posim\n"))
    {
        if (!i) { markdown(&lesson,part); continue; }
        String[] pair=part.tsplit("\n```",2);
        require(pair.len==2,"unterminated calculator block");
        add_cell(&lesson,true,pair[0]);
        markdown(&lesson,pair[1]);
    }
    return lesson;
}
fn String make_book(Lesson* lesson)
{
    DString body;
    body.append_string("{\"nbformat\":4,\"nbformat_minor\":5,\"metadata\":{\"kernelspec\":{\"name\":\"posim\",\"language\":\"posim\",\"display_name\":\"posim (physical_object)\"},\"language_info\":{\"name\":\"posim\",\"file_extension\":\".posim\"},\"posim\":{\"pairs_with\":\"lesson.posim\"}},\"cells\":[");
    for (int i=0;i<lesson.count;i++)
    {
        Cell cell=lesson.cells[i];
        if (i>0) body.append_char(',');
        body.appendf("{\"id\":\"cell-%02d\",\"metadata\":{},\"cell_type\":\"%s\",\"source\":%s%s}",
            i+1,cell.code ? "code":"markdown",quote(cell.source),
            cell.code ? ",\"execution_count\":null,\"outputs\":[]" : "")!!;
    }
    body.append_string("]}\n");
    return body.str_view();
}
fn void check_book(String name,Lesson* lesson,String responses)
{
    Object* cells=checked_book(name);
    require(cells.len()==lesson.count,"notebook cell count");
    DString saved;
    for (int i=0;i<lesson.count;i++)
    {
        Object* cell=cells.get_at(i);
        require(multiline(cell.get("source")!!)==lesson.cells[i].source,"changed notebook source");
        require(cell.get_string("cell_type")!! == (lesson.cells[i].code ? "code" : "markdown"),"cell type");
        if (!lesson.cells[i].code) continue;
        int count=cell.get_int("execution_count")!!;
        require(count>0,"missing execution number");
        Object* results=cell.get("outputs")!!;
        for (sz j=0;j<results.len();j++)
        {
            Object* reply=results.get_at(j);
            require(reply.get_string("output_type")!! =="execute_result","kernel error");
            saved.appendfn("%s",multiline(reply.get("data")!!.get("text/plain")!!))!!;
        }
    }
    require(saved.str_view()==responses,"notebook differs from script");
}
fn void setup_kernel()
{
    Object* spec=json::tparse(read_text(".upstream/jupyter/kernelspec/kernel.json"))!!;
    Object* v=spec.get("argv")!!;
    require(v.get_string_at(1)!! =="-m" && v.get_string_at(2)!! =="posim_kernel","unexpected kernel");
    String local=absolute(output("jupyter"));
    (void)path::mkdir(output("jupyter/kernels/posim"),true)!!;
    (void)path::mkdir(output("jupyter/workspaces"),true)!!;
    copy_file("support/c3/kernel.json",output("jupyter/kernels/posim/kernel.json"));
    String bin = $feat(WIN32) ? ".venv/Scripts" : ".venv/bin";
    String separator = $feat(WIN32) ? ";" : ":";
    require(env::set_var("POSIM_BIN",engine()) && env::set_var("PYTHONUTF8","1")
        && env::set_var("PATH",absolute(bin).tconcat(separator).tconcat(env::tget_var("PATH")!!))
        && env::set_var("JUPYTER_PATH",local) && env::set_var("PYTHONPATH",absolute(".upstream/jupyter"))
        && env::set_var("JUPYTER_RUNTIME_DIR",absolute(output("jupyter/runtime")))
        && env::set_var("IPYTHONDIR",absolute(output("jupyter/ipython"))),"environment");
}
fn void fresh(Lesson* lesson,String responses)
{
    setup_kernel();
    save_text(output("input.ipynb"),make_book(lesson));
    String log=capture({python(),"-m","nbconvert","--to","notebook","--execute","--output","fresh.ipynb",
        "--ExecutePreprocessor.timeout=90","--ExecutePreprocessor.record_timing=False",absolute(output("input.ipynb"))},true);
    require(!log.contains("Assertion failed:") && !log.contains("Fatal Python error:") &&
        !log.contains("Windows fatal exception:") && !log.contains("Exception ignored in atexit callback"),"kernel shutdown");
    check_book(output("fresh.ipynb"),lesson,responses);
}
fn void records(String chapter)
{
    String[2] headings={"Claims","Hypothesis"};
    String[2] names={"claims/README.md","hypotheses/README.md"};
    foreach (j,title : headings)
    {
        String part=chapter.tsplit(string::tformat("## %s\n",title),2)[1].tsplit("\n## ",2)[0];
        String text=string::tformat("# %s\n\n%s\n",title,part.trim());
        // These extracts live one directory below the notebook.
        text=text.treplace("](calculations/","](../calculations/").treplace("](verification/","](../verification/");
        require(text==read_text(source(names[j])),names[j]);
        save_text(output(names[j]),text);
    }
}
fn void compare_replies(String responses)
{
    double[NAMES.len] v=scalars();
    DString csv;
    csv.append_string("quantity,posim,c3,absolute_difference\n");
    int j=0;
    foreach (line : responses.trim().tsplit("\n"))
    {
        if (try value=line.to_double())
        {
            require(j<v.len && close_to(value,v[j],1e-15,1e-10),"independent scalar comparison");
            csv.appendf("%s,%.12e,%.12e,%.4e\n",NAMES[j],value,v[j],math::abs(value-v[j]))!!;
            j++;
        }
    }
    require(j==v.len,"wrong number of numerical results");
    save_text(output("verification/comparisons.csv"),csv.str_view());
}
const String[7] MEDIA={"figures/geometry.png","figures/balance.png","figures/field.png",
    "graphs/comparison.png","graphs/profiles.png","videos/wave.webm","videos/profiles.webm"};

fn void publish(String action)
{
    if (action=="tables") return;
    if (action=="diagrams") { diagrams(); return; }
    if (action=="media-built") { audit_media(output("").trim_right("/")); return; }
    // A Wolfram publication from another computer retains its own graphs
    // and movies. Check them against this lesson's C3 equations in place.
    if (action=="media-wolfram")
    {
        audit_media(string::tformat("%s/wolframscript/build", STUDY));
        return;
    }
    if (action=="media") { audit_media(reference_dir()); return; }
    require(action=="check" || action=="execute" || action=="lab" || action=="build","unknown action");
    String chapter=read_text(source("chapter.md"));
    if (action!="build") verify_inventory(reference_dir(),source_book(STUDY));
    Lesson lesson=parse_chapter(chapter);
    DString script;
    for (int i=0;i<lesson.count;i++) if (lesson.cells[i].code) script.appendfn("%s",lesson.cells[i].source)!!;
    require(script.str_view()==read_text(source("lesson.posim")),"script source");
    save_text(output("lesson.posim"),script.str_view());
    records(chapter);
    String transcript=capture({engine(),"--script",absolute(output("lesson.posim"))});
    require(transcript==read_text(source("verification/transcript.txt")),"script transcript");
    save_text(output("verification/transcript.txt"),transcript);
    String responses=replies(transcript);
    compare_replies(responses);
    if (action!="build") check_book(source_book(STUDY),&lesson,responses);
    if (action=="execute" || action=="build") fresh(&lesson,responses);
    if (action=="build")
    {
        save_text(output("lesson.ipynb"),canonical_saved(output("fresh.ipynb")));
        diagrams();
        render_media();
        write_inventory(output(""));
    }
    if (action=="lab")
    {
        setup_kernel();
        if (!file::exists(output("lesson.ipynb"))) copy_file(PORT.tconcat("/lesson.ipynb"),output("lesson.ipynb"));
        foreach (f : MEDIA) if (!file::exists(output(f))) copy_file(string::tformat("%s/%s",PORT,f),output(f));
        require(run({python(),"-m","jupyterlab","--LabApp.workspaces_dir=".tconcat(absolute(output("jupyter/workspaces"))),
            "--ServerApp.root_dir=".tconcat(absolute(output("").trim_right("/"))),absolute(output("lesson.ipynb"))})==0,"Lab");
    }
    io::printfn("PASS %s: %d replies, %d comparisons",STUDY,responses.count("\n"),NAMES.len);
}
