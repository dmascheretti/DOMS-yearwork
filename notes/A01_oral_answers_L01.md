# A01 — Model answers: oral questions of L01

*Questions: L01, "Likely oral questions" and the follow-ups in its Exam box · Theory: L01 §1.3–1.7*

## How to use these answers

1. Answer each question **first**, at the blackboard or aloud, without looking: 3–5 minutes each, as at the oral.
2. Then read the model answer and tick the **key points** you said. Score each question:
   - **2**: all key points, derivation complete, signs and conditions right;
   - **1**: the idea is right, but a key point or a step of the derivation is missing;
   - **0**: wrong, or you could not start.
3. Add the scores in the table at the end: it tells you your level on this chapter and what to revise.

Each answer has: **what to say** (the spoken answer, in a good order), **at the blackboard** (what to write), **key points** (what the examiner checks) and, where useful, **if asked next**.

## A01.1 Why Lagrange instead of Newton?

**What to say.** Newton's equations (or D'Alembert's, which is the same thing written as an equilibrium) need the free-body diagram of **every** body: 3 equations per rigid body in the plane, and the unknowns include **all the constraint forces**. For the slider-crank: 3 bodies give 9 equations, with $`\ddot\alpha`$ and 8 reactions as unknowns, and the reactions must then be eliminated to get the single equation of motion.

Lagrange's equations come from the principle of virtual work with D'Alembert's inertia forces, using virtual displacements **compatible with the constraints**. Ideal constraints (frictionless hinges and guides, rolling without sliding) do **no virtual work**, because their reactions are perpendicular to every compatible virtual displacement (or act at a point with zero velocity). So the reactions never appear, and we get directly **one equation per degree of freedom**, written in the independent coordinates. The slider-crank needs one equation instead of 9.

Other advantages: the method uses scalar quantities (energies), and only velocities, not accelerations; it is systematic, and for the linearised system it becomes a matrix recipe (Jacobian$`^T`$ × diagonal matrix × Jacobian) that can be coded.

What you lose: the constraint forces. If you need one, you compute the motion with Lagrange, then write D'Alembert's equilibrium of the body that carries the constraint (this is point 4 of the written exam). Friction and other non-ideal constraints must be added as forces in $`\delta W`$.

**At the blackboard.**
```math
\frac{d}{dt}\left(\frac{\partial T}{\partial \dot{x}}\right) - \frac{\partial T}{\partial x} + \frac{\partial D}{\partial \dot{x}} + \frac{\partial V}{\partial x} = \frac{\delta W}{\delta x}
```
with $`T`$ kinetic energy, $`D`$ dissipation function, $`V = V_{el} + V_g`$ potential energy, $`\delta W`$ virtual work of the remaining forces. The slider-crank count: $`3\times3 - 3\times2 - 2 = 1`$ dof.

**Key points.**

