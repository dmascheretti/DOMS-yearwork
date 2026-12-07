# L01 — Dynamics of lumped-parameter systems

*Handwritten notes pp. 3–34 · Lecture notes Lesson 1*

**In one sentence:** a lumped system has a finite number $`n`$ of degrees of freedom; Lagrange's equations give its $`n`$ equations of motion without constraint forces, and for small motion around equilibrium every term linearises to constant matrices $`[m]`$, $`[c]`$, $`[k]`$ built from Jacobians (and Hessians for the stiffness).

## 1.1 Course overview: which models, which analyses

> **In class (pp. 3–4):**
> - **Lumped-parameter models (LPM):** finite number of dof, described by ODEs. Example: a vehicle body as a rigid body on springs and dampers.
> - **Distributed-parameter models (DPM):** infinite number of dof, described by PDEs (partial derivatives). A DPM can be brought back to an LPM by **discretisation**: the **modal approach** (L09) or the **FEM** (L10).
> - When is a body "rigid"? It depends on the frequencies of interest. Example: a car body is rigid for ride comfort (below about 15 Hz), but not when studying noise, which is produced by the vibration of the panels.
> - For these models we study: **large motion** (nonlinear equations), **small motion around a steady state or equilibrium** (linearised equations), and **stability** (for lumped-parameter models).

## 1.2 Degrees of freedom and constraints

> **In class (p. 5):** a rigid body in the plane needs **3 coordinates**: $`x_A`$, $`y_A`$ of one point and the rotation $`\alpha`$. Rigidity means (1) the distance between any two points A, B does not change and (2) the angle between any two segments does not change. Every constraint removes dof: a fixed **hinge** gives 2 degrees of constraint ($`x_O = y_O = 0`$), leaving 1 dof (the rotation $`\alpha`$); a **slider** (cart) leaves only the translation along the guide (p. 6).

Definitions (say them exactly):

- **Kinematic variables** $`\underline{y}`$: quantities that define the position of the system (coordinates of points, angles, spring elongations…).
- **Constraint:** prevents some motion and generates **constraint forces** (unknowns of the problem). General form $`\underline{f}(\underline{y}, \dot{\underline{y}}) = \underline{0}`$.
- **Holonomic constraint:** expressible as $`\underline{f}(\underline{y}) = \underline{0}`$ (the velocity equation can be "integrated"). It forbids some **positions**, not only some motions. A non-holonomic constraint restricts velocities only. The lecture notes call this a "subtle difference": preventing a *type of motion* (any constraint) is not the same as preventing a *position* (holonomic only). Classic non-holonomic example: a disc rolling without sliding on a plane in 3D, which can still reach any position and orientation by a suitable path.
- **Independent coordinates:** with $`n_y`$ kinematic variables and $`n_c`$ holonomic constraint equations ($`n_c \lt n_y`$, otherwise the system cannot move), $`n = n_y - n_c`$ coordinates $`\underline{x}`$ can vary freely and every kinematic variable is a function $`\underline{y} = \underline{y}(\underline{x})`$. $`n`$ is the number of degrees of freedom.
- **Equations of motion:** $`n`$ second-order ODEs in $`\underline{x}`$; with the standard change of variables $`\underline{z} = \{\dot{\underline{x}}, \underline{x}\}^T`$ they become $`2n`$ first-order ODEs (**state-space form**, used in L03 and L13).
- **Virtual displacement:** (i) infinitesimal, (ii) compatible with the constraints, (iii) at frozen time (relevant only for time-varying constraints).
- **Principle of virtual work:** in static equilibrium the total virtual work of all forces is zero for every virtual displacement.

## 1.3 Four ways to write the equations of motion

All four are applied in class to the 1-dof mass–spring–damper with force $`f(t)`$ (pp. 6–11); all give
```math
m\ddot{x} + c\dot{x} + kx = f(t).
```

