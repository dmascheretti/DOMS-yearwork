# L13 — Stability of mechanical systems subjected to force fields

*Handwritten notes pp. 200–217 (pp. 200–208: the Thursday-afternoon lecture, recovered) · Lecture notes Lesson 13*

**In one sentence:** a **force field** is a force that depends on the state of the system (position and velocity); linearised around an equilibrium it adds a field stiffness $`[k_F]`$ and a field damping $`[c_F]`$ that can be negative or non-symmetric, so the system can become unstable in three ways: **divergence** (negative stiffness), **dynamic instability** (negative damping) and **flutter** (non-conservative, non-symmetric stiffness).

## 13.1 Force fields (p. 200)

```math
m_s\ddot{x} + c_s\dot{x} + k_sx = F(x, \dot{x}),\qquad [m_s]\ddot{\underline{x}} + [c_s]\dot{\underline{x}} + [k_s]\underline{x} = \underline{F}(\underline{x}, \dot{\underline{x}}).
```
Subscript $`s`$ = structural: mass, damping and stiffness of the system itself, always positive (definite). $`\underline{F}`$ depends on the motion of the system: friction, aerodynamic forces (wind on a bridge, wing), fluid forces in bearings and seals, wheel–rail and tyre–road contact forces (L14). In the course $`\underline{F}`$ does not depend explicitly on time: **autonomous** field.

> **In class (p. 200):** a mass $`m`$ on wheels, tied to the wall by a spring and a damper, pulled by a force $`F(x, \dot{x}, t)`$. Time enters only **through** $`x(t)`$ and $`\dot{x}(t)`$, so the force is $`F(x, \dot{x})`$: an **autonomous** force. Example from control, a PD controller (gain × error):
> ```math
> F_c = k_p\,(x_{ref} - x) + k_d\,(\dot{x}_{ref} - \dot{x}),
> ```
> "just depends on $`x`$ and $`\dot{x}`$": it is a force field. The equation of motion $`m_s\ddot{x} + c_s\dot{x} + k_sx = F(x, \dot{x})`$ is nonlinear and its solution depends on the initial conditions $`x(0) = x_0`$, $`\dot{x}(0) = \dot{x}_0`$. How the motion changes when they change is the question of stability, studied with **Lyapunov**.

**Extra:** with a constant reference, the controller linearised as in 13.3 gives $`k_f = -\partial F_c/\partial x = k_p`$ and $`c_f = -\partial F_c/\partial\dot{x} = k_d`$. A controller is a force field **designed** to add stiffness and damping; a gain with the wrong sign would destabilise the system, exactly like the fields below.

## 13.2 Stability in the sense of Lyapunov (p. 202)

Write the equations in state form $`\dot{\underline{z}} = \underline{g}(\underline{z})`$ with $`\underline{z} = \{\dot{\underline{x}}; \underline{x}\}`$ and an equilibrium $`\underline{z}_e`$.

- **Stable:** for every $`\varepsilon \gt 0`$ there is $`\delta \gt 0`$ such that $`\lVert\underline{z}(0) - \underline{z}_e\rVert \lt \delta \Rightarrow \lVert\underline{z}(t) - \underline{z}_e\rVert \lt \varepsilon`$ for all $`t \gt 0`$ (a small perturbation keeps the motion close).
- **Asymptotically stable:** stable and $`\underline{z}(t) \to \underline{z}_e`$ for $`t \to \infty`$.
- **Unstable:** not stable.

> **In class (p. 202):** for 1 dof the perturbed state is $`\underline{z} = \{\dot{\bar{x}};\ \bar{x}\}`$, the initial one $`\underline{z}_0 = \{\dot{x}_0;\ x_0\}`$, with norm $`\lVert\underline{z}_0\rVert = \sqrt{\dot{x}_0^2 + x_0^2}`$. On the **state plane** ($`x`$ horizontal, $`\dot{x}`$ vertical) draw two circles centred on the equilibrium: radius $`\delta`$ for the initial states and radius $`\varepsilon`$ for the motion. **Stable:** every motion that starts inside the $`\delta`$ circle stays inside the $`\varepsilon`$ circle. If the trajectory spirals out ("the system diverges"): **unstable**. If also $`\lim_{t\to\infty}\lVert\underline{z}\rVert = 0`$: **asymptotically stable (A.S.)**. The class table: linear system 1) A.S., 2) U., 3) S. → nonlinear system A.S., U., **?** (the table below).

