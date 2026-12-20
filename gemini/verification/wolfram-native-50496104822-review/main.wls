(* Run with wolframscript -script. Resolve files from this script, independent of the caller's directory. *)
port = DirectoryName[ExpandFileName[$InputFileName]];
root = ExpandFileName[FileNameJoin[{port,"../../../"}]];
args = Rest[$ScriptCommandLine];
Get[FileNameJoin[{root, "support/wolframscript", "Common.wl"}]];
Get[path["gemini","wolfram-coastal_kelvin_wave","Wave.wl"]];
folder=path["gemini","verification","native-50496104822"];
file[name_]:=FileNameJoin[{folder,name}];
pairs=Tuples[{{"macos-15","ubuntu-24.04","ubuntu-26.04"},
 {"notebook_01-rust.csv","notebook_01-python.csv","gemini_default-rust.csv","gemini_default-python.csv","comparison.csv"}}];
register=Rest[Import[file["files.csv"],"CSV"]];
need[Sort[register[[All,{1,3}]]]===Sort[pairs],"incomplete or repeated file register"];
comparison=path["gemini","verification","comparison.csv"];
Do[need[FileHash[If[r[[3]]=="comparison.csv",comparison,file[r[[3]]]],"SHA256","HexString"]===r[[5]],r[[3]]],{r,register}];
comp=Rest[Import[comparison,"CSV"]];need[Length[comp]==26,"comparison size"];
(* Start with exact decimal inputs as rationals. Differentiate the height
   and integrate the energy before numerical evaluation at 60 digits. *)
model[lesson_]:=Module[{g=981/100,h,f=1/10000,a,w,rho=1025,c,r,z,u,x,y,t,q,energy,fraction,rate,stretch},
 {h,a,w}=If[lesson,{40,1/5,400000},{100,1/2,500000}];c=Sqrt[g h];r=c/f;
 z=a Exp[-y/r] Cos[2 Pi (x-c t)/w];u=c z/h;
 energy=z^2/.{x->0,y->q r,t->0};
 fraction=Integrate[energy,{q,0,1}]/Integrate[energy,{q,0,Infinity}];
 rate=D[z,t];stretch=h D[u,x];
 N[{c,r/1000,w/c/3600,a/E,c a/h,fraction,z,rho g z,u,0,rate,stretch,rate+stretch}/.
    {x->100000,y->50000,t->3600},60]];
refs={};
Do[case=If[lesson,"notebook_01","gemini_default"]; expected=model[lesson];
 rows=Select[comp,First[#]===case&];need[Sort[rows[[All,3]]]===Sort[keys[[10;;]]],case];
 Do[data=Rest[Import[file[case<>"-"<>lang<>".csv"],"CSV"]];
   need[data[[All,1]]===keys && Max[Abs[data[[1;;9,2]]-Take[report[lesson],9]]]==0,"report schema and inputs"];
   Do[entry=First@Select[rows,#[[3]]===keys[[j+9]]&];z=expected[[j]];
     need[entry[[If[lang=="rust",5,6]]]==data[[j+9,2]],"column mismatch"];
     Do[need[Abs[SetPrecision[value,Infinity]-z]<=10^-15+10^-12 Abs[z],keys[[j+9]]],{value,{entry[[4]],data[[j+9,2]]}}];
     If[lang=="rust",AppendTo[refs,{case,keys[[j+9]],z}]],{j,13}];
   Print["PASS ",case," ",lang," (9 inputs, 13 quantities)"],{lang,{"rust","python"}}],{lesson,{True,False}}];
Export[FileNameJoin[{out,"reference.csv"}],Prepend[refs,{"case","quantity","reference"}],"CSV"];