**1. Newton (p. 7).** For a point mass $`\sum \vec{F} = m\vec{a}`$. For a rigid body in plane motion
```math
\sum \vec{F} = m\,\vec{a}_G, \qquad \sum \vec{M}_O = J_O\,\dot{\vec{\omega}},
```
with the pole $`O`$ either **fixed** or **the centre of mass**. The spring gives $`F_{el} = kx`$, the damper $`F_d = c\dot{x}`$, so along $`x`$: $`f(t) - kx - c\dot{x} = m\ddot{x}`$.

**2. D'Alembert (p. 7).** Introduce the inertia force and moment
```math
\vec{F}_{in} = -m\,\vec{a}_G, \qquad \vec{M}_{in} = -J_G\,\dot{\vec{\omega}},
```
and write equilibrium: $`\sum \vec{F} + \vec{F}_{in} = \vec{0}`$, $`\sum \vec{M}_O + (G - O)\wedge \vec{F}_{in} + \vec{M}_{in} = \vec{0}`$. The advantage is that the dynamic problem becomes a static one, so all the tools of statics apply.

**3. Virtual work (pp. 8–9).** With D'Alembert's forces the system is in (dynamic) equilibrium, so
```math
\delta W + \delta W_{in} = 0 \quad \forall\, \delta x.
```
For the 1-dof system: $`\delta W = f\,\delta x - kx\,\delta x - c\dot{x}\,\delta x`$, $`\delta W_{in} = -m\ddot{x}\,\delta x`$, so $`(f - kx - c\dot{x} - m\ddot{x})\,\delta x = 0`$ for all $`\delta x`$, which gives the equation.

> **In class (p. 8):** the constraint forces of ideal constraints (frictionless, or rolling without sliding) **do no virtual work**: e.g. the vertical reaction $`V`$ and the moment $`M`$ on the slider are perpendicular to the only virtual displacement $`\delta x`$. This is why virtual work and Lagrange give equations **without the unknown reactions**.

**4. Lagrange (pp. 9–11).**
```math
\frac{d}{dt}\left(\frac{\partial T}{\partial \dot{x}}\right) - \frac{\partial T}{\partial x} + \frac{\partial D}{\partial \dot{x}} + \frac{\partial V}{\partial x} = \frac{\delta W}{\delta x}
```
$`T`$ = kinetic energy, $`V`$ = potential energy, $`D`$ = dissipation function, $`\delta W`$ = virtual work of the remaining (time-dependent) forces. For the 1-dof system:
```math
T = \tfrac12 m\dot{x}^2,\quad D = \tfrac12 c\,\dot{\Delta l}^2 = \tfrac12 c\dot{x}^2,\quad V = V_{el} + V_g = \tfrac12 k\,\Delta l^2 = \tfrac12 kx^2,\quad \delta W = f(t)\,\delta x .
```

> **In class (p. 10):** here $`V_g = mgh`$ is constant because the elevation does not change, so $`\partial V_g/\partial x = 0`$ and gravity drops out. The derivatives (p. 11): $`\partial T/\partial \dot{x} = m\dot{x}`$, $`\frac{d}{dt}(m\dot{x}) = m\ddot{x}`$, $`\partial D/\partial\dot{x} = c\dot{x}`$, $`\partial V/\partial x = kx`$.

## 1.4 Worked example: the slider-crank (pp. 12–17)

Crank $`OA`$ (radius $`r`$, moment of inertia $`J_O`$, driving moment $`M(t)`$), massless connecting rod $`AB`$ of length $`l`$, piston of mass $`m_p`$ with force $`F(t)`$. Coordinate: crank angle $`\alpha`$.

> **In class (p. 12):** count the dof: 3 bodies × 3 dof = 9; 3 hinges × 2 degrees of constraint = 6; the slider guide adds 2 more (vertical translation and rotation of the piston). $`n = 9 - 6 - 2 = 1`$ dof: $`\alpha`$.

**Kinematics (p. 13).** From the height of triangle $`OAB`$: $`r\sin\alpha = l\sin\beta`$, so $`\beta = \arcsin\!\left(\frac{r}{l}\sin\alpha\right)`$. Typically $`r/l \ll 1`$, so $`\beta`$ is small and $`\cos\beta \simeq 1`$:
```math
x \simeq r\cos\alpha + l, \qquad \dot{x} = -r\sin\alpha\,\dot\alpha, \qquad \ddot{x} = -r\cos\alpha\,\dot\alpha^2 - r\sin\alpha\,\ddot\alpha .
```

