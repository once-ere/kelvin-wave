# 6 · Where does a fading internal wave's energy go?

A **fjord** is a deep coastal inlet carved by ice. A lake is an inland water body. Both can contain lighter water above denser water. A displacement of their boundary, the **interface**, can travel as an **internal wave**. When planetary rotation balances a sideways pressure slope and holds that wave against a shore, it is an **internal Kelvin wave**. A **mean flow** is the current remaining after averaging over many oscillations at a fixed place. **Mixing** here means irreversible redistribution of density across layers. A reversible rise and fall of the interface alone provides no evidence of mixing.

We will compare two hypothetical basins. Predict how much power an attenuating wave loses, how much drives a mean current and how much remains available for turbulence. The calculation gives conditional estimates, with the assumptions open to inspection.

## Choose the basins

Use metres (m), seconds (s) and kilograms (kg). Density $\rho$ is mass per unit volume. The **reduced gravity** $g'$ is gravitational acceleration times the density jump divided by a representative density. It sets the restoring force for interfacial motion. The **Coriolis parameter** $f$ is the local signed rate of horizontal deflection due to rotation. Take it positive so propagation keeps the shore on the right.

| Input | Fjord | Lake |
|---|---:|---:|
| Upper and lower resting depths $H_1,H_2$ (m) | 20, 180 | 10, 40 |
| Reduced gravity $g'$ (m/s²) | 0.020 | 0.010 |
| Density $\rho$ (kg/m³) | 1025 | 1000 |
| Rotation $f$ (per second) | 0.00012 | 0.00010 |
| Initial interface amplitude $A_0$ (m) | 1.5 | 0.6 |
| Amplitude decay length $L$ (km) | 40 | 60 |
| Thickness $h$ receiving the forcing (m) | 8 | 4 |

For wavelength much greater than depth and a fixed top surface, conservation of each layer's volume gives velocities $cd/H_1$ and $-cd/H_2$ for a downward interface displacement $d$ travelling at speed $c$. The pressure difference between layers gives $c^2(1/H_1+1/H_2)=g'$. Sideways balance gives amplitude decay over distance $R=c/f$, the internal deformation radius. Expect speeds 0.600 and 0.283 m/s, then radii 5.00 and 2.83 kilometres (km).

```posim
def internal(reduced,top,bottom) { sqrt(reduced*top*bottom/(top+bottom)) }
let fjord = internal(0.02,20,180)
let lake = internal(0.01,10,40)
fjord
lake
fjord/0.00012/1000
lake/0.0001/1000
```

## Calculate the wave energy removed

Let $x$ be distance along shore from the source, $y$ distance offshore and $t$ time. Assume the amplitude $A=A_0\exp(-x/L-y/R)$, with $\exp$ the natural exponential. Take $d=A\cos[2\pi(x/c-t)/T]$ with period $T$ and $2\pi$ radians in a full cycle. The fjord mouth is forced every 12 hours. For the lake take one wavelength around a 40 km perimeter, period about 39.3 hours, with a localized source replenishing the lost amplitude each lap. The shore is treated as locally straight. Results are per unit width along a wave path. No reflection is included.

Averaging $d^2$ over a period gives $A^2/2$. The kinetic energy from the two velocities equals the gravitational energy $\rho g'd^2/2$ at leading order. Thus **mean wave energy per area** is $E=\rho g'A^2/2$ in joules per square metre. Its **energy flux**, power passing per unit width, is $cE$. Lost power per area $D=-\partial_x(cE)=2cE/L$ follows by differentiating at fixed $y$. One watt is one joule per second. At the shore by the source expect 23.0625 and 1.800 joules per square metre, then about 0.000692 and 0.0000170 watts per square metre.

```posim
def wave_energy(density,reduced,amplitude) { density*reduced*amplitude*amplitude/2 }
let fjord_energy = wave_energy(1025,0.02,1.5)
let lake_energy = wave_energy(1000,0.01,0.6)
let fjord_loss = 2*fjord*fjord_energy/40000
let lake_loss = 2*lake*lake_energy/60000
fjord_energy
lake_energy
fjord_loss
lake_loss
```

## From wave forcing to a current

**Wave pseudomomentum** is a measure of directed wave motion. For this one-way wave it is energy times wavenumber divided by angular frequency, or $E/c$ per area. Its flux is $E$, so its loss per distance is $D/c$. Assume fraction $\chi=0.5$ of this loss drives a particular layer as a force per area $F=\chi D/c$. Remaining momentum may reach the bed or other layers. This fraction is a model input.

