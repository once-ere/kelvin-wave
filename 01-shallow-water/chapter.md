# 1 · Pressure, mass conservation and a coastal Kelvin wave

## Expert treatment · Forces on a fluid element

A **coastal Kelvin wave** is a disturbance that travels along a shore with amplitude decreasing offshore. The model below derives the direction of travel from the pressure force and the apparent acceleration in a rotating frame. A **crest** is a local maximum of elevation along the direction of propagation.

Let $x,y,z$ be distances east, north and vertically upward, respectively, and let $t$ be time. The undisturbed surface is $z=0$, the bed is $z=-H$ and the moving surface is $z=\eta(x,y,t)$. Thus $H>0$ is the resting depth and $h=H+\eta$ is the instantaneous depth. Let $\rho$ denote density, the constant mass per unit volume, $g>0$ the magnitude of gravitational acceleration and $p$ the pressure, the normal compressive force per area. A subscript on a field denotes a partial derivative with the other independent variables fixed, for example $p_z=\partial p/\partial z$.

Consider a small rectangular volume with horizontal area $S$ and height $\delta z$. The fluid below pushes up with force $p(z)S$. The fluid above pushes down with force $p(z+\delta z)S$. Gravity acts down on mass $\rho S\delta z$. With vertical acceleration $a_z$ and negligible viscous stress, Newton's second law gives

$$
\rho S\delta z\,a_z=S[p(z)-p(z+\delta z)]-\rho g S\delta z.
$$

Divide by $S\delta z$ and let $\delta z$ tend to zero. The result is $\rho a_z=-p_z-\rho g$. **Hydrostatic balance** is the leading vertical force balance $p_z=-\rho g$ when $|a_z|/g$ is negligible. Vertical motion can still occur. For a long wave of horizontal scale $L$ and amplitude $A$, the travel time is of order $L/\sqrt{gH}$, so $|a_z|/g$ is of order $(A/H)(H/L)^2$. This estimate presupposes a smooth long wave, with no fast vertical oscillation.

Let $p_a$ be spatially uniform atmospheric pressure. Integrating upward from a fixed level $z$ to the free surface, where $p=p_a$, gives

$$
p_a-p(x,y,z,t)=\int_z^{\eta(x,y,t)}-\rho g\,dz'
=-\rho g(\eta-z).
$$

The integration variable $z'$ measures height. Thus $p=p_a+\rho g(\eta-z)$. In the section below, $h_A$ and $h_B$ denote the distances from points A and B up to their respective surfaces.

![At a common elevation the taller column raises the pressure. A separate parcel has an upward pressure force at its base, a downward one at its top and a downward weight.](figures/geometry.png)

## Expert treatment · Why the horizontal acceleration is proportional to slope

Take a submerged parcel of eastward length $\delta x$ with two opposite faces of area $S_x$. Pressure acts inward. At the same $y,z,t$ the net eastward pressure force is $S_x[p(x)-p(x+\delta x)]$. Divide by the mass $\rho S_x\delta x$ and take the limit. The eastward acceleration due to pressure is $-p_x/\rho$. The northward faces give $-p_y/\rho$ by the same subtraction with $\delta y$ and face area $S_y$. Since **$z$ is held fixed**, the integrated pressure gives

$$
p_x=\rho g\eta_x,\quad p_y=\rho g\eta_y,\qquad
(a_x^{\rm pressure},a_y^{\rm pressure})=-g(\eta_x,\eta_y).
$$

The pair in parentheses is the horizontal gradient of elevation, the two slopes along the coordinate axes. Differentiating the boundary value $p(x,y,\eta,t)=p_a$ along the moving surface would give zero and would compare different heights. With varying air pressure, an additional acceleration $-(p_{a,x},p_{a,y})/\rho$ remains. Both slopes are dimensionless. Multiplication by $g$ gives acceleration.

Let $u,v$ be horizontal velocities averaged over depth. **Shallow-water theory** here takes horizontal length scales much greater than $H$, uses hydrostatic pressure and approximates horizontal velocity as vertically uniform. Let $\Omega$ be Earth's angular speed and $\varphi$ latitude. Use constant $f=2\Omega\sin\varphi>0$, the **Coriolis parameter**, over the domain. The apparent horizontal acceleration due to rotation of these axes is $(fv,-fu)$. At a crest the coastal elevation decreases northward, so the pressure acceleration points north.

![Opposing horizontal pressure forces and a plan view of the northward pressure acceleration balancing the southward effect of rotation.](figures/balance.png)

The derivative following a horizontal fluid trajectory is $D/Dt=\partial/\partial t+u\,\partial/\partial x+v\,\partial/\partial y$ by the chain rule. With no friction,

$$
\frac{Du}{Dt}-fv=-g\eta_x,\qquad \frac{Dv}{Dt}+fu=-g\eta_y.
$$

A rectangular column of base $\delta x\,\delta y$ contains volume $h\,\delta x\,\delta y$. The volume crossing a unit length of its east face per second is $hu$. Outflow minus inflow through the two east–west faces is $[(hu)(x+\delta x)-(hu)(x)]\delta y$. The other pair contributes $[(hv)(y+\delta y)-(hv)(y)]\delta x$. The rate of volume increase is the negative of their sum. Divide by base area and take the small-column limit to obtain