**Why not Newton?** (p. 14) Newton/D'Alembert needs the free-body diagram of each body: 3 bodies × 3 equations = 9 equations, with unknowns $`\ddot\alpha`$ plus 8 constraint forces ($`H_1, V_1, H_2, V_2, H_3, V_3, V_4, V_5`$). Lagrange gives one equation directly.

**Energies (p. 15).**
```math
T = \tfrac12 J_O\dot\alpha^2 + \tfrac12 m_p\dot{x}^2 = \tfrac12\left(J_O + m_p r^2\sin^2\alpha\right)\dot\alpha^2 = \tfrac12\, m^*(\alpha)\,\dot\alpha^2,
```
$`D = 0`$ (no dampers), $`V = 0`$ (no springs, no change of height of the masses), and
```math
\delta W = M\,\delta\alpha + F\,\delta x \quad\text{with}\quad \delta x = -r\sin\alpha\,\delta\alpha \;\Rightarrow\; \frac{\delta W}{\delta\alpha} = M(t) - F(t)\,r\sin\alpha .
```
(Signs: $`M`$ positive with $`\alpha`$, $`F`$ acting in the $`-x`$ direction in the class figure; follow the sign convention of your figure.)

**Derivatives (p. 16).**
```math
\frac{d}{dt}\frac{\partial T}{\partial\dot\alpha} = \left(J_O + m_p r^2\sin^2\alpha\right)\ddot\alpha + 2m_p r^2\sin\alpha\cos\alpha\,\dot\alpha^2,\qquad \frac{\partial T}{\partial\alpha} = m_p r^2\sin\alpha\cos\alpha\,\dot\alpha^2 .
```

**Equation of motion (p. 17):**
```math
\boxed{\left(J_O + m_p r^2\sin^2\alpha\right)\ddot\alpha + m_p r^2\sin\alpha\cos\alpha\,\dot\alpha^2 = M(t) - F(t)\,r\sin\alpha}
```
This is the general form $`m(\alpha)\ddot\alpha + \tfrac12\frac{dm}{d\alpha}\dot\alpha^2 = f`$ derived below: indeed $`\tfrac12\frac{d}{d\alpha}(m_p r^2\sin^2\alpha) = m_p r^2\sin\alpha\cos\alpha`$.

## 1.5 The general nonlinear 1-dof equation (pp. 17–21)

**Inertial terms (pp. 17–18).** For $`n_b`$ rigid bodies in plane motion, König's theorem gives
```math
T = \sum_{i=1}^{n_b}\tfrac12\left(m_i\dot{x}_{Gi}^2 + m_i\dot{y}_{Gi}^2 + J_i\dot\theta_i^2\right).
```
With 1 dof every position is a function of $`x`$: $`x_{Gi} = x_{Gi}(x)`$, $`y_{Gi} = y_{Gi}(x)`$, $`\theta_i = \theta_i(x)`$. By the chain rule
```math
\dot{x}_{Gi} = \frac{\partial x_{Gi}}{\partial x}\dot{x} = \lambda_{mix}(x)\,\dot{x},\qquad \dot{y}_{Gi} = \lambda_{miy}(x)\,\dot{x},\qquad \dot\theta_i = \lambda_{mi\theta}(x)\,\dot{x},
```
where the $`\lambda`$'s are the **Jacobians** of the kinematic relationships. So
```math
T = \tfrac12\Big[\sum_i\left(m_i\lambda_{mix}^2 + m_i\lambda_{miy}^2 + J_i\lambda_{mi\theta}^2\right)\Big]\dot{x}^2 = \tfrac12\, m(x)\,\dot{x}^2 .
```
$`m(x)`$ is the **generalised mass**: inertia × (Jacobian)², summed over the bodies. It is constant only if all kinematic relationships are linear. Applying Lagrange:
```math
\frac{\partial T}{\partial\dot{x}} = m(x)\dot{x},\quad \frac{d}{dt}\frac{\partial T}{\partial\dot{x}} = m(x)\ddot{x} + \frac{dm}{dx}\dot{x}^2,\quad \frac{\partial T}{\partial x} = \tfrac12\frac{dm}{dx}\dot{x}^2
```
```math
\Rightarrow\quad \frac{d}{dt}\frac{\partial T}{\partial\dot{x}} - \frac{\partial T}{\partial x} = m(x)\ddot{x} + \tfrac12\frac{dm}{dx}\dot{x}^2 .
```

