# 2 · An internal Kelvin wave in a two-layer ocean

## Expert treatment · Vertical structure and pressure

A density difference allows the boundary between water masses to move even when the sea surface barely moves. This boundary is the **interface**. A disturbance is **baroclinic** here because the horizontal pressure gradient depends on depth and produces a difference between the layer velocities. An **equatorial Kelvin wave** in this model travels along the equator with zero northward velocity. At a downward displacement, the upper current flows east. On each side of the equator its rotational acceleration points toward the equator and its pressure acceleration points away. Both accelerations reverse for the lower current.

Let $x,y,z$ measure distance east, north and upward. Time is $t$. Subscripts $x,y,t$ denote partial derivatives at fixed values of the other coordinates. In a fluid with constant density within each layer, let the upper and lower densities be $\rho_1,\rho_2$ with $\Delta\rho=\rho_2-\rho_1>0$. Let $H_1,H_2$ be the resting thicknesses. Put the upper boundary at $z=0$ and the bottom at $z=-H_1-H_2$. An interface displacement $d$ is **positive downward**, so the interface is at $z=-H_1-d$. The moving thicknesses are $H_1+d$ and $H_2-d$.

![A downward bend thickens the lighter layer. Under a travelling depression the upper current points east and the lower current west.](figures/geometry.png)

Use a **rigid lid**, a fixed upper boundary at which the pressure $p_L(x,y,t)$ can vary. Fixing both height and pressure there would generally overconstrain the internal motion. Neglect vertical acceleration compared with gravitational acceleration $g$, so a column of thickness $b$ and density $\rho$ adds pressure $\rho gb$ to its base. At the same horizontal location, the pressures at fixed levels within the respective layers are

$$
\begin{aligned}
p_1(z)&=p_L-\rho_1gz,\\
p_2(z)&=p_L+\rho_1g(H_1+d)+\rho_2g(-H_1-d-z)\\
&=p_L-\rho_2gz-\Delta\rho\,g(H_1+d).
\end{aligned}
$$

The **Boussinesq approximation** uses one reference density $\rho_0$ in inertia and keeps the small density difference in buoyancy. Define **reduced gravity** $g'=g\Delta\rho/\rho_0$. A horizontal pressure difference across a short parcel exerts a net force toward lower pressure. Dividing by its mass gives eastward acceleration $-p_x/\rho_0$. For the upper layer minus the lower layer this is

$$
-\frac{p_{1,x}-p_{2,x}}{\rho_0}
=-\frac{p_{L,x}-(p_{L,x}-\Delta\rho\,g d_x)}{\rho_0}=-g'd_x.
$$

This subtraction eliminates lid pressure. It also shows why replacing $g'$ by $g$ would greatly overestimate the restoring force.

## Expert treatment · A wave with no net volume transport

Assume long waves compared with depth, $|d|\ll H_1,H_2$, no friction, no background current and no exchange of mass through the interface. Retain first-order terms about rest. Denote eastward velocities by $u_1,u_2$. Conservation of volume equates each rate of thickening to the negative eastward derivative of the layer's volume transport per unit width. With northward velocity zero,

$$
d_t+H_1 u_{1,x}=0,\qquad -d_t+H_2 u_{2,x}=0,\qquad
(u_1-u_2)_t=-g'd_x .
$$

Let $\xi=x-ct$ be the coordinate moving with a wave of signed speed $c$. For any field depending on $\xi,y$, its time derivative is $-c$ times its eastward derivative. Integrating the volume equations in $\xi$ and imposing zero mean flow and displacement yields

$$
u_1=\frac{cd}{H_1},\qquad u_2=-\frac{cd}{H_2},\qquad H_1u_1+H_2u_2=0.
$$

The velocity difference is $cd(1/H_1+1/H_2)$. Its time derivative is $-c^2(1/H_1+1/H_2)d_x$. Equality to the pressure acceleration for a nonconstant wave requires

$$
c^2=g'\frac{H_1H_2}{H_1+H_2}.
$$

