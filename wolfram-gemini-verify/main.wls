(* Run with wolframscript -script. Resolve files from this script, independent of the caller's directory. *)
port = DirectoryName[ExpandFileName[$InputFileName]];
root = ExpandFileName[FileNameJoin[{port,"../"}]];
args = Rest[$ScriptCommandLine];
Get[FileNameJoin[{root, "support/wolframscript", "Common.wl"}]];
Get[path["gemini","wolfram-coastal_kelvin_wave","Wave.wl"]];
Get[path["support/wolframscript","Runtime.wl"]];
destination=Which[args==={},None,args==={"--write"},path["gemini","verification","comparison.csv"],
 MatchQ[args,{"--output",_String}],need[!FileExistsQ[Last[args]],"output exists"];Last[args],
 True,fail["choose --write or --output FILE"]];
cells=Select[bookCells[sourceBook["01-shallow-water"]],#["cell_type"]==="code"&];
sourceText=StringJoin[StringTrim[multiline[#["source"]]]<>"\n"& /@ cells];
saved=multiline[#["data"]["text/plain"]]& /@ Flatten[Lookup[cells,"outputs"]];
need[Length[saved]==14&&sourceText===read[path["01-shallow-water","rust","lesson.posim"]],"Notebook 01"];
reportTable[s_]:=Module[{rows=ImportString[s,"CSV"]},
 need[Length[rows]==23 && First[rows]==={"quantity","value"} && Sort[Rest[rows][[All,1]]]===Sort[keys],"calculator schema"];
 Association[Rule@@@Rest[rows]]];
compareCase[lesson_]:=Module[{text=sourceText,flags,tag,r,p,vars,f,log,answers,lines,ref,errors,eps,rows},
 tag=If[lesson,"notebook_01","gemini_default"];
 If[!lesson,Do[need[StringCount[text,First[sub]]==1,"input definition"];text=StringReplace[text,sub],
 {sub,{"let depth = 40\n"->"let depth = 100\n","let amplitude = 0.20\n"->"let amplitude = 0.5\n",
 "let wavelength = 400000\n"->"let wavelength = 500000\n"}}]];
 text=text<>read[path["gemini","verification","observation.posim"]];
 flags=If[lesson,{"--notebook-01","--csv"},{"--csv"}];
 r=reportTable[call[Join[{"cargo","run","--quiet","--release","--locked","--"},flags],path["gemini","coastal_kelvin_wave"]]];
 p=reportTable[call[Join[{python,"-B","kelvin_wave_calculator.py"},flags],path["gemini"]]];
 vars={"gravity","depth","rotation","amplitude","wavelength","density","eastward","offshore","elapsed"};
 Do[With[{s="let "<>vars[[i]]<>" = ",key=keys[[i]]},
   need[StringCount[text,s]==1&&r[key]==p[key]==number[First[StringSplit[Last[StringSplit[text,s,2]],"\n"]]],key]],{i,9}];
 f=FileNameJoin[{out,"comparison.posim"}];write[f,text];
 answers=replies[call[{engine,"--script",f}]];
 need[Length[answers]==25 && (!lesson||Take[answers,14]===saved),"posim replies"];
 lines={7,8,9,12,13,14,19,20,21,22,23,24,25};
 rows=Table[With[{key=keys[[j+9]]},
  ref=number[answers[[lines[[j]]]]];eps=10^-15+10^-12 Abs[ref];
  errors=Abs[{r[key]-ref,p[key]-ref,r[key]-p[key]}];need[Max[errors]<=eps,key];
  Join[{tag,If[lesson&&j<=6,"notebook","supplement"],key,ref,r[key],p[key]},errors,{eps}]],{j,13}];
 Print["PASS ",tag,": 9 identical inputs and 13 quantities"];rows];
checks=Join[compareCase[True],compareCase[False]];
If[destination=!=None,write[destination,"case,source,quantity,reference,rust,python,abs_rust_reference,abs_python_reference,abs_rust_python,limit\n"<>
 StringReplace[ExportString[checks,"CSV"],"*^"->"e"]<>"\n"]];
