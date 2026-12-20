(* Run with wolframscript -script. Resolve files from this script, independent of the caller's directory. *)
port = DirectoryName[ExpandFileName[$InputFileName]];
root = ExpandFileName[FileNameJoin[{port,"../"}]];
args = Rest[$ScriptCommandLine];
Get[FileNameJoin[{root, "support/wolframscript", "Common.wl"}]];
(* Only dollar-delimited display blocks are passed to LaTeX as mathematics. *)
escape[s_]:=StringReplace[s,{"\\"->"\\textbackslash{}","&"->"\\&","%"->"\\%","$"->"\\$","#"->"\\#",
 "_"->"\\_","{"->"\\{","}"->"\\}","~"->"\\textasciitilde{}","^"->"\\textasciicircum{}",
 "\:2019"->"'","\:201c"->"``","\:201d"->"''","\:2013"->"--","\:00d7"->"\\(\\times\\)","\:2212"->"\\(-\\)","\:00b2"->"\\textsuperscript{2}","\:00b3"->"\\textsuperscript{3}"}];
token=RegularExpression["\\*\\*[^*]+\\*\\*|`[^`]+`|\\[[^\\]]+\\]\\(https?://[^)]+\\)"];
inline[s_]:=Module[{p=StringPosition[s,token,Overlaps->False],i=1,a,b,v,work="",u},
 Do[{a,b}=pos;v=StringTake[s,pos];work=work<>escape[StringTake[s,{i,a-1}]]<>
  Which[StringStartsQ[v,"**"],"\\textbf{"<>inline[StringTake[v,{3,-3}]]<>"}",
    StringStartsQ[v,"`"],"{\\small\\ttfamily "<>StringReplace[escape[StringTake[v,{2,-2}]],"\\_"->"\\_\\allowbreak{}"]<>"}",
    True,u=StringSplit[StringTake[v,{2,-2}],"]("];"\\href{"<>StringReplace[u[[2]],"#"->"\\#"]<>"}{"<>escape[u[[1]]]<>"}"];
  i=b+1,{pos,p}];work<>escape[StringDrop[s,i-1]]];
rows[s_]:=Module[{r=StringSplit[s,"\n"],cells},
 StringRiffle[Table[If[i==2,"\\hline",
   cells=inline/@(StringTrim/@StringSplit[r[[i]],"|"]);
   If[i==1,cells=("\\textcolor{sea}{\\textbf{"<>#<>"}}"& /@ cells)];
   StringRiffle[cells," & "]<>" \\\\"],{i,Length[r]}],"\n"]];
render[b_]:=Which[
 StringStartsQ[b,"### "],"\\subtopic{"<>inline[StringDrop[b,4]]<>"}",
 StringStartsQ[b,"```"],Module[{lines=StringSplit[b,"\n"]},need[Last[lines]=="```","unclosed code"];
   lines=Rest[Most[lines]];need[Max[StringLength/@lines]<=86,"long code"];
   "{\\color{muted}\\fontsize{9.7}{12}\\selectfont\\begin{verbatim}\n"<>StringRiffle[lines,"\n"]<>"\n\\end{verbatim}\n}"],
 StringStartsQ[b,"> "],"\\note{"<>inline[StringDrop[b,2]]<>"}",
 StringStartsQ[b,"|"],"{\\small\\renewcommand{\\arraystretch}{1.33}\\begin{tabular*}{\\linewidth}{@{\\extracolsep{\\fill}}llll@{}}\n"<>rows[b]<>"\n\\end{tabular*}\\par}",
 StringStartsQ[b,"$"],need[StringEndsQ[b,"$$"],"unclosed math"];"\\["<>StringTrim[StringTake[b,{3,-3}]]<>"\\]",
 True,inline[b]<>"\\par"];
md=read[If[args=={},path["windows-build-lab","README.md"],First[args]]];
pages=StringSplit[md,RegularExpression["(?m)^##? "]];
page[p_,i_]:=Module[{s=StringSplit[p,"\n",2],index=IntegerString[i,10,2],group},
 group=Which[i<=4,"FOUNDATIONS",i<=7,"SETUP",i<=13,"EXPERIMENTS",True,"VERIFICATION"];
 "\\lesson{"<>index<>"}{"<>escape[s[[1]]]<>"}{"<>group<>"}\n"<>
 StringRiffle[render/@StringSplit[StringTrim[s[[2]]],"\n\n"],"\n"]<>
 "\n\\finish{"<>index<>"}{"<>ToString[Length[pages]]<>"}\n"<>If[i<Length[pages],"\\clearpage\n",""]];
guide=StringTrim[read[FileNameJoin[{port,"preamble.tex"}]]]<>"\n\n"<>StringJoin[Table[page[pages[[i]],i],{i,Length[pages]}]]<>"\\end{document}\n";
write[FileNameJoin[{out,"Guide.tex"}],guide];
If[args=={},need[guide===read[path["windows-build-lab","Guide.tex"]],"different TeX output"]];
Print["Guide.tex: ",Length[pages]," pages"];
