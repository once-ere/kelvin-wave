study = "04-equatorial-topology";
keys = {"positive_frequency","north_to_equator_flux","full_charge","kelvin_frequency","yanai_frequency","yanai_group_speed","kelvin_crossing","yanai_crossing","amplitude_at_unit_latitude"};
{experimentHeader,graphHeader,fieldHeader} = {"polar_intervals,azimuth_intervals,uniform_mesh,warped_mesh_with_phase_change","Eastward wavenumber (scaled),Kelvin,Yanai, positive frequency","Eastward distance (scaled),Northward distance (scaled),Relative height"};
{gx,mx,my,px,gy,py,limit} = N[{{-4,4},{0,8},{-4,4},{-6,6},{-5,5},{-1.2,1.2},1}];
experimentError = 2 10^-12;

(* The complex inner products are invariant around a cell under changes
   of the arbitrary phase at each vertex. Sum oriented angles before division. *)
mode[t_,p_,phase_]:=Exp[I phase]/Sqrt[2.] {Cos[p]+I Cos[t] Sin[p],Sin[p]-I Cos[t] Cos[p],Sin[t]};
chern[n_Integer,warp_,twist_]:=Module[{m,t,p,a,b,c,d,z,total=0.},
 need[n>=4 && Abs[warp]<1,"invalid spherical mesh"];
 m=Table[t=N[Pi] j/n;p=N[Pi] k/n; mode[t+warp Sin[t],p,twist Sin[2 p+3 t]],{j,0,n},{k,0,2 n}];
 Do[a=m[[j,k]];b=m[[j+1,k]];c=m[[j+1,k+1]];d=m[[j,k+1]];
   z=(Conjugate[a].b) (Conjugate[b].c) (Conjugate[c].d) (Conjugate[d].a);
   need[Abs[z]>10^-10,"degenerate overlap"];total-=Arg[z],{j,n},{k,2 n}]; total/(2. Pi)];
yanai[k_]:=.5 (k+Sqrt[k^2+4.]);
scalars[]:={Sqrt[3.],1.,chern[24,0.,0.],1.,yanai[1.],yanai[1.]/Sqrt[5.],.5,-1.5,Exp[-.5]};
experiment[]:=Table[{n,2 n,chern[n,0.,0.],chern[n,.35,7.]},{n,{6,12,24,48,96}}];
curves[k_]:={k,yanai[k]};
field[x_,y_,t_]:=Exp[-.5 y^2] Cos[2. Pi (x-t)/4];
mapDuration[]=4.;duration[]=4. Pi;
profiles[x_,t_]:={Cos[.5 (x-t)],Cos[-1.5 x-yanai[-1.5] t]};
