(* Run with wolframscript -script. Resolve files from this script, independent of the caller's directory. *)
port = DirectoryName[ExpandFileName[$InputFileName]];
root = ExpandFileName[FileNameJoin[{port,"../"}]];
args = Rest[$ScriptCommandLine];
Get[FileNameJoin[{root, "wolfram-support", "Common.wl"}]];
Get[FileNameJoin[{port,"Model.wl"}]];
Get[path["wolfram-support","Tables.wl"]];
Get[path["wolfram-support","Publication.wl"]];
runLesson[If[Length[args]==0,"check",First[args]]];
