# A14 — Model answers: oral questions of L14

*Questions: L14, "Likely oral questions" and the follow-ups in its Exam box · Theory: L14 §14.1–14.5*

Use them as in A01: answer first, then compare, tick the key points, score 0–2 per question, and add up at the end. The railway wheelset (A14.5–A14.7) is written from the lecture notes: check it against your notes of the last lessons.

## A14.1 Why is the contact force a force field? Explain creepage with the brush model

**What to say.** For **rigid** bodies in pure rolling the contact point has zero velocity, $`x_C = R\varphi`$, and the tangential force is an unknown **reaction** (check $`\lvert T\rvert \le f_sN`$); in sliding it is a known force $`f_dN`$ opposite to the sliding velocity. **Real** wheels and tyres deform: contact is a **patch** of length $`2a`$ with a Hertz (parabolic) pressure, part in adhesion and part sliding, and the tangential force depends on the **kinematics** (velocities) of the wheel: a force field.

**Brush model.** Bristles of stiffness $`C`$ per unit length, $`\tau = Cu(\xi)`$, $`\xi`$ from the leading edge. Velocity of a bristle tip: wheel velocity plus rate of deformation, with $`d\xi/dt = V`$:
```math
v_Q = V - \omega R + \frac{\partial u}{\partial\xi}V .
```
Adhesion ($`v_Q = 0`$):
```math
\frac{\partial u}{\partial\xi} = -\varepsilon,\qquad \varepsilon = \frac{V - \omega R}{V}\ \text{(creepage)},\qquad u(0) = 0\ \Rightarrow\ \tau(\xi) = -C\varepsilon\xi .
```
The stress grows **linearly** through the patch until it reaches the friction limit $`f\,p(\xi)`$ (line under a parabola, intersection at $`\bar{\xi}`$): adhesion zone at the front, slip zone at the rear. Total force $`T(\varepsilon) = \int_0^{2a}\tau\,d\xi`$: linear for small creepage, slope $`2Ca^2`$ (creep coefficient, **cornering stiffness** for a tyre), then bends and saturates at $`fN`$ when the whole patch slides. **Creepage** = sliding velocity / forward speed: longitudinal $`\varepsilon_L = (v_L - \omega R)/V`$, transversal $`\varepsilon_T = v_T/V \simeq \alpha`$ (sideslip angle). Small creepages: $`T_L = -f_{11}\varepsilon_L`$, $`T_T = -f_{22}\varepsilon_T`$.

**Key points.**

- [ ] Rigid: reaction (rolling) or known friction force (sliding)
- [ ] Deformable: patch, adhesion and slip zones; force depends on velocities → force field
- [ ] Brush model: $`v_Q`$, adhesion, $`\tau = -C\varepsilon\xi`$
- [ ] $`T(\varepsilon)`$ curve: linear slope $`2Ca^2`$, saturation $`fN`$
- [ ] Creepage definitions, sideslip angle, linear creep coefficients

## A14.2 Derive the steering angle of a car in steady cornering. Define understeer and oversteer

**At the blackboard.** Bicycle model: constant $`V`$, large radius $`R \gg L`$, small angles, no traction, linear tyres $`T = C\alpha`$. $`a`$, $`b`$ = distances of $`G`$ from the front and rear axle, $`L = a + b`$. Without slip, $`\delta = L/R`$ (kinematic steering). With slip angles, geometry gives
```math
\delta = \frac{L}{R} + \alpha_f - \alpha_r .
```
Equilibrium with the centrifugal force, forces and moments about $`G`$:
```math
T_f + T_r = \frac{mV^2}{R},\quad aT_f - bT_r = 0\ \Rightarrow\ T_f = \frac{mV^2}{R}\frac{b}{L},\quad T_r = \frac{mV^2}{R}\frac{a}{L}.
```
With $`\alpha_f = T_f/C_f`$, $`\alpha_r = T_r/C_r`$:
```math
\delta = \frac{L}{R}\left(1 + KV^2\right),\qquad K = \frac{m}{L^2}\left(\frac{b}{C_f} - \frac{a}{C_r}\right).
```

**Definitions.**

- $`K \gt 0`$, **understeer** ($`\alpha_f \gt \alpha_r`$): to keep the same radius the driver must increase the steer angle as speed grows.
- $`K = 0`$, neutral: $`\delta = L/R`$ at every speed.
- $`K \lt 0`$, **oversteer** ($`\alpha_r \gt \alpha_f`$): the steer angle decreases with speed and becomes zero at $`V = \sqrt{-1/K}`$.

