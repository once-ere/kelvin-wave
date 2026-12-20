(* The six fields factor into an along-channel function and a transverse
   envelope. Evaluate the envelope at a nonzero crest to avoid division by zero.
   The independent table calculation evaluates field[x,y,t] point by point. *)
fieldGrid[cols_,rows_,t_]:=Module[{x=axis[mx,cols,831],y=axis[my,327-rows,327],crest,line,a,q},
 line=field[x,0.,0.];crest=x[[First[Ordering[Abs[line],-1]]]];
 a=field[crest,y,0.]/field[crest,0.,0.];
 q=Outer[Times,a,field[x,0.,t]]/limit;
 need[Max[Abs[q]]<=1.0000001,"field exceeds legend"];q];
colours[q_]:=Module[{p=Clip[q,{0.,1.}],m=Clip[-q,{0.,1.}]},
 Transpose[Floor[{248.5-238 m-59 p,246.5-171 m-192 p,230.5-107 m-211 p}],{3,1,2}]];
decode[file_,scratch_]:=Module[{shape},
 shape=StringTrim[call[{"ffprobe","-v","error","-select_streams","v:0","-show_entries","stream=width,height","-of","csv=p=0",file}]];
 need[shape==="1000,560",file];
 call[{"ffmpeg","-v","error","-y","-xerror","-i",file,"-map","0:v:0","-fps_mode","passthrough","-pix_fmt","rgb24","-f","rawvideo",scratch}]];
frameBytes=3 1000 560;
readFrame[stream_]:=Module[{data=BinaryReadList[stream,"Byte",frameBytes]},
 need[Length[data]===frameBytes,"short frame"];ArrayReshape[data,{560,1000,3}]];
loadImage[file_]:=Module[{f=target["still.rgb"],s,data},
 decode[file,f];need[FileByteCount[f]===frameBytes,file];s=OpenRead[f,BinaryFormat->True];data=readFrame[s];
 Close[s];DeleteFile[f];data];
(* Compute the nearest pixel from the axis limits, counting from zero as in the Rust drawing. *)
panelTop={133,341};
positions[values_,profile_]:=Module[{a,b,u},
 {a,b}=If[profile,py,gy];u=(values-a)/(b-a);
 need[Min[u]>=-10^-12&&Max[u]<=1.+10^-12,"trace outside axes"];
 If[profile,panelTop+134 (1-u),145+328 (1-u)]];