The effective depth $H_1H_2/(H_1+H_2)$ accounts for acceleration of **both** layers. Only as $H_2/H_1$ tends to infinity does $c^2$ approach $g'H_1$. As a consistency check, the separate upper momentum equation requires $p_{L,x}=\rho_0 c^2 d_x/H_1$. The lid pressure is generally nonuniform.

## Expert treatment · Why the maximum lies at the equator

For an eastward velocity $u$, the **Coriolis parameter** $f$ gives the northward component $-fu$ of the apparent acceleration in Earth's rotating frame. The **equatorial beta-plane approximation** uses $f=\beta y$, where $\beta>0$ is its northward derivative at the equator. Each layer requires $fu_j=-p_{j,y}/\rho_0$, where $j=1,2$. Subtract the equations and substitute the velocities.

$$
\beta y\,cd\left(\frac1{H_1}+\frac1{H_2}\right)=-g'd_y,
\qquad d_y=-\frac{\beta y}{c}d.
$$

At each $\xi$ the integral of $-\beta y/c$ from the equator to $y$ is $-\beta y^2/(2c)$. Thus the amplitude factor is $\exp[-\beta y^2/(2c)]$, where $\exp$ denotes the natural exponential. Negative $c$ gives growth on both sides and violates decay far from the equator. For the eastward solution set $L=\sqrt{c/\beta}$, the **equatorial deformation length**. For equatorial amplitude $A$ and wavelength $\lambda$, the distance between successive maxima,

$$
d=A\exp[-y^2/(2L^2)]\cos[2\pi(x-ct)/\lambda].
$$

The factor involving $y^2$ is a **Gaussian**, a symmetric bell-shaped function. It falls to $\exp(-1/2)$ at $|y|=L$ and to $\exp(-1)$ at $|y|=\sqrt{2}L$. These two distances differ. The diagram shows accelerations for the upper layer at a positive depression. They reverse for the lower layer.

![In the upper layer the rotational acceleration points toward the equator in each hemisphere. The eastward flow is greatest on the equator.](figures/balance.png)

## High-school treatment · Why the lower current is slower

Density is the mass in a unit volume. Imagine a tank with lighter water on top and denser water below. A fixed cover prevents the upper surface from rising. The line where the two waters meet can still move. If it moves down by 8 metres, the upper layer gains 8 metres of thickness and the lower layer loses exactly 8. The first drawing shows this change.

Pressure is the push per unit area. Compare two columns at the same depth in the lower water. If the boundary is lower by one metre in one column, a metre of heavier water has been replaced there by a metre of lighter water. For each square metre of base, only the **difference** in their masses changes the load from the water. Here that difference is 3 kilograms. Multiplying by gravity gives 29.43 newtons per square metre. The cover can also exert pressure. Its contribution is common to both layers, so it disappears when we compare their accelerations.

A current passing through a rectangular section 200 metres deep and one metre wide at 0.0934 metres per second carries about 18.68 cubic metres per second. The return flow fills 3,800 metres of depth. To carry that same volume back, its speed need only be $18.68/3800=0.00492$ metres per second. The lower layer is 19 times thicker. The upper current is 19 times faster. The wave itself travels much faster than either current.

The second drawing is a view from above. Earth's rotation deflects the eastward upper current toward the equator on either side. Pressure must push it the other way for it to stay on an east–west path. The required slope changes sign at the equator. The largest depression lies there.

The two-layer speed calculation also has a direct numerical interpretation. A unit of volume moving between columns has to be replaced by a return flow. The greater the depth of a layer, the less its water needs to accelerate to carry that volume. Each layer therefore contributes the reciprocal of its depth to the acceleration calculation. Adding $1/200+1/3800$ gives $1/190$ per metre. The corresponding effective depth is 190 m. Dividing the same total depth equally gives $1/2000+1/2000=1/1000$ per metre and an effective depth of 1,000 m. The wave speed grows by a factor $\sqrt{1000/190}=2.29$. The second movie compares the distance covered in the same number of days.

