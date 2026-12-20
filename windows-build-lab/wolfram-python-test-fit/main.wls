(* Run with wolframscript -script. Resolve files from this script, independent of the caller's directory. *)
port = DirectoryName[ExpandFileName[$InputFileName]];
root = ExpandFileName[FileNameJoin[{port,"../../"}]];
args = Rest[$ScriptCommandLine];
Get[FileNameJoin[{root, "support/wolframscript", "Common.wl"}]];
(* Compare the native call with a second, centred least-squares fit.
   A size_t is an unsigned 64-bit count on this Windows machine. *)
dll=path["windows-build-lab","build","python","fit.dll"];
need[FileExistsQ[dll],"build the lab's fit.dll first"];
ptr="RawPointer"::["Real64"];
nativeFit=ForeignFunctionLoad[dll,"fit",{ptr,ptr,"UnsignedInteger64",ptr}->"CInt"];
fit[t_,y_]:=Module[{n=Length[t],x,z,result,code},
 If[n!=Length[y]||!AllTrue[Join[t,y],finite],Return[$Failed]];
 x=RawMemoryExport[NumericArray[t,"Real64"]];z=RawMemoryExport[NumericArray[y,"Real64"]];
 result=RawMemoryAllocate["Real64",2];code=nativeFit[x,z,n,result];
 If[code===0,RawMemoryImport[result,{"List",2}],$Failed]];
kernel=FileNameJoin[{Environment["SystemRoot"],"System32","kernel32.dll"}];
handle=ForeignFunctionLoad[kernel,"GetModuleHandleA",{"RawPointer"::["UnsignedInteger8"]}->"UnsignedInteger64"];
moduleFile=ForeignFunctionLoad[kernel,"GetModuleFileNameW",{"UnsignedInteger64","RawPointer"::["UnsignedInteger16"],"UnsignedInteger32"}->"UnsignedInteger32"];
buffer=RawMemoryAllocate["UnsignedInteger16",32768];
h=handle[RawMemoryExport["vcruntime140.dll"]];
need[IntegerQ[h]&&h!=0,"runtime not loaded"];
n=moduleFile[h,buffer,32768]; need[0<n<32768,"module path"];
Print["Loaded runtime: ",FromCharacterCode[RawMemoryImport[buffer,{"List",n}]]];
Print["Interpreter: ",$Version];
need[fit[{0,1,2,3},{2,5,8,11}]=={2.,3.},"exact line"];
t={0,1,3,4,7}; y={2,6,10,14,23};
slope=((t-Mean[t]).(y-Mean[y]))/Total[(t-Mean[t])^2];
result=fit[t,y];
need[Max[Abs[result-{Mean[y]-slope Mean[t],slope}]]<10^-12,"noisy gauge"];
fixed[z_]:=ToString[NumberForm[z,{10,6},NumberPadding->{"","0"}],OutputForm];
Print["fit: intercept ",fixed[result[[1]]]," cm, slope ",fixed[result[[2]]]," cm/min"];
Do[need[Apply[fit,s]===$Failed,"invalid observations"],{s,{{{0},{1}},{{0,1},{2}},{{1,1},{1,2}},{{0,1},{Indeterminate,3}}}}];