A linear system has one equilibrium and its stability does not depend on the size of the perturbation. A nonlinear system can have several equilibria, and stability can depend on the perturbation (it is a property of each equilibrium). You cannot simulate infinitely many perturbations, so you use:

**Lyapunov's theorem (first method, linearisation):**

| Linearised system | Nonlinear system |
| --- | --- |
| Asymptotically stable (all $`\mathrm{Re}\,\lambda_i \lt 0`$) | Asymptotically stable (for small perturbations) |
| Unstable (at least one $`\mathrm{Re}\,\lambda_i \gt 0`$) | Unstable |
| Stable but not asymptotically (some $`\mathrm{Re}\,\lambda_i = 0`$, the others $`\lt 0`$) | **No conclusion**: the neglected nonlinear terms decide; use another method |

## 13.3 One dof (pp. 200–208)

**Equilibrium (p. 201):** $`\dot{x} = \ddot{x} = 0`$ → $`k_sx_e = F(x_e, 0)`$: a nonlinear algebraic equation, possibly several solutions (intersections of the line $`k_sx`$ with the curve $`F(x, 0)`$).

> **In class (p. 201):** "first, calculate the equilibrium position". Plot the straight line $`k_sx`$ and the curve $`F(x, 0)`$ against $`x`$: in the sketch they cross three times, at $`x_{e1}`$, $`x_{e2}`$, $`x_{e3}`$, so "we have more than one equilibrium position" and "we have to study stability for each equilibrium". The perturbed motion uses $`\bar{x} = x - x_e`$ ($`x_e`$ constant: $`\dot{\bar{x}} = \dot{x}`$, $`\ddot{\bar{x}} = \ddot{x}`$): $`m\ddot{\bar{x}} + c_s\dot{\bar{x}} + k_s\bar{x} + k_sx_e = F(x, \dot{x})`$.

**Linearisation (p. 203)** around $`x_e`$ (Taylor, first order), with $`x = x_e + \bar{x}`$ and the derivatives evaluated at $`e = \{x = x_e,\ \dot{x} = 0\}`$ (constants):
```math
F(x, \dot{x}) \simeq F(x_e, 0) + \left.\frac{\partial F}{\partial x}\right|_e\bar{x} + \left.\frac{\partial F}{\partial\dot{x}}\right|_e\dot{\bar{x}},\qquad k_f = -\left.\frac{\partial F}{\partial x}\right|_e,\quad c_f = -\left.\frac{\partial F}{\partial\dot{x}}\right|_e .
```
$`F(x_e, 0)`$ cancels with $`k_sx_e`$:
```math
m_s\ddot{\bar{x}} + (c_s + c_f)\dot{\bar{x}} + (k_s + k_f)\bar{x} = 0,\qquad c_T = c_s + c_f,\ k_T = k_s + k_f,
```
With $`\bar{x} = x_0e^{\lambda t}`$: $`m\lambda^2 + c_T\lambda + k_T = 0`$,
```math
\lambda_{1,2} = -\frac{c_T}{2m_s} \pm \sqrt{\Delta},\qquad \Delta = \left(\frac{c_T}{2m_s}\right)^2 - \frac{k_T}{m_s},\qquad \omega_n = \sqrt{\frac{k_T}{m_s}},\quad h = \frac{c_T}{2m_s\omega_n}.
```

**The cases (pp. 204–208).** The numbering is the one used in class and in the lecture notes. For $`k_T \gt 0`$: $`\Delta \lt 0 \Leftrightarrow \lvert h\rvert \lt 1`$, and then $`\omega_d = \sqrt{k_T/m_s - (c_T/2m_s)^2}`$.