**Dissipative terms (p. 19).** $`D = \sum_i \tfrac12 c_i\dot{\Delta}_i^2`$ with $`\dot\Delta_i = \lambda_{ci}(x)\dot{x}`$, so $`D = \tfrac12 c(x)\dot{x}^2`$ with $`c(x) = \sum_i c_i\lambda_{ci}^2`$ and $`\partial D/\partial\dot{x} = c(x)\dot{x}`$.

**Conservative terms (p. 20).** $`V = V_{el} + V_g = V(x)`$ and $`\partial V/\partial x = -f_c(x)`$: the Lagrangian component of all conservative forces, with the sign changed.

**Time-dependent forces (p. 20).** For forces $`f_{ix}, f_{iy}`$ applied at points $`(x_{fi}(x), y_{fi}(x))`$:
```math
\delta W = \sum_i\left(\delta x_{fi}f_{ix} + \delta y_{fi}f_{iy}\right) = \sum_i\left(\lambda_{fix}f_{ix} + \lambda_{fiy}f_{iy}\right)\delta x = f(x,t)\,\delta x .
```

**Result (p. 21):**
```math
\boxed{m(x)\ddot{x} + \tfrac12\frac{dm}{dx}\dot{x}^2 + c(x)\dot{x} - f_c(x) = f(x,t)}
```
with initial conditions $`x(t_0) = x_{in}`$, $`\dot{x}(t_0) = \dot{x}_{in}`$ (Cauchy problem), solvable in general only numerically. The result was derived for plane motion, but a 1-dof system moving in space gives an equation of the **same form** (more terms in the sums, same structure).

## 1.6 Linearisation (pp. 21–26)

**Why linearise.** The nonlinear equation (even the pendulum $`ml^2\ddot\theta + mgl\sin\theta = 0`$) has no closed-form solution. Numerical integration (e.g. Runge–Kutta) needs a computer, its accuracy depends on the time step, it can diverge, and above all it gives numbers, not formulas: fine for **analysis** (how does a *known* system behave under *known* forces?), poor for **design** (which parameter values give the *desired* behaviour? You cannot see how a parameter affects the motion). Exact analytical solutions exist only for linear systems; for a few nonlinear 1-dof systems, perturbation techniques give approximate solutions (Meirovitch, *Fundamentals of Vibration*, ch. 11) at the cost of very cumbersome calculations, and they become practically unfeasible with more than 1 dof.

**Idea of linearisation.** In many problems the system makes **small motion around a reference condition** (equilibrium or steady state). Then the difference between actual and reference motion is small, the terms of order higher than one in a power-series expansion can be neglected, and the equation becomes linear, second order, with constant coefficients: solvable by hand. The result is an approximation, still representative of the real motion **as long as the motion stays small**.

**Equilibrium (p. 21).** $`x = x_e`$, $`\dot{x} = \ddot{x} = 0`$, $`f = 0`$ $`\Rightarrow`$ $`f_c(x_e) = 0`$: a nonlinear algebraic equation, possibly with several solutions. Shift the coordinate so that the equilibrium is at zero: $`\bar{x} = x - x_e`$ (then drop the bar).

**Procedure:** expand every term in a power series around $`x = 0`$, $`\dot{x} = 0`$, $`\ddot{x} = 0`$ and keep first-order terms only. Products like $`x\ddot{x}`$, $`\dot{x}^2`$ and $`f(t)\cdot x`$ are second order and are dropped.

