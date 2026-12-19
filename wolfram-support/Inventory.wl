(* Jupyter saves text either as a string or as a list of strings.
   The caller verifies the notebook semantically, including every code output. *)
fingerprint[f_]:=FileHash[f,"SHA256","HexString"];
checkInventory[folder_,book_]:=Module[{entries,dirs,paths,found},
 entries=StringSplit[#,"  ",2]& /@ StringSplit[StringTrim[read[path[folder,"verification","SHA256SUMS"]]],"\n"];
 dirs={"src","tests","figures","graphs","videos","claims","hypotheses","calculations","verification"};
 paths=Flatten[Table[Select[FileNames["*",path[folder,d]],!(DirectoryQ[#]&&FileNameTake[#]===".ipynb_checkpoints")&],{d,dirs}]];
 found=StringReplace[FileNameTake[#,-2],"\\"->"/"]& /@ paths;
 need[Sort[Join[DeleteCases[found,"verification/SHA256SUMS"],{"Cargo.lock","Cargo.toml","chapter.md","lesson.posim","lesson.ipynb"}]]===Sort[Last/@entries],"file register"];
 Do[If[f==="lesson.ipynb",need[Hash[ByteArray[ToCharacterCode[canonicalSaved[book],"UTF8"]],"SHA256","HexString"]===h,book],need[fingerprint[path[folder,f]]===h,f]],{entry,entries},{h,{First[entry]}},{f,{Last[entry]}}]];
manifest[folder_]:=Module[{files},
 files=Sort@Join[{"lesson.ipynb","lesson.posim","verification/transcript.txt","verification/comparisons.csv"},
 Flatten[Table[(d<>"/"<>FileNameTake[#]& /@ FileNames["*",FileNameJoin[{folder,d}]]),{d,{"claims","hypotheses","figures","graphs","calculations","videos"}}]]];
 write[FileNameJoin[{folder,"verification","SHA256SUMS"}],StringJoin[Table[fingerprint[FileNameJoin[{folder,f}]]<>"  "<>f<>"\n",{f,files}]]]];

(* Sort the JSON keys and reproduce the layout of the original notebook.
   Keep Unicode text intact. Ignore only the fields normalized by the Rust library. *)
quoted[s_String]:="\""<>StringReplace[s,{"\\"->"\\\\","\""->"\\\"","\n"->"\\n","\r"->"\\r","\t"->"\\t"}]<>"\"";
pretty[s_String,_]:=quoted[s];
pretty[n_Integer,_]:=ToString[n];
pretty[x_,d_]:=Module[{l,r,parts,spaces=StringRepeat["  ",d]},
 Which[AssociationQ[x],l="{";r="}";parts=KeyValueMap[(quoted[#1]<>": "<>pretty[#2,d+1])&,KeySort[x]],
   ListQ[x],l="[";r="]";parts=pretty[#,d+1]&/@x,True,fail["unexpected notebook value"]];
 If[parts==={},l<>r,l<>"\n"<>spaces<>"  "<>StringRiffle[parts,",\n"<>spaces<>"  "]<>"\n"<>spaces<>r]];
canonicalSaved[f_]:=Module[{b=Import[f,"RawJSON"],n=0,cell,reply},
 need[b["metadata"]["kernelspec"]["name"]==="posim"&&b["nbformat"]===4,"posim notebook"];
 b[[Key["metadata"],Key["language_info"]]]=KeyDrop[b["metadata"]["language_info"],"mimetype"];
 reply[raw_]:=Module[{r=raw},need[r["output_type"]==="execute_result","unexpected output"];
   r["execution_count"]=n;r[[Key["data"],Key["text/plain"]]]=multiline[r["data"]["text/plain"]];r];
 cell[raw_]:=Module[{c=raw},c["source"]=multiline[c["source"]];c["metadata"]=KeyDrop[c["metadata"],"execution"];
   If[c["cell_type"]==="code",need[IntegerQ[c["execution_count"]],"run all cells and save"];
     c["execution_count"]=++n;c["outputs"]=reply/@c["outputs"]];c];
 b["cells"]=cell/@b["cells"];pretty[b,0]<>"\n"];
