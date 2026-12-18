# 1 · Why does a wave follow the coast?

Imagine a straight southern shore with water to its north. A **Kelvin wave** is a travelling disturbance held near a boundary or the equator by the balance between rotation and a pressure difference. Here the boundary is the shore. You will calculate a speed near 20 metres per second, locate the strip containing most of the wave energy and check three equations against the moving surface.

## From a column of water to equations

Use metres (m) for length and seconds (s) for time. Let $x$ point east, $y$ north and $t$ denote time. The flat bottom lies $H$ below the resting surface. Its upward displacement is $\eta$ at the surface, so the local water depth is $h=H+\eta$. Let $u,v$ be the eastward and northward velocities averaged through the depth. Write $a_x=\partial a/\partial x$ for the rate at which any quantity $a$ changes with $x$ while other coordinates are fixed. Subscripts $y,t$ work the same way.

**Shallow water** means the depth is small compared with the horizontal distance over which the wave varies. Assume constant density, nearly uniform horizontal velocity through the depth, negligible friction and **hydrostatic balance**, in which the vertical pressure change supports the weight above. With gravitational acceleration $g$, a surface slope then gives horizontal acceleration $-g(\eta_x,\eta_y)$. The **Coriolis parameter** $f$ measures the effect of Earth's rotation on horizontal motion. Take it constant and positive here, so the rotational acceleration is $(fv,-fu)$.

A moving parcel experiences the rate $D_t=\partial_t+u\partial_x+v\partial_y$. Its two momentum equations and conservation of water volume are
$$D_tu-fv=-g\eta_x,\qquad D_tv+fu=-g\eta_y,\qquad h_t+(hu)_x+(hv)_y=0.$$
The last equation says more water leaving than entering lowers the surface. At the wall $v(x,0,t)=0$. Far offshore the disturbance vanishes.

**Linearization** means retaining only terms first order in small disturbances about still water. Drop products of perturbations, leaving
$$u_t-fv=-g\eta_x,\quad v_t+fu=-g\eta_y,\quad\eta_t+H(u_x+v_y)=0.$$
Try $v=0$ everywhere. This is a special solution satisfying the wall condition. Differentiate the last equation in time and substitute $u_t$ to get $\eta_{tt}=gH\eta_{xx}$. Thus the speed $c=\sqrt{gH}$. An eastward shape $F(x-ct)$ gives $u=c\eta/H$ for zero background current. Substituting in $fu=-g\eta_y$ gives $\eta_y=-f\eta/c$. Define the **deformation radius** $R=c/f$ here as the distance over which height falls to $1/e$ of its wall value, with $e$ the base of natural logarithms. Reversing direction changes decay to growth and violates the offshore condition.

## Compute scales

Choose $H=40$ m, $g=9.81$ m per second squared and $f=0.0001$ per second. The **wavelength** $L$ is the distance between consecutive crests. Use 400,000 m. The **period** $T=L/c$ is the time between crests at one point. Expect about 19.81 m/s, 198.09 kilometres (km) and 5.61 hours.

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

## Test the shape

Let $A=0.20$ m be the maximum displacement at the wall. With $\pi$ the circumference-to-diameter ratio and $\cos$ the cosine function, the complete surface is
$$\eta=A\exp(-y/R)\cos[2\pi(x-ct)/L].$$
Here $\exp(z)=e^z$. At $t=0$ this sets the initial elevation and, through $u$, velocity. At the crest the height one radius away should be 0.0736 m. The wall velocity should be 0.0990 m/s.

```posim
let amplitude = 0.20
def height(east,north,seconds) { amplitude*exp(-north/radius)*cos(2*pi*(east-speed*seconds)/wavelength) }
height(0,radius,0)
speed*height(0,0,0)/depth
```

## Where is the energy?

Take $\rho$ as mass per unit volume. Kinetic energy of motion plus gravitational energy from elevation per unit horizontal area is $E=\rho[H(u^2+v^2)+g\eta^2]/2$. Multiplying the three linear equations by $\rho Hu,\rho Hv,\rho g\eta$ and adding cancels the rotational terms. This yields $E_t+(\rho gH\eta u)_x+(\rho gH\eta v)_y=0$. Each term in $E$ contributes equally for this solution when $v=0$, and eastward energy flow per unit width is $cE$. Integrate $\exp(-2y/R)$ from zero to $R$ and divide by its integral to infinity. Expect about 86.47 percent of the energy inside one radius.

```posim
1-exp(-2)
```

![Relative crest and energy versus offshore distance](graphs/comparison.png)

Height falls to about 37 percent at 198 km. The energy density there is already down to about 14 percent. Distinguish this local value from the integrated fraction above.

![Surface elevation at time zero with shore at the bottom](figures/field.png)

### Video · Play the surface wave

<video controls preload="metadata" width="100%" src="videos/wave.webm">Play the surface wave</video>

Red means raised water and blue means lowered water. Follow the red crest at 400 km. It reaches 800 km in one period. The water itself does not travel that distance.

## Claims

- The linear solution propagates with the wall on its right for the stated positive rotation and northern water domain. The sign follows from offshore decay. [Eric Firing, Oceanography 620, Kelvin waves](https://uhslc.soest.hawaii.edu/ocn620/notes/kelvin-waves.html) derives the balances and discusses real coastlines.
- The speed and energy partition are model calculations. Inputs are illustrative. A sloping bottom, variable rotation or large amplitude can change the solution. Here $A/H=0.005$ and $H/L=0.0001$.

## Hypothesis

If the solution satisfies all three linear equations, the errors left by approximating each derivative with two symmetric samples should fall by a factor approaching four when spacing halves. The leading derivative error is proportional to spacing squared by Taylor expansion. The Rust test checks each ratio between 3.99 and 4.01 at 128 and 256 samples per wavelength.

## Calculation record

[Residuals](calculations/experiment.csv) give absolute left-minus-right errors at $x=0.19L$, $y=0.7R$, $t=0$, divided respectively by $2\pi gA/L$, $gA/R$, $2\pi cA/L$. For $n$ samples use spacings $L/n,R/n,0.37T/n$. Different relative time and space steps avoid artificial cancellation. The code evaluates a known solution and tests its derivatives. It does not evolve the nonlinear equations.