| Case | Roots | Behaviour |
| --- | --- | --- |
| **1a)** $`k_T \gt 0`$, $`c_T \gt 0`$, $`h \lt 1`$ | $`\lambda = -h\omega_n \pm i\omega_n\sqrt{1 - h^2} = -\alpha \pm i\omega_d`$ | asymptotically stable: $`\bar{x} = e^{-\alpha t}(A\cos\omega_dt + B\sin\omega_dt)`$, decaying oscillation |
| **1b)** $`k_T \gt 0`$, $`c_T \gt 0`$, $`h \gt 1`$ | $`\lambda_1 = -\alpha_1`$, $`\lambda_2 = -\alpha_2`$ (real, negative) | asymptotically stable, decay without oscillation |
| $`k_T \gt 0`$, $`c_T = 0`$ | $`\lambda = \pm i\omega_n`$, $`\mathrm{Re}\,\lambda = 0`$ | "simply stable": oscillation of constant amplitude; for the nonlinear system Lyapunov gives **no conclusion** |
| **2)** $`k_T \lt 0`$ ($`k_f \lt 0`$, $`\lvert k_f\rvert \gt k_s`$), $`c_T \gt 0`$ | $`\lambda_1 = -\alpha_3 \lt 0`$, $`\lambda_2 = +\alpha_4 \gt 0`$ ($`\sqrt{\Delta}`$ is larger than $`c_T/2m_s`$) | **divergence (static instability)**: the system moves away monotonically, without oscillating |
| **3)** $`k_T \gt 0`$, $`c_T \lt 0`$, $`\Delta \lt 0`$ | $`\lambda = \alpha \pm i\omega_d`$, $`\alpha = -c_T/2m_s \gt 0`$ | **dynamic instability**: "the oscillation increases each step", amplitude $`\propto e^{\alpha t}`$ |
| **3)** $`k_T \gt 0`$, $`c_T \lt 0`$, $`\Delta \gt 0`$ | $`\lambda_1 = +\alpha_5`$, $`\lambda_2 = +\alpha_6`$ (real, positive) | unstable, growth without oscillation (called divergence in class) |
| **4)** $`k_T \lt 0`$, $`c_T \lt 0`$ | real, one negative and one positive | unstable: divergence |

Sketch the time histories (pp. 204–207): decaying oscillation (1a), decay without oscillation (1b), constant oscillation ($`c_T = 0`$), exponential departure (divergence), growing oscillation (dynamic instability).

> **In class (p. 206):** example of divergence, the **inverted pendulum** (mass above the hinge, length $`l`$): $`ml^2\ddot\theta - mgl\sin\theta = 0`$. Linearised ($`\sin\theta \simeq \theta`$), the field stiffness is $`k_f = -mgl \lt 0`$ and there is no spring, so $`k_T \lt 0`$: divergence. With a spring it is the gravitational stiffness $`k_g \lt 0`$ of L01, unstable if larger than the spring stiffness.

**Worked example: friction-induced vibration.** A mass $`m`$ on a spring $`k`$ and damper $`c`$ rests on a belt moving at speed $`V`$, pressed by a load $`P`$ ($`N = P`$). Dry friction drags the mass: $`T = f_d(V_s)P`$ with sliding speed $`V_s = V - \dot{x}`$. At low sliding speed the friction coefficient **decreases** with speed: $`f_d = f_{d0} - \alpha V_s`$, $`\alpha \gt 0`$. Then
```math
m\ddot{x} + c\dot{x} + kx = \left(f_{d0} - \alpha(V - \dot{x})\right)P\ \Rightarrow\ \boxed{m\ddot{x} + (c - \alpha P)\dot{x} + kx = (f_{d0} - \alpha V)P}
```
The right-hand side is constant: it only shifts the equilibrium ($`x_e = (f_{d0} - \alpha V)P/k`$). The falling characteristic gives a **negative field damping** $`c_f = -\alpha P`$: if $`\alpha P \gt c`$, $`c_T \lt 0`$ and the equilibrium is dynamically unstable. The oscillation grows until nonlinearity (stick–slip) limits it. Examples: violin bow on a string, brake squeal, chatter in machining.

