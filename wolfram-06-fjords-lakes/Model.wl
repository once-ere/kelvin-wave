study = "06-fjords-lakes";
keys = {"fjord_speed_m_s","lake_speed_m_s","fjord_radius_km","lake_radius_km","fjord_energy_J_m2","lake_energy_J_m2","fjord_loss_W_m2","lake_loss_W_m2","fjord_current_mm_s","lake_current_mm_s","fjord_dissipation_W_kg","lake_dissipation_W_kg","fjord_diffusivity_m2_s","lake_diffusivity_m2_s","fjord_lost_fraction","lake_lost_fraction"};
{experimentHeader,graphHeader,fieldHeader} = {"basin,x_m,fraction,flux_ratio,energy_J_m2,loss_W_m2,force_N_m2,current_m_s,dissipation_W_kg,diffusivity_m2_s","Distance along the shore (km),Fjord,Lake","Distance from the mouth (km),Offshore distance (km),Interface depression (m)"};
{gx,mx,my,px,gy,py,limit} = N[{{0,40},{0,40},{0,8},{0,40},{0,8},{-1.2,1.2},1.5}];
experimentError = 10^-14;

(* Upper and lower depth, reduced gravity, rotation rate, density, amplitude,
   decay length and mixing-layer thickness use metres, seconds and kilograms. *)
basin[name_,h_,l_,g_,f_,rho_,a_,decay_,layer_]:=<|"name"->name,"upper"->h,"lower"->l,
 "gravity"->g,"rotation"->f,"density"->rho,"amplitude"->a,"decay"->decay,"layer"->layer|>;
fjord=basin["fjord",20.,180.,.02,.00012,1025.,1.5,40000.,8.];
lake=basin["lake",10.,40.,.01,.0001,1000.,.6,60000.,4.];
speed[b_]:=Sqrt[b["gravity"] b["upper"] b["lower"]/(b["upper"]+b["lower"])];
radius[b_]:=speed[b]/b["rotation"];
envelope[b_,x_,y_]:=b["amplitude"] Exp[-x/b["decay"]-y/radius[b]];
budget[b_,x_,y_:0.,fraction_:.5,ratio_:.2]:=Module[{energy,loss,force,u,mass,remaining,dissipation},
 need[0<=fraction<=1&&ratio>=0,"invalid partition"];
 energy=.5 b["density"] b["gravity"] envelope[b,x,y]^2;
 loss=2 speed[b] energy/b["decay"];force=fraction loss/speed[b];
 mass=b["density"] b["layer"];u=force 86400/mass;remaining=loss-force u;
 need[remaining>=0&&u<.1 speed[b],"weak-current assumption failed"];
 dissipation=remaining/(mass (1+ratio));
 {energy,loss,force,u,dissipation,ratio dissipation/(b["gravity"]/b["layer"])}];
scalars[]:=With[{a=budget[fjord,0],b=budget[lake,0]},
 {speed[fjord],speed[lake],radius[fjord]/1000,radius[lake]/1000,a[[1]],b[[1]],a[[2]],b[[2]],
 1000 a[[4]],1000 b[[4]],a[[5]],b[[5]],a[[6]],b[[6]],1-Exp[-80000/fjord["decay"]],1-Exp[-80000/lake["decay"]]}];
experiment[]:=Flatten[Table[Join[{b["name"],x,f,r},budget[b,x,0,f,r]],
 {b,{fjord,lake}},{x,0,40000,1000},{f,{0.,.5,1.}},{r,{.05,.2}}],3];
curves[x_]:=(1000 budget[#,1000 x][[4]]& /@ {fjord,lake});
field[x_,y_,t_]:=envelope[fjord,1000 x,1000 y] Cos[2. Pi (1000 x/speed[fjord]-3600 t)/43200];
mapDuration[]=12.;duration[]=12.;
relative[b_,x_,t_,period_]:=envelope[b,1000 x,0]/b["amplitude"] Cos[2. Pi (1000 x/speed[b]-3600 t)/period];
profiles[x_,t_]:={relative[fjord,x,t,43200],relative[lake,x,t,40000/speed[lake]]};