**Inertia (p. 22).** $`m(x) \simeq m(0) + \frac{\partial m}{\partial x}\big|_0 x`$; then
```math
m(x)\ddot{x} + \tfrac12\frac{dm}{dx}\dot{x}^2 \simeq m(0)\ddot{x} + \underbrace{\tfrac{\partial m}{\partial x}\big|_0 x\ddot{x} + \tfrac12\tfrac{dm}{dx}\dot{x}^2}_{\simeq 0\ \text{(2nd order)}} = m_0\,\ddot{x}.
```
**Rule:** evaluate the Jacobians at equilibrium, $`m_0 = \sum_i\left(m_i\lambda_{mix}^2(0) + m_i\lambda_{miy}^2(0) + J_i\lambda_{mi\theta}^2(0)\right)`$. You can linearise the **velocity** relations directly, which is often much easier than writing the full nonlinear kinematics.

**Damping (p. 22).** $`c(x)\dot{x} \simeq c(0)\dot{x} + \frac{\partial c}{\partial x}\big|_0 x\dot{x} \simeq c_0\dot{x}`$. Same rule.

**Conservative forces (pp. 23–25).** To get a force linear in $`x`$ you need $`V`$ to **second order**, because $`f_c = -\partial V/\partial x`$.

*Elastic part.* Expand the spring elongation to second order:
```math
\Delta(x) = \Delta_0 + \lambda_k x + \tfrac12\nu_k x^2,\qquad \lambda_k = \frac{\partial\Delta}{\partial x}\Big|_0\ \text{(Jacobian)},\quad \nu_k = \frac{\partial^2\Delta}{\partial x^2}\Big|_0\ \text{(Hessian)}.
```
```math
V_{el} = \tfrac12 k\Delta^2 \simeq \tfrac12 k\Delta_0^2 + \underbrace{k\Delta_0\lambda_k x}_{(*)} + \tfrac12\left(k\lambda_k^2 + k\Delta_0\nu_k\right)x^2 \quad(\text{terms in } x^3, x^4 \text{ dropped}).
```

- The constant term disappears after differentiation.
- The linear term $`(*)`$ cancels with the linear term of gravity because of the **theorem of stationarity of the potential energy**: at equilibrium $`\partial V/\partial x\big|_0 = 0`$ with $`V = V_{el} + V_g`$. It does **not** vanish by itself.
- What remains: $`V_{el} = \tfrac12 k_{el}x^2`$ with
```math
k_{el} = \underbrace{k\lambda_k^2}_{k_{el,I}} + \underbrace{k\Delta_0\nu_k}_{k_{el,II}} .
```

> **In class (p. 23):** $`\Delta_0 \neq 0`$ in general, e.g. in a **car suspension**, which is compressed by the weight at equilibrium. The second-order stiffness exists only if the spring is **preloaded** ($`\Delta_0 \neq 0`$) **and** the elongation is nonlinear in $`x`$ ($`\nu_k \neq 0`$). It is not necessarily small: the lecture notes cite railway suspensions, whose lateral stiffness drops when the vehicle is loaded.

*Gravitational part (pp. 24–25).* $`V_g = \sum_i m_i g\,h_i(x)`$, $`h_i(x) \simeq h_i(0) + \lambda_{gi}x + \tfrac12\nu_{gi}x^2`$; the linear term cancels as above, leaving
```math
V_g = \tfrac12 k_g x^2,\qquad k_g = \sum_i m_i g\,\nu_{gi}.
```
Gravity appears in the linearised equation **only through the Hessian of the heights**. Example: pendulum, $`h = -l\cos\theta`$, $`\nu_g = l`$, $`k_g = mgl`$ (stable). Inverted pendulum: $`k_g = -mgl`$ (unstable, see L13).

**Forces (p. 26).** $`f(x,t) \simeq \left(\lambda_{fx}(0) + \frac{\partial\lambda_{fx}}{\partial x}\big|_0 x\right)f_x(t) + \dots \simeq \lambda_{fx}(0)f_x(t) + \lambda_{fy}(0)f_y(t) = f_0(t)`$: the product of the small force with $`x`$ is dropped.

