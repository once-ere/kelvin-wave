# 3 · Nonlinear steepening and solitary Kelvin waves in a rotating channel

## Expert treatment · A transverse projection

Consider an inviscid liquid, meaning that viscous stresses are neglected, with a free surface above a horizontal bed. Let $t$ denote time, $x$ distance downstream and $y$ distance leftward from the right wall. Use metres (m) and seconds (s). The walls at $y=0,W$ are impermeable. The undisturbed depth is $H$, gravity has magnitude $g$ and the positive Coriolis parameter $f$ is twice the tank's angular velocity about the upward vertical. Denote elevation above rest by $\eta$ and downstream velocity by $u$. Subscripts on functions denote partial derivatives.

A Kelvin wave has vanishing transverse velocity in the linear long-wave limit. In this limit, small displacements and wavelengths much greater than $H$ give mass conservation $\eta_t+Hu_x=0$ and downstream momentum balance $u_t=-g\eta_x$. Differentiating the first in time and inserting the second gives $\eta_{tt}=gH\eta_{xx}$. On the forward branch, translating at $c=\sqrt{gH}$, we have $\eta_t=-c\eta_x$. Thus $u=c\eta/H$ for zero background current. The transverse pressure force per unit mass $-g\eta_y$ cancels the transverse Coriolis acceleration $-fu$. Substitution gives $\eta_y=-\eta/R$, with decay length $R=c/f$. The shape with unit value at the wall is $P(y)=\exp(-y/R)$, where $\exp$ denotes the natural exponential.

![Plan view of the velocity at a crest and a section showing its elevation decreasing across the channel.](figures/geometry.png)

**Nonlinearity** here means that the equations contain products of the unknown fields. Retain the two quadratic terms in the longitudinal equations with transverse velocity suppressed,

$$
\eta_t+Hu_x+(\eta u)_x=0,\qquad u_t+g\eta_x+uu_x=0.
$$

Form half the sum of the first and $H/c$ times the second. Evaluate on the forward relation. The two products before halving contribute $2(c/H)\eta\eta_x$ and $(c/H)\eta\eta_x$. Approximate $\eta=a(x,t)P(y)$, where $a$ is wall elevation. A projection onto $P$ requires the remaining error multiplied by $P$ to integrate to zero across the channel. The linear terms contain $P^2$ after weighting and the quadratic term contains $P^3$. Since $\int_0^W P^n\,dy=R(1-e^{-nW/R})/n$ for positive $n$, the equation becomes

$$
a_t+ca_x+\alpha a a_x=0,\qquad
\alpha=\frac{3c}{2H}\frac{\int_0^W P^3\,dy}{\int_0^W P^2\,dy}
=\frac{c}{H}\frac{1-e^{-3W/R}}{1-e^{-2W/R}}.
$$

For $W/R\to0$, the first-order terms in the exponentials give $\alpha\to3c/(2H)$. For $W/R\to\infty$, both exponentials vanish and $\alpha\to c/H$. The projection discards any change of transverse structure. The two original equations need not vanish separately on this approximation.

## Expert treatment · Slope growth and a balance with dispersion

Use the moving coordinate $X=x-ct$. A **characteristic** is a path in space and time along which the elevation in this equation is constant. Start at position $s$ with $a_0(s)=A\cos(ks)$, where $A>0$ is amplitude and $k=2\pi/\lambda$ is angular wavenumber for wavelength $\lambda$. The chain rule gives $da/dt=a_t+(c+\alpha a)a_x=0$ on a path with downstream speed $c+\alpha a$. Integration and differentiation with respect to $s$ give

