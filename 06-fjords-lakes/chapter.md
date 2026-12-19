# 6 · Internal Kelvin waves, mean currents and mixing in fjords and lakes

## Expert treatment · Two layers and one direction of propagation

A **fjord** is a glacially carved inlet connected to the sea. In a fjord or a lake, lighter water can lie above denser water. An **internal wave** propagates along the boundary between them, called the interface. A coastal **Kelvin wave** has a shore-normal pressure gradient balancing the effect of rotation on its alongshore current. This permits an oscillation with zero velocity through the shore.

Let $x$ measure distance along the direction of propagation, $y$ distance offshore to the left and $t$ time. Use metres (m), seconds (s) and kilograms (kg). Subscripts $x,y,t$ on fields mean partial derivatives. Number the upper and lower layers 1 and 2. Write $H_1,H_2$ for their resting thicknesses, $\rho_1,\rho_2$ for densities (mass per volume) and $\rho$ for a common density in the acceleration terms. Retain the small positive density difference in the buoyancy force. With $g$ the magnitude of gravity, **reduced gravity** is $g'=g(\rho_2-\rho_1)/\rho$. Let $f>0$ be the local Coriolis parameter, the signed rotation coefficient. Take a fixed upper boundary and a flat bed.

Let $d$ be downward displacement of the interface. The thickness changes are $+d$ and $-d$. Write $u_1,u_2$ for alongshore velocities independent of depth within each layer. Neglect products of disturbances and assume the wavelength is much longer than the depth. Conservation of volume gives

$$
d_t+H_1u_{1x}=0,\qquad -d_t+H_2u_{2x}=0.
$$

For a wave translating at constant speed $c$ with zero background current, $d_t=-cd_x$ gives $u_1=cd/H_1$ and $u_2=-cd/H_2$. At a fixed depth below the interface, lowering the interface by $d$ replaces a thickness $d$ of dense water by light water. The pressure change relative to the common lid contribution is $-\rho g'd$ because the column weighs less per unit area. Subtract the lower horizontal acceleration from the upper. The common pressure contribution cancels, leaving $(u_1-u_2)_t=-g'd_x$. Substitution gives

