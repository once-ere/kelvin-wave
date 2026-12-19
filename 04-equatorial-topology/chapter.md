# 4 · Topologically protected equatorial waves

## Expert treatment · Frequencies and relative phases in uniform rotation

Take a layer of constant resting depth $H$ with gravitational acceleration of magnitude $g$. The long-wave speed is $c=\sqrt{gH}$. Write $x,y$ for eastward and northward position, $t$ for time, $u,v$ for velocities in those directions and $\eta$ for surface displacement. Rescale height to velocity units by $h=g\eta/c$. The signed Coriolis parameter $f$ measures the effect of rotation. Subscripts on fields denote partial derivatives. The linear momentum and mass equations, with friction and mean currents excluded, are

$$
u_t=fv-ch_x,\qquad v_t=-fu-ch_y,\qquad h_t=-c(u_x+v_y).
$$

A **normal mode** is a disturbance with a single angular frequency $\omega$, measured in radians per unit time. For constant $f$, take the real part of a column $\psi$ of complex amplitudes for $(u,v,h)$ multiplied by $e^{i(k_x x+k_y y-\omega t)}$. Here $i^2=-1$, $e^{i\gamma}=\cos\gamma+i\sin\gamma$ and the wavenumbers $k_x,k_y$ measure phase change in radians per unit distance. Put $p=ck_x,\ q=ck_y,\ r=f$. Differentiation multiplies the wave by $-i\omega,ik_x,ik_y$ in time, east and north respectively. Thus

$$
M\psi=\omega\psi,\qquad
M=\begin{pmatrix}0&ir&p\\-ir&0&q\\p&q&0\end{pmatrix}.
$$

A nonzero solution $\psi$ is an eigenvector and its multiplier $\omega$ an eigenvalue. Write $I$ for the identity matrix and $\dagger$ for transpose followed by complex conjugation. Since $M^\dagger=M$, the matrix is Hermitian and has real eigenvalues. Expanding the determinant gives $\det(\omega I-M)=\omega(\omega^2-p^2-q^2-r^2)$. The frequency branches, continuous choices of eigenvalue, are zero and $\pm\sqrt{p^2+q^2+r^2}$. All three coincide at the origin. For fixed nonzero $f$, no uniform plane wave has $0<\omega<|f|$. Such an excluded interval is a frequency gap.

## Expert treatment · The integer for an enclosing sphere

Measure $p,q,r$ in units of one common positive frequency. On the unit sphere let $\theta$ increase from the positive $r$ axis and $\phi$ increase from the $p$ axis toward the $q$ axis. With $s=\sin\theta$ and $r=\cos\theta$, set $p=s\cos\phi$ and $q=s\sin\phi$. The ordering $(\theta,\phi)$ gives outward orientation. A **polarization** specifies relative amplitudes and phases. A unit representative for the positive branch away from the poles is

$$
\psi=\frac1{\sqrt{2}}\begin{pmatrix}
\cos\phi+i r\sin\phi\\
\sin\phi-i r\cos\phi\\
s
\end{pmatrix}.
$$

Its squared norm is $(1+r^2+s^2)/2=1$. For example, the first entry of $\sqrt{2}M\psi$ is $ir\sin\phi+(r^2+s^2)\cos\phi$. The third is $s(\cos^2\phi+\sin^2\phi)$ because the imaginary terms cancel. Direct multiplication gives $M\psi=\psi$.

For the next diagram let $b$ be the polar angle bounding a spherical cap. The right panel shows the order used when following the boundary of a small rectangle in angular coordinates.

![A meridional section of the parameter sphere with a cap of angle b, and the oriented edges of one cell of the integration grid.](figures/geometry.png)

Multiplication by $e^{i\chi}$ for any real phase $\chi$ preserves the polarization. A rule choosing such a phase at each point is a **gauge**. Define the **Berry connection** $A_j=i\psi^\dagger\partial_j\psi$ for $j=\theta,\phi$. Under a phase change, differentiation of the extra factor contributes $-\partial_j\chi$. The difference of cross derivatives $F_{\theta\phi}=\partial_\theta A_\phi-\partial_\phi A_\theta$, the **Berry curvature** in these coordinates, is unchanged because mixed derivatives commute on a smooth patch.

For the displayed vector, $\psi^\dagger\partial_\theta\psi=(r\,\partial_\theta r+s\,\partial_\theta s)/2=0$. In $\psi^\dagger\partial_\phi\psi$ the real terms cancel and the imaginary terms sum to $ir$. Hence $A_\phi=-\cos\theta$ and $F_{\theta\phi}=\sin\theta$. At the poles the choice of vector depends on longitude through a common phase. The curvature extends over both poles. Integrate it as a two-form, so the factor $\sin\theta$ enters only once.

