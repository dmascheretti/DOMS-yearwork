# L14 — Stability of ground vehicles

*Handwritten notes pp. 217–229 (the lesson is still in progress: notes stop at the stability of the car; the railway wheelset is not reached yet) · Lecture notes Lesson 14*

**In one sentence:** the force between wheel and ground depends on the motion through the **creepages** (sliding velocities divided by the speed), so it is a force field (L13): for a car the tyre forces can make an **oversteering** vehicle **diverge** above a critical speed, and for a railway wheelset conicity plus creep forces give a non-symmetric stiffness and **flutter (hunting)** above a critical speed.

## 14.1 Rolling contact of rigid bodies (pp. 217–219)

> **In class (p. 217):** wheel of radius $`R`$, centre $`C`$, contact point $`P`$, rotation $`\varphi`$.

**Pure rolling (adhesion).** The contact point has zero velocity, $`\vec{v}_P = \vec{0}`$: $`P`$ is the instantaneous centre of rotation (ICR). With $`\vec{\omega} = -\dot\varphi\vec{k}`$ ($`\vec{k}`$ = unit vector of $`z`$):
```math
\vec{v}_C = \vec{\omega}\wedge(C - P),\qquad \lvert\vec{v}_C\rvert = \dot\varphi R,\qquad x_C = R\varphi\ \ (p.\ 218:\ \text{kinematic relation} \to 1\ \text{dof}).
```
The tangential force $`T`$ is a **reaction**, unknown, found from the equations of motion; then check the adhesion condition $`\lvert\vec{T}\rvert \leq f_s\lvert\vec{N}\rvert`$.

**Sliding (p. 218).** The kinematic relation is no longer valid: $`x_C \neq R\varphi`$ (2 dof). Rivals for the contact point:
```math
\vec{v}_P = \vec{v}_C + \vec{\omega}\wedge(P - C)\neq\vec{0},\qquad \lvert v_s\rvert = \lvert v_C\rvert - \omega R\ \ (\text{sliding velocity of } P,\ \text{p. 219}),
```
and the force is known: $`\vec{T} = -f_d\lvert\vec{N}\rvert\dfrac{\vec{v}_s}{\lvert\vec{v}_s\rvert}`$ (opposite to the sliding velocity).

> **In class (p. 218):** "they are not valid!!!" In sliding, the adhesion relations ($`x_C = R\varphi`$, $`\lvert T\rvert \leq f_s N`$) must be dropped: you trade one kinematic constraint for one known force.

## 14.2 Deformable bodies: contact patch and brush model (pp. 219–221)

Real wheels and rails (or tyres and road) deform: contact is "not just a point but a line" of length $`2a`$ (the **contact patch**), with a roughly parabolic (Hertz) normal pressure $`p(\xi)`$, not affected by the tangential forces. Within the patch some points adhere and some slide. Three new facts compared with rigid bodies:

1. $`v_C \neq \omega R`$ even without gross sliding;
2. the tangential force depends on the kinematics (a **force field**);
3. the patch has a leading **adhesion** zone and a trailing **slip** zone.

**Brush model (p. 219).** The tread is a row of bristles; each bristle deflects by $`u(\xi)`$ with local stiffness $`C`$ (per unit length):
```math
\tau(\xi) = C\,u(\xi)\quad\Leftrightarrow\quad u(\xi) = \frac{\tau(\xi)}{C},
```
with $`\xi`$ measured from the **leading** edge ($`\xi = 0`$, where bristles enter undeformed) to the **trailing** edge ($`\xi = 2a`$).

**Bristle-tip velocity (pp. 219–220).** For a bristle tip $`Q`$ in the patch: velocity of the wheel point plus the rate of deformation,
```math
v_Q = V - \omega R + \frac{du(\xi)}{dt} = V - \omega R + \frac{\partial u}{\partial\xi}\frac{d\xi}{dt},\qquad \frac{d\xi}{dt} = V\ \ (\text{"is just } V\text{!"}),
```
```math
v_Q = V - \omega R + \frac{\partial u}{\partial\xi}V .
```
**Adhesion:** $`v_Q = 0`$:
```math
\frac{\partial u}{\partial\xi} = \frac{-V + \omega R}{V} = -\varepsilon,\qquad \boxed{\varepsilon = \frac{V - \omega R}{V}}\ \ (\text{longitudinal creepage}).
```
Integrating: $`u(\xi) = -\varepsilon\xi + C_1`$; at the leading edge $`u(0) = 0`$ → $`C_1 = 0`$:
```math
u(\xi) = -\varepsilon\xi,\qquad \tau(\xi) = -C\varepsilon\xi .
```
The tangential stress grows **linearly** through the patch.

