(* Run with wolframscript -script. Resolve files from this script, independent of the caller's directory. *)
port = DirectoryName[ExpandFileName[$InputFileName]];
root = ExpandFileName[FileNameJoin[{port,"../../"}]];
args = Rest[$ScriptCommandLine];
Get[FileNameJoin[{root, "support/wolframscript", "Common.wl"}]];
Get[path["gemini","wolfram-coastal_kelvin_wave","Wave.wl"]];
calculator[False];
