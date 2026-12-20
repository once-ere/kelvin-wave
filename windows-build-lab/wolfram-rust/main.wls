(* Run with wolframscript -script. Resolve files from this script, independent of the caller's directory. *)
port = DirectoryName[ExpandFileName[$InputFileName]];
root = ExpandFileName[FileNameJoin[{port,"../../"}]];
args = Rest[$ScriptCommandLine];
Get[FileNameJoin[{root, "support/wolframscript", "Common.wl"}]];
(* Piecewise linear interpolation gives a trapezoid or the part of a
   triangle above threshold. Negative discharge excess contributes zero. *)
excess[s_,limit_]:=Module[{total=0.,dt,a,b,l,h},
 If[Length[s]<2 || !finite[limit] || !MatrixQ[s,finite] || Dimensions[s][[2]]!=2,Return[$Failed]];
 Do[dt=s[[i,1]]-s[[i-1,1]]; a=s[[i-1,2]]-limit;b=s[[i,2]]-limit;
  If[!AllTrue[{dt,a,b},finite]||dt<=0,total=$Failed;Break[]];
  {l,h}=Sort[{a,b}]; total+=Which[h<=0,0,l>=0,dt (.5 a+.5 b),True,dt/(1.-l/h) (.5 h)],{i,2,Length[s]}];
 If[finite[total],total,$Failed]];
s={{0,0},{3,4},{8,2},{10,0}};
need[excess[s,0]==23&&excess[s,2]==6.5&&excess[s,4]==0,"uneven times"];
need[excess[{{0,1},{4,5}},2]==4.5&&excess[{{0,5},{4,1}},2]==4.5,"crossings"];
Do[need[excess[t,0]===$Failed,"invalid sample"],{t,{{},{{2,1},{2,2}},{{2,1},{1,2}},{{0,1},{1,Indeterminate}}}}];
need[excess[s,Infinity]===$Failed,"invalid limit"];
Print["pulse: ",ToString[NumberForm[excess[s,2],{3,2}],OutputForm]," cubic metres above the limit"];