**Adhesion limit (pp. 220–221).** Adhesion requires $`\lvert\tau\rvert \leq f_s\,p(\xi)`$ ("we have to verify it"): a straight line under a parabola. The line $`C\varepsilon\xi`$ meets the parabola $`f_sp(\xi)`$ at $`\bar{\xi}`$:

- $`0 \lt \xi \lt \bar{\xi}`$: **adhesion** (no sliding), $`\tau = -C\varepsilon\xi`$;
- $`\bar{\xi} \lt \xi \lt 2a`$: **sliding**, $`\lvert\tau\rvert = f_d\,p(\xi)`$ with $`f_d \lt f_s`$.

Total tangential force (p. 221):
```math
T = \int_0^{2a}\tau(\xi)\,d\xi = T(\varepsilon).
```
As $`\varepsilon`$ grows, the line gets steeper, $`\bar{\xi}`$ moves towards the leading edge and the slip zone grows. $`T(\varepsilon)`$ is **linear** for small creepage, then bends and **saturates** at $`fN`$ when the whole patch slides (and decreases slightly after the peak if $`f_d \lt f_s`$).

**Small-creepage slope (extra).** If the whole patch adheres: $`T = -C\varepsilon\int_0^{2a}\xi\,d\xi = -2Ca^2\varepsilon`$. The linear coefficient $`2Ca^2`$ is the **creep coefficient** (cornering stiffness for a tyre). It grows with the patch size $`a`$, i.e. with the load.

**Closed form (extra, standard brush-model result, parabolic pressure, $`f_s = f_d = f`$).** With $`C_\varepsilon = 2Ca^2`$:
```math
\lvert T\rvert = C_\varepsilon\lvert\varepsilon\rvert - \frac{C_\varepsilon^2\varepsilon^2}{3fN} + \frac{C_\varepsilon^3\lvert\varepsilon\rvert^3}{27f^2N^2}\quad\text{for }\lvert\varepsilon\rvert < \frac{3fN}{C_\varepsilon},\qquad \lvert T\rvert = fN\ \text{beyond}.
```

## 14.3 Creepages in 3D (pp. 221–222)

In the plane of the road the sliding velocity has two components, so the creepage is a vector (p. 222):
```math
\vec{\varepsilon} = \frac{\vec{v} - \vec{\omega}\wedge(C - P)}{\lvert\vec{v}\rvert},\qquad \varepsilon_L = \frac{v_L - \omega R}{V}\ (\text{longitudinal}),\qquad \varepsilon_T = \frac{v_T}{V}\ (\text{transversal}).
```
Two contributions to the tangential force:
```math
T_L = T_L(\varepsilon_L, \varepsilon_T, N) = \mu_L(\varepsilon_L, \varepsilon_T, N)\,N,\qquad T_T = T_T(\varepsilon_L, \varepsilon_T, N) = \mu_T(\varepsilon_L, \varepsilon_T, N)\,N .
```
The transversal creepage is the **sideslip angle** $`\alpha`$, the angle between the wheel plane and the velocity of the wheel centre:
```math
v_T = V\sin\alpha\ \Rightarrow\ \sin\alpha = \frac{v_T}{V}\ \Rightarrow\ \alpha \simeq \frac{v_T}{V} = \varepsilon_T\quad(\text{small angles}).
```

> **In class (p. 222):** $`T_T`$ against $`\alpha`$ for several $`\varepsilon_L`$: the curve for $`\varepsilon_L = 0`$ is the highest and saturates at $`f_sN`$; with a longitudinal creepage the curves are lower. Total tangential stress: $`\lvert\tau\rvert = \sqrt{\tau_L^2 + \tau_T^2}`$.