$$
c^2\left(\frac1{H_1}+\frac1{H_2}\right)=g',\qquad
c=\sqrt{\frac{g'H_1H_2}{H_1+H_2}}.
$$

The transverse difference is $f(u_1-u_2)=-g'd_y$. Eliminate the velocity difference using the same speed relation. Then $d_y=-fd/c$. The **internal deformation radius** $R=c/f$ is the distance over which amplitude falls by a factor $e$, the base of natural logarithms.

![Fjord with an imposed oscillation at the mouth and lake with one circuit measured from the source.](figures/geometry.png)

## Expert treatment · From amplitude to energy flux

Let $A_0$ be the starting amplitude at the shore, $L$ the alongshore distance over which amplitude falls by a factor $e$, $T$ the time for one oscillation and $h$ the thickness of the layer receiving the modelled forcing. A kilometre (km) is 1,000 m. These are illustrative basins.

| Quantity | Fjord | Lake |
|---|---:|---:|
| $H_1,H_2$ (m) | 20, 180 | 10, 40 |
| $g'$ (m/s²) | 0.020 | 0.010 |
| $\rho$ (kg/m³) | 1025 | 1000 |
| $f$ (s⁻¹) | 0.00012 | 0.00010 |
| $A_0$ (m) | 1.5 | 0.6 |
| $L$ (km) | 40 | 60 |
| $h$ (m) | 8 | 4 |

Prescribe **attenuation**, a decrease of amplitude with distance, by

$$
A(x,y)=A_0 e^{-x/L-y/R},\qquad
d(x,y,t)=A(x,y)\cos\left[\frac{2\pi}{T}\left(\frac{x}{c}-t\right)\right].
$$

The fjord source has $T=43{,}200$ s, or 12 hours. The lake has one wavelength along a path of length $P=40{,}000$ m, giving $T=P/c$, about 39.28 hours. The position $P$ means immediately before the local source restores the amplitude for the next lap. Ignore reflection and curvature. The prescribed decay makes the translating, lossless velocity relations approximate. We use them locally, neglecting envelope derivatives relative to phase derivatives. Their ratio is $1/(kL)$ with angular wavenumber $k=2\pi/(cT)$, about 0.103 and 0.106 respectively. The imposed envelope describes a forced, damped system.

The gravitational restoring force per unit area has magnitude $\rho g'|d|$. Integrating the opposing force from zero displacement gives potential energy $\rho g'd^2/2$ per area. Kinetic energy per area is

$$
\frac{\rho}{2}(H_1u_1^2+H_2u_2^2)
=\frac{\rho c^2d^2}{2}\left(\frac1{H_1}+\frac1{H_2}\right)=\frac{\rho g'd^2}{2}.
$$

Let angle brackets denote the average over one period. Since $\langle\cos^2\rangle=1/2$, total mean wave energy per area is $E=\rho g'A^2/2$ in joules per square metre. All wavelengths have the same leading speed here, so the energy flux, power crossing a section per unit width, is $cE$. A watt (W) is one joule per second. The incoming flux minus outgoing flux across a short segment, divided by its length, gives power lost per area

$$
D=-\partial_x(cE)=\frac{2cE}{L}.
$$

The factor two follows by differentiating $e^{-2x/L}$. Over a distance $X$, the fraction of incoming flux lost is $1-e^{-2X/L}$.

## Expert treatment · Momentum transfer and energy partition

A **mean current** $U$ is the alongshore velocity averaged over oscillations at a fixed position. For a linear wave of angular frequency $\omega=2\pi/T$, the quantity $E/\omega$ is wave action per area. Its product with $k$ is **wave pseudomomentum** per area, a measure of directed propagation entering wave–mean interaction theory. Here $kE/\omega=E/c$ and its flux is $E$. The convergence of this flux is $-\partial_xE=D/c$. Inferring a local force on a particular layer requires an assumption about where momentum goes.

Assign a fraction $\chi=0.5$ of the flux convergence to this layer, with the remainder transferred to other layers or boundaries. Its force per area is $F=\chi D/c$. Let $\tau=86{,}400$ s be the time for unforced velocity to decay to $1/e$ of its initial value under linear drag. The mean momentum equation and its steady solution are

$$
\rho h\,\frac{dU}{dt}=F-\frac{\rho hU}{\tau},\qquad U=\frac{F\tau}{\rho h}.
$$

The work rate per area is $FU=\rho hU^2/\tau$. The fraction of wave power used is $\chi U/c$, much smaller than $\chi$ in this example. At the fjord source $U/c=0.010125$. Neglecting the effect of the current on the wave is a leading-order approximation. The code rejects $U\ge0.1c$ as outside its chosen range.

**Irreversible mixing** redistributes water of different densities in a way that cannot be undone by reversing the wave. Let $\epsilon$ be the rate per mass at which viscosity converts turbulent kinetic energy to heat, and $B$ the rate per mass spent raising gravitational potential energy by mixing. Prescribe the ratio $\Gamma=B/\epsilon=0.2$ and assign all power remaining after mean work to these two processes. Let $z$ increase upward. In a layer where density decreases by $\rho_2-\rho_1$ over thickness $h$, the squared frequency of small vertical buoyancy oscillations is $N^2=-(g/\rho)\partial_z\rho\simeq g'/h$. The vertical density diffusivity $K_\rho$ is the coefficient multiplying the negative mean density gradient to give the turbulent density flux. Under the assumed local balance $B=K_\rho N^2$,

$$
D=FU+\rho h(\epsilon+B),\qquad
\epsilon=\frac{D-FU}{\rho h(1+\Gamma)},\qquad
K_\rho=\frac{\Gamma\epsilon}{N^2}.
$$

A microwatt is one millionth of a watt. The figure shows area rates rounded separately to three decimals. Drag work has already been counted in the first branch.

![Fjord loss of 691.875 microwatts per square metre divides into current work and a remainder split between heat and mixing.](figures/balance.png)

## High-school treatment · What two instruments can measure

A temperature sensor at a fixed depth can alternately encounter warm upper water and cold lower water as the interface passes. If both layers return to their old positions without exchanging water, the sensor has recorded a large change even though no permanent mixing occurred. To look for mixing, measure density at many depths before and after complete cycles. A wider transition between the layers can be evidence of mixing if transport of different water into the region has also been accounted for.

A current meter measures speed and direction at one place. Suppose equal time intervals give $+26$ and $-14$ millimetres per second (mm/s), where positive means along the wave path. Their average is $(26-14)/2=6$ mm/s. This illustrates how a persistent current can coexist with a larger reversing motion. The wave speed is a third quantity. A pattern moving at 0.6 m/s travels $0.6(12)(3600)=25{,}920$ m in 12 hours. A water parcel need not travel that far.

In the first diagram the fjord receives a new oscillation every 12 hours. The lake wave takes about 39 hours to go around once. After the first 40 km the fjord wave has about 37% of its original amplitude. Its energy depends on the **square** of amplitude. About $(0.368)^2=0.135$ of its starting energy per area remains, so roughly 86.5% has been lost.

The second diagram tracks energy per second over one square metre. Of the 691.875 microwatts lost near the source, about 3.503 go into maintaining the current. That leaves about 688.372. The assumed ratio of mixing to heat is one to five. Dividing the remainder into six equal parts gives about 114.73 for mixing and 573.64 for heat. A different allocation would give a different answer with exactly the same movie of the interface.

## Worked calculations · Speed, confinement and energy

Within every pair the fjord is first. Expect speeds of 0.600 and 0.28284 m/s, then offshore decay distances 5.000 and 2.8284 km.

```posim
def internal(reduced,top,bottom) { sqrt(reduced*top*bottom/(top+bottom)) }
let fjord = internal(0.02,20,180)
let lake = internal(0.01,10,40)
fjord
lake
fjord/0.00012/1000
lake/0.0001/1000
```

At $x=y=0$ the two energies are 23.0625 and 1.800 joules per square metre. The losses are $6.91875\times10^{-4}$ and $1.69706\times10^{-5}$ W/m².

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

## Worked calculations · Mean current and mixing

The current estimates at the sources are 6.075 and 0.648 mm/s. The graph uses the same coefficients all along each shore. Within either basin $U$ falls as $A^2$.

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

![Steady mean current against alongshore distance. Both curves decrease with distance at fixed parameters.](graphs/comparison.png)

The variables ending in `heat` represent $\epsilon$. Expect $7.00\times10^{-8}$ and $3.53\times10^{-9}$ W/kg, then diffusivities $5.60\times10^{-6}$ and $2.83\times10^{-7}$ m²/s. The last two outputs are fractions of energy flux lost over 40 km, 0.8647 and 0.7364.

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

![Fjord interface depression at the initial time. The signal decreases offshore and along the shore.](figures/field.png)

In 12 hours the phase that starts at the mouth reaches 25.92 km. Red indicates downward displacement. The map records the sign and size of $d$.

<video controls preload="metadata" width="100%" src="videos/wave.webm">A full forcing cycle at the fjord mouth</video>

The second movie plots $d(x,0,t)/A_0$. At 4.8 hours the phase initially at the source has travelled 10.368 km in the fjord and 4.888 km in the lake. Because amplitude varies with distance, a local maximum of the plotted curve lies slightly behind that phase. At 12 hours the lake has completed only about 31% of a circuit.

![Two shoreline profiles at 4.8 hours. The lake has a longer wavelength and a slower propagation speed.](graphs/profiles.png)

<video controls preload="metadata" width="100%" src="videos/profiles.webm">Fjord and lake at matched times over twelve hours</video>

## Claims

[Støylen and Fer](https://npg.copernicus.org/articles/21/87/2014/) modelled tidal forcing in an Arctic fjord. [The Lake Geneva study](https://www.sciencedirect.com/science/article/abs/pii/S0380133013001305) investigates near-bed velocity gradients and mixing. Our basin inputs are hypothetical. [Weber](https://doi.org/10.1002/2016JC012377) considers the vertical structure of wave-driven currents. The present layer budget omits particle drift, return circulation and feedback on wave speed. [Osborn](https://journals.ametsoc.org/view/journals/phoc/10/1/1520-0485_1980_010_0083_eotlro_2_0_co_2.xml) derived a bound under specific turbulence assumptions. The chosen ratio 0.2 is a sensitivity parameter. Scattering and remote energy loss would reduce the power available locally.

## Hypothesis

As $L$ tends to infinity at fixed amplitude, $D$ tends to zero. Both $U$ and the inferred $K_\rho$ must vanish in this model even though the interface continues to move. Rust tests the limit, integrates $D$ over 4,096 intervals to recover $c[E(0,y)-E(P,y)]$ and checks the power partition. The [492 cases](calculations/experiment.csv) vary basin, distance, momentum fraction and mixing ratio. The [calculator comparisons](verification/comparisons.csv) report independent numerical checks.
