Get[path["support/wolframscript","Runtime.wl"]];
Get[path["support/wolframscript","Inventory.wl"]];
Get[path["support/wolframscript","Media.wl"]];
Get[path["support/wolframscript","Diagrams.wl"]];
target[f_] := FileNameJoin[{out,f}];
source[f_] := path[study,"rust",f];
(* Keep equations and their diagrams together when splitting at level-two headings. *)
parseChapter[text_]:=Module[{cells={},add,sections,parts,p},
 add[k_,s_]:=If[StringTrim[s]!="",AppendTo[cells,
   Join[<|"id"->"cell-"<>IntegerString[Length[cells]+1,10,2],"cell_type"->k,"source"->StringTrim[s],"metadata"-><||>|>,
    If[k==="code",<|"outputs"->{},"execution_count"->Null|>,<||>]]]];
 sections[t_]:=Scan[(add["markdown",#])&,StringSplit[t,RegularExpression["\\n(?=## )"]]];
 add["markdown",StringReplace[read[path["support","start.md"]],"@project@"->study]];
 parts=StringSplit[text,"```posim\n"];sections[First[parts]];
 Do[p=StringSplit[part,"\n```",2];add["code",p[[1]]];If[Length[p]>1,sections[p[[2]]]],{part,Rest[parts]}];cells];
makeBook[cells_]:=<|"nbformat"->4,"nbformat_minor"->5,"cells"->cells,"metadata"-><|
 "kernelspec"-><|"name"->"posim","language"->"posim","display_name"->"posim (physical_object)"|>,
 "language_info"-><|"name"->"posim","file_extension"->".posim"|>,"posim"-><|"pairs_with"->"lesson.posim"|>|>|>;
checkBook[file_,cells_,answers_]:=Module[{book=bookCells[file],saved={},item},
 need[Length[book]===Length[cells],"cell count"];
 Do[item=book[[i]];need[item["cell_type"]===cells[[i]]["cell_type"] &&
    multiline[item["source"]]===cells[[i]]["source"],{"source",i}];
   If[item["cell_type"]==="code",need[IntegerQ[item["execution_count"]]&&item["execution_count"]>0,"execution count"];
    Do[need[o["output_type"]==="execute_result","kernel error"];AppendTo[saved,multiline[o["data"]["text/plain"]]],{o,item["outputs"]}]],
   {i,Length[cells]}];need[saved===answers,"transcript differs"]];
kernelSetup[]:=Module[{local=target["jupyter"],spec},
 spec=Import[path[".upstream","jupyter","kernelspec","kernel.json"],"RawJSON"];
 need[spec["argv"][[2;;3]]==={"-m","posim_kernel"},"unexpected adapter"];
 write[target["jupyter/kernels/posim/kernel.json"],read[path["support/wolframscript","kernel.json"]]];
 dir[target["jupyter/workspaces"]];
 SetEnvironment[{"POSIM_BIN"->engine,"PATH"->DirectoryName[python]<>If[windows,";",":"]<>Environment["PATH"],
   "PYTHONUTF8"->"1","PYTHONPATH"->path[".upstream","jupyter"],"JUPYTER_PATH"->local,
   "JUPYTER_RUNTIME_DIR"->target["jupyter/runtime"],"IPYTHONDIR"->target["jupyter/ipython"]}]];
execute[cells_,answers_]:=(kernelSetup[];Export[target["input.ipynb"],makeBook[cells],"RawJSON"];
 call[{python,"-m","nbconvert","--to","notebook","--execute","--output","fresh.ipynb",
    "--ExecutePreprocessor.timeout=90","--ExecutePreprocessor.record_timing=False","input.ipynb"},out];
 checkBook[target["fresh.ipynb"],cells,answers]);
copyTo[f_,g_]:=(dir[DirectoryName[g]];CopyFile[f,g,OverwriteTarget->True]);
mediaNames={"figures/geometry.png","figures/balance.png","figures/field.png","graphs/comparison.png",
 "graphs/profiles.png","videos/wave.webm","videos/profiles.webm"};
publish[action_]:=Module[{chapter,cells,script,log,answers,numbers,v,section,content,f,book,compare},
 If[action==="tables",Return[]];
 If[action==="diagrams",diagrams[];Return[]];
 If[action==="media-built",auditMedia[out];Return[]];
 If[action==="media",auditMedia[path[study,"rust"]];Return[]];
 need[MemberQ[{"lab","check","execute","build"},action],"unknown action"];
 book=sourceBook[study];If[action=!="build",checkInventory[FileNameJoin[{study,"rust"}],book]];
 chapter=read[source["chapter.md"]];cells=parseChapter[chapter];
 script=StringJoin[(#["source"]<>"\n")& /@ Select[cells,#["cell_type"]==="code"&]];
 need[script===read[source["lesson.posim"]],"script"];write[target["lesson.posim"],script];
 Do[section=First[StringSplit[Last[StringSplit[chapter,"## "<>h<>"\n",2]],"\n## ",2]];
   content="# "<>h<>"\n\n"<>StringTrim[section]<>"\n";
   (* Resolve links relative to the extracted section's subdirectory. *)
   content=StringReplace[content,{"](calculations/"->"](../calculations/","](verification/"->"](../verification/"}];
   f=If[h==="Claims","claims","hypotheses"]<>"/README.md";
   need[content===read[source[f]],f];write[target[f],content],{h,{"Claims","Hypothesis"}}];
 log=call[{engine,"--script",target["lesson.posim"]}];need[log===read[source["verification/transcript.txt"]],"script transcript"];
 write[target["verification/transcript.txt"],log];answers=replies[log];numbers=number/@Select[answers,numeric];v=scalars[];
 need[Length[numbers]==Length[v] && And@@MapThread[near[#1,#2,10^-15,10^-10]&,{numbers,v}],"posim vs Wolfram"];
 compare=Transpose[{keys,numbers,v,Abs[numbers-v]}];
 (* The CSV exporter can supply its own final newline. Keep exactly one. *)
 write[target["verification/comparisons.csv"],"quantity,posim,wolfram,absolute_difference\n"<>StringReplace[StringTrim[ExportString[compare,"CSV"]],"*^"->"e"]<>"\n"];
 If[action=!="build",checkBook[book,cells,answers]];
 If[MemberQ[{"execute","build"},action],execute[cells,answers]];
 If[action==="build",write[target["lesson.ipynb"],canonicalSaved[target["fresh.ipynb"]]];
  diagrams[];renderMedia[];manifest[out]];
 If[action==="lab",kernelSetup[];If[!FileExistsQ[target["lesson.ipynb"]],copyTo[FileNameJoin[{port,"lesson.ipynb"}],target["lesson.ipynb"]]];
   Do[If[!FileExistsQ[target[g]],copyTo[FileNameJoin[{port,g}],target[g]]],{g,mediaNames}];
   Print["Starting JupyterLab. Use File > Shut Down to return."];
   need[RunProcess[{python,"-m","jupyterlab","--LabApp.workspaces_dir="<>target["jupyter/workspaces"],
    "--ServerApp.root_dir="<>out,target["lesson.ipynb"]},"ExitCode",ProcessDirectory->out]===0,"Lab failed"]];
 Print["PASS ",study,": ",Length[answers]," replies, ",Length[v]," comparisons"]];