Sketch $`\delta(V)`$ for the three cases. Each axle force is proportional to the load the axle carries ($`b/L`$ and $`a/L`$ of $`mV^2/R`$); $`K = 0`$ if the cornering stiffnesses are proportional to the loads, but tyres are **load-sensitive**, so the more loaded axle has the larger slip angle.

**Key points.**

- [ ] Assumptions and kinematic $`\delta = L/R`$
- [ ] $`\delta = L/R + \alpha_f - \alpha_r`$
- [ ] Axle forces from equilibrium
- [ ] $`\delta = (L/R)(1 + KV^2)`$ and $`K`$
- [ ] Definitions and sketch; role of load sensitivity

## A14.3 When does a car become unstable, and what kind of instability is it?

**What to say.** States $`\underline{z} = \{\beta, \dot{\psi}\}`$ (sideslip of the body and yaw rate; positions do not enter, no restoring force on them). Slip angles $`\alpha_f = \delta - \beta - a\dot{\psi}/V`$, $`\alpha_r = -\beta + b\dot{\psi}/V`$; equations
```math
mV(\dot{\beta} + \dot{\psi}) = C_f\alpha_f + C_r\alpha_r,\qquad J_G\ddot{\psi} = aC_f\alpha_f - bC_r\alpha_r,\qquad [A]\dot{\underline{z}} + [B]\underline{z} = \underline{C}\delta .
```
Perturbation around the steady turn, $`\bar{\underline{z}}e^{\lambda t}`$: $`\det(\lambda[A] + [B]) = 0`$, i.e. $`p\lambda^2 + q\lambda + r = 0`$ with
```math
p = mVJ_G \gt 0,\qquad q = m(C_fa^2 + C_rb^2) + J_G(C_f + C_r) \gt 0,\qquad r = \frac{C_fC_rL^2}{V}\left(1 + KV^2\right).
```
A second-order polynomial has both roots in the left half-plane iff all coefficients are positive, so stability depends on $`r`$:

- $`K \ge 0`$: $`r \gt 0`$ at every speed, **always stable** (in this model);
- $`K \lt 0`$: $`r \lt 0`$ for $`V \gt V_{cr} = \sqrt{-1/K}`$: one **real positive** root, **divergence** (static instability): the car spins out without oscillating.

$`V_{cr}`$ is the same speed at which the steady steer angle goes to zero. Link with L13: the tyre forces are a force field whose stiffness-like terms, at high speed, make the total "stiffness" $`r`$ negative.

**Key points.**

- [ ] States $`\beta`$, $`\dot{\psi}`$; slip angles and the two equations
- [ ] Characteristic polynomial, $`p, q \gt 0`$, $`r`$ formula
- [ ] Understeer always stable; oversteer unstable above $`V_{cr} = \sqrt{-1/K}`$
- [ ] Type: divergence (real positive root)

## A14.4 Which design changes increase understeer?

**What to say.** Increase $`K = \frac{m}{L^2}(b/C_f - a/C_r)`$: make the front slip more than the rear.

- Move $`G`$ **forward** ($`a`$ smaller, $`b`$ larger): front engine. The front axle carries more load and, by load sensitivity, needs a larger slip angle.
- **Lower front cornering stiffness** $`C_f`$ or **raise rear** $`C_r`$: tyre choice (wider or stiffer rear tyres), tyre pressures, rear tyres with higher cornering stiffness.
- **Load transfer:** a stiffer front anti-roll bar transfers more load across the front axle, and since tyres are load-sensitive the effective $`C_f`$ drops.
- **Traction or braking on the front axle** (front-wheel drive) uses part of the front adhesion (friction circle) and reduces the available lateral force at the front.
- Suspension kinematics (roll steer, compliance steer) that steer the front out of the turn or the rear into it.

Understeer is the safe design choice: the car is stable at all speeds and a driver who enters a bend too fast loses the front (the car goes wide), instead of spinning.

**Key points.**

- [ ] Sign of $`K`$: front must slip more
- [ ] $`G`$ forward (front engine)
- [ ] $`C_f`$ down / $`C_r`$ up: tyres, pressures, anti-roll bars (load transfer)
- [ ] Front traction; why understeer is the safe choice

## A14.5 What is hunting? Derive the linear wheelset model and explain the mechanism