**Extra:** the curves drop because the total stress is limited by friction, $`\lvert\tau\rvert \leq f\,p`$ (friction circle): traction or braking use part of the available adhesion and leave less for the lateral force.

For small creepages the forces are linear (Kalker's linear theory): $`T_L = -f_{11}\varepsilon_L`$, $`T_T = -f_{22}\varepsilon_T`$ (creep coefficients; for a tyre $`f_{22}`$ is the cornering stiffness). A third creepage, **spin** (rotation about the normal), is neglected for trains; for tyres it gives the self-aligning moment.

> **Not in the handwritten notes (section 14.5):** your notes stop at p. 229, at the stability of the car (14.4). The railway wheelset is written from the lecture notes; check it against the next lessons.

## 14.4 Road vehicle: the bicycle model (pp. 222–229)

**Assumptions:** constant forward speed $`V`$, small steer and slip angles, no traction or braking, no spin, no aerodynamics, the two wheels of each axle lumped into one. $`a`$ = distance from $`G`$ to the front axle, $`b`$ = from $`G`$ to the rear axle, $`L = a + b`$. $`C_f`$, $`C_r`$ = **cornering stiffness** of the front and rear axle [N/rad].

> **In class (pp. 222–223):** "dynamics of vehicles in curving", assumptions: $`\varepsilon_L = 0`$ (no traction or braking); the curve radius is large, so the slip angles are very small and only the **linear part** of the $`T_T(\alpha)`$ curve is used, $`T_T = C\alpha`$ with $`C`$ the **cornering stiffness** (initial slope of the curve for $`\varepsilon_L = 0`$). "Simplest model for the car → bicycle model": one front wheel $`A`$, one rear wheel $`B`$, $`G`$ between them ($`a`$ to the front, $`b`$ to the rear, $`L = a + b`$), $`R \gg L`$.

**Kinematic steering (no slip):** $`\delta = L/R`$, independent of speed. It contradicts driving experience, so the slip angles matter.

> **In class (p. 223):** with no slip the velocities $`V_F`$, $`V_R`$ are "directed as the axis of the wheels". The lines from the curve centre $`K`$ to $`B`$ and $`A`$ are normal to them, so the angle $`\psi`$ at $`K`$ equals the steer angle: $`\delta = \psi = L/R`$ "cause $`R \gg L`$".

**Steady cornering with slip angles (pp. 223–225).** Geometry: $`\delta = L/R + \alpha_f - \alpha_r`$. Linear tyres: $`T_f = C_f\alpha_f`$, $`T_r = C_r\alpha_r`$. Equilibrium with the centrifugal force $`mV^2/R`$, forces and moments about $`G`$:
```math
T_f + T_r = \frac{mV^2}{R},\quad aT_f - bT_r = 0\ \Rightarrow\ T_f = \frac{mV^2}{R}\frac{b}{L},\quad T_r = \frac{mV^2}{R}\frac{a}{L},
```
```math
\delta = \frac{L}{R} + \frac{mV^2}{RL}\left(\frac{b}{C_f} - \frac{a}{C_r}\right) = \frac{L}{R}\left(1 + KV^2\right),
```
```math
\boxed{K = \frac{m}{L^2}\left(\frac{b}{C_f} - \frac{a}{C_r}\right)}\ (\text{understeer coefficient}).
```

| $`K`$ | Behaviour | Steer angle for a given $`R`$ as $`V`$ grows |
| --- | --- | --- |
| $`\gt 0`$ | **understeer** ($`\alpha_f \gt \alpha_r`$) | increases with $`V^2`$ |
| $`= 0`$ | neutral | constant $`L/R`$ |
| $`\lt 0`$ | **oversteer** ($`\alpha_r \gt \alpha_f`$) | decreases, reaches 0 at $`V = \sqrt{-1/K}`$ |

> **In class (pp. 224–225):** "real condition": the wheel velocities are rotated by the slip angles, so $`\psi = \delta + \alpha_R - \alpha_F`$, i.e. $`\delta = \psi + \alpha_F - \alpha_R`$ with $`\psi = L/R`$. Lateral balance $`T_{TR} + T_{TF}\cos\delta = mV^2/R`$ and moments about $`G`$ $`T_{TR}b - T_{TF}a\cos\delta = 0`$, with $`\cos\delta \simeq 1`$: $`T_{TR} = T_{TF}a/b`$ and $`T_{TF}(1 + a/b) = mV^2/R`$, hence the axle forces above. Then $`\alpha_F = T_{TF}/C_F`$, $`\alpha_R = T_{TR}/C_R`$ give $`\delta = \frac{L}{R}(1 + KV^2)`$, sketched against $`V`$: rising from $`L/R`$ for $`K \gt 0`$, falling for $`K \lt 0`$. The slip angles "depend on the position of the engine", i.e. on how the load is shared between the axles.

**Why the engine position matters (extra).** Each axle must give a lateral force proportional to the load it carries ($`T_{TF}/T_{TR} = b/a`$ = front load / rear load). If the cornering stiffnesses were proportional to the axle loads too, the two slip angles would be equal and $`K = 0`$. Tyres are **load-sensitive** (cornering stiffness grows less than linearly with the load), so the more loaded axle gets the larger slip angle: a front-engined car (heavy front) understeers, a rear-engined one tends to oversteer.

More understeer if: $`G`$ moves forward ($`a`$ smaller, $`b`$ larger), $`C_f`$ decreases, $`C_r`$ increases (tyre choice and pressure, load transfer with anti-roll bars, traction and braking forces that reduce the available cornering force).

**Stability: state equations (pp. 226–228).** State $`\underline{z} = \{\beta, \dot\psi\}^T`$: $`\beta`$ = sideslip angle of the body at $`G`$, $`\dot\psi`$ = yaw rate. Position and heading do not appear (no restoring force on them): only velocities. Lateral acceleration of $`G`$: $`a_G = V(\dot\beta + \dot\psi)`$. Slip angles:
```math
\alpha_f = \delta - \beta - \frac{a\dot\psi}{V},\qquad \alpha_r = -\beta + \frac{b\dot\psi}{V}.
```
```math
mV(\dot\beta + \dot\psi) = C_f\alpha_f + C_r\alpha_r,\qquad J_G\ddot\psi = aC_f\alpha_f - bC_r\alpha_r,
```
```math
[A]\dot{\underline{z}} + [B]\underline{z} = \underline{C}\,\delta,\quad [A] = \begin{bmatrix}mV & 0\\ 0 & J_G\end{bmatrix},
```
```math
[B] = \begin{bmatrix}C_f + C_r & mV + \frac{aC_f - bC_r}{V}\\ aC_f - bC_r & \frac{a^2C_f + b^2C_r}{V}\end{bmatrix},\quad \underline{C} = \begin{Bmatrix}C_f\\ aC_f\end{Bmatrix}.
```

> **In class (pp. 226–228):** the full state would be $`\{\dot{x}_G, \dot{y}_G, \dot\psi, x_G, y_G, \psi\}`$, but the positions "have no influence on the dynamics" and with constant $`V`$ the velocity of $`G`$ is fixed by $`\beta`$, so $`\underline{x} = \{\beta;\ \dot\psi\}`$. In complex notation $`\bar{V}_G = Ve^{i(\psi + \beta)}`$ and
> ```math
> \bar{a}_G = \frac{d\bar{V}_G}{dt} = (\dot\psi + \dot\beta)\,V\,i\,e^{i(\psi + \beta)} = (\dot\psi + \dot\beta)\,V\,e^{i(\psi + \beta + \pi/2)}:
> ```
> the acceleration is normal to the velocity. With $`\beta`$ small, $`e^{i\beta} \simeq 1`$ (crossed out in class, p. 227), so it is normal to the car body, as in the lecture notes. The inertia forces are $`mV(\dot\beta + \dot\psi)`$ and $`J_G\ddot\psi`$. Slip angle of a wheel: $`\alpha = v_\perp/v_\parallel`$. Rivals, $`\vec{V}_B = \vec{V}_G + \dot{\vec\psi}\wedge(B - G)`$: $`V_{R\parallel} = V_{F\parallel} = V\cos\beta \simeq V`$, $`V_{R\perp} = V\beta - \dot\psi b`$, $`V_{F\perp} = V\beta + \dot\psi a`$, so $`\alpha_R = -V_{R\perp}/V_{R\parallel} = -\beta + b\dot\psi/V`$ and $`\alpha_F = \delta - V_{F\perp}/V_{F\parallel} = \delta - \beta - a\dot\psi/V`$, as above. The class writes the result as $`[B_1]\dot{\underline{x}} + [B_2]\underline{x} = \{B_3\}\delta`$, which are $`[A]`$, $`[B]`$, $`\underline{C}`$ here.

> **Check the moment sign (p. 227).** In class the moment balance is written $`T_{TR}b - J_G\ddot\psi - T_{TF}a\cos\delta = 0`$. With the slip angles above, the equation that gives the matrix of p. 228 (and of the lecture notes) is $`J_G\ddot\psi = aT_{TF} - bT_{TR}`$: the front force turns the car into the curve, the rear force opposes it. Equation 2 and the matrix on p. 228 are correct; write this form at the exam.

**Steady state:** $`\underline{z}_0 = [B]^{-1}\underline{C}\,\delta_0`$ gives $`\dot\psi = V/R`$ and the same $`\delta = \frac{L}{R}(1 + KV^2)`$.

**Perturbation:** $`\underline{z} = \underline{z}_0 + \bar{\underline{z}}_0e^{\lambda t}`$ → $`\det(\lambda[A] + [B]) = 0`$ → $`p\lambda^2 + q\lambda + r = 0`$ with (expand the determinant; the $`C_f^2`$, $`C_r^2`$ terms cancel):
```math
p = mVJ_G > 0,\qquad q = m(C_fa^2 + C_rb^2) + J_G(C_f + C_r) > 0,\qquad r = \frac{C_fC_rL^2}{V}\left(1 + KV^2\right).
```
A second-order polynomial has both roots with negative real part iff all coefficients are positive. $`p, q \gt 0`$ always, so stability depends on $`r`$:

- $`K \geq 0`$ (understeer, neutral): $`r \gt 0`$ at every speed → **always stable** in this model;
- $`K \lt 0`$ (oversteer): $`r \lt 0`$ for $`V \gt V_{cr}`$,
```math
\boxed{V_{cr} = \sqrt{-\frac{1}{K}}}
```
  one real positive root: **divergence** (the car spins out). It is the same speed at which the steady steer angle reaches zero.

> **In class (p. 229):** perturbation around the steady state $`\delta_e = \frac{L}{R}(1 + KV^2)`$: $`\bar{\underline{x}} = \underline{x} - \underline{x}_e`$, the constant terms cancel ($`[B_2]\underline{x}_e = \{B_3\}\delta_e`$), $`\bar{\underline{x}} = \underline{x}_0e^{\lambda t}`$ → $`\det([B_1]\lambda + [B_2]) = 0 \Leftrightarrow \det([I]\lambda + [B_1]^{-1}[B_2]) = 0`$ → $`p\lambda^2 + c\lambda + r = 0`$ (the class calls $`c`$ what is $`q`$ here) with $`p \gt 0`$, $`c \gt 0`$ and $`r = \frac{C_FC_RL^2}{V}(1 + KV^2)`$. "If $`K \lt 0`$ → unstable": precisely, for $`V \gt V_{cr} = \sqrt{-1/K}`$.

> **Slips in the handwritten notes (pp. 224–229),** checked against the lecture notes; the text above is already corrected:
>
> - p. 224: $`T_{TF}(1 + a)/b`$ should be $`T_{TF}(1 + a/b) = T_{TF}L/b`$ (the result on p. 225 is right).
> - p. 227: the sign of the moment balance (see the box above).
> - p. 229: $`p\lambda^2 + cy + r = 0`$ is $`p\lambda^2 + c\lambda + r = 0`$; "if $`K \lt 0`$ → unstable" only above $`V_{cr}`$.

## 14.5 Railway wheelset: hunting

**Model.** 2 dof: lateral displacement $`y`$ and yaw angle $`\sigma`$ of a wheelset running at constant speed $`V`$ on straight track. Conical wheels (cone angle $`\gamma`$, nominal rolling radius $`R_0`$) on knife-edge rails, half track gauge $`s`$. Primary suspension to a frame moving straight: lateral springs $`k_y`$ and longitudinal springs $`k_x`$ at lateral distance $`\pm b`$ (dampers $`c_y`$, $`c_x`$ likewise), one per side.

**Kinematics.** With $`y`$ positive to the left and $`\sigma`$ counter-clockwise seen from above: rolling radii $`R_{left} = R_0 + \gamma y`$, $`R_{right} = R_0 - \gamma y`$ (the wheelset moving left climbs the cone on the left wheel). Angular speed $`\Omega = V/R_0`$. Forward speed of the wheel centres: $`V \mp s\dot\sigma`$ (left/right). Creepages:
```math
\varepsilon_{L,left} = \frac{V - s\dot\sigma - \Omega(R_0 + \gamma y)}{V} = -\frac{s\dot\sigma}{V} - \frac{\gamma y}{R_0} = -\varepsilon_{L,right},\qquad \varepsilon_{T,left} = \varepsilon_{T,right} = \frac{\dot{y}}{V} - \sigma .
```
**Linear creep forces** on the wheels: $`T_L = -f_{11}\varepsilon_L`$, $`T_T = -f_{22}\varepsilon_T`$. Resultant lateral force and yaw moment:
```math
F_y = -2f_{22}\left(\frac{\dot{y}}{V} - \sigma\right),\qquad M_z = s\,(T_{L,right} - T_{L,left}) = -\frac{2f_{11}s^2}{V}\dot\sigma - \frac{2f_{11}s\gamma}{R_0}y .
```
**Equations of motion:**
```math
[m]\ddot{\underline{x}} + \left([c_s] + [c_F]\right)\dot{\underline{x}} + \left([k_s] + [k_F]\right)\underline{x} = \underline{0},\qquad \underline{x} = \begin{Bmatrix}y\\ \sigma\end{Bmatrix},\ [m] = \begin{bmatrix}m & 0\\ 0 & J\end{bmatrix},
```
```math
[c_F] = \frac{2}{V}\begin{bmatrix}f_{22} & 0\\ 0 & f_{11}s^2\end{bmatrix},\qquad [k_F] = \begin{bmatrix}0 & -2f_{22}\\ \dfrac{2f_{11}s\gamma}{R_0} & 0\end{bmatrix},
```
```math
[k_s] = \begin{bmatrix}2k_y & 0\\ 0 & 2k_xb^2\end{bmatrix},\ [c_s] = \begin{bmatrix}2c_y & 0\\ 0 & 2c_xb^2\end{bmatrix}.
```
(Signs depend on the conventions for $`y`$ and $`\sigma`$; what matters is that the off-diagonal terms of $`[k_F]`$ have **opposite signs**.)

**Interpretation (link to L13).**

- $`[k_F]`$ is **non-symmetric** with $`k_{y\sigma}k_{\sigma y} \lt 0`$: the positional field is non-conservative and satisfies the first flutter condition of L13.
- $`[c_F]`$ is positive definite but **proportional to $`1/V`$** (creepage = velocity / $`V`$). At low speed contact damping plus suspension damping dissipate the energy injected by $`[k_F]`$; as $`V`$ grows the damping falls until it no longer can: **flutter above the linear critical speed** $`V_{cr}`$.
- Design: a stiffer primary suspension (larger diagonal of $`[k_T]`$, especially the yaw stiffness $`2k_xb^2`$) raises $`V_{cr}`$; a higher conicity $`\gamma`$ (larger off-diagonal term) lowers it. Without suspension the linear wheelset is unstable at every speed.
- Nonlinear analysis: the flange contact and the real wheel profile limit the amplitude, giving a **limit cycle**: **hunting**. The bifurcation diagram (amplitude vs $`V`$) is a subcritical **Hopf bifurcation**: a stable limit cycle exists already above a **nonlinear critical speed** lower than the linear one, so a large enough disturbance (e.g. a track irregularity) can start hunting below $`V_{cr}`$. The limit cycle is **orbitally stable** (the amplitude does not keep growing), but the lateral and yaw vibrations it produces are harmful to **ride comfort** and, in severe cases, to **running safety** (flange impacts, track damage, derailment risk): the service speed must stay below the critical speed with a margin.

**Kinematic oscillation (Klingel, extra).** Neglecting inertia and suspension, rolling without creepage ($`\varepsilon_L = \varepsilon_T = 0`$) gives $`\dot\sigma = -\dfrac{\gamma V}{sR_0}y`$ and $`\dot{y} = V\sigma`$, so
```math
\ddot{y} + \frac{\gamma V^2}{sR_0}y = 0\ \Rightarrow\ \text{wavelength } L_K = 2\pi\sqrt{\frac{sR_0}{\gamma}},\quad \text{frequency } f = \frac{V}{L_K}.
```
The wheelset snakes along the track with a fixed wavelength; its frequency grows with $`V`$ until it meets the suspension and inertia dynamics, where the instability appears. Conical wheels are used anyway because they self-centre the wheelset and let it negotiate curves without flange contact.

## Extras for a top-grade answer

- **Three instabilities in the course:** car = divergence (one real positive root, $`r \lt 0`$); wheelset = flutter (non-symmetric $`[k_F]`$, complex roots); friction slider = negative damping (L13).
- **Why the car is not a flutter:** the bicycle model has only two first-order states ($`\beta`$, $`\dot\psi`$) and the instability is $`r \lt 0`$, a real root.
- **Characteristic speed (understeer):** $`V_{ch} = \sqrt{1/K}`$ is the speed at which the steer angle is twice the kinematic one; the yaw-rate gain $`\dot\psi/\delta = V/(L(1 + KV^2))`$ is maximum there.

## On your blackboard (L14)

- [ ] Rigid rolling: ICR, $`x_C = R\varphi`$, $`\lvert T\rvert \leq f_sN`$; sliding: 2 dof, $`T = -f_dN\,v_s/\lvert v_s\rvert`$
- [ ] Brush model: $`v_Q = V - \omega R + u'V`$, adhesion → $`u' = -\varepsilon`$, $`\tau = -C\varepsilon\xi`$
- [ ] Line-under-parabola sketch with $`\bar{\xi}`$; $`T(\varepsilon)`$ curve; slope $`2Ca^2`$
- [ ] Creepage vector, $`\varepsilon_L`$, $`\varepsilon_T`$, sideslip angle, linear creep coefficients $`f_{11}`$, $`f_{22}`$
- [ ] Bicycle model: $`\delta = L/R + \alpha_f - \alpha_r`$, axle forces, $`K`$, $`\delta(V)`$ for $`K \gt 0`$, $`= 0`$, $`\lt 0`$
- [ ] State equations in $`\beta`$, $`\dot\psi`$; $`p`$, $`q`$, $`r`$; $`V_{cr} = \sqrt{-1/K}`$
- [ ] Wheelset: rolling radii, creepages, $`[c_F] \propto 1/V`$, non-symmetric $`[k_F]`$, Hopf diagram, Klingel wavelength

## Likely oral questions (L14)

> **Model answers:** chapter **A14** at the end of the notes (`notes/A14_oral_answers_L14.md`), with a checklist of key points and a score sheet. Answer first, then compare.

1. **Why is the contact force a force field? Explain creepage with the brush model.**
2. **Derive the steering angle of a car in steady cornering. Define understeer and oversteer.**
3. **When does a car become unstable, and what kind of instability is it?**
4. **Which design changes increase understeer?**
5. **What is hunting? Derive the linear wheelset model and explain the mechanism.**
6. **Linear vs nonlinear critical speed.**
7. **How do you raise the critical speed of a railway vehicle?**

> **Exam:** "is the oversteering car a flutter?" (no: divergence); "why does wheelset damping decrease with speed?" (creepage = velocity / $`V`$); "why conical wheels?" (self-centring and curving, at the price of hunting).