$$
X=s+\alpha t a_0(s),\quad X_s=1-\alpha t Ak\sin(ks),\quad
a_X=\frac{a_0'(s)}{X_s}.
$$

The first zero of $X_s$ occurs at time $t_b=1/(\alpha Ak)$ at $s=\lambda/4$ modulo one wavelength. Distinct neighbouring paths approach one another and the derivative diverges. After this time the path construction would assign several elevations to some positions. It supplies no model of overturning or dissipation.

![Five paths in a moving frame. The descending part of the initial cosine contracts about the point at two metres.](figures/balance.png)

**Dispersion** means dependence of phase speed, the speed of a fixed point of a sinusoidal cycle, on wavelength. For a different experiment use the Korteweg–de Vries equation

$$
a_t+ca_x+\alpha aa_x+D a_{xxx}=0.
$$

The choice $D=cH^2/6$ imports the leading finite-depth correction for nonrotating surface waves. With angular frequency $\omega$ (radians per second), the [linear water-wave relation](https://web.mit.edu/fluids-modules/waves/www/material/chap-3.pdf) gives $\omega^2=gk\tanh(kH)$, where $\tanh$ is the hyperbolic tangent. Expanding $\tanh q=q-q^3/3+\cdots$ at $q=kH\ll1$ and taking the positive square root gives $\omega/k\simeq c(1-k^2H^2/6)$. A cosine with phase $kx-\omega t$ in the linear part of our equation gives $\omega/k=c-Dk^2$, which fixes $D$. This is a modelling choice for the rotating channel.

A **solitary wave** is a localized profile translating unchanged. Put $a=F(z)$, $z=x-x_0-Vt$, with initial centre $x_0$ and speed $V$. Integrate once, taking $F$ and its derivatives to vanish at infinity. Then

$$
(c-V)F+\tfrac12\alpha F^2+DF''=0.
$$

Write $\cosh q=(e^q+e^{-q})/2$ and $\tanh q=(e^q-e^{-q})/(e^q+e^{-q})$. For $F=A/\cosh^2(z/\ell)$ with length scale $\ell$, differentiation gives $F'=-2F\tanh(z/\ell)/\ell$. Using $\tanh^2(z/\ell)=1-F/A$ and $d\tanh(z/\ell)/dz=F/(A\ell)$ gives $F''=(4F-6F^2/A)/\ell^2$. Equating the coefficients of $F$ and $F^2$ separately to zero yields

$$
V-c=4D/\ell^2=\alpha A/3,\qquad \ell=\sqrt{12D/(\alpha A)}.
$$

## High-school treatment · Heights, distances and arrival times

The tank is 2 m wide and the water is 10 centimetres deep. Imagine marking the height of the undisturbed surface on both walls. A millimetre (mm) is one thousandth of a metre. When the crest reaches a line across the tank, the surface is 4 mm above its mark on the right and only 2.41 mm above its mark on the left. These are simultaneous measurements. The second height is smaller because the water surface slopes across the rotating tank. In the first diagram, the downward change of height across the channel produces a pressure force toward the far wall. It offsets the tendency of forward-moving water to turn right in the rotating frame.

To measure **steepness**, divide a change of height by the horizontal distance over which it occurs. A 1 mm drop over 10 cm has slope $-0.001/0.10=-0.01$. The same drop over 2 cm has slope $-0.05$, five times as steep.

In the second diagram the horizontal scale moves forward at 0.99045 m/s, the speed of a very small long wave. Each line tracks a particular **height** on the initial descending face. Water particles can pass through those positions. At 1 m the height starts near $+2.83$ mm. At 3 m it starts near $-2.83$ mm. Multiplying $0.00283$ m by $12.15$ per second gives a speed difference from the moving scale of about $0.0344$ m/s. The high point moves right on this scale, the low point left. After 20 seconds the original 2 m separation is about $2-2(0.0344)(20)=0.624$ m. The same height change now occurs over less than a third of the distance.

The second experiment starts with a single hump. Shorter and longer waves travel at slightly different speeds in water of finite depth. That effect can spread a pulse. The amplitude-dependent speed tends to steepen it. For the calculated hump these changes cancel. Halving the peak from 4 to 2 mm halves its excess speed and multiplies its length scale by $\sqrt{2}$. The two movies show the hump experiment. The initial cosine in the steepening calculation is a separate starting shape.

## Worked calculations · Channel width and the crossing time

Use $g=9.81$ m/s², $H=0.10$ m, $W=2$ m and $f=0.25$ per second. The variable `ratio` is $W/R$. Expect $c=0.99045$ m/s, $R=3.9618$ m and $\alpha=12.1549$ per second.

```posim
let depth = 0.1
let span = 2
let speed = sqrt(9.81*depth)
let radius = speed/0.25
let ratio = span/radius
let alpha = speed*(1-exp(-3*ratio))/(depth*(1-exp(-2*ratio)))
speed
radius
alpha
```

Use $A=0.004$ m and $\lambda=8$ m. The predicted first singular slope occurs at 26.19 s. At 85% of that time the slope magnitude at 2 m grows by $1/(1-0.85)=6.67$.

```posim
let amplitude = 0.004
let wavenumber = 2*pi/8
let crossing = 1/(alpha*amplitude*wavenumber)
crossing
1/(1-0.85)
```

![Wall elevation initially and at 22.26 seconds. Compare slopes at the descending zero crossing at two metres.](graphs/comparison.png)

## Worked calculations · Two solitary pulses

Expect $D=0.001651$ m³/s, $V=1.00666$ m/s, $\ell=0.6383$ m and a far-wall peak of 2.414 mm. The exponential in the last line evaluates the transverse shape at the far wall.

```posim
let dispersion = speed*depth*depth/6
let pulse_speed = speed+alpha*amplitude/3
let pulse_length = sqrt(12*dispersion/(alpha*amplitude))
dispersion
pulse_speed
pulse_length
1000*amplitude*exp(-ratio)
```

![Initial surface elevation over the channel, with the maximum at the right wall and two metres downstream.](figures/field.png)

The first movie follows the maximum from 2 to 10 m in $8/V=7.95$ s of model time. Distances are measured from the tank entrance.

<video controls preload="metadata" width="100%" src="videos/wave.webm">Translation of the four-millimetre pulse</video>

In the second movie the origin moves with $x_0+ct$. After 48 s the peaks lie 0.778 m and 0.389 m ahead of that origin. After 120 s they lie 1.945 m and 0.972 m ahead. Measure the width of each at half its **own** maximum.

![At 48 seconds the four-millimetre pulse is narrower and farther ahead.](graphs/profiles.png)

<video controls preload="metadata" width="100%" src="videos/profiles.webm">Peak position and width for two initial amplitudes</video>

## Claims

The pulse solves the projected dispersive equation exactly. Here $A/H=0.04$ and $H/\ell=0.157$. Neglect of higher powers of these ratios and of other transverse modes limits the physical interpretation. [Fedorov and Melville](https://airsea.ucsd.edu/wp-content/uploads/sites/10/2019/06/1995_FEDOROV_MELVILLE-JOURNAL_OF_PHYSICAL_OCEANOGRAPHY_vol_25.pdf) examined rotational effects on breaking. [Renouard, Tómasson and Melville](https://airsea.ucsd.edu/wp-content/uploads/sites/10/2019/06/1993_Renouard_Tomasson_Melville-Physics_of_Fluids_vol_5.pdf) examined internal waves and transfer to other channel modes. Our one-layer calculation excludes such transfers. A permanent solitary wave of the full rotating system cannot be inferred.

## Hypothesis

The integrated equation predicts zero residual, the difference between its two sides. At $z=0.3\ell$, approximate $F''$ by $[F(z+h)-2F(z)+F(z-h)]/h^2$ with $h=\ell/n$. Taylor expansion cancels odd powers and leaves a leading error $h^2 F^{(4)}(z)/12$. Halving $h$ should therefore divide the error by about four. The [residuals](calculations/experiment.csv) are absolute values divided by $A(V-c)$. See also the [calculator comparisons](verification/comparisons.csv).