The **first Chern number** $C$ for this family of one-dimensional complex eigenspaces is its total curvature integral divided by $2\pi$, the angle of a full turn. For the cap ending at polar angle $b$, the corresponding partial integral is

$$
\frac{1}{2\pi}\int_0^{2\pi}\int_0^b\sin\theta\,d\theta\,d\phi
=1-\cos b,\qquad C=1-\cos\pi=2.
$$

Why must the full result be an integer? Multiplication by $e^{-i\phi}$ removes the phase singularity at the north pole and $e^{i\phi}$ does so at the south pole. On the equator the southern vector differs from the northern one by $e^{2i\phi}$. Its phase gains $4\pi$ in one circuit. More generally the ratio of two continuous unit representatives must return to its initial value after the circuit. Its phase gain is an integer multiple of $2\pi$. By Stokes' theorem the two cap integrals add to the equatorial integral of the northern connection minus the southern one, precisely this gain. An integer that varies continuously must stay constant while the chosen eigenvalue remains isolated on the sphere. This is the topological invariant used here.

## Expert treatment · Two equatorially confined modes

Now allow $f=\beta y$ with constant northward gradient $\beta>0$. Use length $L=\sqrt{c/\beta}$ and time $T=1/\sqrt{\beta c}$ as units, so $\beta LT=cT/L=1$. Reuse $x,y,t$ for dimensionless coordinates. For phase $kx-wt$, with dimensionless eastward wavenumber $k$ and angular frequency $w$, let $u,v,h$ now denote amplitudes depending on $y$. A prime means differentiation with respect to $y$. The equations become

$$
-iwu=yv-ikh,\qquad -iwv=-yu-h',\qquad -iwh=-iku-v'.
$$

Define $G(y)=e^{-y^2/2}$, so $G'=-yG$. The **Kelvin mode** has $v=0$ and $u=h=G$. The middle equation requires this decay and the others give $w=k$. The choice $u=-h$ would require $h'=yh$ and grow without bound.

The **Yanai mode**, also called the mixed Rossby–gravity mode, has $v=G$ and $u=h=iwyG$. The middle equation gives $-iwy^2G-iw(1-y^2)G=-iwG$. The first and third each give $w^2yG=(1+kw)yG$. Therefore the positive root and its derivative are

$$
w(w-k)=1,\qquad w=\frac{k+\sqrt{k^2+4}}{2},\qquad
\frac{dw}{dk}=\frac{w}{2w-k}>0.
$$

For $k\ne0$, **phase velocity** $w/k$ follows by holding $kx-wt$ constant. To obtain **group velocity**, superpose two nearby wavenumbers. Their phase difference is $\Delta k\,x-\Delta w\,t$. Positions of fixed relative phase move at $\Delta w/\Delta k$, tending to $dw/dk$ for a narrow packet.

![A magnified frequency graph with crossings at minus 1.5 and plus 0.5. Both derivatives are positive.](figures/balance.png)

