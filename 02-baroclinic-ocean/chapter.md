# 2 · A wave beneath the ocean surface

Water with greater mass per unit volume has higher **density**. A lighter layer over a denser one can support a wave on their shared boundary, the **interface**. When their currents oppose each other, the changing pressure force with depth makes this a **baroclinic** motion. A **Kelvin wave** is a travelling disturbance confined by a balance between a sideways pressure force and the effect of planetary rotation. Here it follows the equator. Expect the subsurface signal to take about 50 days to travel 10,000 kilometres.

## Account for both layers

Use metres (m), seconds (s) and kilograms (kg). Measure distance $x$ east, $y$ north from the equator and time $t$ forward. Take $H_1,H_2$ as resting upper and lower depths, $u_1,u_2$ as eastward velocities and $d$ as **downward** displacement. Assume the top stays level, the **rigid lid** approximation. Upper thickness grows by $d$, lower thickness shrinks by $d$. Both layers move horizontally with no northward current for this mode, a fixed pattern of motion across depth. Use small displacements and wavelengths long compared with both depths.

Let $g$ denote gravitational acceleration, $\Delta\rho$ the positive lower-minus-upper density difference and $\rho_0$ a representative density. In the **Boussinesq approximation**, only the weight difference retains the density contrast. The restoring acceleration is scaled by **reduced gravity** $g'=g\Delta\rho/\rho_0$. A downward interface slope changes the relative pressure force by $-g'd_x$ because the heavier water column becomes shorter. Subscripts denote partial derivatives, changes in one variable with others fixed. Subtracting the two momentum equations eliminates the pressure common to both layers. Conservation of volume in each layer gives
$$d_t+H_1u_{1x}=0,\qquad -d_t+H_2u_{2x}=0,\qquad (u_1-u_2)_t=-g'd_x.$$

For a wave moving east at speed $c$, each field depends on $x-ct$ and $y$. With no background flow the first two equations imply $u_1=cd/H_1$, $u_2=-cd/H_2$. Inserting these into the third gives
$$c^2=g'\frac{H_1H_2}{H_1+H_2}.$$
For a very deep lower layer this tends to $g'H_1$. Choose $H_1=200$ m, $H_2=3800$ m, $g=9.81$ m/s², $\Delta\rho=3$ kg/m³ and $\rho_0=1025$ kg/m³. Expect $g'$ near 0.0287 m/s², then 2.336 and 2.396 m/s for the two speeds.

```posim
let upper = 200
let lower = 3800
let reduced = 9.81*3/1025
let speed = sqrt(reduced*upper*lower/(upper+lower))
reduced
speed
sqrt(reduced*upper)
```

## Which way does the water move?

**Transport per unit width** is depth times velocity. At a depression of 8 m expect +0.0934 and −0.00492 m/s. The weak current fills a much thicker layer. The last output should be zero to rounding in square metres per second.

```posim
let displacement = 8
let topflow = speed*displacement/upper
let bottomflow = -speed*displacement/lower
topflow
bottomflow
upper*topflow+lower*bottomflow
```

![Layer velocities as a function of distance from the equator](graphs/comparison.png)

## Why the equator?

The **Coriolis parameter** $f$ measures the local effect of rotation on horizontal velocity. Approximate it by $f=\beta y$, with $\beta=2.3\times10^{-11}$ per metre per second. Northward force balance requires $f(u_1-u_2)=-g'd_y$. This gives $d_y=-\beta yd/c$. The solution that vanishes to the north and south is
$$d=A\exp[-y^2/(2L^2)]\cos[2\pi(x-ct)/\lambda],\qquad L=\sqrt{c/\beta}.$$
Here $A$ is the largest depression, $\exp$ denotes the natural exponential and the cosine repeats after a wavelength $\lambda=10^7$ m. The constant $\pi$ is half a full turn in radians. The bell-shaped factor is called a Gaussian. Changing the sign of $c$ would make the solution grow poleward. At distance $L$ the fraction is $\exp(-1/2)$.

Expect a width parameter of 319 kilometres (km), a depression of 4.85 m there under the crest and 49.55 days per wavelength. One day has 86,400 seconds.

```posim
let gradient = 2.3e-11
let width = sqrt(speed/gradient)
def envelope(north) { displacement*exp(-north*north/(2*width*width)) }
width/1000
envelope(width)
10000000/speed/86400
```

![Interface depression at the initial time](figures/field.png)

### Video · Watch a wavelength pass

<video controls preload="metadata" width="100%" src="videos/wave.webm">Watch a wavelength pass</video>

Red indicates a deeper interface, blue a shallower one. At about day 25 the central blue region has turned red. Negative vertical coordinates are south of the equator. The horizontal axis spans one wavelength with repeating ends.

## Claims

- [Firing's oceanography notes on vertical modes](https://uhslc.soest.hawaii.edu/ocn620/notes/kelvin-waves.html) describe opposing currents and the approximation of fixed surface height. For the stated depths the infinite-lower-depth speed is about 2.6 percent high.
- [Kessler and colleagues, 1995](https://doi.org/10.1029/95JC00382) reported eastward propagation at 2.4 m/s from equatorial Pacific buoy data. The numerical proximity is a scale comparison. The parameters here are illustrative, and these calculations omit winds, background currents, continuous density variation and reflection.

## Hypothesis

At fixed total depth and density contrast the speed peaks when both layers have equal depth. The product $H_1H_2$ is one quarter of the squared total depth minus one quarter of the squared depth difference. The [depth sweep](calculations/experiment.csv) and a Rust test compare 39 splits against the equal split.

## Checks

The other tests compare the velocity difference with the pressure relation and approximate the northward slope one metre either side of two locations. The opposite rotation signs must give opposite slopes. [Compare the notebook and Rust calculations](verification/comparisons.csv).
