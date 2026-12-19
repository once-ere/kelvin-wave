study = "03-rotating-channel";
keys = {"linear_speed_m_s","radius_m","nonlinearity_per_s","crossing_s","steepening_factor","dispersion_m3_s","pulse_speed_m_s","pulse_scale_m","far_wall_peak_mm"};
{experimentHeader,graphHeader,fieldHeader} = {"samples_per_pulse_scale,relative_residual","Distance in a frame moving at the linear speed (m),Initial wave,85% of crossing time","Distance along the channel (m),Across channel (m),Surface elevation (mm)"};
{gx,mx,my,px,gy,py,limit} = N[{{-4,4},{0,12},{0,2},{-3,6},{-4,4},{0,5},4}];
experimentError = 3 10^-10;

depth=.10; amplitude=.004;
speed[]=Sqrt[9.81 depth]; radius[]=speed[]/0.25;
expMinusOne[x_]:=If[Abs[x]<.001,2 Exp[x/2] Sinh[x/2],Exp[x]-1];
nonlinear[w_:2.]:=With[{q=w/radius[]},speed[]/depth expMinusOne[-3 q]/expMinusOne[-2 q]];
alpha=nonlinear[];dispersion[]=speed[] depth^2/6;crossing[]=8/(2 Pi amplitude alpha);
scale[]=Sqrt[12 dispersion[]/(alpha amplitude)];pulseSpeed[]=speed[]+alpha amplitude/3;
pulse[z_]:=amplitude/Cosh[z/scale[]]^2;
(* Before crossing the characteristic map is monotone. *)
steepening[x_,t_]:=Module[{d=alpha amplitude t,lo,hi,mid},
 need[0<=t<crossing[],"invalid crossing time"]; lo=x-d;hi=x+d;
 Do[mid=(lo+hi)/2;If[mid+d Cos[2. Pi mid/8]<x,lo=mid,hi=mid],{60}];
 amplitude Cos[2. Pi ((lo+hi)/2)/8]];
residual[n_]:=Module[{h=scale[]/n,z=.3 scale[],a,second},
 a=pulse[z];second=(pulse[z+h]-2 a+pulse[z-h])/h^2;
 Abs[(speed[]-pulseSpeed[]) a+alpha a^2/2+dispersion[] second]/(amplitude (pulseSpeed[]-speed[]))];
scalars[]:={speed[],radius[],alpha,crossing[],1/(1-.85),dispersion[],pulseSpeed[],scale[],1000 amplitude Exp[-2/radius[]]};
experiment[]:=Table[{n,residual[n]},{n,{8,16,32,64,128,256}}];
curves[x_]:=1000 {steepening[x,0],steepening[x,.85 crossing[]]};
field[x_,y_,t_]:=1000 pulse[x-2-pulseSpeed[] t] Exp[-y/radius[]];
mapDuration[]=8/pulseSpeed[]; duration[]=120.;
heightMM[a_,x_,t_]:=With[{v=alpha a/3},1000 a/Cosh[(x-v t)/Sqrt[4 dispersion[]/v]]^2];
profiles[x_,t_]:=heightMM[#,x,t]& /@ {amplitude,amplitude/2};
