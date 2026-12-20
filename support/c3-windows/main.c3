module kelvin;
import std::math, std::io;
import std::os::env, std::io::path, std::time;
const String[6] STUDIES={"01-shallow-water","02-baroclinic-ocean","03-rotating-channel","04-equatorial-topology","05-warming-climate","06-fjords-lakes"};
const String PIN="266393f94aeae2f2bdc30c1062e0d3b69052a5ae";
const String TARGET="x86_64-pc-windows-msvc";

fn String configuration(String input)
{
    String escaped=input.treplace("&","&amp;").treplace("<","&lt;").treplace(">","&gt;");
    String mapping=string::tformat("  <MappedFolders>\n    <MappedFolder>\n      <HostFolder>%s</HostFolder>\n      <SandboxFolder>C:\\Input</SandboxFolder>\n      <ReadOnly>true</ReadOnly>\n    </MappedFolder>\n  </MappedFolders>\n</Configuration>",escaped);
    return read_text("support/windows/Kelvin.wsb").treplace("</Configuration>",mapping);
}
fn void shell_check(String dir,String[] cmd)
{
    String old=(String)path::tcwd()!!;
    path::chdir(dir)!!;
    defer path::chdir(old)!!;
    require(run(cmd)==0,cmd[0]);
}
// Cargo builds only the seven payload programs requested by the packager.
// The static runtime permits execution in a new guest without a redistributable.
fn void payload(String dir,String name,String dest)
{
    String flags=name=="posim" ? "-Ctarget-feature=+crt-static,+fma" : "-Ctarget-feature=+crt-static";
    require(env::set_var("CARGO_ENCODED_RUSTFLAGS",flags) &&
        env::set_var("CARGO_TARGET_DIR",dir.tconcat("/target")),"Cargo variables");
    shell_check(dir,{"cargo","build","--release","--locked","--target",TARGET,"--bin",name});
    String exe=name.tconcat(".exe");
    String release=dest.tconcat("/target/release/");
    (void)path::mkdir(release,true)!!;
    copy_file(string::tformat("%s/target/%s/release/%s",dir,TARGET,exe),release.tconcat(exe));
    if (name!="posim") shell_check(dest,{release.tconcat(exe),"check"});
}
fn int main(String[] args)
{
    String xml=configuration("D:\\R&D\\input");
    require(xml.contains("<HostFolder>D:\\R&amp;D\\input</HostFolder>") &&
        xml.count("<MappedFolder>")==1 && xml.contains("<ReadOnly>true</ReadOnly>") &&
        xml.contains("<VGpu>Disable</VGpu>") && !xml.contains("<LogonCommand>"),"mapping");
    foreach (s : STUDIES) require(read_text(s.tconcat("/rust/Cargo.toml")).contains(string::tformat("name = \"%s\"",s[3..])),s);
    if (args.len==2 && args[1]=="--test") { io::printn("PASS mapping and six binary names"); return 0; }
    require(args.len==1 || args.len==3,"expected two absolute checkout paths");
    String repo=args.len==1 ? (String)path::tcwd()!! : args[1];
    String adapter=args.len==1 ? absolute(".upstream") : args[2];
    require(capture({"git","-C",adapter,"rev-parse","HEAD"}).trim()==PIN,"engine revision");
    require(run({"git","-C",repo,"diff","--quiet","HEAD"})==0 &&
        run({"git","-C",adapter,"diff","--quiet","HEAD"})==0,"use clean sources");
    String dest=absolute(string::tformat("support/c3-windows/build/sandbox-%d",(long)time::now()/1000));
    require(path::mkdir(dest)!!,"package exists");
    String input=dest.tconcat("\\input");
    String pkg=input.tconcat("\\kelvin-wave");
    (void)path::mkdir(pkg,true)!!;
    String tar=dest.tconcat("\\lessons.tar");
    require(run({"git","-C",repo,"archive","-o",tar,"HEAD","LICENSE",STUDIES[0].tconcat("/rust"),STUDIES[1].tconcat("/rust"),STUDIES[2].tconcat("/rust"),STUDIES[3].tconcat("/rust"),STUDIES[4].tconcat("/rust"),STUDIES[5].tconcat("/rust")})==0,"archive");
    require(run({"tar","-xf",tar,"-C",pkg})==0,"unpack");
    String dst=pkg.tconcat("\\.upstream");
    (void)path::mkdir(dst,true)!!;
    // Extract just the adapter. Never expose the host environment or Git metadata.
    String archive=dest.tconcat("\\adapter.tar");
    require(run({"git","-C",adapter,"archive","-o",archive,"HEAD","LICENSE","jupyter/kernelspec/kernel.json",
        "jupyter/posim_kernel/__init__.py","jupyter/posim_kernel/__main__.py","jupyter/posim_kernel/kernel.py"})==0,"adapter");
    require(run({"tar","-xf",archive,"-C",dst})==0,"extract adapter");
    payload(adapter,"posim",dst);
    foreach (s : STUDIES) payload(repo.tconcat("\\").tconcat(s).tconcat("\\rust"),s[3..],pkg.tconcat("\\").tconcat(s).tconcat("\\rust"));
    save_text(dest.tconcat("\\Lessons.wsb"),configuration(input));
    io::printfn("Open %s\\Lessons.wsb",dest);
    return 0;
}
