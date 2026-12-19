# 5 · Convectively coupled equatorial Kelvin waves in a warming climate

## Expert treatment · From vapour pressure to column moisture

**Convection** transports heat and water vertically through rising and sinking air. **Condensation** converts water vapour into liquid, releasing heat. An equatorial Kelvin wave is an eastward disturbance whose pressure gradient across the equator balances the effect of rotation on its eastward velocity. When the disturbance organizes convection and the associated heating modifies the disturbance in return, it is a **convectively coupled equatorial Kelvin wave** (CCKW). The calculation isolates one possible feedback.

Let $T$ be absolute temperature in kelvin (K). The saturation vapour pressure $e_s(T)$ is the partial pressure of water vapour in equilibrium with liquid water. Denote heat of vaporization per unit mass by $L_v$ and the gas constant for water vapour by $R_v$. The equilibrium Clapeyron equation is $de_s/dT=L_v/[T(v_v-v_l)]$, where $v_v,v_l$ are the volumes per unit mass of vapour and liquid. Neglect $v_l$ relative to $v_v$ and take ideal vapour, $v_v=R_vT/e_s$. With constant $L_v$ this gives the [Clausius–Clapeyron approximation](https://courses.ems.psu.edu/meteo300/book/export/html/584)

$$
\frac{1}{e_s}\frac{de_s}{dT}=\frac{L_v}{R_vT^2}.
$$

Starting at $T_0$ and warming by $\Delta T$, the integral on the left is the natural logarithm of the pressure ratio $Q$. On the right an antiderivative is $-L_v/(R_vT)$. Applying the natural exponential, the inverse of the natural logarithm, gives

$$
Q=\frac{e_s(T_0+\Delta T)}{e_s(T_0)}=
\exp\left[\frac{L_v}{R_v}\left(\frac{1}{T_0}-\frac{1}{T_0+\Delta T}\right)\right].
$$

Take $T_0=300$ K, $\Delta T=4$ K, $L_v=2.5\times10^6$ joules per kilogram and $R_v=461$ joules per kilogram per kelvin. The exponent is dimensionless. The local fractional rate at 300 K is $0.06026$ per kelvin. The finite change follows from integration.

Let $M$ denote the available mass of vapour per unit horizontal area. Prescribe $M=M_0Q$ with $M_0=40$ kilograms per square metre. This additional assumption represents approximately unchanged relative humidity (the ratio of actual to saturation vapour pressure) and a similar vertical distribution of moisture. Thermodynamics alone does not specify the changing atmospheric column.

## Expert treatment · A closed system for wind and pressure

Use metres (m), kilograms (kg) and seconds (s). Write $x,y$ for eastward and northward position and $t$ for time. Subscripts denote partial derivatives. Let $u$ be the departure of lower-level eastward wind from its background, taking the northward departure to be zero. Define a pressure variable $\phi$ in m²/s² whose negative horizontal gradient gives pressure acceleration. Near the equator the Coriolis parameter, the signed rotation coefficient, is $\beta y$ with $\beta=2.3\times10^{-11}$ m⁻¹ s⁻¹.

**Convergence** is the rate of horizontal contraction, here $-u_x$. In a strip of width $\Delta x$, incoming minus outgoing moisture transport per unit width transverse to the wind is $Mu(x)-Mu(x+\Delta x)$. Divide by $\Delta x$ and let the width tend to zero. For spatially uniform $M$ the result is $-Mu_x$. Assume instantaneous conversion of this net input to a rainfall anomaly $P$, the departure from mean precipitation in kg m⁻² s⁻¹. Thus $P=-Mu_x$. This neglects moisture storage, evaporation changes and delay between lifting and rain.

![At the initial time lower air moves together at 1500 kilometres and spreads apart at 4500 kilometres.](figures/geometry.png)

Let $S$ be the squared phase speed in the absence of heating. Phase speed means velocity of a fixed point of a repeating pattern. Use a positive coefficient $a$ to convert the rain anomaly to a lower-level pressure tendency. The assumed equations are

$$
u_t=-\phi_x,\qquad \beta yu=-\phi_y,\qquad
\phi_t+Su_x=-aP.
$$

The last sign specifies a vertical structure in which heating reduces the lower-level pressure increase caused by convergence. Here $\phi_t$ has units m² s⁻³, so $a$ has units m⁴ kg⁻¹ s⁻². Set $a=16.875$ in these units. Substituting for $P$ gives $\phi_t=-(S-aM)u_x$. Differentiating the wind equation in time and commuting derivatives gives

$$
u_{tt}=-\partial_x\phi_t=(S-aM)u_{xx},\qquad c=\sqrt{S-aM}.
$$

A propagating eastward solution requires $S>aM$. With $S=aM$ the restoring term vanishes. With $S<aM$ a sinusoid in space has exponential time dependence and the travelling solution used here fails. The implemented model rejects both cases. For a positive difference this instantaneous model changes the phase speed without specifying growth of the wave amplitude.

Set $S=S_0(1+b\Delta T)$, $S_0=900$ m²/s², where $b$ is the assumed fractional change of **squared** dry speed per kelvin relative to the initial value. Subtraction of the two squared coupled speeds gives

$$
c_{\rm warm}^2-c_{\rm initial}^2=S_0 b\Delta T-aM_0(Q-1).
$$

For $\Delta T>0$ and two real positive speeds, warming speeds up the wave precisely when $b>b_* = aM_0(Q-1)/(S_0\Delta T)$. The diagram compares $b=0$ and $b=0.06$ K⁻¹.

![The moisture term is subtracted from the entire dry coefficient. At 304 kelvin the two remainders are 43.7 and 259.7 square metres per second squared.](figures/balance.png)

## Expert treatment · Latitude, phase and precipitation

For a disturbance travelling as a function of $x-ct$, the first wind equation gives $\phi_x=cu_x$, hence $\phi=cu$ for a wave with zero longitudinal mean in both variables. Then $cu_y=-\beta yu$. Integration gives a Gaussian, the exponential of a negative squared distance. Define its length scale $L=\sqrt{c/\beta}$, the wavelength $\lambda$ as the distance between consecutive crests, angular wavenumber $k=2\pi/\lambda$ and equatorial wind amplitude $U$. Differentiating the wind in space gives

$$
u=Ue^{-y^2/(2L^2)}\cos[k(x-ct)],\qquad
P=MkUe^{-y^2/(2L^2)}\sin[k(x-ct)].
$$

The rain maximum occurs a quarter wavelength east of the eastward wind maximum. At $|y|=L$ the envelope is $e^{-1/2}$ of its equatorial value. Using liquid density 1,000 kg/m³, a mass of 1 kg per square metre has depth 0.001 m, one millimetre (mm). Multiplication by 86,400 seconds per day converts the numerical value of $P$ to mm/day.

## High-school treatment · Reading a rain gauge and comparing speeds

Consider two vertical columns above equal squares of ground. If wind brings in more moist air than it carries out, some air must rise in the situation shown. As air rises into lower pressure it expands and cools. Cooling reduces the amount of water vapour that can remain in equilibrium with liquid. Droplets can form and rain can fall. In the left half of the first diagram the arrows point together. In the right half they point apart. These are changes in wind relative to its background.

The plotted rainfall is a **difference**. For example, if the background is 6 mm/day, a departure of $+4.59$ means 10.59 mm/day and a departure of $-4.59$ means 1.41 mm/day. The example background is chosen only to explain the sign.

With the same wind pattern, increasing the available water from 40 to $40(1.26852)=50.74$ kg per square metre increases the peak rainfall departure by about 27%. A weaker wind pattern can reverse the result. If the wind changes are only 70% as strong, multiply the two factors. The result $1.26852(0.70)=0.888$ is below one. The warmer case then has a smaller rain fluctuation.

The second diagram shows why wave speed is a different calculation. Read the full length of each bar and subtract the red length. The remaining length gives the **square** of speed. Take its positive square root.

- Initially $900-675=225$, giving 15 m/s.
- In one warm case $900-856.25=43.75$, giving about 6.61 m/s.
- In the other warm case $1116-856.25=259.75$, giving about 16.12 m/s.

The two warm cases have the same water supply. The difference comes from how strongly the atmosphere would restore a disturbance without heating. The exercise supplies two possible values for that property. Selecting one for an actual climate would require independent evidence.

## Worked calculations · Water content and propagation

The first calculation uses the integrated temperature formula. Expect the dimensionless ratio 1.26852.

```posim
let initial = 300
let warming = 4
def moisture(change) { exp(2500000/461*(1/initial-1/(initial+change))) }
let factor = moisture(warming)
factor
```

The next calculation returns speeds of 15.000, 6.614 and 16.117 m/s, then the threshold 0.05035 per kelvin. The calculator square root requires a nonnegative input. Restrict changes to cases where the input is strictly positive for a travelling wave.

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

![Two speeds as a function of warming from zero to four kelvin, with the same moisture function.](graphs/comparison.png)

## Worked calculations · Rainfall and time of arrival

Use $\lambda=6{,}000$ kilometres (km) and $U=1$ m/s, then try $U=0.7$ m/s. The three peak departures are 3.619, 4.591 and 3.214 mm/day. Dividing wavelength by speed gives the period, 4.309 days in the faster warm case. The final value gives $L=837.1$ km.

```posim
let wavelength = 6000000
def rain(change,wind) { 86400*water*moisture(change)*2*pi*wind/wavelength }
rain(0,1)
rain(warming,1)
rain(warming,0.7)
wavelength/fast/86400
sqrt(fast/2.3e-11)/1000
```

![Rain anomaly at the initial instant, with maxima on the equator at 1500 and 7500 kilometres.](figures/field.png)

The map and first movie use $b=0.06$ K⁻¹. Follow the first positive maximum as it advances one wavelength in 4.309 simulated days. Blue indicates a deficit and red an excess relative to the mean.

<video controls preload="metadata" width="100%" src="videos/wave.webm">One period of rainfall anomalies in the faster atmosphere</video>

The second movie holds warming, wind amplitude and wavelength fixed. At 40% of the faster period the peak that started at 1,500 km is near 2,485 km for fixed $S$ and 3,900 km for increased $S$. Both maxima have the same height because $MkU$ is unchanged.

![Equatorial rainfall anomalies at about 1.724 days, with equal amplitudes and distinct peak positions.](graphs/profiles.png)

<video controls preload="metadata" width="100%" src="videos/profiles.webm">Two equatorial sections for the same warming</video>

## Claims

This is a sensitivity experiment with prescribed wind amplitudes. [Chien and colleagues](https://doi.org/10.1029/2024MS004378) found about 7.1% faster propagation and 4.7% smaller wave amplitude per kelvin in their simulations of an ocean-covered planet. Their interpretation involves interactions between vertical patterns of motion. [Bartana and colleagues](https://doi.org/10.5194/egusphere-egu22-1083) reported increased power in Kelvin-wave ranges of frequency and wavenumber in climate simulations. Power measures contributions to variability in the chosen field. Upper-level wind, emitted radiation and peak rain departure are different measurements. Neither study determines $b$ or $U$ for this example.

## Hypothesis

At fixed wavelength the ratio of warm to initial peak rain departures is $Q U_{\rm warm}/U_{\rm initial}$. Thus the peak decreases for a wind ratio below $1/Q\simeq0.7883$. The [153 combinations](calculations/experiment.csv) vary temperature, dry response and wind. The variance, the mean squared departure over a cycle, is half the squared peak since $\sin^2 q=(1-\cos 2q)/2$ and the cosine averages to zero. Rust checks that identity with 256 evenly spaced phases, the convergence sign, the thermal derivative and the speed threshold. See the [calculator comparisons](verification/comparisons.csv).
