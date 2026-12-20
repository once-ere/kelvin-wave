(* These tests exercise the process reader without changing a notebook.
   Substitute a local function for RunProcess to reproduce a lost stream
   deterministically. An exit status other than zero must always be fatal. *)
root=DirectoryName[DirectoryName[DirectoryName[DirectoryName[ExpandFileName[$InputFileName]]]]];
Get[FileNameJoin[{root,"support/wolframscript","Runtime.wl"}]];
test[name_,program_,losses_,status_,expected_,attempts_]:=Module[{n=0,result},
 Block[{runLocal,need},
  need[ok_,why_]:=If[!TrueQ[ok],Throw["failed"]];
  runLocal[command_,cwd_]:=(
    n++;
    If[n<=losses,Message[OpenRead::noopen,"test stream"]];
    <|"ExitCode"->status,"StandardOutput"->If[n<=losses,"","1000,560"],"StandardError"->""|>);
  result=Catch[call[{program,"test.png"}]]];
 If[result=!=expected||n=!=attempts,Print["FAIL ",name," ",{n,result}];Exit[1]];
 Print["PASS ",name]];
test["ordinary success","ffprobe",0,0,"1000,560",1];
test["one lost stream","ffprobe",1,0,"1000,560",2];
test["two lost streams","ffprobe",2,0,"1000,560",3];
test["persistent loss is fatal","ffprobe",3,0,"failed",3];
test["bad input is fatal","ffprobe",0,1,"failed",1];
test["nonzero exit with lost stream is fatal","ffprobe",1,1,"failed",1];
test["never repeat a writer","ffmpeg",1,0,"failed",1];
test["never repeat a notebook","python",1,0,"failed",1];
