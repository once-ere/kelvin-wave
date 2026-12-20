(* Run with wolframscript -script. Resolve files from this script, independent of the caller's directory. *)
port = DirectoryName[ExpandFileName[$InputFileName]];
root = ExpandFileName[FileNameJoin[{port,"../.."}]];
args = Rest[$ScriptCommandLine];
Get[FileNameJoin[{root, "support/wolframscript", "Common.wl"}]];
Get[FileNameJoin[{port,"Model.wl"}]];
Get[path["support/wolframscript","Tables.wl"]];
Get[path["support/wolframscript","Publication.wl"]];
runLesson[If[Length[args]==0,"check",First[args]]];
