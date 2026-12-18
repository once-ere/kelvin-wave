# 3 · When does a crest catch its leading edge?

A **Kelvin wave** travels along a wall with a cross-channel pressure slope balancing the sideways effect of rotation. **Nonlinear steepening** occurs when high parts of a wave travel faster than low parts. **Dispersion** means that waves of different wavelengths travel at different speeds. When these effects balance, a localized pulse that travels without changing shape is called a **solitary wave**. We will compare steepening and a solitary pulse in a rotating laboratory channel.

## Reduce the channel equations

Use metres (m) and seconds (s). Let $x$ increase along the channel, $y$ across it from the right wall and $t$ with time. Both walls prevent normal flow. Set resting depth $H=0.10$ m, width $W=2$ m, gravitational acceleration $g=9.81$ m/s² and Coriolis parameter $f=0.25$ per second, twice the tank rotation rate. These are illustrative inputs. Write subscripts for partial derivatives.

Let $\eta$ denote upward surface displacement and $u$ along-channel velocity. Define $c=\sqrt{gH}$ and $R=c/f$. A small forward wave with zero transverse velocity satisfies $u=c\eta/H$ and $fu=-g\eta_y$. Hence the transverse shape is $P(y)=\exp(-y/R)$, with $\exp$ the natural exponential. Approximate $\eta=a(x,t)P(y)$ where $a$ is the wall elevation. This retains one fixed transverse shape, a **single-mode projection**.

Here is the calculation of the nonlinear coefficient. The along-channel mass and momentum equations include the products $(\eta u)_x$ and $uu_x$. Add the mass equation to $H/c$ times the velocity equation and divide by two. On inserting the forward relation the two products contribute $(3c/2H)\eta\eta_x$. Multiply by $P$ and integrate across the width. Requiring the integrated equation to hold gives
$$a_t+c a_x+\alpha a a_x=0,\qquad
\alpha=\frac{3c}{2H}\frac{\int_0^W P^3\,dy}{\int_0^W P^2\,dy}
=\frac{c}{H}\frac{1-\exp(-3W/R)}{1-\exp(-2W/R)}.$$
For a narrow channel the ratio of integrals tends to one. For a very wide channel it tends to two thirds. Expect $c$ near 0.990 m/s, $R$ near 3.96 m and $\alpha$ near 12.15 per second.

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

## Predict the first vertical slope

A **characteristic** is a path along which $a$ stays constant here. Choose initial elevation $a_0(s)=A\cos(ks)$ at starting point $s$, with amplitude $A=0.004$ m and angular wavenumber $k=2\pi/8$ radians per metre for an eight-metre wavelength. The cosine repeats every $2\pi$ radians. In the coordinate $X=x-ct$, the path is $X=s+\alpha t a_0(s)$. Its derivative with respect to $s$ first reaches zero when $1-\alpha tAk=0$. This predicts crossing at $t_b=1/(\alpha Ak)$, about 26.19 s. The steepest slope grows by $1/(1-t/t_b)$, about 6.67 at 85 percent of that time. The smooth prediction ends at crossing.

```posim
let amplitude = 0.004
let wavenumber = 2*pi/8
let crossing = 1/(alpha*amplitude*wavenumber)
crossing
1/(1-0.85)
```

![The same cosine before and after steepening](graphs/comparison.png)

The crest has advanced in the moving frame while the trough has fallen behind. At 2 m the two curves cross at zero height. Rust locates the starting point of each path by repeatedly halving the interval containing it.

## Add weak dispersion

For a uniform layer with no rotation the squared speed of a small sinusoid is $g\tanh(kH)/k$, where $\tanh$ is the hyperbolic tangent. Expanding for $kH$ small gives speed $c[1-(kH)^2/6]$ to this order. Adopt that leading along-channel correction in the projected equation. With $D=cH^2/6$, the resulting **Korteweg–de Vries equation** is
$$a_t+c a_x+\alpha a a_x+D a_{xxx}=0.$$
The third derivative restores the speed correction $-Dk^2$. For a pulse travelling at $V$, set $z=x-2-Vt$ in metres and let primes denote derivatives with respect to $z$. Integration with vanishing far-field elevation and derivatives gives
$$ (c-V)a+\alpha a^2/2+Da''=0.$$
Define $\operatorname{sech}(q)=2/[\exp(q)+\exp(-q)]$. For $a=A\operatorname{sech}^2(z/\ell)$, the second derivative is $(4a-6a^2/A)/\ell^2$. Matching both powers gives $V=c+\alpha A/3$ and $\ell=\sqrt{12D/(\alpha A)}$. Expect $D=0.00165$ m³/s, $V=1.007$ m/s, $\ell=0.638$ m and a far-wall peak of 2.41 millimetres (mm).

```posim
let dispersion = speed*depth*depth/6
let pulse_speed = speed+alpha*amplitude/3
let pulse_length = sqrt(12*dispersion/(alpha*amplitude))
dispersion
pulse_speed
pulse_length
1000*amplitude*exp(-ratio)
```

![Pulse at the start of the channel segment](figures/field.png)

### Video · Follow the solitary wave

<video controls preload="metadata" width="100%" src="videos/wave.webm">Follow the solitary wave</video>

Follow the solitary wave from 2 to 10 m. Its peak is largest along the bottom edge. This is a second initial condition. The video does not imply that the steepening cosine automatically becomes this pulse.

## Claims

- The crossing time and solitary profile follow from two different reduced equations. Amplitude divided by depth is 0.04. Depth divided by pulse scale is about 0.16. Terms of higher order in these small ratios and transverse adjustments have been neglected.
- [Fedorov and Melville, 1995](https://airsea.ucsd.edu/wp-content/uploads/sites/10/2019/06/1995_FEDOROV_MELVILLE-JOURNAL_OF_PHYSICAL_OCEANOGRAPHY_vol_25.pdf) studied how rotation delays breaking. [Renouard, Tómasson and Melville, 1993](https://airsea.ucsd.edu/wp-content/uploads/sites/10/2019/06/1993_Renouard_Tomasson_Melville-Physics_of_Fluids_vol_5.pdf) studied internal waves and energy transfer into additional rotating channel waves called Poincaré modes. The one-layer projection here cannot capture that radiation. It establishes no permanent solitary solution of the full rotating equations.

## Hypothesis

The calculated pulse should satisfy the integrated equation. Replacing its second derivative by a centered three-point difference should reduce the remaining error fourfold as spacing halves. [Numerical results](calculations/experiment.csv) use $z=0.3\ell$, step $\ell/n$ and normalization $A(V-c)$. The test also checks both width limits, the predicted steepening and refusal to continue past crossing.