**Spectral flow** here counts upward crossings of a positive frequency as $k$ increases, minus downward crossings. The connection between a uniform-region invariant and this net count at an interface is called **bulk–interface correspondence**. [Delplace, Marston and Venaille](https://arxiv.org/abs/1702.07583) explain the parameter sphere construction. For the present unbounded linear profile, [Bal and Yu, Theorem 2.1](https://arxiv.org/pdf/2404.13485) establish net flow two. Their setting includes smooth profiles with bounded derivative tending to opposite infinities in value at the two ends and a frequency window away from zero. The derivative of our profile is the constant $\beta$. **Protection** concerns persistence of this net count within the theorem's assumptions. The theorem supplies the link to the entire spectrum. Plotting only two solutions cannot prove it.

## High-school treatment · Two ways to measure motion

Imagine recording the times at which a crest passes marks on a ruler. Choose east as positive. The **phase** of the wave is a number telling how far it has progressed through a cycle. One complete cycle is $2\pi$ radians. A crest occurs when the phase is zero or any whole number of cycles. In the second diagram the vertical value $w$ tells how rapidly the phase changes with time. The horizontal value $k$ tells how rapidly it changes as the observer walks east.

At $w=0.5$ a Kelvin crest obeys $0.5x-0.5t=0$, hence $x=t$. A Yanai crest obeys $-1.5x-0.5t=0$, hence $x=-t/3$. After three time units the first crest has travelled three distance units east and the second one unit west. Both waves use the same units of time and distance.

A second experiment sends several waves of nearly equal wavelength together. The region where their crests reinforce one another forms a moving group. To find the group's velocity, measure the rise of the frequency curve divided by a small run to the right. The slopes in the diagram are $1$ and $0.2$. Both groups travel east. The movies show individual crests. An individual crest can move through a group.

To understand the integer, assign a clock to each corner of the little rectangle in the first diagram. Resetting one clock by ten minutes increases the time difference on one incoming edge by ten minutes and decreases it on the outgoing edge by ten. The sum around the rectangle is unchanged. In the calculation the clocks represent choices of the starting phase. Each edge also measures how the relative motion of the three quantities changes. That contribution can remain after the clock settings cancel.

The first diagram represents possible wave directions and rotation rates. Its top half contributes $1-\cos(\pi/2)=1$ turn and its bottom half contributes another. Changing a smooth curve in the frequency diagram can introduce a pair of crossings, one up and one down. They contribute $1-1=0$ to the total. The mathematical result above explains why the excess of two upward crossings persists for this class of models. It places no lower bound on the height of a wave.

## Worked calculations · Uniform regions and the sphere

Enter $p=q=r=1$ in common frequency units. This point has radius $\sqrt3$, so its positive frequency is about 1.732.

```posim
def frequency(east,north,rotation) { sqrt(east*east+north*north+rotation*rotation) }
frequency(1,1,1)
```

The next function evaluates the normalized curvature integral over a cap. Its outputs are 1 for a hemisphere and 2 for the full sphere.

```posim
def flux(angle) { 1-cos(angle) }
flux(pi/2)
flux(pi)
```

## Worked calculations · Crossings and crest motion

At $k=1$ the two angular frequencies are 1 and 1.61803. The final expression returns the Yanai group velocity, about 0.72361.

```posim
def kelvin(k) { k }
def yanai(k) { (k+sqrt(k*k+4))/2 }
kelvin(1)
yanai(1)
yanai(1)/(2*yanai(1)-1)
```

![The entire plotted wavenumber interval from minus four to four for the two selected modes.](graphs/comparison.png)

For a prescribed $w=0.5$, the two formulas give $k=w$ and $k=w-1/w$. Expect $0.5,-1.5$ and then $G(1)=0.60653$, the remaining fraction of the Kelvin height amplitude one length unit north.

```posim
let level = 0.5
level
level-1/level
exp(-0.5)
```

![Kelvin height at the initial time, largest in magnitude on the equator.](figures/field.png)

The first movie uses $G(y)\cos[2\pi(x-t)/4]$. A crest advances four units in four units of time. This choice sets wavelength 4.

<video controls preload="metadata" width="100%" src="videos/wave.webm">Four time units of Kelvin wave propagation</video>

For the comparison movie use $w=0.5$ in both cases. Observe at $y=1$, since the Yanai height vanishes on the equator. Choose the starting phase of each height to put a crest at zero and divide by its local amplitude. The plotted values are $\cos(kx-wt)$. The still image shows 40% of one period $4\pi$. The originally coincident crests are then near $5.03$ and $-1.68$.

![Two relative heights at a common time. The shorter wavelength belongs to the Yanai solution.](graphs/profiles.png)

<video controls preload="metadata" width="100%" src="videos/profiles.webm">One period of two modes with opposite phase velocities</video>

## Claims

The positive-frequency eigenvectors give $C=+2$ for the specified orientation and connection. The two solutions shown contribute $+1$ each to spectral flow. Other equatorial solutions are omitted from the graph. [Bal and Yu, Theorem 2.2](https://arxiv.org/pdf/2404.13485) give examples where jumps in the rotation profile alter the count. Damping, broken translation symmetry or a loss of separation between frequency branches would require additional analysis.

## Hypothesis

Reassigning phases and changing grid spacing should leave the computed integer within $10^{-11}$ of two. For each directed edge from $a$ to $b$, Rust forms the complex inner product $\psi_a^\dagger\psi_b$. Its phase changes by $\chi_b-\chi_a$. Around the four directed edges these differences sum to zero. The negative angle of the product approximates the curvature integral over the cell because an infinitesimal overlap is $1-i\sum_j A_j\,dx_j$ in angular coordinates $x_j$. Cells must be small enough to avoid ambiguity by a full turn. The [grid study](calculations/experiment.csv) uses 6 to 96 polar intervals, doubles that count in longitude and compares a uniform grid with $\theta$ replaced by $\theta+0.35\sin\theta$ and phase $7\sin(2\phi+3\theta)$. See the [calculator comparisons](verification/comparisons.csv).
