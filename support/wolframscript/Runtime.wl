(* Invoke only the local dependencies of the original operations. *)
runLocal[command_,cwd_]:=RunProcess[command,All,ProcessDirectory->If[cwd===Automatic,root,cwd]];
call[command_,cwd_:Automatic] := Module[{p,received,attempt,limit},
 (* Windows ProcessLink can lose its temporary output streams even when
    ffprobe finishes successfully. Only this read-only inspection can be
    repeated. Never repeat notebook execution or an operation writing a file. *)
 limit=If[First[command]==="ffprobe",3,1];
 Do[
   received=Quiet[Check[p=runLocal[command,cwd];True,False,
     {OpenRead::noopen,Read::stream}],{OpenRead::noopen,Read::stream}];
   need[AssociationQ[p]&&KeyExistsQ[p,"ExitCode"],{First[command],"no process result"}];
   need[p["ExitCode"]===0,{First[command],p["ExitCode"],p["StandardError"]}];
   If[received,Break[]];
   need[attempt<limit,{First[command],"could not read process output",Last[command]}];
   Print["Retrying ffprobe after a temporary stream read failure: ",Last[command]];
   Pause[0.25 attempt],{attempt,limit}];
 need[StringQ[p["StandardError"]]&&StringQ[p["StandardOutput"]],{First[command],"invalid process output"}];
 need[!StringContainsQ[p["StandardError"],"Fatal Python error:"|"Assertion failed:"|
  "Windows fatal exception:"|"Exception ignored in atexit callback"],"shutdown failure"];
 (* On Windows RunProcess returns the UTF-8 bytes as individual characters. *)
 StringReplace[If[windows,FromCharacterCode[ToCharacterCode[p["StandardOutput"]],"UTF8"],
   p["StandardOutput"]],"\r\n"->"\n"]];
windows=($OperatingSystem==="Windows");
engine=path[".upstream","target","release",If[windows,"posim.exe","posim"]];
python=If[windows,path[".venv","Scripts","python.exe"],path[".venv","bin","python3"]];
sourceBook[study_]:=With[{s=Environment["KELVIN_REFERENCE"]},If[StringQ[s]&&s!="",
 FileNameJoin[{s,study,"rust","lesson.ipynb"}],path[study,"rust","lesson.ipynb"]]];
bookCells[file_]:=Module[{b=Import[file,"RawJSON"]},
 need[b["metadata"]["kernelspec"]["name"]==="posim" && b["nbformat"]==4,"select the posim kernel"];b["cells"]];
multiline[x_String]:=x;
multiline[x_List]:=StringJoin[x];
replies[log_]:=Module[{lines=Select[StringSplit[log,"\n"],StringStartsQ["Out["]]},
 need[!StringContainsQ[log,"Err["]&&Length[lines]>0,"calculator failed"];
 Table[With[{prefix="Out["<>ToString[i]<>"]= "},need[StringStartsQ[lines[[i]],prefix],"reply order"];
 StringDrop[lines[[i]],StringLength[prefix]]],{i,Length[lines]}]];
numeric[str_String]:=StringMatchQ[str,RegularExpression["[+-]?(?:[0-9]+\\.?[0-9]*|\\.[0-9]+)(?:[eE][+-]?[0-9]+)?"]];
(* Accept only a decimal literal, never a Wolfram expression. *)
number[str_String]:=If[numeric[str],N[ToExpression[StringReplace[str,{"e"->"*^","E"->"*^"}]]],fail[str]];
