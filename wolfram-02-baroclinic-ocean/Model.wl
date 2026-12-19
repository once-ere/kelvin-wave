study = "02-baroclinic-ocean";
keys = {"reduced_gravity_m_s2","speed_m_s","deep_limit_m_s","upper_m_s","lower_m_s","net_transport_m2_s","width_km","depression_at_width_m","transit_days"};
{experimentHeader,graphHeader,fieldHeader} = {"upper_m,lower_m,speed_m_s,infinite_lower_depth_m_s,relative_excess","Northward distance from equator (km),Upper 200 m,Lower 3800 m","Eastward distance (km),North of equator (km),Interface depression (m)"};
{gx,mx,my,px,gy,py,limit} = N[{{-800,800},{0,10000},{-800,800},{0,12000},{-2,10},{-9,9},8}];
experimentError = 10^-14;

(* Positive downward displacement gives equal and opposite transports. *)
reducedGravity[]=9.81*3/1025; amplitude=8.; wavelength=10000000.;
speed[h_:200.,b_:3800.]:=Sqrt[reducedGravity[]/(1./h+1./b)];
width[]=Sqrt[speed[]/(2.3*^-11)];
depression[x_,y_,t_]:=amplitude Exp[-.5 (y/width[])^2] Cos[2. Pi (x-speed[] t)/wavelength];
currents[d_]:=speed[] d {1./200,-1./3800};
mapDuration[]=wavelength/speed[]/86400.;
scalars[]:=With[{u=currents[amplitude]},Join[{reducedGravity[],speed[],Sqrt[reducedGravity[] 200]},u,
 {u.{200.,3800.},width[]/1000,depression[0,width[],0],mapDuration[]}]];
experiment[]:=Table[With[{c=speed[h,4000-h],deep=Sqrt[reducedGravity[] h]},
 {h,4000-h,c,deep,deep/c-1}],{h,100,3900,100}];
curves[y_]:=100 currents[depression[0,1000 y,0]];
field[x_,y_,t_]:=depression[1000 x,1000 y,86400 t];
duration[]=20.;
wave[h_,x_,t_]:=amplitude Cos[2. Pi (1000 x-speed[h,4000-h] t 86400)/wavelength];
profiles[x_,t_]:=wave[#,x,t]& /@ {200.,2000.};