> **In class (p. 208), same example with the class symbols:** the belt runs on two pulleys at speed $`V`$. The friction coefficient, plotted against the relative speed $`V_r = V - \dot{x}`$, starts at $`f_{d0}`$ and falls linearly up to $`\bar{V}_r`$, then stays constant: $`f_d = f_{d0} - aV_r`$ for $`V_r \lt \bar{V}_r`$. Free body of the mass: $`k_sx`$ and $`c_s\dot{x}`$ backwards, inertia $`m\ddot{x}`$, weight $`P`$, normal force $`N = P`$, friction $`T = f_dN = f_{d0}N - aN(V - \dot{x})`$ forwards:
> ```math
> m\ddot{x} + (c_s - aN)\dot{x} + k_sx = f_{d0}N - aNV\ \Rightarrow\ m\ddot{\bar{x}} + \underbrace{(c_s - aN)}_{c_T}\dot{\bar{x}} + \underbrace{k_s}_{k_T}\bar{x} = 0 .
> ```
> If $`aN \gt c_s`$ then $`c_T \lt 0`$: "it may cause dynamic instability" (case 3).

**Extra:** only the falling branch ($`V_r \lt \bar{V}_r`$) gives $`c_f \lt 0`$. On the flat branch $`c_f = 0`$ and the slider is stable, so the instability appears only for belt speeds in the falling range.

> **Slips in the handwritten notes (pp. 203–208),** checked against the lecture notes; the text above is already corrected:
>
> - pp. 203 and 207: $`\lambda_{1,2} = \frac{c_T}{2m} \pm \dots`$ is missing the minus: $`\lambda_{1,2} = -\frac{c_T}{2m} \pm \sqrt{\Delta}`$. In case 3 ($`c_T \lt 0`$) the real part is $`-c_T/2m \gt 0`$.
> - p. 204: $`= h\omega_n \pm i\omega_n\sqrt{1 - h^2}`$ should be $`-h\omega_n \pm i\omega_n\sqrt{1 - h^2}`$ (the next line, $`-\alpha \pm i\omega_d`$, is right).
> - p. 208: the right-hand side is $`f_{d0}N - aNV`$, not $`f_{d0} - aNV`$. It is a constant, so the stability result does not change.

## 13.4 Two dof: model and linearisation (pp. 209–212)

> **In class (p. 209):** a mass $`m`$ in the plane, springs $`k_x`$, $`k_y`$ and dampers $`c_x`$, $`c_y`$, field forces $`F_x(x, y, \dot{x}, \dot{y})`$, $`F_y(x, y, \dot{x}, \dot{y})`$:
> ```math
> \begin{cases}m\ddot{x} + c_x\dot{x} + k_xx = F_x(x, y, \dot{x}, \dot{y})\\ m\ddot{y} + c_y\dot{y} + k_yy = F_y(x, y, \dot{x}, \dot{y})\end{cases}\qquad \underline{z} = \begin{Bmatrix}x\\ y\end{Bmatrix},
> ```
> ```math
> \begin{bmatrix}m & 0\\ 0 & m\end{bmatrix}\ddot{\underline{z}} + \begin{bmatrix}c_x & 0\\ 0 & c_y\end{bmatrix}\dot{\underline{z}} + \begin{bmatrix}k_x & 0\\ 0 & k_y\end{bmatrix}\underline{z} = \underline{F}(\underline{z}, \dot{\underline{z}})\quad(\text{nonlinear part on the right}).
> ```
> Without forces $`x`$ and $`y`$ are **decoupled**, with natural frequencies $`\omega_x = \sqrt{k_x/m}`$, $`\omega_y = \sqrt{k_y/m}`$.

**Equilibrium (p. 210).** $`\dot{\underline{z}}_e = \ddot{\underline{z}}_e = \underline{0}`$ → $`[k_s]\underline{z}_e = \underline{F}(\underline{z}_e, \underline{0})`$. Nonlinear: solved numerically by defining the residual $`\underline{\varepsilon} = [k_s]\underline{z}_e - \underline{F}(\underline{z}_e, \underline{0})`$ and minimising it ("the goal is to minimise the error", e.g. Newton–Raphson).

