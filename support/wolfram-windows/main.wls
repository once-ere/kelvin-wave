(* Run with wolframscript -script. Resolve files from this script, independent of the caller's directory. *)
port = DirectoryName[ExpandFileName[$InputFileName]];
root = ExpandFileName[FileNameJoin[{port,"../../"}]];
args = Rest[$ScriptCommandLine];
Get[FileNameJoin[{root, "support/wolframscript", "Common.wl"}]];
Get[path["support/wolframscript","Runtime.wl"]];
studies={"01-shallow-water","02-baroclinic-ocean","03-rotating-channel","04-equatorial-topology","05-warming-climate","06-fjords-lakes"};
pin="266393f94aeae2f2bdc30c1062e0d3b69052a5ae";
target="x86_64-pc-windows-msvc";
configuration[input_]:=StringReplace[read[path["support","windows","Kelvin.wsb"]],"</Configuration>"->
 "  <MappedFolders>\n    <MappedFolder>\n      <HostFolder>"<>
 StringReplace[input,{"&"->"&amp;","<"->"&lt;",">"->"&gt;"}]<>
 "</HostFolder>\n      <SandboxFolder>C:\\Input</SandboxFolder>\n      <ReadOnly>true</ReadOnly>\n    </MappedFolder>\n  </MappedFolders>\n</Configuration>"];
xml=configuration["D:\\R&D\\input"];
need[StringContainsQ[xml,"<HostFolder>D:\\R&amp;D\\input</HostFolder>"]&&StringCount[xml,"<MappedFolder>"]===1&&
 StringContainsQ[xml,"<ReadOnly>true</ReadOnly>"]&&StringContainsQ[xml,"<VGpu>Disable</VGpu>"]&&
 !StringContainsQ[xml,"<LogonCommand>"],"mapping"];
Do[need[StringContainsQ[read[path[s,"rust","Cargo.toml"]],"name = \""<>StringDrop[s,3]<>"\""],s],{s,studies}];
If[args==={"--test"},Print["PASS mapping and six binary names"];Exit[0]];
need[MemberQ[{0,2},Length[args]],"expected two absolute checkout paths"];
{repo,adapter}=If[args==={},{root,path[".upstream"]},args];
need[StringTrim[call[{"git","rev-parse","HEAD"},adapter]]===pin,"engine revision"];
Do[call[{"git","diff","--quiet","HEAD"},d],{d,{repo,adapter}}];
dest=FileNameJoin[{out,"sandbox-"<>ToString[Round[1000 (AbsoluteTime[]-2208988800)]]}];
need[StringQ[CreateDirectory[dest]],"collision"];
input=FileNameJoin[{dest,"input"}];pkg=FileNameJoin[{input,"kelvin-wave"}];
dst=FileNameJoin[{pkg,".upstream"}];
extract[checkout_,label_,files_,to_]:=Module[{archive=FileNameJoin[{dest,label<>".tar"}]},
 dir[to];call[Join[{"git","archive","-o",archive,"HEAD"},files],checkout];
 call[{"tar","-xf",archive,"-C",to}]];
extract[repo,"lessons",Prepend[(#<>"/rust")& /@ studies,"LICENSE"],pkg];
extract[adapter,"adapter",{"LICENSE","jupyter/kernelspec/kernel.json","jupyter/posim_kernel/__init__.py",
 "jupyter/posim_kernel/__main__.py","jupyter/posim_kernel/kernel.py"},dst];
(* Keep the host environment outside the read-only mapping. Link the runtime into each payload. *)
payload[checkout_,name_,to_]:=Module[{release=FileNameJoin[{to,"target","release"}],exe},
 SetEnvironment[{"CARGO_ENCODED_RUSTFLAGS"->If[name==="posim","-Ctarget-feature=+crt-static,+fma","-Ctarget-feature=+crt-static"],
  "CARGO_TARGET_DIR"->FileNameJoin[{checkout,"target"}]}];
 call[{"cargo","build","--release","--locked","--target",target,"--bin",name},checkout];
 dir[release];exe=FileNameJoin[{release,name<>".exe"}];
 need[StringQ[CopyFile[FileNameJoin[{checkout,"target",target,"release",name<>".exe"}],exe]],name];
 If[name=!="posim",Print[call[{exe,"check"},to]]]];
payload[adapter,"posim",dst];
Do[payload[FileNameJoin[{repo,s,"rust"}],StringDrop[s,3],FileNameJoin[{pkg,s,"rust"}]],{s,studies}];
viewer=FileNameJoin[{dest,"Lessons.wsb"}];write[viewer,configuration[input]];Print["Open ",viewer];