**Linearised 1-dof equation:**
```math
\boxed{m_0\ddot{x} + c_0\dot{x} + k\,x = f_0(t),\qquad k = k_{el,I} + k_{el,II} + k_g}
```

**Linear systems.** If all kinematic relationships are linear (constant Jacobians, zero Hessians): the equation is exact even for large motion, there is no second-order stiffness, gravity does not appear (with $`x = 0`$ at equilibrium), and there is **exactly one** equilibrium position ($`V`$ is exactly quadratic).

## 1.7 Systems with n degrees of freedom: matrix form (pp. 26–34)

Lagrange's equations, one per coordinate $`x_i`$, $`i = 1\dots n`$ (p. 26–27):
```math
\frac{d}{dt}\left(\frac{\partial T}{\partial\dot{x}_i}\right) - \frac{\partial T}{\partial x_i} + \frac{\partial D}{\partial\dot{x}_i} + \frac{\partial V}{\partial x_i} = \frac{\delta W}{\delta x_i}.
```

**Derivative with respect to a vector (pp. 27–28).** The derivative of a scalar w.r.t. $`\underline{x}`$ is a **row** vector: $`\frac{\partial V}{\partial\underline{x}} = \left[\frac{\partial V}{\partial x_1}\ \cdots\ \frac{\partial V}{\partial x_n}\right]`$. The derivative of a vector $`\underline{y}(\underline{x})`$ ($`m\times1`$) is the $`m\times n`$ **Jacobian matrix** $`\left[\partial y_i/\partial x_j\right]`$. Transposing to columns, the $`n`$ equations become one:
```math
\boxed{\frac{d}{dt}\left(\frac{\partial T}{\partial\dot{\underline{x}}}\right)^T - \left(\frac{\partial T}{\partial\underline{x}}\right)^T + \left(\frac{\partial D}{\partial\dot{\underline{x}}}\right)^T + \left(\frac{\partial V}{\partial\underline{x}}\right)^T = \underline{f}},\qquad \delta W = \delta\underline{x}^T\underline{f}.
```

**Key result (p. 28).** For a constant symmetric $`[A]`$ and vectors $`\underline{z}(\underline{x})`$, $`\underline{y}(\underline{x})`$: $`\underline{z}^T[A]\underline{y}`$ is a scalar ($`1\times1`$), so it equals its transpose $`\underline{y}^T[A]^T\underline{z}`$. Hence
```math
\frac{\partial}{\partial\underline{x}}\left(\underline{z}^T[A]\underline{y}\right) = \underline{z}^T[A]\frac{\partial\underline{y}}{\partial\underline{x}} + \underline{y}^T[A]^T\frac{\partial\underline{z}}{\partial\underline{x}},\qquad \text{and for } \underline{z} = \underline{y} = \underline{x}:\quad \frac{\partial}{\partial\underline{x}}\left(\underline{x}^T[A]\underline{x}\right) = 2\,\underline{x}^T[A]
```
because $`\partial\underline{x}/\partial\underline{x} = [I]`$ and $`[A] = [A]^T`$.

**Kinetic energy (pp. 29–30).** Collect the physical velocities and inertias:
```math
\dot{\underline{y}}_m = \{\dot{x}_{G1}, \dot{y}_{G1}, \dot\theta_1, \dots, \dot\theta_{n_b}\}^T,\qquad [m_{ph}] = \mathrm{diag}(m_1, m_1, J_1, \dots, J_{n_b}),\qquad T = \tfrac12\dot{\underline{y}}_m^T[m_{ph}]\dot{\underline{y}}_m .
```
With $`\dot{\underline{y}}_m = \frac{\partial\underline{y}_m}{\partial\underline{x}}\dot{\underline{x}} = [\lambda_m(\underline{x})]\dot{\underline{x}}`$:
```math
T = \tfrac12\dot{\underline{x}}^T[\lambda_m]^T[m_{ph}][\lambda_m]\dot{\underline{x}} = \tfrac12\dot{\underline{x}}^T[m(\underline{x})]\dot{\underline{x}}
```
(the matrix analogue of $`T = \tfrac12 m(x)\dot{x}^2`$). Linearising at $`\underline{x} = \underline{0}`$: $`[m_0] = [\lambda_m(0)]^T[m_{ph}][\lambda_m(0)]`$, **symmetric**, and
```math
\frac{d}{dt}\left(\frac{\partial T}{\partial\dot{\underline{x}}}\right)^T - \left(\frac{\partial T}{\partial\underline{x}}\right)^T = [m_0]\ddot{\underline{x}}.
```
The term $`\tfrac12\dot{\underline{x}}^T\frac{\partial[m]}{\partial\underline{x}}\dot{\underline{x}}`$ is quadratic in the velocities, so it vanishes for the linearised system (p. 31).