$$
h_t+(hu)_x+(hv)_y=0 .
$$

## Expert treatment · Propagation and confinement

**Linearization** about still water retains first powers of the small disturbances $\eta,u,v$ and discards their products. Thus $uu_x,vu_y,uv_x,vv_y$ and the flux products $\eta u,\eta v$ drop out. With $H$ constant,

$$
u_t-fv=-g\eta_x,\quad v_t+fu=-g\eta_y,\quad
\eta_t+H(u_x+v_y)=0 .
$$

Water occupies $y>0$. The coast is impermeable, so $v(x,0,t)=0$. Seek the special solution with $v=0$ everywhere and decay offshore. Differentiate continuity in time and substitute $u_t=-g\eta_x$ to obtain $\eta_{tt}=-H(u_t)_x=gH\eta_{xx}$. For a translating shape depending on $\xi=x-ct$ this gives $(c^2-gH)\eta_{\xi\xi}=0$. A nontrivial periodic profile requires $c=\pm\sqrt{gH}$.

Integration of $-c\eta_\xi+Hu_\xi=0$ with zero background transport and zero mean elevation gives $u=c\eta/H$. The remaining momentum equation requires $fu=-g\eta_y$, hence $\eta_y=-(f/c)\eta$. Write $\exp(q)=e^q$ for the natural exponential. The offshore factor $\exp(-fy/c)$ decays only for $c>0$. This coastally confined wave, with the transverse pressure force balancing rotational deflection, is a **coastal Kelvin wave**. The decay distance $R=c/f$ is the **deformation radius** in this model. After one $R$ the amplitude is divided by $e$.

The distance from crest to crest is the wavelength $\lambda$. The time between two crests at a fixed point is the period $T=\lambda/c$. A sinusoidal solution, with $2\pi$ radians in one cycle, is

$$
\eta=A\exp(-y/R)\cos[2\pi(x-ct)/\lambda],\qquad u=c\eta/H,\quad v=0 .
$$

At $t=0$ these expressions prescribe both elevation and velocity. Merely specifying an initial ridge with water at rest would excite other motions.

## Expert treatment · Energy per area and the fraction near shore

Multiplying the linear momentum equations by $\rho Hu,\rho Hv$ and continuity by $\rho g\eta$ makes the terms in $fuv$ cancel. The product rule combines the time derivatives into the rate of change of energy per horizontal area $E$ and the remaining derivatives into the divergence of the energy flux, the power transmitted per unit width.

$$
E=\frac{\rho H}{2}(u^2+v^2)+\frac{\rho g}{2}\eta^2,\qquad
E_t+(\rho gH\eta u)_x+(\rho gH\eta v)_y=0.
$$

The first term is kinetic energy. The second is gravitational potential energy relative to an undisturbed surface after removing the constant and the part linear in total volume. The velocity relation makes them equal and gives eastward flux $cE$. At a crest, or averaged over one period, the ratio to the wall energy is $\exp(-2y/R)$. For a strip of width $Y$, integrating across the strip and dividing by the full offshore integral gives

$$
\frac{\int_0^Y \exp(-2y/R)\,dy}{\int_0^\infty \exp(-2y/R)\,dy}
=\frac{(R/2)[1-\exp(-2Y/R)]}{R/2}.
$$

## High-school treatment · Two water columns and a small box

A **force** is a push or pull. **Pressure** is force divided by the area it acts on. One newton is the force that accelerates one kilogram by one metre per second squared. One pascal is one newton per square metre. **Density** is mass divided by volume. For this example one cubic metre of water has a mass of 1,000 kilograms. Gravity pulls each kilogram down with about 9.81 newtons.

In the first drawing, imagine a column with a base of one square metre. Each additional metre of water adds one cubic metre, so its weight adds $1{,}000\times9.81=9{,}810$ newtons. The extra pressure at the bottom is 9,810 pascals. The pressure below a small submerged box must push up hard enough to balance both the pressure on its top and the boxful of water's own weight. That is the meaning of hydrostatic balance when upward acceleration is negligible.

Now compare two vertical faces of a water parcel, one metre apart, each one square metre in area. One millimetre is one thousandth of a metre. Suppose the surface above the right face is one millimetre higher. At matching heights on the two faces the extra pressure on the right is $9{,}810\times0.001=9.81$ pascals. Thus the net force is 9.81 newtons to the left. The parcel has a mass of 1,000 kilograms. Its acceleration is $9.81/1{,}000=0.00981$ metres per second squared to the left. The slope was $0.001/1=0.001$. The acceleration equals gravity times that slope in the downhill direction. Using north and south faces gives the other component.

On the map the shore runs east–west. At a crest, higher water near the shore pushes water north. In a frame rotating with Earth, eastward motion in the Northern Hemisphere has an apparent deflection to the right, here south. In this solution the effects balance. The surface pattern moves east even though the water has no northward speed.

