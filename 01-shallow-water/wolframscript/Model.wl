study = "01-shallow-water";
keys = {"speed_m_s","radius_km","period_hours","crest_at_radius_m","wall_velocity_m_s","energy_fraction_inside_radius"};
{experimentHeader,graphHeader,fieldHeader} = {"samples_per_wavelength,x_momentum,y_momentum,continuity","Distance from shore (km),Crest height,Wave energy per area","Eastward distance (km),Offshore distance (km),Surface elevation (m)"};
{gx,mx,my,px,gy,py,limit} = N[{{0,800},{0,800},{0,600},{0,800},{0,1},{-15,15},0.2}];
experimentError = 10^-13;

gravity=9.81; depth=40.; rotation=0.0001; wavelength=400000.; amplitude=0.2;
speed[]=Sqrt[gravity depth]; radius[]=speed[]/rotation;
elevation[x_,y_,t_]:=amplitude Exp[-y/radius[]] Cos[2. Pi (x-speed[] t)/wavelength];
velocity[x_,y_,t_]:=speed[] elevation[x,y,t]/depth;
duration[]=wavelength/speed[]/3600.; mapDuration[]=duration[];
scalars[]:={speed[],radius[]/1000,duration[],elevation[0,radius[],0],velocity[0,0,0],1-Exp[-2.]};
(* Normalize the three central differences by the respective leading terms. *)
residuals[n_]:=Module[{x=.19 wavelength,y=.7 radius[],dx=wavelength/n,dy=radius[]/n,
 dt=.37 wavelength/(n speed[]),k=2. Pi/wavelength,sx,sy,du,dh,ux},
 sx=(elevation[x+dx,y,0]-elevation[x-dx,y,0])/(2 dx);
 sy=(elevation[x,y+dy,0]-elevation[x,y-dy,0])/(2 dy);
 du=(velocity[x,y,dt]-velocity[x,y,-dt])/(2 dt);
 dh=(elevation[x,y,dt]-elevation[x,y,-dt])/(2 dt);
 ux=(velocity[x+dx,y,0]-velocity[x-dx,y,0])/(2 dx);
 Abs[{(du+gravity sx)/(gravity k amplitude),
 (rotation velocity[x,y,0]+gravity sy) radius[]/(gravity amplitude),
 (dh+depth ux)/(k speed[] amplitude)}]];
experiment[]:=Table[Prepend[residuals[n],n],{n,{16,32,64,128,256,512}}];
curves[x_]:=With[{z=elevation[0,x 1000,0]/amplitude},{z,z^2}];
field[x_,y_,t_]:=elevation[1000 x,1000 y,3600 t];
heightCM[h_,x_,t_]:=With[{c=Sqrt[gravity h]},100 amplitude Exp[-100000 rotation/c] Cos[2. Pi (1000 x-c 3600 t)/wavelength]];
profiles[x_,t_]:=heightCM[#,x,t]& /@ {depth,10.};