**Dissipation (pp. 31–32).** $`\underline{y}_c = \{\Delta_1, \dots, \Delta_{n_d}\}^T`$, $`[c_{ph}] = \mathrm{diag}(c_i)`$, $`\dot{\underline{y}}_c = [\lambda_c]\dot{\underline{x}}`$:
```math
D = \tfrac12\dot{\underline{x}}^T[\lambda_c]^T[c_{ph}][\lambda_c]\dot{\underline{x}},\qquad [c_0] = [\lambda_c(0)]^T[c_{ph}][\lambda_c(0)],\qquad \left(\frac{\partial D}{\partial\dot{\underline{x}}}\right)^T = [c_0]\dot{\underline{x}}.
```

**Elastic energy (pp. 32–33).** $`\underline{y}_k = \{\Delta l_1, \dots, \Delta l_{n_s}\}^T \simeq \underline{\Delta}_0 + [\lambda_k(0)]\underline{x}`$, $`[k_{ph}] = \mathrm{diag}(k_i)`$:
```math
V_{el} \simeq \tfrac12\underline{\Delta}_0^T[k_{ph}]\underline{\Delta}_0 + \underline{\Delta}_0^T[k_{ph}][\lambda_k]\underline{x} + \tfrac12\underline{x}^T[\lambda_k]^T[k_{ph}][\lambda_k]\underline{x}.
```
Constant term: dropped. Linear term: cancels by stationarity. So $`[k_{el,I}] = [\lambda_k(0)]^T[k_{ph}][\lambda_k(0)]`$, plus the second-order part
```math
[k_{el,II}] = \sum_{i=1}^{n_s}\Delta_{i0}\,k_i\,[\nu_{ki}(0)]\qquad(\text{Hessian matrix } n\times n \text{ of } \Delta_i(\underline{x})).
```

**Gravity (p. 33).** $`V_g = \sum_i m_i g h_i(\underline{x}) \simeq \tfrac12\underline{x}^T[k_g]\underline{x}`$ with $`[k_g] = \sum_i m_i g\,[\nu_{hi}(0)]`$ (Hessian of the heights).

**Forces (p. 34).** $`\delta\underline{y}_f = [\lambda_f]\delta\underline{x}`$, $`\delta W = \delta\underline{y}_f^T\underline{F}_{ph} = \delta\underline{x}^T[\lambda_f(0)]^T\underline{F}_{ph}`$, so $`\underline{f}(t) = [\lambda_f(0)]^T\underline{F}_{ph}(t)`$.

**Full linearised equations (p. 34):**
```math
\boxed{[m_0]\ddot{\underline{x}} + [c_0]\dot{\underline{x}} + \left([k_{el,I}] + [k_{el,II}] + [k_g]\right)\underline{x} = \underline{f}(t)}
```

**Why the matrix formalism (lecture notes, end of Lesson 1).** For the *complete nonlinear* equations the matrix notation helps very little (it is even more cumbersome). For the *linearised* equations it is the right tool: each matrix is "Jacobian$`^T`$ × diagonal physical matrix × Jacobian", so the equations can be written in a semi-automatic way, with fewer errors, and the procedure can be coded. Warning repeated by the notes: $`[\lambda_k]^T[k_{ph}][\lambda_k]`$ is **only the first-order part** of the elastic stiffness; forgetting $`[k_{el,II}]`$ is the classic mistake with preloaded springs.
## Proofs worth adding at the oral

