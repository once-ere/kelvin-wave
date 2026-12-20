(* Run with wolframscript -script. Resolve files from this script, independent of the caller's directory. *)
port = DirectoryName[ExpandFileName[$InputFileName]];
root = ExpandFileName[FileNameJoin[{port,"../.."}]];
args = Rest[$ScriptCommandLine];
Get[FileNameJoin[{root, "support/wolframscript", "Common.wl"}]];
Get[path["support/wolframscript","Runtime.wl"]];
Get[path["support/wolframscript","Inventory.wl"]];
(* Keep the saved file intact. Compare the normalized UTF-8 bytes with
   the original publication, independently of the C3 implementation. *)
If[MatchQ[args,{"--saved-digest",_String}],
 Print[Hash[ByteArray[ToCharacterCode[canonicalSaved[Last[args]],"UTF8"]],"SHA256","HexString"]];
 Exit[0]];
need[args==={},"expected --saved-digest FILE or no arguments"];
studies={"01-shallow-water","02-baroclinic-ocean","03-rotating-channel","04-equatorial-topology","05-warming-climate","06-fjords-lakes"};
Do[book=sourceBook[s];file=FileNameJoin[{out,s<>".ipynb"}];
 write[file,canonicalSaved[book]];checkInventory[FileNameJoin[{s,"rust"}],book];
 need[canonicalSaved[file]===read[file],"normalization changed a second time"];
 Print["PASS ",s," inventory and notebook"],{s,studies}];
