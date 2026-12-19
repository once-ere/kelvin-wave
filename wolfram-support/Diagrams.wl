(* On Windows the SVG importer can discard stroke-dasharray. Expand the
   straight dashed guides into short segments before importing the drawing. *)
svgLine[line_]:=Module[{fields,p,q,step,length,u,pattern,dash,gap,path,point},
 If[!StringContainsQ[line,"stroke-dasharray"],Return[If[StringStartsQ[line,"<text "],
    StringReplace[line,ws:(" "..):>If[StringLength[ws]>1,StringReplace[ws," "->"\:00a0"],ws]],line]]];
 fields=StringSplit[line,"\""];path=fields[[2]];pattern=fields[[-2]];
 {p,q}=Partition[FromDigits/@StringCases[path,DigitCharacter..],2];
 {dash,gap}=FromDigits/@StringSplit[pattern];
 length=Norm[q-p];u=(q-p)/length;
 point[t_]:=StringRiffle[ToString/@(p+u t)," "];
 step=StringJoin[Table["M"<>point[t]<>"L"<>point[Min[t+dash,length]],{t,0,length-1,dash+gap}]];
 StringReplace[line,{path->step," stroke-dasharray=\""<>pattern<>"\""->""}]];
(* The original drawings are scalable vector graphics. Rasterize the
   source at the notebook dimensions, retaining the text and subscripts. *)
diagrams[]:=Module[{drawing,image,data,svg},
 dir[target["figures"]];
 Do[svg=target[name<>".svg"];
  write[svg,StringRiffle[svgLine/@StringSplit[read[source["src/"<>name<>".svg"]],"\n"],"\n"]];
  drawing=Import[svg,"Graphics"];
  need[Head[drawing]===Graphics,name];
  image=Rasterize[drawing,"Image",RasterSize->{1000,560},ImageResolution->72];
  need[ImageDimensions[image]==={1000,560},name];
  data=ImageData[ColorConvert[RemoveAlphaChannel[image],"RGB"],"Byte"];
  need[Dimensions[data]==={560,1000,3},name];
  stillImage[data,"figures/"<>name<>".png","null"],{name,{"geometry","balance"}}]];