- **$`[m_0]`$ is symmetric:** $`[m_0]^T = [\lambda_m]^T[m_{ph}]^T[\lambda_m] = [m_0]`$ because $`[m_{ph}]`$ is diagonal (handwritten p. 52). The same holds for $`[c_0]`$ and $`[k_{el,I}]`$.
- **$`[m_0]`$ is positive definite:** $`T = \tfrac12\dot{\underline{x}}^T[m_0]\dot{\underline{x}} \gt 0`$ for every $`\dot{\underline{x}} \neq \underline{0}`$, because every motion has positive kinetic energy.
- **$`[k_{el,II}]`$ and $`[k_g]`$ are symmetric:** they are sums of Hessian matrices, and $`\partial^2\Delta/\partial x_i\partial x_j = \partial^2\Delta/\partial x_j\partial x_i`$ (Schwarz). Unlike $`[k_{el,I}]`$ they are **not** necessarily positive definite: $`\Delta_{i0}`$ and $`\nu`$ can be negative (inverted pendulum, compressed spring).
- **Why the linear term of $`V`$ vanishes:** $`V(\underline{x}) \simeq V(0) + \frac{\partial V}{\partial\underline{x}}\big|_0\underline{x} + \tfrac12\underline{x}^T[k]\underline{x}`$, and at an equilibrium of a conservative system $`\frac{\partial V}{\partial\underline{x}}\big|_0 = \underline{0}^T`$.

## On your blackboard (L01)

- [ ] Lagrange's equation, scalar and matrix form
- [ ] $`T = \tfrac12 m(x)\dot{x}^2`$ with $`m(x) = \sum(m\lambda_x^2 + m\lambda_y^2 + J\lambda_\theta^2)`$
- [ ] Nonlinear 1-dof equation with the $`\tfrac12 m'\dot{x}^2`$ term
- [ ] Slider-crank: dof count, $`T`$, $`\delta W`$, final equation
- [ ] Expansion of $`V_{el}`$ to second order and the three-term discussion
- [ ] $`k = k_{el,I} + k_{el,II} + k_g`$ with formulas, pendulum example
- [ ] Matrix recipe: $`[m_0] = \lambda_m^T m_{ph}\lambda_m`$, $`[c_0]`$, $`[k_{el,I}]`$, $`[k_{el,II}]`$, $`[k_g]`$, $`\underline{f} = \lambda_f^T F`$
- [ ] Derivative of $`\underline{x}^T[A]\underline{x}`$

## Likely oral questions (L01)

> **Model answers:** chapter **A01** at the end of the notes (`notes/A01_oral_answers_L01.md`), with a checklist of key points and a score sheet. Answer first, then compare.

1. **Why Lagrange instead of Newton?** Ideal constraints do no virtual work, so reactions never appear; one equation per dof; systematic and automatable. Slider-crank: 9 equations vs 1.
2. **Derive the equation of motion of a generic 1-dof system.** $`T`$ with Jacobians → $`m(x)`$; $`D`$ → $`c(x)`$; $`V`$ → $`f_c(x)`$; $`\delta W`$ → $`f(x,t)`$; then Lagrange.
3. **How do you linearise, and why is each rule true?** Inertia and damping: Jacobians at equilibrium (extra terms are products of small quantities). Stiffness: $`V`$ to second order.
4. **What is the second-order elastic stiffness? When is it zero?** $`k\Delta_0\nu_k`$; zero if the spring is unloaded at equilibrium or its elongation is linear in $`x`$.
5. **When does gravity appear in the linearised equations?** Only through the Hessian of the heights.
6. **What is a linear system? Properties?** Constant Jacobians, zero Hessians, exact for large motion, one equilibrium.
7. **Write the linearised equations of an n-dof system in matrix form.**

> **Exam:** typical follow-ups: "the linear term of $`V`$ vanishes by itself?" (no: it cancels between elastic and gravitational parts, by stationarity); "is linearisation valid around any configuration?" (around an equilibrium or steady state, small motion only; each equilibrium gives a different linear model); "what does a negative $`k`$ mean?" (unstable equilibrium, L02 and L13).