**Linearisation (pp. 210–211).**
```math
\underline{F}(\underline{z}, \dot{\underline{z}}) \simeq \underline{F}(\underline{z}_e, \underline{0}) + \left.\frac{\partial\underline{F}}{\partial\underline{z}}\right|_e(\underline{z} - \underline{z}_e) + \left.\frac{\partial\underline{F}}{\partial\dot{\underline{z}}}\right|_e(\dot{\underline{z}} - \underline{0}),\qquad \frac{\partial\underline{F}}{\partial\underline{z}} = \begin{bmatrix}\partial F_x/\partial x & \partial F_x/\partial y\\ \partial F_y/\partial x & \partial F_y/\partial y\end{bmatrix},
```
```math
[k_F] = -\left.\frac{\partial\underline{F}}{\partial\underline{z}}\right|_e,\qquad [c_F] = -\left.\frac{\partial\underline{F}}{\partial\dot{\underline{z}}}\right|_e .
```
With $`\bar{\underline{z}} = \underline{z} - \underline{z}_e`$ ($`\dot{\bar{\underline{z}}} = \dot{\underline{z}}`$, $`\ddot{\bar{\underline{z}}} = \ddot{\underline{z}}`$), the terms $`[k_s]\underline{z}_e`$ and $`\underline{F}(\underline{z}_e, \underline{0})`$ cancel ("same"):
```math
[m]\ddot{\bar{\underline{z}}} + [c_T]\dot{\bar{\underline{z}}} + [k_T]\bar{\underline{z}} = \underline{0},\qquad [c_T] = [c_s] + [c_F],\quad [k_T] = [k_s] + [k_F] = \begin{bmatrix}k_x + k_{xx} & k_{xy}\\ k_{yx} & k_y + k_{yy}\end{bmatrix}.
```
The field **couples** $`x`$ and $`y`$, and $`[k_F]`$, $`[c_F]`$ are in general **not symmetric**.

**Solution:** $`\bar{\underline{z}} = \bar{\underline{z}}_0e^{\lambda t}`$ → $`\left(\lambda^2[m] + \lambda[c_T] + [k_T]\right)\bar{\underline{z}}_0 = \underline{0}`$, non-trivial solution only if
```math
\det\left(\lambda^2[m] + \lambda[c_T] + [k_T]\right) = 0
```
(degree $`2n = 4`$ in $`\lambda`$; in general: eigenvalues of the state matrix).

**Positional field, no damping (pp. 209, 211–212).** The class studies $`[c_T] = [0]`$: $`[c_s] = [0]`$ and $`[c_F] = [0]`$, i.e. $`\underline{F} = \underline{F}(x, y)`$. Then $`\det\left(\lambda^2[I] + [m]^{-1}[k_T]\right) = 0`$ with $`[m]^{-1} = \mathrm{diag}(1/m, 1/m)`$ and $`[\tilde{K}] = [m]^{-1}[k_T]`$:
```math
\det\begin{bmatrix}\lambda^2 + \tilde{K}_{xx} & \tilde{K}_{xy}\\ \tilde{K}_{yx} & \lambda^2 + \tilde{K}_{yy}\end{bmatrix} = 0\ \Rightarrow\ \lambda^4 + (\tilde{K}_{xx} + \tilde{K}_{yy})\lambda^2 + \tilde{K}_{xx}\tilde{K}_{yy} - \tilde{K}_{xy}\tilde{K}_{yx} = 0,
```
a biquadratic in $`\lambda^2`$:
```math
\lambda^2_{1,2} = -\frac{\tilde{K}_{xx} + \tilde{K}_{yy}}{2} \pm \sqrt{\left(\frac{\tilde{K}_{xx} + \tilde{K}_{yy}}{2}\right)^2 - \left(\tilde{K}_{xx}\tilde{K}_{yy} - \tilde{K}_{xy}\tilde{K}_{yx}\right)}\quad(\text{1st version}),
```
```math
\lambda^2_{1,2} = -\frac{\tilde{K}_{xx} + \tilde{K}_{yy}}{2} \pm \sqrt{\left(\frac{\tilde{K}_{xx} - \tilde{K}_{yy}}{2}\right)^2 + \tilde{K}_{xy}\tilde{K}_{yx}}\quad(\text{2nd version, "resolve the calculation"}).
```
Here $`\tilde{K}_{xx} = (k_x + k_{xx})/m`$, etc. The 4 roots always come in pairs $`\pm\lambda`$: if one root is $`\lambda`$, $`-\lambda`$ is also a root.

## 13.5 Conservative force fields (pp. 213–214)