**Model.** Wheelset with conical wheels (conicity $`\gamma`$, radius $`R_0`$, half gauge $`s`$), lateral displacement $`y`$ and yaw $`\sigma`$, speed $`V`$, primary suspension $`k_y`$, $`k_x`$ (at $`\pm b`$). Rolling radii $`R_0 \pm \gamma y`$, angular speed $`\Omega = V/R_0`$. Creepages:
```math
\varepsilon_{L,left} = -\frac{s\dot{\sigma}}{V} - \frac{\gamma y}{R_0} = -\varepsilon_{L,right},\qquad \varepsilon_T = \frac{\dot{y}}{V} - \sigma .
```
Linear creep forces $`T_L = -f_{11}\varepsilon_L`$, $`T_T = -f_{22}\varepsilon_T`$ give the lateral force and yaw moment, and
```math
[m]\ddot{\underline{x}} + \left([c_s] + [c_F]\right)\dot{\underline{x}} + \left([k_s] + [k_F]\right)\underline{x} = \underline{0},
```
```math
[c_F] = \frac{2}{V}\begin{bmatrix}f_{22} & 0\\ 0 & f_{11}s^2\end{bmatrix},\quad [k_F] = \begin{bmatrix}0 & -2f_{22}\\ \frac{2f_{11}s\gamma}{R_0} & 0\end{bmatrix}.
```
**Mechanism.**

- $`[k_F]`$ is **non-symmetric** with off-diagonal terms of **opposite sign**: the first flutter condition of L13. Physically: a lateral displacement makes the rolling radii differ, the longitudinal creep forces yaw the wheelset; the yaw angle creates a lateral creepage that pushes it back laterally, overshooting: the two motions feed each other.
- $`[c_F]`$ is positive but **proportional to $`1/V`$**.
- At low speed, contact and suspension damping dissipate the energy injected along the closed $`y`$–$`\sigma`$ orbits; as $`V`$ grows the damping falls until it no longer can: **flutter** above the linear critical speed $`V_{cr}`$.

**Hunting** is the resulting self-excited lateral–yaw oscillation of the wheelset (and bogie), limited by the flange contact to a **limit cycle**. Kinematic limit (no inertia, no creep): Klingel's motion with wavelength $`2\pi\sqrt{sR_0/\gamma}`$ and frequency $`V/L_K`$, growing with $`V`$.

**Key points.**

- [ ] Model: dof, conicity, rolling radii, creepages
- [ ] Linear creep forces → $`[c_F] \propto 1/V`$, non-symmetric $`[k_F]`$
- [ ] Mechanism: opposite-sign cross terms (flutter), damping falling with speed → $`V_{cr}`$
- [ ] Hunting as flange-limited limit cycle; Klingel wavelength

## A14.6 Linear vs nonlinear critical speed

**What to say.** The **linear** critical speed $`V_{cr}`$ comes from the eigenvalues of the linearised model: above it the equilibrium (centred wheelset) is unstable for **any** small perturbation. The real system is nonlinear (wheel and rail profiles, flange contact, saturation of creep forces). Its bifurcation diagram (amplitude of the limit cycle against $`V`$) shows a **subcritical Hopf bifurcation**: a stable limit cycle already exists **below** $`V_{cr}`$, from the **nonlinear critical speed** $`V_{nl} \lt V_{cr}`$. Between $`V_{nl}`$ and $`V_{cr}`$ the centred position is stable for small perturbations, but a **large enough** disturbance (a track irregularity, a switch) can push the wheelset onto the hunting limit cycle. So the safe limit is the **nonlinear** critical speed, and the service speed must stay below it with a margin. The limit cycle is orbitally stable (amplitude bounded by the flange), but it damages comfort, track and wheels and can threaten running safety.

**Key points.**

- [ ] Linear: from eigenvalues, small perturbations
- [ ] Nonlinear: limit cycle; subcritical Hopf diagram (sketch)
- [ ] $`V_{nl} \lt V_{cr}`$; large disturbances start hunting below $`V_{cr}`$
- [ ] Design on $`V_{nl}`$ with margin; consequences of hunting

## A14.7 How do you raise the critical speed of a railway vehicle?

**What to say.** Act on the terms of the linear model:

- **Stiffer primary suspension**, especially the **yaw** stiffness $`2k_xb^2`$ (larger diagonal of $`[k_T]`$ compared with the cross terms): raises $`V_{cr}`$. Trade-off: a yaw-stiff wheelset negotiates curves badly (higher wear and flange forces).
- **Lower conicity** $`\gamma`$ (wheel profile design and maintenance: worn profiles have higher equivalent conicity): smaller cross term $`2f_{11}s\gamma/R_0`$. Trade-off: less self-centring and curving ability.
- **More damping**: yaw dampers between bogie and car body, to compensate the contact damping that falls as $`1/V`$.
- Lower wheelset and bogie mass and yaw inertia; longer bogie wheelbase.
- Keep the **track** in good condition (smaller disturbances, so the nonlinear limit cycle is not reached).

Without suspension the linear wheelset is unstable at every speed: the suspension is essential.

**Key points.**

- [ ] Primary yaw stiffness up (trade-off with curving)
- [ ] Conicity down (profile design and maintenance)
- [ ] Yaw dampers
- [ ] Mass/inertia, bogie geometry, track quality; free wheelset always unstable

## A14.8 Follow-up: is the oversteering car a flutter?

**Answer.** No, it is **divergence**. The bicycle model has two first-order states ($`\beta`$, $`\dot{\psi}`$), so the characteristic polynomial has degree 2: $`p\lambda^2 + q\lambda + r = 0`$. With $`p, q \gt 0`$, the instability comes from $`r \lt 0`$, which gives one **real positive** root: a monotonic departure (the car spins), not a growing oscillation. Flutter needs a pair of **complex** roots with positive real part from the coupling of two oscillating modes through a non-symmetric stiffness (the wheelset).

**Key points.**

- [ ] Degree-2 polynomial, $`r \lt 0`$
- [ ] One real positive root → divergence, monotonic
- [ ] Flutter would need complex roots (wheelset)

## A14.9 Follow-up: why does wheelset damping decrease with speed?

**Answer.** The creep forces depend on the **creepages**, which are sliding velocities **divided by the forward speed**: $`\varepsilon_T = \dot{y}/V - \sigma`$, $`\varepsilon_L \ni s\dot{\sigma}/V`$. The velocity-dependent part of the force is $`f_{22}\dot{y}/V`$ (and $`f_{11}s^2\dot{\sigma}/V`$), so the equivalent damping is $`[c_F] = (2/V)\,\mathrm{diag}(f_{22}, f_{11}s^2)`$, proportional to $`1/V`$. Physically: the same lateral velocity produces a smaller sliding angle at higher speed. The stiffness terms $`[k_F]`$ do not depend on $`V`$, so at high speed the energy injected by the non-symmetric stiffness is no longer dissipated: hence a **critical speed**.

**Key points.**

- [ ] Creepage = velocity / $`V`$
- [ ] $`[c_F] \propto 1/V`$; $`[k_F]`$ independent of $`V`$
- [ ] Consequence: critical speed

## A14.10 Follow-up: why conical wheels?

**Answer.** Conicity makes the wheelset **self-centring**: if it moves laterally, the wheel on that side rolls on a larger radius, travels further per revolution, and the wheelset yaws back towards the centre of the track without flange contact. In **curves**, the outer wheel shifts onto a larger radius and the inner onto a smaller one, so the wheelset can roll through the curve with the different path lengths of the two rails (the axle is rigid: both wheels have the same angular speed), again without flange contact and with less wear. The price is the kinematic oscillation (Klingel) and, with creep forces and inertia, **hunting** above a critical speed. Cylindrical wheels would have no restoring action at all and would run on the flanges.

**Key points.**

- [ ] Self-centring through different rolling radii
- [ ] Curving with a rigid axle (different path lengths)
- [ ] Price: kinematic oscillation and hunting

## Score sheet (L14)

| Question | Score (0–2) |
| --- | --- |
| A14.1 Contact force, brush model | |
| A14.2 Steady cornering, understeer/oversteer | |
| A14.3 Car instability | |
| A14.4 Design for understeer | |
| A14.5 Hunting, wheelset model | |
| A14.6 Linear vs nonlinear critical speed | |
| A14.7 Raising the critical speed | |
| A14.8 Car is divergence | |
| A14.9 Damping falls with speed | |
| A14.10 Conical wheels | |
| **Total** | **/ 20** |

**Level:** 17–20, ready for a top answer on L14; 12–16, solid, revise the points you missed; below 12, study L14 §14.2 and §14.4–14.5 again (the car and the wheelset are the two applications of the L13 instabilities).