Represent friction by a drag time $\tau=86400$ s, the time for an unforced current to fall by a factor $\exp(-1)$. Let $U$ be the mean velocity. The local momentum budget $\rho h\,dU/dt=F-\rho h U/\tau$ gives the steady value $U=F\tau/(\rho h)$. Expect 6.075 and 0.648 millimetres per second (mm/s) at the sources. Both are small compared with the wave speeds. To leading order we neglect advection of the wave by this current. If the current were uniform it would add $U$ to the speed relative to the shore.

```posim
let share = 0.5
let dragtime = 86400
let fjord_force = share*fjord_loss/fjord
let lake_force = share*lake_loss/lake
let fjord_mean = fjord_force*dragtime/(1025*8)
let lake_mean = lake_force*dragtime/(1000*4)
1000*fjord_mean
1000*lake_mean
```

![Local forced currents in two basins](graphs/comparison.png)

The current falls as amplitude squared. The lake curve ends just before replenishment. These are local alongshore responses. A closed basin needs compensating circulation or exchanges between layers for continuity. This calculation does not solve that basin-wide return flow.

## Budget the remaining power

**Dissipation** $\epsilon$ is turbulent kinetic energy converted to heat per unit mass per second. Let $\Gamma$ be the ratio of power used in irreversible mixing to power dissipated as heat. Assume the work $FU$ on the mean current is lost to separate drag. Allocate the remaining wave power to turbulence in thickness $h$. Approximate the squared **buoyancy frequency**, the restoring strength for vertical parcel displacements, by $N^2=g'/h$ for a uniform density change over that thickness. Define **vertical diffusivity** $K_\rho$ as the coefficient relating vertical density transport to the negative density gradient. Equating the mixing rate per mass $K_\rho N^2$ to $\Gamma\epsilon$ gives
$$\epsilon=\frac{D-FU}{\rho h(1+\Gamma)},\qquad K_\rho=\frac{\Gamma\epsilon}{N^2}.$$
For $\Gamma=0.2$ expect $\epsilon$ near $7.00\times10^{-8}$ and $3.53\times10^{-9}$ watts per kilogram, and $K_\rho$ near $5.60\times10^{-6}$ and $2.83\times10^{-7}$ m²/s. Over 40 km the energy fractions lost are about 0.865 and 0.736.

```posim
let mixing_ratio = 0.2
let fjord_heat = (fjord_loss-fjord_force*fjord_mean)/(1025*8*(1+mixing_ratio))
let lake_heat = (lake_loss-lake_force*lake_mean)/(1000*4*(1+mixing_ratio))
fjord_heat
lake_heat
mixing_ratio*fjord_heat/(0.02/8)
mixing_ratio*lake_heat/(0.01/4)
1-exp(-2*40000/40000)
1-exp(-2*40000/60000)
```

![Internal interface initially depressed near the fjord mouth](figures/field.png)

### Video · Play the 12-hour fjord cycle

<video controls preload="metadata" width="100%" src="videos/wave.webm">Play the 12-hour fjord cycle</video>

A red depression travels about 25.9 km in a cycle. Both signs fade along and away from the shore. Colours track displacement. The mixing estimate requires the separate energy budget.

## Claims

- [Støylen and Fer, 2014](https://npg.copernicus.org/articles/21/87/2014/) modelled tide-driven internal motion in an Arctic fjord. [Kelvin waves in Lake Geneva](https://www.sciencedirect.com/science/article/abs/pii/S0380133013001305) examines bottom shear and mixing. The chosen basins are idealized examples.
- [Weber, 2017](https://doi.org/10.1002/2016JC012377) treats the depth dependence of currents generated by damped waves. The local fraction and drag model above is a simplifying assumption. It excludes the additional drift seen by following a moving particle.
- [Osborn, 1980](https://journals.ametsoc.org/view/journals/phoc/10/1/1520-0485_1980_010_0083_eotlro_2_0_co_2.xml) derived a bound under specific turbulence assumptions. Using 0.2 here is a sensitivity choice. Wave scattering, bottom losses, incomplete conversion to turbulence and spatially varying stratification all limit inference from amplitude alone.

## Hypothesis

If attenuation alone drives the modeled current, infinite decay length must give zero forcing and zero inferred diffusivity even for a visible wave. Rust tests this limit and integrates $D$ in 4096 intervals to recover the incoming minus outgoing energy flux. It also checks that mean drag, turbulent heat and mixing sum to the removed power. [Compare 492 combinations](calculations/experiment.csv) of basin, location, momentum fraction and mixing ratio.