(* Compile to Wolfram's own virtual machine. No C compiler or cloud kernel is used. *)
hits=Compile[{{data,_Integer,3},{x,_Integer,1},{y,_Integer,2},{profile,_Integer}},
 Module[{result={0,0},r=0,g=0,b=0,found=False,dx=5,dy=5},
 If[profile==1,dx=3;dy=4];
 Do[found=False;
   Do[If[!found,r=data[[row,col,1]];g=data[[row,col,2]];b=data[[row,col,3]];
     found=If[profile==1,If[k==1,g>r+40&&b>r+40,r>g+48&&r>b+48],
       If[k==1,r<45&&g>85&&b>95,r>155&&g<100&&b<85]]],
     {row,y[[k,i]]+1-dy,y[[k,i]]+1+dy},{col,x[[i]]+1-dx,x[[i]]+1+dx}];
   If[found,result[[k]]=result[[k]]+1],{k,1,2},{i,1,Length[x]}];result],CompilationTarget->"WVM"];
traces[data_,frame_,profile_]:=Module[{f,x,v,y,total},
 f=If[profile,(Range[0,479]+.5)/480.,Range[0,480]/480.];
 x=Floor[.5+If[profile,122+816 f,112+832 f]];
 v=If[profile,profiles[axis[px,f,1],duration[] frame/95.],Transpose[curves/@axis[gx,f,1]]];
 y=Floor[.5+positions[v,profile]];total=hits[data,x,y,Boole[profile]];
 need[Min[total]>=475,{"trace",frame,total}];total];
sites[data_]:=data[[148;;468;;4,115;;939;;4,All]];
expectedSites[i_]:=colours[fieldGrid[Range[2,829,4],Range[2,325,4],mapDuration[] i/95.]];
movie[file_,profile_]:=Module[{scratch=target["decoded.rgb"],stream,data,prev={},current,error=0.,counts={},observed},
 decode[file,scratch];need[FileByteCount[scratch]===96 frameBytes,file];
 stream=OpenRead[scratch,BinaryFormat->True];
 Do[data=readFrame[stream];
    If[profile,AppendTo[counts,traces[data,i,True]];
       current=Table[Hash[data[[top+1;;top+134]]],{top,panelTop}];
       If[i>0,need[And@@MapThread[Unequal,{prev,current}],"stationary panel"]],
       observed=sites[data];current=Hash[observed];
       need[current=!=prev,"stationary field"];
       error=Max[error,Mean[Abs[Flatten[observed-expectedSites[i]]]]]];
    prev=current,{i,0,95}];
 need[StreamPosition[stream]===96 frameBytes,"incomplete decode"];Close[stream];DeleteFile[scratch];
 If[profile,Print["96 frames, minimum hits ",Min/@Transpose[counts]," / 480"],
 Print["96 frames, 16767 sites each, worst mean error ",N[error]," / 255"];need[error<5,"channel error"]]];
auditMedia[folder_]:=Module[{files=FileNameJoin[{folder,#}]&/@mediaNames},
 Print["Comparison ",traces[loadImage[files[[4]]],0,False]," / 481. Profiles ",traces[loadImage[files[[5]]],38,True]," / 480"];
 need[sites[loadImage[files[[3]]]]===expectedSites[0],"initial field pixels"];
 movie[files[[6]],False];movie[files[[7]],True]];

(* All data marks come from the equations. FFmpeg typesets the fixed captions,
   adds the time label and encodes the resulting images and movies. *)
inkTeal={0,111,119};inkRed={182,64,39};gridColour={211,223,223};
(* The bundled caption templates also contain the Windows font path.
   Rewrite a private copy so FFmpeg never has to guess which font to use. *)
captionFilter[s_]:=If[windows,s,StringReplace[s,"C\\:/Windows/Fonts/arial.ttf"->
 "/System/Library/Fonts/Supplemental/Arial.ttf"]];
labelledAxes[kind_]:=Module[{f=path["support","plot-labels",study,kind<>".txt"],tmp=target["labels.rgb"],s,image,rect},
 If[!windows,write[target["axes.txt"],captionFilter[read[f]]];f=target["axes.txt"]];
 call[{"ffmpeg","-y","-v","error","-f","lavfi","-i","color=c=0xfaf9f4:s=1000x560,format=rgb24",
   "-frames:v","1","-/vf",f,"-pix_fmt","rgb24","-f","rawvideo",tmp}];
 s=OpenRead[tmp,BinaryFormat->True];image=readFrame[s];Close[s];DeleteFile[tmp];
 rect[x_,y_,w_,h_,colour_]:=(image[[y+1;;y+h,x+1;;x+w]]=ConstantArray[colour,{h,w}]);
 rect[35,25,6,54,inkTeal];
 Switch[kind,
 "comparison",
   Do[rect[112+104 i,145,1,329,gridColour],{i,0,8}];
   Do[rect[112,145+82 i,833,1,gridColour],{i,0,4}];
   rect[112,110,50,4,inkTeal];Do[rect[522+17 i,110,11,4,inkRed],{i,0,2}],
 "field",image[[103;;118,491;;700]]=colours[ConstantArray[2. Range[0,209]/209-1.,16]],
 "profiles",Do[rect[122,top,817,135,{255,255,255}];
   Do[rect[122+136 i,top,1,135,gridColour],{i,0,6}];
   Do[rect[122,top+67 i,817,1,gridColour],{i,0,2}],{top,panelTop}]];
 image];
(* Subdivide by arc length. Red dashes extend eleven pixels out of each
   seventeen. Both time-dependent traces are continuous. *)
plotLines=Compile[{{base,_Integer,3},{x,_Real,1},{y,_Real,2},{paired,_Integer}},
 Module[{data=base,dist=0.,d=0.,sub=0,f=0.,xx=0,yy=0,ink={0,111,119}},
 Do[dist=0.;ink=If[k==1,{0,111,119},{182,64,39}];
  Do[d=Sqrt[(x[[i]]-x[[i-1]])^2+(y[[k,i]]-y[[k,i-1]])^2];sub=1+Floor[2 d];
   Do[f=1. j/sub;
      If[paired==1||k==1||Mod[Floor[dist+f d],17]<11,
       xx=Floor[.5+x[[i-1]]+f (x[[i]]-x[[i-1]])];yy=Floor[.5+y[[k,i-1]]+f (y[[k,i]]-y[[k,i-1]])];
       Do[data[[yy+v,xx+u,c]]=ink[[c]],{v,-1,2},{u,-1,2},{c,1,3}]],{j,1,sub}];dist=dist+d,
    {i,2,481}],{k,1,2}];data],CompilationTarget->"WVM"];
drawCurves[base_,profile_,t_]:=Module[{f=Range[0,480]/480.,x,v},
 x=If[profile,122+816 f,112+832 f];
 v=If[profile,profiles[axis[px,f,1],t],Transpose[curves/@axis[gx,f,1]]];
 plotLines[base,x,positions[v,profile],Boole[profile]]];
drawMap[base_,t_]:=Module[{image=base},
 image[[146;;473,113;;944]]=colours[fieldGrid[Range[0,831],Range[0,327],t]];image];
clockLabel[profile_,time_]:=Module[{id=FromDigits[StringTake[study,2]],units,v=Round[time 1000]},
 units=If[profile,{"h","days","s","time units","days","h"},{"hours","days","seconds","time units","days","hours"}];
 captionFilter["drawtext=fontfile='C\\:/Windows/Fonts/arial.ttf':fontsize=19:fontcolor=0x123449:x=944-tw:y="]<>
 If[profile,"24","103"]<>":text='t = "<>ToString[Quotient[v,1000]]<>"."<>IntegerString[Mod[v,1000],10,3]<>" "<>units[[id]]<>"'"];
inputSpec={"-f","rawvideo","-pixel_format","rgb24","-video_size","1000x560"};
stillImage[data_,rel_,filter_]:=Module[{tmp=target["image.rgb"],s},
 s=OpenWrite[tmp,BinaryFormat->True];BinaryWrite[s,Flatten[data],"Byte"];Close[s];need[FileByteCount[tmp]===frameBytes,tmp];
 call[Join[{"ffmpeg","-v","error","-y"},inputSpec,{"-i",tmp,"-vf",filter,"-frames:v","1",target[rel]}]];
 DeleteFile[tmp]];
animate[profile_]:=Module[{base,raw=target["frames.rgb"],s,t,data,clock,labels={},filter=target["timestamps.txt"]},
 base=labelledAxes[If[profile,"profiles","field"]];s=OpenWrite[raw,BinaryFormat->True];
 Do[t=If[profile,duration[],mapDuration[]] i/95.;
   data=If[profile,drawCurves[base,True,t],drawMap[base,t]];
   BinaryWrite[s,Flatten[data],"Byte"];clock=clockLabel[profile,t];
   If[i===If[profile,38,0],stillImage[data,mediaNames[[If[profile,5,3]]],clock]];
   AppendTo[labels,clock<>":enable='eq(n,"<>ToString[i]<>")'"],{i,0,95}];
 Close[s];need[FileByteCount[raw]===96 frameBytes,raw];write[filter,StringRiffle[labels,",\n"]];
 call[Join[{"ffmpeg","-v","error","-y"},inputSpec,{"-framerate","12","-i",raw,"-/vf",filter,
   "-an","-c:v","librav1e","-speed","10","-qp","65","-threads","2","-pix_fmt","yuv420p",
   target[mediaNames[[If[profile,7,6]]]]}]];DeleteFile[raw]];
renderMedia[]:=(dir[target["graphs"]];dir[target["videos"]];
 stillImage[drawCurves[labelledAxes["comparison"],False,0.],mediaNames[[4]],"null"];
 animate[False];animate[True];auditMedia[out]);