A field is **conservative** if its work from $`A`$ to $`B`$ does not depend on the path:
```math
W_{AB} = \int_A^B(F_x\,dx + F_y\,dy) = -(V_B - V_A),
```
```math
dW = F_xdx + F_ydy = -dV(x, y) = -\frac{\partial V}{\partial x}dx - \frac{\partial V}{\partial y}dy,
```
so $`F_x = -\partial V/\partial x`$, $`F_y = -\partial V/\partial y`$ (the field is the gradient of a potential). **Schwarz's theorem** (mixed derivatives commute):
```math
\frac{\partial F_y}{\partial x} = -\frac{\partial^2V}{\partial x\,\partial y} = -\frac{\partial^2V}{\partial y\,\partial x} = \frac{\partial F_x}{\partial y}\quad\Rightarrow\quad\frac{\partial\underline{F}}{\partial\underline{z}}\ \text{is symmetric} \Rightarrow [k_F] = [k_F]^T,\ \tilde{K}_{xy} = \tilde{K}_{yx} .
```
Test in practice: compute $`\partial F_x/\partial y`$ and $`\partial F_y/\partial x`$; if they differ, the field is non-conservative.

## 13.6 The cases (pp. 214–217)

**Case 1: conservative field ($`\tilde{K}_{xy} = \tilde{K}_{yx}`$).** Under the root: $`\left(\frac{\tilde{K}_{xx} - \tilde{K}_{yy}}{2}\right)^2 + \tilde{K}_{xy}^2 \geq 0`$, so $`\lambda^2_{1,2}`$ are **real**.

- **1a: $`[k_T]`$ positive definite** ($`\det \gt 0`$, trace $`\gt 0`$). Both $`\lambda^2 \lt 0`$: $`\lambda^2_1 = -\omega_1^2`$, $`\lambda^2_2 = -\omega_2^2`$ ("squared values"):
```math
\lambda_{1,2} = \pm\sqrt{-\omega_1^2} = \pm i\omega_1,\qquad \lambda_{3,4} = \pm i\omega_2\quad(\text{four eigenvalues}).
```
  Purely imaginary: "the system is simply stable" (stable, not asymptotically).

> **In class (p. 215):** the force field couples the system: $`\omega_1`$, $`\omega_2 \neq \omega_x`$, $`\omega_y`$ (those computed without forces).

  Lyapunov alone gives no conclusion here (linearised only marginally stable). **Dirichlet's theorem** closes the case: in a conservative system, an equilibrium where the potential energy has a **minimum** is stable. Here $`V = \frac12\bar{\underline{z}}^T[k_T]\bar{\underline{z}}`$ with $`[k_T]`$ positive definite is a minimum, so the equilibrium is stable also for the nonlinear system.

- **1b: $`[k_T]`$ not positive definite.** One $`\lambda^2 = -a_1 \lt 0`$ and one $`\lambda^2 = a_2 \gt 0`$:
```math
\lambda_{1,2} = \pm i\sqrt{a_1},\qquad \lambda_{3,4} = \pm\sqrt{a_2}\ \Rightarrow\ \text{one real positive root: unstable, divergence}.
```

**Case 2: non-conservative field ($`\tilde{K}_{xy} \neq \tilde{K}_{yx}`$) (pp. 215–217).** If
```math
\tilde{K}_{xy}\tilde{K}_{yx} < 0\qquad\text{and}\qquad\left(\frac{\tilde{K}_{xx} - \tilde{K}_{yy}}{2}\right)^2 < \lvert\tilde{K}_{xy}\tilde{K}_{yx}\rvert,
```
i.e. the cross terms have **opposite signs** and their product is larger than the square of half the difference of the diagonal terms, the square root is imaginary and $`\lambda^2`$ is **complex**:
```math
\lambda^2_{1,2} = Me^{\pm i\psi}\ \Rightarrow\ \lambda_{1,2} = \pm\sqrt{M}e^{i\psi/2},\quad \lambda_{3,4} = \pm\sqrt{M}e^{-i\psi/2}\ \Rightarrow\ \lambda_{1,2,3,4} = \pm a \pm i\omega .
```

> **In class (p. 216):** the four roots in the complex plane sit at the corners of a rectangle symmetric about both axes, at angles $`\pm\psi/2`$ from the real axis: **two roots have positive real part**. In the $`x`$–$`y`$ plane the mass runs on a growing spiral (orbit). Time history (p. 217): oscillation with exponentially growing amplitude. This instability is **flutter**.

