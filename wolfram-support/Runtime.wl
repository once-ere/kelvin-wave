(* Invoke only the local dependencies of the original operations. *)
call[command_,cwd_:Automatic] := Module[{p},
 p=RunProcess[command,All,ProcessDirectory->If[cwd===Automatic,root,cwd]];
 need[AssociationQ[p]&&p["ExitCode"]===0,{First[command],p["StandardError"]}];
 need[!StringContainsQ[p["StandardError"],"Fatal Python error:"|"Assertion failed:"|
  "Windows fatal exception:"|"Exception ignored in atexit callback"],"shutdown failure"];
 (* On Windows RunProcess returns the UTF-8 bytes as individual characters. *)
 StringReplace[FromCharacterCode[ToCharacterCode[p["StandardOutput"]],"UTF8"],"\r\n"->"\n"]];
engine=path[".upstream","target","release","posim.exe"];
python=path[".venv","Scripts","python.exe"];
sourceBook[study_]:=With[{s=Environment["KELVIN_REFERENCE"]},If[StringQ[s]&&s!="",
 FileNameJoin[{s,study,"lesson.ipynb"}],path[study,"lesson.ipynb"]]];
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
