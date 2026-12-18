# 5 · More water vapour, faster waves?

**Convection** is vertical motion that redistributes heat and moisture. Rising moist air cools. As vapour condenses into droplets it releases heat. An **equatorial Kelvin wave** is a disturbance travelling eastward close to the equator, confined there by rotation and a north–south pressure difference. When the wave organizes rising air and the resulting heating changes the wave in return, it is a **convectively coupled equatorial Kelvin wave** (CCKW).

We will warm a hypothetical atmosphere by four kelvin, calculate two possible changes in speed and test whether rainfall fluctuations have to increase. The inputs are chosen to isolate mechanisms. They do not describe a particular future year.

## Estimate the moisture change

Temperature $T$ is absolute temperature in kelvin (K). Set its starting value $T_0=300$ K and its increase $\Delta T=4$ K. **Saturation vapour pressure** $e_s$ is the vapour pressure in equilibrium with liquid water. The **Clausius–Clapeyron relation** in the ideal vapour approximation is
$$\frac{d\ln e_s}{dT}=\frac{L_v}{R_vT^2}.$$
Here $\ln$ is the natural logarithm, $L_v=2.5\times10^6$ joules per kilogram is the heat needed to vaporize water and $R_v=461$ joules per kilogram per kelvin is the rounded gas constant for water vapour. Treat both as constant. Integration gives the ratio
$$Q=\frac{e_s(T_0+\Delta T)}{e_s(T_0)}=\exp\left[\frac{L_v}{R_v}\left(\frac1{T_0}-\frac1{T_0+\Delta T}\right)\right],$$
where $\exp$ reverses the natural logarithm. Assume the mass of water vapour available per unit horizontal area, $M$, scales as $M_0Q$ with $M_0=40$ kilograms per square metre. This extra assumption represents roughly unchanged relative humidity, the fraction of saturation present, and a similar vertical structure. Expect $Q=1.269$.

```posim
let initial = 300
let warming = 4
def moisture(change) { exp(2500000/461*(1/initial-1/(initial+change))) }
let factor = moisture(warming)
factor
```

## Couple rain to motion

Use metres (m) and seconds (s). Let $x$ point east, $y$ north and $t$ denote time. Let $u$ be the eastward lower-level wind perturbation and $\phi$ a pressure variable whose negative horizontal gradient gives acceleration. Subscripts denote partial derivatives. Take northward velocity zero. **Convergence**, $-u_x$, means air is coming together. A **rainfall anomaly** $P$ is a deviation from background rainfall, positive for wetter conditions. Assume fast condensation and use $P=-M u_x$, neglecting moisture storage.

Define $S$ as the squared speed without heating, in m²/s². A heating coefficient $a=16.875$ converts rain into a pressure tendency, so $aM$ has the same units as $S$. Let $\beta=2.3\times10^{-11}$ per metre per second be the northward gradient of the rotational deflection rate. Adopt the following simplified lower-level equations
$$u_t=-\phi_x,\qquad \beta y u=-\phi_y,\qquad \phi_t+S u_x=-aP.$$
The minus sign represents the opposing effect of heating on pressure buildup during convergence. Eliminate rain to obtain $\phi_t+(S-aM)u_x=0$. Differentiating the wind equation in time now gives $u_{tt}=(S-aM)u_{xx}$. An eastward wave has speed $c=\sqrt{S-aM}$ provided $S>aM$. The feedback changes speed but supplies no growth rate in this instantaneous model.

Set $S_0=900$ m²/s². First hold $S$ fixed, then choose $S=S_0(1+b\Delta T)$ with $b=0.06$ per kelvin. This is a linear change per degree relative to the baseline squared speed. The two choices deliberately straddle the value $b_* = aM_0(Q-1)/(S_0\Delta T)$ that keeps $c$ unchanged. Expect 15.00 m/s initially, 6.61 and 16.12 m/s when warm, and $b_*=0.05035$ per kelvin.

```posim
let water = 40
let heating = 16.875
let dry = 900
def coupled(change,response) { sqrt(dry*(1+response*change)-heating*water*moisture(change)) }
coupled(0,0)
coupled(warming,0)
let fast = coupled(warming,0.06)
fast
heating*water*(factor-1)/(dry*warming)
```

![Speed can rise or fall as the dry restoring term changes](graphs/comparison.png)

## Distinguish rainfall from speed

Let $U$ be the maximum wind anomaly and $k=2\pi/\lambda$ the angular wavenumber for wavelength $\lambda=6000$ kilometres (km). A full turn is $2\pi$ radians. With $\phi=cu$, the northward equation gives a width $L=\sqrt{c/\beta}$ and wind
$$u=U\exp[-y^2/(2L^2)]\cos[k(x-ct)].$$
The resulting rainfall has the same envelope with a sine instead of the cosine and peak $MkU$. One kilogram of liquid water per square metre is one millimetre (mm) of rain. Multiply by 86,400 seconds per day. At $U=1$ m/s expect 3.62 then 4.59 mm/day. Reducing $U$ to 0.7 m/s in the warm case gives 3.21 mm/day. The faster warm case has period 4.31 days and width 837 km.

```posim
let wavelength = 6000000
def rain(change,wind) { 86400*water*moisture(change)*2*pi*wind/wavelength }
rain(0,1)
rain(warming,1)
rain(warming,0.7)
wavelength/fast/86400
sqrt(fast/2.3e-11)/1000
```

![Rainfall relative to a background in the faster warm case](figures/field.png)

### Video · Play the warm case

<video controls preload="metadata" width="100%" src="videos/wave.webm">Play the warm case</video>

Red marks convergence and extra rain. Blue indicates a deficit relative to the background. The initial maximum is a quarter wavelength east of the maximum eastward wind. The plotted field repeats every wavelength.

## Claims

- [Penn State's atmospheric science course](https://courses.ems.psu.edu/meteo300/book/export/html/2) gives the saturation relation. The moisture scaling, immediate rain response and two dry restoring terms are illustrative assumptions.
- [Chien and colleagues, 2024](https://doi.org/10.1029/2024MS004378) varied ocean temperature on an idealized ocean-covered planet. Their simulated waves sped up by about 7.1 percent per kelvin and weakened in amplitude by 4.7 percent per kelvin. Their analysis discusses changing interaction between vertical patterns of atmospheric motion.
- [Bartana and colleagues, 2022 conference abstract](https://doi.org/10.5194/egusphere-egu22-1083) compared 13 climate models. They found increased Kelvin wave power and faster propagation in their projections. Power measures variability in selected ranges of frequency and wavenumber. They examined outgoing radiation and upper winds. Neither diagnostic is identical to the imposed wind or peak rainfall in this exercise. These findings do not establish a universal local rainfall change.

## Hypothesis

At fixed wavelength, a wetter atmosphere still gives smaller rain fluctuations if the wind amplitude ratio is below $1/Q$, about 0.788. Test this against the [153 model combinations](calculations/experiment.csv). The **variance**, the mean squared departure over a cycle, equals half the squared peak for a sinusoid. Rust averages 256 samples and checks that identity, the pressure threshold, the saturation slope and the wind derivative. Background winds, delayed heating, cloud structure and wave generation are outside this calculation.
