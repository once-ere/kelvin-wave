(* Run with wolframscript -script. Resolve files from this script, independent of the caller's directory. *)
port = DirectoryName[ExpandFileName[$InputFileName]];
root = ExpandFileName[FileNameJoin[{port,"../"}]];
args = Rest[$ScriptCommandLine];
Get[FileNameJoin[{root, "support/wolframscript", "Common.wl"}]];
Get[path["gemini","wolfram-coastal_kelvin_wave","Wave.wl"]];
expected={19.809088823063014,198.09088823063013,5.609097526068358,
 0.07357588823428847,0.09904544411531507,0.8646647167633873};
need[And@@MapThread[near,{report[True,True][[10;;15]],expected}],"Notebook 01"];
point=calculateKelvinWave[];
observation=calculateKelvinWave[9.81,40.,1025.,.0001,.2,400000.];
need[And@@MapThread[near,{Values[observation],report[True,True][[{10,11,16,17,18,19,20,21,22}]]}],"public observation fields"];
need[calculateKelvinWave[9.81,40.,1025.,-.0001]===$Failed,"rotation sign"];
need[near[point["sea_surface_elevation_m"],.4207626434174402]&&near[point["pressure_anomaly_pa"],4230.873570223215],"default"];
p=wave[False];
need[near[sample[p,point["phase_speed_m_s"] 3600,point["rossby_radius_km"] 1000,3600][[3]],.5/E],"moving crest"];
Do[s=sample[w,100000,50000,3600,True];
 rate=(sample[w,100000,50000,3600.05][[3]]-sample[w,100000,50000,3599.95][[3]])/0.1;
 stretch=w[[2]] (sample[w,100001,50000,3600][[5]]-sample[w,99999,50000,3600][[5]])/2;
 need[Abs[rate]>10^-5 && near[rate,s[[7]],10^-12] && near[stretch,s[[8]],10^-12] &&
   near[rate+stretch,0,10^-12] && near[s[[9]],0],"continuity"];
 need[near[energyFraction[s[[2]],s[[2]]],expected[[6]]]&&energyFraction[s[[2]],-1]===$Failed,"energy"],
 {w,{wave[True],wave[False]}}];
Do[need[sample[ReplacePart[p,j->v],0,0,0]===$Failed,"invalid input"],{j,6},{v,{0,-1,Indeterminate,Infinity}}];
Do[need[sample[p,Sequence@@bad]===$Failed,"position"],{bad,{{0,-1,0},{Indeterminate,0,0},{0,0,Infinity}}}];
Print["PASS notebook, default, moving crest, continuity and invalid inputs"];