## Worked calculations · Speed and transport

Use metres (m), seconds (s) and kilograms (kg). Divide the density difference 3 kg/m³ by the reference density 1,025 kg/m³ and multiply by 9.81 m/s². Multiply this reduced gravity by the effective depth $200\times3800/4000=190$ m and take a square root. Expect **0.02871 m/s²**, **2.33566 m/s** and **2.39634 m/s**. The last value uses an infinitely deep lower layer and exceeds the finite-depth value by about 2.6 percent.

```posim
let upper = 200
let lower = 3800
let reduced = 9.81*3/1025
let speed = sqrt(reduced*upper*lower/(upper+lower))
reduced
speed
sqrt(reduced*upper)
```

Use an 8 m downward displacement. Positive flow is eastward. The next three results should be **+0.09343 m/s**, **−0.004917 m/s** and **zero square metres per second** to rounding. The last number is the net volume transport per metre of width.

```posim
let displacement = 8
let topflow = speed*displacement/upper
let bottomflow = -speed*displacement/lower
topflow
bottomflow
upper*topflow+lower*bottomflow
```

![Eastward and westward layer velocities, in centimetres per second, versus distance north of the equator.](graphs/comparison.png)

For $\beta=2.3\times10^{-11}$ per metre per second, obtain the width by dividing speed by $\beta$ and then taking the square root. The function `envelope` gives the maximum downward displacement at each northward distance in metres. For a wavelength of 10,000 kilometres (km), divide distance by speed and then by 86,400 seconds per day. Expect **318.67 km**, **4.852 m** and **49.554 days**.

```posim
let gradient = 2.3e-11
let width = sqrt(speed/gradient)
def envelope(north) { displacement*exp(-north*north/(2*width*width)) }
width/1000
envelope(width)
10000000/speed/86400
```

## Visual comparison · Redistributing the same total depth

The map shows the depth change of the interface. Red means deeper and blue means shallower. At the equator, the central blue patch becomes red after half a period. Tracking the moving maximum gives the speed of the pattern. Following one parcel would measure the current.

![Initial depression with maxima at the left and right edges and the largest upward displacement at 5,000 km.](figures/field.png)

<video controls preload="metadata" width="100%" src="videos/wave.webm">One wavelength of equatorial propagation</video>

In the second experiment the upper and lower depths change from 200 and 3,800 m to 2,000 and 2,000 m. The total remains 4,000 m. The effective depth increases from 190 m to 1,000 m. Wave speed increases by $\sqrt{1000/190}$, about 2.29. The horizontal line of observation is the equator. At day 8 the crest that started at zero lies near 1,614 km in the first case and 3,704 km in the second. Both movies use the same sign convention.

![Equatorial depression after eight days for unequal and equal resting thicknesses.](graphs/profiles.png)

<video controls preload="metadata" width="100%" src="videos/profiles.webm">Twenty days of propagation for two depth distributions</video>

## Claims

The finite-depth calculation is a two-layer representation of vertical shear, the change of horizontal velocity with depth. [Firing's account of vertical modes](https://uhslc.soest.hawaii.edu/ocn620/notes/kelvin-waves.html) places this representation in the context of continuous density profiles. [Kessler, McPhaden and Weickmann](https://doi.org/10.1029/95JC00382) inferred propagation near 2.4 m/s from Pacific buoy observations. The example gives a comparable scale. It does not fit those observations, resolve wind forcing or include reflection.

## Hypothesis

At fixed total depth $H=H_1+H_2$, the identity $4H_1H_2=H^2-(H_1-H_2)^2$ implies a unique maximum speed at equal depths. The squared difference is nonnegative and vanishes only at equality. The [39 depth partitions](calculations/experiment.csv) test this prediction. The other tests compare the pressure and velocity relations and use values one metre on either side of two locations to check the sign and magnitude of the transverse balance. See the [numerical comparisons](verification/comparisons.csv).