There is also a way to predict the speed from measurements. Imagine the front of a very small rise of height $a$ crossing a strip one metre wide. In one second it advances $c$ metres. To first order the extra volume that must arrive each second is $ac$ cubic metres per second across the strip. If depth is $H$ and water speed behind the front is $u$, the incoming volume per second is $Hu$. Therefore $Hu=ac$.

Suppose the rise is spread evenly over a horizontal length $b$. The slope has magnitude $a/b$, giving an acceleration $ga/b$. The rise takes about $b/c$ seconds to pass a fixed location. Multiplication gives the change in water speed, $u=(ga/b)(b/c)=ga/c$. This estimate neglects the small distance travelled by the water during passage. Substitute into the volume equation to obtain $Hga/c=ac$. Cancelling the common height and multiplying by $c$ gives $c^2=gH$. The pattern can move quickly even when the water itself moves slowly.

A sensor placed one decay distance offshore measures about 37% of the height measured at the wall. A second sensor twice as far offshore measures 37% of that smaller value, about 14% of the wall height. The same distance repeatedly removes the same **fraction** of the remaining height. The energy at each point varies with the square of the height, so it decreases even more rapidly.

## Worked calculations · Read the outputs in order

Use metres (m), seconds (s) and kilometres (km), with 1 km equal to 1,000 m. Enter resting depth 40 m, gravitational acceleration 9.81 m/s², rotation parameter 0.0001 per second and wavelength 400,000 m. The calculator calls the rotation parameter `rotation`. The speed is the square root of $9.81\times40$. Divide by the rotation parameter to get the offshore decay distance. Divide the wavelength by speed and then by 3,600 to convert seconds to hours. Expect **19.809 m/s, 198.091 km and 5.609 hours**.

```posim
let depth = 40
let gravity = 9.81
let rotation = 0.0001
let wavelength = 400000
let speed = sqrt(gravity*depth)
let radius = speed/rotation
speed
radius/1000
wavelength/speed/3600
```

At its highest point the water rises 0.20 m at the wall. The function `height` takes distances east and north in metres and elapsed time in seconds. Its first value is the crest height one decay distance from shore. The second is water speed at the wall. Expect **0.07358 m** and **0.09905 m/s**. The crest travels about 200 times as fast as the water at that point.

```posim
let amplitude = 0.20
def height(east,north,seconds) { amplitude*exp(-north/radius)*cos(2*pi*(east-speed*seconds)/wavelength) }
height(0,radius,0)
speed*height(0,0,0)/depth
```

The energy per square metre varies as height squared. At 198.091 km it is about $0.368^2=0.135$ of the wall value. The next result answers a different question. Adding up the energy from the coast out to that distance accounts for **0.864665**, or 86.47 percent, of all the energy across the ocean in this example.

```posim
1-exp(-2)
```

![The solid height curve falls to about 0.37 at 198 km. The dashed energy curve falls to about 0.14 there.](graphs/comparison.png)

## Visual comparison · What changes when the water is shallower?

On the map red indicates water above its resting level and blue below. The shore is the lower edge. A crest initially at 400 km reaches 800 km in 5.609 hours.

![A coastal crest at 400 km with the amplitude decreasing offshore.](figures/field.png)

<video controls preload="metadata" width="100%" src="videos/wave.webm">Elevation over one period</video>

Keep the wavelength, rotation and wall amplitude fixed. Compare depths 40 m and 10 m on a line 100 km offshore. Dividing depth by four halves both $c$ and $R$. During one period of the deeper case its crest travels 400 km, while the other travels 200 km. The smaller radius also reduces the height on this line. The next graph is taken 40 percent through that interval.

![Two coastal profiles at the same offshore distance and time. The shallower case has the smaller amplitude and travels half as far.](graphs/profiles.png)

<video controls preload="metadata" width="100%" src="videos/profiles.webm">Effect of depth on propagation and confinement</video>

## Claims

The fixed-height pressure subtraction explains the sign of each horizontal force. [MIT's long-wave derivation](https://web.mit.edu/fluids-modules/waves/www/material/chap-1.pdf) provides the shallow-water context. The sign of rotation and the side occupied by water select the travelling direction, as in [Firing's University of Hawaiʻi notes](https://uhslc.soest.hawaii.edu/ocn620/notes/kelvin-waves.html). The numerical depths are examples. The nonlinear equations were derived above, but the displayed wave solves the linearized equations only.

## Hypothesis

A **residual** is the value left after moving all terms of an equation to one side. Replacing a derivative by the difference of two samples equally spaced about a point, divided by their separation, cancels the even powers in a Taylor expansion. The leading error after division is proportional to the square of the step. Halving all steps should reduce the three residuals by a factor of four.

## Verification

[Residual table](calculations/experiment.csv) · [Independent numerical comparisons](verification/comparisons.csv). At $x=0.19\lambda$, $y=0.7R$, $t=0$ use steps $\lambda/n,R/n,0.37T/n$ with $n$ the printed resolution. Different fractions of wavelength and period prevent artificial cancellation. Divide absolute residuals by $2\pi gA/\lambda$, $gA/R$ and $2\pi cA/\lambda$ in equation order. The test requires a ratio between 3.99 and 4.01 for $n=128$ versus $256$.
