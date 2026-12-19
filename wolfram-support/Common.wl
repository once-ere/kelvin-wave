(* Common file and comparison functions. Never evaluate text from an input table as source. *)
path[p__] := FileNameJoin[{root,p}];
dir[d_] := If[!DirectoryQ[d], CreateDirectory[d, CreateIntermediateDirectories -> True]];
fail[why_] := (Print["FAIL ", why]; Exit[1]);
need[test_,why_] := If[!TrueQ[test], fail[why]];
read[f_] := StringReplace[FromCharacterCode[BinaryReadList[f],"UTF8"],"\r\n"->"\n"];
write[f_,s_String] := Module[{stream},dir[DirectoryName[f]];stream=OpenWrite[f,BinaryFormat->True];
  need[Head[stream]===OutputStream,f]; BinaryWrite[stream,ToCharacterCode[s,"UTF8"]];Close[stream]];
near[a_,b_,at_:10^-15,rt_:10^-12] := TrueQ[Abs[a-b]<=at+rt Abs[b]];
finite[x_] := MatchQ[x,_Integer|_Rational|_Real] && TrueQ[Abs[x] <= $MaxMachineNumber];
out = FileNameJoin[{port,"build"}];
dir[out];