Since the roots come in pairs $`\pm\lambda`$, any complex $`\lambda^2`$ gives a root with $`\mathrm{Re} \gt 0`$: without damping, a non-conservative field satisfying the two conditions always makes the system unstable.

## 13.7 Physics of flutter

Flutter is **not** negative damping: $`[c_F] = 0`$ here. The two complex modes are elliptical orbits of the mass travelled in opposite directions. A non-conservative field does **non-zero work on a closed path**, with a sign that depends on the direction of travel: along one direction the field removes energy (decaying mode), along the other it injects energy (growing mode). The name comes from aircraft wings (bending–torsion coupling through aerodynamic forces).

Adding structural damping moves the roots to the left: flutter then appears only above a threshold of the field intensity (a critical speed for wings, wheelsets, bridges).

## Extras for a top-grade answer

- **Summary of the three instabilities:** divergence = negative stiffness, one real positive root (inverted pendulum, oversteering car in L14); dynamic instability = negative damping, complex roots with $`\mathrm{Re} \gt 0`$ (friction, galloping of cables); flutter = non-symmetric stiffness, two complex modes merging, one going unstable (wings, railway wheelset in L14).
- **Root locus:** plotting the roots against the field intensity, flutter appears when two imaginary pairs $`\pm i\omega_1`$, $`\pm i\omega_2`$ meet (frequency coalescence) and split off the imaginary axis; divergence appears when a pair meets at the origin and one root goes along the positive real axis.
- **Can a conservative field give flutter?** No: symmetric $`[k_T]`$ → real $`\lambda^2`$. It can only give divergence (1b).
- **Why can't Lyapunov conclude in case 1a?** The linearised system neither decays nor grows; the small nonlinear terms decide whether the amplitude slowly grows or decays.

## On your blackboard (L13)

- [ ] Definition of force field (autonomous: $`t`$ only through $`x`$, $`\dot{x}`$; PD controller as an example); $`k_f = -\partial F/\partial x`$, $`c_f = -\partial F/\partial\dot{x}`$ (and the matrix versions)
- [ ] Equilibria as intersections of $`k_sx`$ and $`F(x, 0)`$; one stability study per equilibrium
- [ ] Lyapunov definitions with the $`\delta`$/$`\varepsilon`$ circles on the state plane, and the linearisation table with the inconclusive case
- [ ] The 1-dof cases 1)–4) with roots and time histories (divergence vs dynamic instability); inverted pendulum $`k_f = -mgl`$
- [ ] Friction example: $`f_d = f_{d0} - \alpha V_s`$ → $`m\ddot{x} + (c - \alpha P)\dot{x} + kx = (f_{d0} - \alpha V)P`$
- [ ] 2-dof model, equilibrium residual, linearisation, $`[k_T]`$, $`\det(\lambda^2[m] + \lambda[c_T] + [k_T]) = 0`$
- [ ] Biquadratic equation (2nd version of the root)
- [ ] Conservative field: potential, Schwarz, symmetric $`[k_F]`$
- [ ] Cases 1a (Dirichlet), 1b (divergence), 2 (flutter conditions, $`\lambda^2 = Me^{\pm i\psi}`$, root plot, spiral orbit)

## Likely oral questions (L13)

> **Model answers:** chapter **A13** at the end of the notes (`notes/A13_oral_answers_L13.md`), with a checklist of key points and a score sheet. Answer first, then compare.

1. **What is a force field? How does it change the equations of motion?**
2. **Define stability in the sense of Lyapunov (draw the state plane with the two circles). How do you check it in practice?**
3. **Divergence and dynamic instability for 1 dof: causes, roots, time histories.**
4. **Explain friction-induced vibration.**
5. **When is a force field conservative? What does it imply for stability?**
6. **What is flutter? Derive the conditions for a 2-dof system. Where does the energy come from?**
7. **Why is Lyapunov inconclusive when the linearised system is only marginally stable?**

> **Exam:** "undamped system, conservative field, $`[k_T]`$ positive definite: asymptotically stable?" (no, only stable: nothing dissipates); "is flutter negative damping?" (no: non-symmetric stiffness, energy exchange along closed orbits); "how does structural damping change flutter?" (it gives a threshold: flutter only above a critical field intensity).
