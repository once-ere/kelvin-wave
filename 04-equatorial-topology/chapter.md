# 4 · Why two equatorial wave branches survive

A **mode** is a pattern of motion with a definite oscillation rate. A **branch** traces that rate as wavelength changes. **Topology** studies features unchanged by continuous deformation. Here the feature is an integer counting a net direction of wave propagation. **Protection** means that this count persists under suitable changes to the equations. We will recover two contributions and distinguish the count from the amplitude of a moving wave.

## Begin far from the equator

Take a thin fluid layer of resting depth $H$ under gravitational acceleration $g$. Let $c=\sqrt{gH}$ be its long-wave speed. Use east and north positions $x,y$, time $t$, corresponding velocities $u,v$, surface displacement $\eta$ and the rescaled height $h=g\eta/c$. Write subscripts for partial derivatives. With $f$ the signed rate of deflection by planetary rotation, the linear equations are
$$u_t=fv-ch_x,\qquad v_t=-fu-ch_y,\qquad h_t=-c(u_x+v_y).$$

In a region of constant $f$, use a sinusoidal wave. Write $i^2=-1$ and $\exp(i a)=\cos a+i\sin a$ for angle $a$ in radians. The physical field is the real part of a column of amplitudes $\psi=(u,v,h)^T$ times $\exp[i(k_x x+k_y y-\omega t)]$. The superscript $T$ means transpose. The **wavenumbers** $k_x,k_y$ are angle changes per distance and angular frequency $\omega$ is angle change per time. Put $p=ck_x,q=ck_y,r=f$. Substitution gives a matrix $M$ whose action multiplies a mode by its frequency, an **eigenvalue**,
$$M\psi=\omega\psi,\qquad M=\begin{pmatrix}0&ir&p\\-ir&0&q\\p&q&0\end{pmatrix}.$$
This matrix is **Hermitian**, equal to its transpose after replacing $i$ with $-i$. Expanding the determinant of $\omega I-M$, where $I$ is the identity matrix, gives $\omega(\omega^2-p^2-q^2-r^2)$. Thus the three branches meet only at the origin. A **gap** is an interval of frequencies excluded from this uniform region. For fixed nonzero $f$, one lies between zero and $|f|$. In common frequency units, $p=q=r=1$ gives positive frequency $\sqrt3$.

```posim
def frequency(east,north,rotation) { sqrt(east*east+north*north+rotation*rotation) }
frequency(1,1,1)
```

## Count the winding around the meeting point

A **polarization** specifies the relative amplitudes and timing of the three components. Multiplying them all by the same complex number of magnitude one changes the phase origin only. Describe a unit sphere in $(p,q,r)$ using angle $\theta$ down from the north pole and $\phi$ around the vertical axis. Set $s=\sin\theta$, $r=\cos\theta$, $p=s\cos\phi$, $q=s\sin\phi$. A unit positive-frequency polarization away from the poles is
$$\psi=\frac{1}{\sqrt2}(\cos\phi+i r\sin\phi,\ \sin\phi-i r\cos\phi,\ s)^T.$$
The tests multiply this vector by $M$ directly.

Let $\psi^\dagger$ be its conjugate transpose. The **Berry connection** in coordinate $j$ is $A_j=i\psi^\dagger\partial_j\psi$, measuring the local phase change. Differentiation yields $A_\theta=0$ and $A_\phi=-\cos\theta$. The **Berry curvature**, the phase change per oriented coordinate area, is $F_{\theta\phi}=\partial_\theta A_\phi-\partial_\phi A_\theta=\sin\theta$. It stays regular even though the polarization uses a longitude at each pole.

The **first Chern number** $C$ is the integral of this curvature over the sphere divided by $2\pi$, with $\pi$ half a turn in radians. Integrating longitude first cancels $2\pi$. The normalized flux from the north pole down to angle $b$ is $1-\cos b$. Expect one at the equator and two for the full sphere. Reversing the orientation reverses the sign.

```posim
def flux(angle) { 1-cos(angle) }
flux(pi/2)
flux(pi)
```

## Connect that count to real waves

**Bulk–boundary correspondence** relates the integer for the uniform regions to the net number of branches crossing a frequency gap where the regions meet. For the rotating shallow-water problem with $f$ changing from negative to positive northward, the result of [Delplace, Marston and Venaille](https://arxiv.org/abs/1702.07583) gives two net eastward branches in the positive gap. This is the theoretical link. Counting crossings on a graph alone would not establish it.

Near the equator take $f=\beta y$ with $\beta>0$, the northward rate of change. Measure lengths in $\sqrt{c/\beta}$ and time in $1/\sqrt{\beta c}$. Reuse $x,y,t$ for these dimensionless coordinates and use $k,w$ for scaled eastward wavenumber and frequency. The **Kelvin mode** has $v=0$, $h=u$ and $h_y=-yh$. Decay in both directions gives $h\propto\exp(-y^2/2)$ and $w=k$.

The **Yanai mode** combines oscillations restored by gravity and by changing rotation. A direct check takes $v=\exp(-y^2/2)$ and $u=h=iwyv$ as complex amplitudes. The northward equation holds since $v_y=-yv$. The other two reduce to $w(w-k)=1$, so the positive root is $w=(k+\sqrt{k^2+4})/2$. Its **group velocity**, the derivative $dw/dk$ governing packet motion, is $w/(2w-k)>0$. At $k=1$ expect frequencies 1 and 1.618 and Yanai group velocity 0.724.

```posim
def kelvin(k) { k }
def yanai(k) { (k+sqrt(k*k+4))/2 }
kelvin(1)
yanai(1)
yanai(1)/(2*yanai(1)-1)
```

![Kelvin and positive Yanai dispersion curves](graphs/comparison.png)

Take the horizontal level $w=0.5$. Solve each equation for $k$. Expect 0.5 and −1.5. Both slopes are positive even though a single Yanai crest at negative $k$ moves west. The final value, 0.607, is the Kelvin height fraction at one scaled distance north.

```posim
let level = 0.5
level
level-1/level
exp(-0.5)
```

![Scaled Kelvin height centered on the equator](figures/field.png)

### Video · Watch the Kelvin branch

<video controls preload="metadata" width="100%" src="videos/wave.webm">Watch the Kelvin branch</video>

The field is $\exp(-y^2/2)\cos[2\pi(x-t)/4]$. Follow a crest four units east. This movie illustrates confinement. The integer comes from the polarization calculation.

## Claims

- The positive-frequency sphere carries charge +2 with the stated orientation. [Topological Origin of Equatorial Waves](https://arxiv.org/pdf/1702.07583) gives the correspondence and its assumptions. The graph shows the two relevant analytic branches of the unbounded linear rotation profile. It omits other modes and does not represent a full spectrum.
- Smooth changes preserving separated bulk bands and the conditions of that correspondence preserve the net crossing count. Individual profiles, amplitudes and speeds can change. Dissipation, strong mean currents or a closed gap require fresh analysis.

## Hypothesis

A change of local phase and a nonuniform grid should leave the computed integer unchanged to within $10^{-11}$. Rust evaluates each oriented grid cell using inner products $\psi_a^\dagger\psi_b$ along its four successive edges. Their product cancels every arbitrary phase. The negative argument (angle) of that product approximates the enclosed curvature integral for the chosen convention. The code sums these angles and divides by $2\pi$.

[Inspect the mesh study](calculations/experiment.csv). It changes $\theta$ to $\theta+0.35\sin\theta$ and adds phase $7\sin(2\phi+3\theta)$ on grids with 6 to 96 polar intervals. This checks a numerical representation of the invariant. The physical correspondence used above remains a cited theorem.
