study = "05-warming-climate";
keys = {"moisture_ratio","baseline_m_s","fixed_dry_m_s","increasing_dry_m_s","threshold_per_K","baseline_rain_mm_day","warm_rain_mm_day","warm_weak_wind_mm_day","warm_period_days","width_km"};
{experimentHeader,graphHeader,fieldHeader} = {"warming_K,dry_squared_response_per_K,wind_m_s,moisture_ratio,speed_m_s,rain_amplitude_mm_day,variance_mm2_day2","Warming from 300 K (K),Fixed dry restoring term,Dry term rises 6% per K","Eastward distance (km),North of equator (km),Rainfall anomaly (mm/day)"};
{gx,mx,my,px,gy,py,limit} = N[{{0,4},{0,12000},{-2000,2000},{0,12000},{4,20},{-5,5},5}];
experimentError = 6 10^-10;

wavelength=6.*^6; beta=2.3*^-11; response=.06;
moistureRatio[d_]:=Exp[2500000./461 d/(300 (300+d))];
speed[d_,b_]:=With[{restoring=900 (1+b d)-16.875 40 moistureRatio[d]},
 If[restoring>0,Sqrt[restoring],Missing["NonpositiveRestoringForce"]]];
threshold[d_]:=16.875 40 (moistureRatio[d]-1)/(900 d);
rain[d_,w_]:=40 moistureRatio[d] w 2. Pi/wavelength 86400;
warm=speed[4,response];
mapDuration[]=wavelength/(86400 warm);duration[]=wavelength/warm/86400;
scalars[]:={moistureRatio[4],speed[0,0],speed[4,0],warm,threshold[4],rain[0,1],rain[4,1],rain[4,.7],
 mapDuration[],Sqrt[warm/beta]/1000};
experiment[]:=Flatten[Table[With[{a=rain[d,w]},{d,b,w,moistureRatio[d],speed[d,b],a,a^2/2}],
 {d,0.,4.,.25},{b,{0.,.03,response}},{w,{.7,1.,1.2}}],2];
curves[d_]:={speed[d,0.],speed[d,response]};
anomaly[x_,y_,t_]:=rain[4,1] Exp[-beta y^2/(2 warm)] Sin[2. Pi (x-warm t)/wavelength];
field[x_,y_,t_]:=anomaly[1000 x,1000 y,86400 t];
(* The same wind amplitude is used in both responses. *)
profiles[x_,t_]:=(rain[4,1] Sin[2. Pi (1000 x-86400 t #)/wavelength]& /@ curves[4.]);
