(* Google Gemini calculator. See gemini/AI_Attribution_Statement.txt. *)
keys={"gravity_m_s2","depth_m","rotation_per_s","amplitude_m","wavelength_m","density_kg_m3","east_m","north_m","time_s","speed_m_s","radius_km","period_hours","crest_at_radius_m","wall_velocity_m_s","energy_fraction_inside_radius","sea_surface_elevation_m","pressure_anomaly_pa","u_alongshore_m_s","v_cross_shore_m_s","d_eta_dt_m_s","H_du_dx_m_s","mass_conservation_residual"};
labels={"Gravitational acceleration (m/s^2)","Mean depth (m)","Coriolis parameter (1/s)","Coastal amplitude (m)","Wavelength (m)","Density (kg/m^3)","Distance east (m)","Distance offshore (m)","Elapsed time (s)","Wave speed (m/s)","Deformation radius (km)","Period (h)","Crest elevation one radius offshore (m)","Velocity at the coastal crest (m/s)","Energy fraction within one radius","Surface elevation (m)","Pressure anomaly (Pa)","Alongshore velocity (m/s)","Cross-shore velocity (m/s)","Surface rise rate (m/s)","Depth times alongshore velocity gradient (m/s)","Mass conservation residual (m/s)"};
wave[lesson_]:=If[lesson,{9.81,40.,1025.,.0001,.2,400000.},{9.81,100.,1025.,.0001,.5,500000.}];
(* Evaluate a single binary64 division, with one rounding to nearest.
   Times with a precomputed reciprocal can round twice. *)
quotient64[a_,b_]:=Module[{q=SetPrecision[a,Infinity]/SetPrecision[b,Infinity],unit},
 If[q==0,Return[0.]];unit=2^(Max[-1022,Floor[Log[2,Abs[q]]]]-52);N[Round[q/unit] unit,MachinePrecision]];
sample[inputs_,x_,y_,t_,python_:False]:=Quiet@Check[Module[
 {g,h,rho,f,a,w,c,r,k,omega,theta,decay,z,u,rate,stretch,values},
 If[Length[inputs]!=6 || !AllTrue[inputs,finite[#] && #>0&] || !AllTrue[{x,y,t},finite] || y<0,Return[$Failed]];
 {g,h,rho,f,a,w}=inputs;c=Sqrt[g h];r=quotient64[c,f];
 If[!TrueQ[0<c && 0<r && finite[r]],Return[$Failed]];
 k=quotient64[N[2 Pi],w];omega=c k;theta=k x-omega t;decay=Exp[quotient64[-y,r]];z=a decay Cos[theta];u=Sqrt[quotient64[g,h]];
 (* Fold enforces the left-to-right product used by both originals. *)
 rate=Fold[Times,{a,decay,omega,Sin[theta]}];stretch=h (If[python,(-u a) decay,-u (a decay)] k Sin[theta]);
 values={c,r,z,rho g z,u z,0.,rate,stretch,rate+stretch};
 If[AllTrue[values,finite],values,$Failed]],$Failed];
energyFraction[r_,d_]:=If[!finite[d] || d<0,$Failed,With[{q=d/r},If[q<.001,2 Exp[-q] Sinh[q],1-Exp[-2 q]]]];
calculateKelvinWave[g_:9.81,h_:100.,rho_:1025.,f_:.0001,a_:.5,w_:500000.,x_:100000.,y_:50000.,t_:3600.]:=
 Module[{v=sample[{g,h,rho,f,a,w},x,y,t,True]},If[v===$Failed,$Failed,
 AssociationThread[Join[{"phase_speed_m_s","rossby_radius_km"},keys[[16;;]]],ReplacePart[v,2->quotient64[v[[2]],1000]]]]];
report[lesson_,python_:False]:=Module[{p=wave[lesson],s,wall,crest,portion},
 s=sample[p,100000.,50000.,3600.,python];wall=sample[p,0.,0.,0.,python];
 crest=sample[p,0.,If[python,quotient64[s[[2]],1000] 1000.,s[[2]]],0.,python];
 portion=If[python,1-(quotient64[crest[[3]],wall[[3]]])^2,energyFraction[s[[2]],s[[2]]]];
 Join[p[[{1,2,4,5,6,3}]],{100000.,50000.,3600.,s[[1]],quotient64[s[[2]],1000],quotient64[quotient64[p[[6]],s[[1]]],3600],
 crest[[3]],wall[[5]],portion},s[[3;;]]]];
(* Format the exact represented binary number, including a carry into the exponent. *)
decimal[x_,n_,scientific_,python_]:=Module[{a=Abs[SetPrecision[x,Infinity]],e=0,i,s},
 If[scientific && a!=0,e=Floor[Log[10,a]]]; i=Round[a 10^(n-e)];
 If[scientific && i>=10^(n+1),i=Quotient[i,10];e++];
 s=IntegerString[i,10,Max[n+1,IntegerLength[i]]];s=StringDrop[s,-n]<>"."<>StringTake[s,-n];
 If[x<0,"-",""]<>s<>If[scientific,"e"<>If[e<0,"-",If[python,"+",""]]<>IntegerString[Abs[e],10,Max[If[python,2,1],IntegerLength[e]]],""]];
calculator[python_]:=Module[{csv=MemberQ[args,"--csv"],v,number},
 If[MemberQ[args,"-h"|"--help"],Print[If[python,"usage: kelvin_wave_calculator.py [-h] [--notebook-01] [--csv]\n\nCoastal Kelvin wave calculator\n\noptions:\n  -h, --help     show this help message and exit\n  --notebook-01  use lesson 01 inputs\n  --csv          print comma-separated values","coastal_kelvin_wave [--notebook-01] [--csv]"]];Return[]];
 If[Complement[args,{"--csv","--notebook-01"}]!={},Print["expected --notebook-01, --csv or --help"];Exit[If[python,2,1]]];
 v=report[MemberQ[args,"--notebook-01"],python];
 Print[If[csv,"quantity,value","Coastal Kelvin wave inputs"]];
 Do[If[csv,Print[keys[[j]],",",decimal[v[[j]],17,True,python]],
  If[j==10,Print["\nWave properties"]];If[j==16,Print["\nAt the observation point and time"]];
  number=decimal[v[[j]],10,0<Abs[v[[j]]]<.001,python];
  Print[StringPadRight[labels[[j]],46]," ",StringPadLeft[number,20]]],{j,22}]];
