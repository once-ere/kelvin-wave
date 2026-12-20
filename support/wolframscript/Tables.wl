(* Coordinates and phases are recomputed by each model. Only the comparison
   reads reference data. Match the sampling of the Rust map and profiles. *)
axis[{a_,b_},i_,n_] := a+(b-a) (i/N[n]);
agreement[x_String,y_String,_,_] := x===y;
agreement[x_,y_,a_,r_] := near[x,y,a,r];
table[name_,header_,rows_,a_,r_] := Module[{ref,body,destination},
  ref = path[study,"rust","calculations",name<>".csv"];
  need[First[StringSplit[read[ref],"\n"]]===header,ref];
  (* The original Yanai legend contains a comma. Keep the title separate from the numeric grid. *)
  body = ImportString[StringDrop[read[ref],StringLength[header]+1],"CSV"];
  need[Dimensions[rows]===Dimensions[body],{name,Dimensions[rows],Dimensions[body]}];
  Do[If[!agreement[rows[[j,k]],body[[j,k]],a,r],
       fail[{name,j,k,rows[[j,k]],body[[j,k]]}]],{j,Length[rows]},{k,Length[rows[[j]]]}];
  destination=FileNameJoin[{out,"calculations",name<>".csv"}];
  write[destination,header<>"\n"<>StringTrim[StringReplace[ExportString[rows,"CSV"],"*^"->"e"]]<>"\n"];
  Print[study," ",name,": ",Length[rows]," rows agree"]];
compute[] := Module[{x,y,t,idx},
  table["scalars","quantity,value",Transpose[{keys,scalars[]}],10^-15,10^-12];
  table["experiment",experimentHeader,experiment[],experimentError,7 10^-10];
  table["graph",graphHeader,Table[x=axis[gx,j,480];Prepend[curves[x],x],{j,0,480}],10^-12,10^-10];
  idx[n_] := Append[Range[0,n,8],n];
  table["field",fieldHeader,Flatten[Table[x=axis[mx,i,831];y=axis[my,j,327];{x,y,field[x,y,0.]},
      {j,idx[327]},{i,idx[831]}],1],2 10^-12,10^-10];
  table["profiles","frame,model_time,position,upper_panel,lower_panel",
    Flatten[Table[t=duration[] i/95.;x=axis[px,j,480];Join[{i,t,x},profiles[x,t]],
      {i,0,95},{j,0,480,10}],1],2 10^-12,2 10^-12]];
runLesson[action_] := (compute[];publish[action]);
