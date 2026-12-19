(* Run with wolframscript -script. Resolve files from this script, independent of the caller's directory. *)
port = DirectoryName[ExpandFileName[$InputFileName]];
root = ExpandFileName[FileNameJoin[{port,"../"}]];
args = Rest[$ScriptCommandLine];
Get[FileNameJoin[{root, "wolfram-support", "Common.wl"}]];
Get[path["wolfram-support","Runtime.wl"]];
Get[path["wolfram-support","Inventory.wl"]];
studies={"01-shallow-water","02-baroclinic-ocean","03-rotating-channel","04-equatorial-topology","05-warming-climate","06-fjords-lakes"};
Do[book=sourceBook[s];file=FileNameJoin[{out,s<>".ipynb"}];
 write[file,canonicalSaved[book]];checkInventory[s,book];
 need[canonicalSaved[file]===read[file],"normalization changed a second time"];
 Print["PASS ",s," inventory and notebook"],{s,studies}];