- [ ] Newton needs every body and every reaction (count of equations and unknowns)
- [ ] Ideal constraints do no virtual work, so reactions disappear; say **why** (reaction ⟂ compatible displacement)
- [ ] $`n`$ equations for $`n`$ dof, in independent coordinates
- [ ] Energies are scalars, velocities only; systematic, matrix form for the linearised system
- [ ] Limitation: reactions are not computed (D'Alembert afterwards); friction goes into $`\delta W`$

**If asked next:** "what is a virtual displacement?" Infinitesimal, compatible with the constraints, at frozen time (time is stopped, which matters only if a constraint moves).

## A01.2 Derive the equation of motion of a generic 1-dof system

**What to say and write.** Take $`n_b`$ rigid bodies in plane motion, one coordinate $`x`$. Every position is a function of $`x`$: $`x_{Gi}(x)`$, $`y_{Gi}(x)`$, $`\theta_i(x)`$.

*Kinetic energy* (König):
```math
T = \sum_i\tfrac12\left(m_i\dot{x}_{Gi}^2 + m_i\dot{y}_{Gi}^2 + J_i\dot\theta_i^2\right),\qquad \dot{x}_{Gi} = \frac{\partial x_{Gi}}{\partial x}\dot{x} = \lambda_{mix}(x)\,\dot{x}\ \ (\text{and the same for } y_{Gi}, \theta_i),
```
```math
T = \tfrac12\,m(x)\,\dot{x}^2,\qquad m(x) = \sum_i\left(m_i\lambda_{mix}^2 + m_i\lambda_{miy}^2 + J_i\lambda_{mi\theta}^2\right)\quad(\text{generalised mass}).
```
*Inertial terms of Lagrange:*
```math
\frac{\partial T}{\partial\dot{x}} = m(x)\dot{x},\qquad \frac{d}{dt}\frac{\partial T}{\partial\dot{x}} = m(x)\ddot{x} + \frac{dm}{dx}\dot{x}^2,\qquad \frac{\partial T}{\partial x} = \tfrac12\frac{dm}{dx}\dot{x}^2
```
```math
\Rightarrow\quad \frac{d}{dt}\frac{\partial T}{\partial\dot{x}} - \frac{\partial T}{\partial x} = m(x)\ddot{x} + \tfrac12\frac{dm}{dx}\dot{x}^2 .
```
(the derivative of $`m(x)`$ with respect to time is $`\frac{dm}{dx}\dot{x}`$: chain rule.)

*Dissipation:* $`D = \sum_i\tfrac12 c_i\dot\Delta_i^2`$, $`\dot\Delta_i = \lambda_{ci}(x)\dot{x}`$, so $`D = \tfrac12 c(x)\dot{x}^2`$, $`c(x) = \sum_i c_i\lambda_{ci}^2`$, $`\partial D/\partial\dot{x} = c(x)\dot{x}`$.

*Conservative forces:* $`V = V_{el}(x) + V_g(x)`$, $`\partial V/\partial x = -f_c(x)`$.

*Other forces:* $`\delta W = \sum_i\left(f_{ix}\,\delta x_{fi} + f_{iy}\,\delta y_{fi}\right) = \sum_i\left(\lambda_{fix}f_{ix} + \lambda_{fiy}f_{iy}\right)\delta x = f(x,t)\,\delta x`$.

*Result:*
```math
\boxed{m(x)\ddot{x} + \tfrac12\frac{dm}{dx}\dot{x}^2 + c(x)\dot{x} - f_c(x) = f(x,t)}
```
Comments: it is nonlinear (coefficients depend on $`x`$, a term in $`\dot{x}^2`$); with the initial conditions $`x(t_0)`$, $`\dot{x}(t_0)`$ it is a Cauchy problem, in general solvable only numerically. A 1-dof system moving in space gives an equation of the same form. Example, slider-crank: $`m(\alpha) = J_O + m_pr^2\sin^2\alpha`$, and the term $`\tfrac12 m'\dot\alpha^2 = m_pr^2\sin\alpha\cos\alpha\,\dot\alpha^2`$.

**Key points.**

- [ ] Positions as functions of $`x`$; Jacobians $`\lambda`$ by the chain rule
- [ ] $`T = \tfrac12 m(x)\dot{x}^2`$ with the formula of the generalised mass
- [ ] Both derivatives of $`T`$, giving $`m\ddot{x} + \tfrac12 m'\dot{x}^2`$ (the factor ½ is checked)
- [ ] $`D`$, $`V`$, $`\delta W`$ terms with their Jacobians
- [ ] Boxed equation, and the comment: nonlinear, numerical solution, an example

## A01.3 How do you linearise, and why is each rule true?

**What to say.**

1. **Reference condition.** An equilibrium: $`\dot{x} = \ddot{x} = 0`$, $`f = 0`$, so $`f_c(x_e) = 0`$ (a nonlinear algebraic equation, maybe with several solutions). Move the origin there: $`x`$ is now the **small** displacement from equilibrium. (Or a steady motion, as in L13–L14.)
2. **Assumption.** Small motion: $`x`$, $`\dot{x}`$, $`\ddot{x}`$ and the forces $`f`$ are small, of first order. Expand every term in a Taylor series and keep first-order terms; products of two small quantities ($`x\ddot{x}`$, $`\dot{x}^2`$, $`x\dot{x}`$, $`f\,x`$) are second order and are dropped.
3. **Inertia:** $`m(x)\ddot{x} \simeq m(0)\ddot{x} + \frac{dm}{dx}\big|_0x\ddot{x}`$; the second term and $`\tfrac12 m'\dot{x}^2`$ are second order. So $`m_0 = m(0)`$: **evaluate the Jacobians at equilibrium**. In practice you can linearise the velocity relations directly.
4. **Damping:** same argument, $`c(x)\dot{x} \simeq c_0\dot{x}`$.
5. **Conservative forces:** here first order is not enough in $`V`$, because the force is a **derivative**, $`f_c = -dV/dx`$: to get a force linear in $`x`$ you need $`V`$ up to $`x^2`$.
```math
V(x) \simeq V(0) + \frac{dV}{dx}\Big|_0x + \tfrac12\frac{d^2V}{dx^2}\Big|_0x^2,\qquad \frac{dV}{dx}\Big|_0 = 0\ \ (\text{equilibrium})\ \Rightarrow\ k = \frac{d^2V}{dx^2}\Big|_0 .
```
   For the springs this gives $`k_{el} = k\lambda_k^2 + k\Delta_0\nu_k`$, for gravity $`k_g = \sum m_ig\,\nu_{gi}`$ (A01.4, A01.5).
6. **Applied forces:** $`f(x,t) = \lambda_f(x)f(t) \simeq \lambda_f(0)f(t)`$: the force is already small, so the change of its Jacobian with $`x`$ gives a second-order product.

Result:
```math
\boxed{m_0\ddot{x} + c_0\dot{x} + k\,x = f_0(t),\qquad k = k_{el,I} + k_{el,II} + k_g}
```
linear, with constant coefficients, solvable by hand (L02). It is valid only while the motion stays small, and only around **that** equilibrium.

**Key points.**

- [ ] Equilibrium as reference ($`f_c(x_e) = 0`$), coordinate measured from it
- [ ] Small-motion assumption; products of small quantities dropped
- [ ] Inertia and damping: Jacobians at equilibrium, and why the extra terms are second order
- [ ] Stiffness: $`V`$ to **second** order, and why (force = derivative of $`V`$); the linear term vanishes at equilibrium
- [ ] Forces: $`\lambda_f(0)f(t)`$
- [ ] Final equation and its limits of validity

## A01.4 What is the second-order elastic stiffness? When is it zero?

**What to say and write.** Expand the elongation of a spring to second order around equilibrium:
```math
\Delta(x) = \Delta_0 + \lambda_kx + \tfrac12\nu_kx^2,\qquad \lambda_k = \frac{d\Delta}{dx}\Big|_0,\quad \nu_k = \frac{d^2\Delta}{dx^2}\Big|_0 ,
```
```math
V_{el} = \tfrac12k\Delta^2 \simeq \tfrac12k\Delta_0^2 + k\Delta_0\lambda_kx + \tfrac12\left(k\lambda_k^2 + k\Delta_0\nu_k\right)x^2 ,
```
so
```math
k_{el} = \underbrace{k\lambda_k^2}_{k_{el,I}} + \underbrace{k\Delta_0\nu_k}_{k_{el,II}} .
```
$`k_{el,I}`$ is the stiffness "seen through" the Jacobian, always $`\ge 0`$. $`k_{el,II}`$ is the **second-order stiffness**: the static force of the spring, $`k\Delta_0`$, times the curvature $`\nu_k`$ of the elongation. Physically: when the system moves, the preloaded spring force **changes direction**, and its new component along the motion is proportional to $`x`$, even if the elongation does not change to first order.

**It is zero when** $`\Delta_0 = 0`$ (the spring is not loaded at equilibrium) **or** $`\nu_k = 0`$ (the elongation is linear in $`x`$, e.g. the spring stays aligned with the motion of its end). It can be **negative**: $`\Delta_0`$ and $`\nu_k`$ can have either sign (compressed spring, $`\Delta_0 \lt 0`$), and then it reduces the stiffness and can make the equilibrium unstable.

Example: a mass on a taut string (tension $`N = k\Delta_0`$, length $`l`$), moving transversally by $`x`$: $`\Delta = \Delta_0 + x^2/(2l)`$, so $`\lambda_k = 0`$, $`\nu_k = 1/l`$, and all the stiffness is $`k_{el,II} = N/l`$. In class: car suspension (compressed by the weight); lecture notes: railway suspensions, whose lateral stiffness changes with the load.

In matrix form: $`[k_{el,II}] = \sum_i k_i\Delta_{i0}[\nu_{ki}]`$, with $`[\nu_{ki}]`$ the Hessian matrix of $`\Delta_i(\underline{x})`$.

**Key points.**

- [ ] Second-order expansion of $`\Delta`$ and of $`V_{el}`$
- [ ] $`k_{el,II} = k\Delta_0\nu_k`$ (preload × Hessian)
- [ ] Zero if $`\Delta_0 = 0`$ **or** $`\nu_k = 0`$: both conditions
- [ ] Can be negative; physical meaning (the preload force rotates)
- [ ] An example; forgetting it is the classic mistake with preloaded springs

## A01.5 When does gravity appear in the linearised equations?

**What to say and write.** $`V_g = \sum_i m_ig\,h_i(x)`$, and $`h_i(x) \simeq h_i(0) + \lambda_{gi}x + \tfrac12\nu_{gi}x^2`$.

- Constant term: no force.
- Linear term: $`\sum m_ig\lambda_{gi}x`$ is **not** zero by itself, but it cancels with the linear elastic term at equilibrium (the weights are balanced by the spring preloads).
- Quadratic term: $`k_g = \sum_i m_ig\,\nu_{gi}`$.

So gravity appears in the linearised equation **only through the Hessian of the heights**: only if a mass moves along a path whose height is nonlinear in $`x`$. If the heights are linear in $`x`$ (a mass moving vertically on a spring), gravity only shifts the equilibrium (static deflection $`mg/k`$) and does not change the frequency. Gravity also enters **indirectly** through the preloads $`\Delta_0`$, which come from the static equilibrium, in $`k_{el,II}`$.

Examples: pendulum, $`h = -l\cos\theta`$, $`\nu_g = l`$, $`k_g = mgl \gt 0`$, $`\omega = \sqrt{g/l}`$; inverted pendulum, $`k_g = -mgl \lt 0`$: unstable unless a spring gives more than $`mgl`$ (L13).

**Key points.**

- [ ] Expansion of the heights to second order
- [ ] Linear term cancels with the elastic one at equilibrium (not by itself)
- [ ] $`k_g = \sum mg\,\nu_g`$: gravity appears only through the Hessian of the heights
- [ ] Linear heights: gravity only moves the equilibrium; indirect effect through the preloads
- [ ] Pendulum ($`+mgl`$) and inverted pendulum ($`-mgl`$)

## A01.6 What is a linear system? What are its properties?

**What to say.** A system is **linear** when all its kinematic relationships (positions of the masses, elongations of springs and dampers, displacements of the points where forces act) are **linear** in the coordinates, and the springs and dampers are linear ($`F = k\Delta`$, $`F = c\dot\Delta`$). Then the Jacobians are constant and the Hessians are zero. Properties:

1. $`m`$, $`c`$ are constant; $`V`$ is **exactly** quadratic: the linear equation of motion is **exact for any amplitude**, not only for small motion.
2. No second-order stiffness and no gravitational stiffness; gravity only fixes the equilibrium (with $`x = 0`$ there it disappears from the equation).
3. **Exactly one** equilibrium position ($`V`$ quadratic has one stationary point when $`k \neq 0`$).
4. **Superposition** holds: the response to a sum of forces is the sum of the responses. This is what allows the harmonic and Fourier analysis of L02 and the modal approach of L03.
5. Natural frequencies do not depend on the amplitude.

Distinguish it from a **linearised** system: a nonlinear system approximated around one equilibrium, valid only for small motion, with one linear model per equilibrium.

**Key points.**

- [ ] Definition: linear kinematic relationships (constant Jacobians, zero Hessians) and linear springs/dampers
- [ ] Exact for large motion
- [ ] No $`k_{el,II}`$, no $`k_g`$; one equilibrium
- [ ] Superposition principle
- [ ] Difference between "linear" and "linearised"

## A01.7 Write the linearised equations of an n-dof system in matrix form

**What to say and write.** Coordinates $`\underline{x}`$ ($`n\times1`$), equilibrium at $`\underline{x} = \underline{0}`$. Lagrange in vector form:
```math
\frac{d}{dt}\left(\frac{\partial T}{\partial\dot{\underline{x}}}\right)^T - \left(\frac{\partial T}{\partial\underline{x}}\right)^T + \left(\frac{\partial D}{\partial\dot{\underline{x}}}\right)^T + \left(\frac{\partial V}{\partial\underline{x}}\right)^T = \underline{f},\qquad \delta W = \delta\underline{x}^T\underline{f}.
```

1. **Inertia.** Physical coordinates $`\underline{y}_m = \{x_{G1}, y_{G1}, \theta_1, \dots\}^T`$, $`[m_{ph}] = \mathrm{diag}(m_1, m_1, J_1, \dots)`$, $`\dot{\underline{y}}_m = [\lambda_m]\dot{\underline{x}}`$:
```math
T = \tfrac12\dot{\underline{x}}^T[\lambda_m]^T[m_{ph}][\lambda_m]\dot{\underline{x}}\ \Rightarrow\ [m_0] = [\lambda_m(0)]^T[m_{ph}][\lambda_m(0)] .
```
   With $`\frac{\partial}{\partial\underline{z}}\left(\underline{z}^T[A]\underline{z}\right) = 2\underline{z}^T[A]`$ for symmetric $`[A]`$: $`\left(\partial T/\partial\dot{\underline{x}}\right)^T = [m]\dot{\underline{x}}`$; the term $`\partial T/\partial\underline{x}`$ is quadratic in the velocities and drops.
2. **Damping.** $`\dot{\underline{y}}_c = [\lambda_c]\dot{\underline{x}}`$ (damper elongation rates), $`[c_0] = [\lambda_c]^T[c_{ph}][\lambda_c]`$.
3. **Springs.** $`\underline{\Delta} \simeq \underline{\Delta}_0 + [\lambda_k]\underline{x} + \dots`$: $`[k_{el,I}] = [\lambda_k]^T[k_{ph}][\lambda_k]`$, and $`[k_{el,II}] = \sum_i k_i\Delta_{i0}[\nu_{ki}]`$.
4. **Gravity.** $`[k_g] = \sum_i m_ig\,[\nu_{hi}]`$ (Hessians of the heights).
5. **Forces.** $`\delta\underline{y}_f = [\lambda_f]\delta\underline{x}`$, so $`\underline{f} = [\lambda_f(0)]^T\underline{F}_{ph}`$.
```math
\boxed{[m_0]\ddot{\underline{x}} + [c_0]\dot{\underline{x}} + \left([k_{el,I}] + [k_{el,II}] + [k_g]\right)\underline{x} = \underline{f}(t)}
```
Properties: $`[m_0]`$ symmetric (because $`[m_{ph}]`$ is diagonal) and positive definite ($`T \gt 0`$ for any motion); $`[c_0]`$ and $`[k_{el,I}]`$ symmetric, positive semi-definite; $`[k_{el,II}]`$ and $`[k_g]`$ symmetric (Hessians, Schwarz) but not necessarily positive. The recipe "Jacobian$`^T`$ × diagonal × Jacobian" is semi-automatic and can be coded: it is exactly what the written exam asks in Problem 1.

**Key points.**

- [ ] Vector form of Lagrange
- [ ] $`[m_0]`$, $`[c_0]`$, $`[k_{el,I}]`$ as $`\lambda^T(\cdot)_{ph}\lambda`$
- [ ] $`[k_{el,II}]`$ and $`[k_g]`$ as sums of Hessians (not forgotten)
- [ ] $`\underline{f} = \lambda_f^T\underline{F}`$
- [ ] Symmetry and definiteness of each matrix, with the reason

## A01.8 Follow-up: does the linear term of V vanish by itself?

**Answer.** No. Each part is non-zero: $`\underline{\Delta}_0^T[k_{ph}][\lambda_k]\underline{x}`$ for the springs and $`\sum m_ig\lambda_{gi}\underline{x}`$ for gravity. Their **sum** is zero because at an equilibrium the total potential energy is stationary: $`\partial V/\partial\underline{x}\big|_0 = \underline{0}^T`$ with $`V = V_{el} + V_g`$. In words: the spring preloads balance the weights. This same equation, written for the static forces, is the one used to compute the preloads in point 5 of the written exam.

**Key points.**

- [ ] not by itself
- [ ] stationarity of the **total** $`V`$ at equilibrium
- [ ] preloads balance weights

## A01.9 Follow-up: is the linearisation valid around any configuration?

**Answer.** No: only around an **equilibrium** (or a steady motion), and only for **small** motion. Around a configuration that is not an equilibrium the zero-order terms do not cancel: a constant force remains, the system moves away, and the motion is not small. Around an equilibrium, the model is good as long as the neglected terms ($`x^2`$, $`x\dot{x}`$, …) stay small compared with the kept ones. Each equilibrium has its own linear model: the pendulum has $`k = +mgl`$ hanging down and $`k = -mgl`$ upside down.

**Key points.**

- [ ] equilibrium or steady state
- [ ] small motion
- [ ] one linear model per equilibrium, with an example

## A01.10 Follow-up: what does a negative k mean?

**Answer.** $`k = d^2V/dx^2 \lt 0`$: the potential energy has a **maximum** at the equilibrium, so the equilibrium is **unstable** (Lagrange–Dirichlet: a minimum of $`V`$ is stable). The characteristic equation $`m\lambda^2 + k = 0`$ gives $`\lambda = \pm\sqrt{\lvert k\rvert/m}`$: one positive real root, so a small disturbance grows exponentially. The linear model then only describes the start of the motion away from the equilibrium. With $`n`$ dof: $`[k]`$ not positive definite, at least one $`\omega^2 \lt 0`$. Example: the inverted pendulum. This is the static instability (divergence) of L13.

**Key points.**

- [ ] maximum of $`V`$, unstable
- [ ] real positive eigenvalue, exponential growth
- [ ] example

## Score sheet (L01)

| Question | Score (0–2) |
| --- | --- |
| A01.1 Lagrange vs Newton | |
| A01.2 1-dof equation of motion | |
| A01.3 Linearisation | |
| A01.4 Second-order elastic stiffness | |
| A01.5 Gravity | |
| A01.6 Linear system | |
| A01.7 Matrix form, n dof | |
| A01.8 Linear term of V | |
| A01.9 Validity of the linearisation | |
| A01.10 Negative k | |
| **Total** | **/ 20** |

**Level:** 17–20, ready for a top answer on L01; 12–16, solid, revise the points you missed; below 12, study L01 §1.5–1.7 again (they are also the base of Problem 1 of the written exam).
