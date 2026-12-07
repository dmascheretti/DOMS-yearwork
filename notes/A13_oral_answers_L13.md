# A13 — Model answers: oral questions of L13

*Questions: L13, "Likely oral questions" and the follow-ups in its Exam box · Theory: L13 §13.1–13.7*

Use them as in A01: answer first, then compare, tick the key points, score 0–2 per question, and add up at the end.

## A13.1 What is a force field? How does it change the equations of motion?

**What to say.** A force that depends on the **state** of the system, position and velocity: $`\underline{F}(\underline{x}, \dot{\underline{x}})`$. In the course it is **autonomous**: time enters only through $`\underline{x}(t)`$, $`\dot{\underline{x}}(t)`$. Examples: friction, aerodynamic forces (wings, bridges, cables), fluid forces in bearings, tyre–road and wheel–rail contact (L14), and a PD controller $`F_c = k_p(x_{ref} - x) + k_d(\dot{x}_{ref} - \dot{x})`$.
```math
[m_s]\ddot{\underline{x}} + [c_s]\dot{\underline{x}} + [k_s]\underline{x} = \underline{F}(\underline{x}, \dot{\underline{x}}).
```
**Procedure.**

1. Equilibrium: $`[k_s]\underline{x}_e = \underline{F}(\underline{x}_e, \underline{0})`$, nonlinear, possibly several solutions (1 dof: intersections of the line $`k_sx`$ with the curve $`F(x, 0)`$); stability is studied for **each** one.
2. Linearise around it, $`\bar{\underline{x}} = \underline{x} - \underline{x}_e`$:
```math
[k_F] = -\left.\frac{\partial\underline{F}}{\partial\underline{x}}\right|_e,\qquad [c_F] = -\left.\frac{\partial\underline{F}}{\partial\dot{\underline{x}}}\right|_e,\qquad [m_s]\ddot{\bar{\underline{x}}} + ([c_s] + [c_F])\dot{\bar{\underline{x}}} + ([k_s] + [k_F])\bar{\underline{x}} = \underline{0}.
```

**How it changes the EOM:** it adds a field **stiffness** and a field **damping** that can be **negative** and **non-symmetric**, and it **couples** coordinates that were independent. The structural matrices are positive; the field can make the totals lose that property → instability (divergence, dynamic instability, flutter). It also changes the natural frequencies.

**Key points.**

- [ ] Definition, autonomous; examples (including the controller)
- [ ] Equilibria (possibly several), one study per equilibrium
- [ ] $`[k_F]`$, $`[c_F]`$ as minus the Jacobians; total matrices
- [ ] Effects: negative, non-symmetric, coupling → possible instability

## A13.2 Define stability in the sense of Lyapunov. How do you check it in practice?

**What to say.** State $`\underline{z} = \{\dot{\underline{x}};\ \underline{x}\}`$, equilibrium $`\underline{z}_e`$. On the **state plane** (1 dof: $`x`$ horizontal, $`\dot{x}`$ vertical) draw two circles centred on the equilibrium: radius $`\delta`$ for the initial states, radius $`\varepsilon`$ for the motion.

- **Stable:** for every $`\varepsilon \gt 0`$ there is $`\delta \gt 0`$ such that every motion starting inside the $`\delta`$ circle stays inside the $`\varepsilon`$ circle for all $`t \gt 0`$.
- **Asymptotically stable:** stable, and the motion tends to the equilibrium.
- **Unstable:** not stable (the trajectory leaves the $`\varepsilon`$ circle, however small $`\delta`$).

**In practice** you cannot simulate infinitely many perturbations: use **Lyapunov's first method** (linearisation). Eigenvalues of the linearised system, from $`\det(\lambda^2[m] + \lambda[c_T] + [k_T]) = 0`$:

| Linearised | Nonlinear |
| --- | --- |
| all $`\mathrm{Re}\,\lambda \lt 0`$: asymptotically stable | asymptotically stable (small perturbations) |
| at least one $`\mathrm{Re}\,\lambda \gt 0`$: unstable | unstable |
| some $`\mathrm{Re}\,\lambda = 0`$, others $`\lt 0`$: marginally stable | **no conclusion** |

Stability is a property of each **equilibrium** of a nonlinear system (and may depend on the size of the perturbation); a linear system has one equilibrium and its stability does not depend on the perturbation.

**Key points.**

- [ ] State plane with the $`\delta`$ and $`\varepsilon`$ circles; three definitions
- [ ] Practical check: linearisation, eigenvalues
- [ ] The table, including the inconclusive case
- [ ] Property of each equilibrium; linear vs nonlinear

## A13.3 Divergence and dynamic instability for 1 dof: causes, roots, time histories

**At the blackboard.** $`m_s\ddot{\bar{x}} + c_T\dot{\bar{x}} + k_T\bar{x} = 0`$, $`\lambda_{1,2} = -c_T/(2m_s) \pm \sqrt{\Delta}`$, $`\Delta = (c_T/2m_s)^2 - k_T/m_s`$.

| Case | Roots | Behaviour |
| --- | --- | --- |
| $`k_T \gt 0`$, $`c_T \gt 0`$ | $`-\alpha \pm i\omega_d`$ or two real negative | asymptotically stable |
| $`k_T \gt 0`$, $`c_T = 0`$ | $`\pm i\omega_n`$ | simply stable (linear); no conclusion (nonlinear) |
| $`k_T \lt 0`$ | real, one positive | **divergence**: monotonic departure |
| $`k_T \gt 0`$, $`c_T \lt 0`$, $`\Delta \lt 0`$ | $`+\alpha \pm i\omega_d`$ | **dynamic instability**: growing oscillation |
| $`k_T \gt 0`$, $`c_T \lt 0`$, $`\Delta \gt 0`$ | two real positive | unstable without oscillation |

**Divergence** (static instability): cause, **negative total stiffness**, $`k_f \lt 0`$ with $`\lvert k_f\rvert \gt k_s`$; the field pushes the mass away more than the spring pulls it back. Example: inverted pendulum, $`ml^2\ddot{\theta} - mgl\theta = 0`$, $`k_f = -mgl`$. Time history: exponential departure without oscillation.

**Dynamic instability:** cause, **negative total damping**, $`c_f \lt 0`$ with $`\lvert c_f\rvert \gt c_s`$; the field injects energy each cycle. Example: friction with a falling characteristic (A13.4). Time history: oscillation with exponentially growing envelope $`e^{\alpha t}`$, until nonlinearities limit it (limit cycle). Sketch both.

**Key points.**

- [ ] Linearised equation, roots
- [ ] Divergence: $`k_T \lt 0`$, real positive root, monotonic; inverted pendulum
- [ ] Dynamic instability: $`c_T \lt 0`$, complex roots with positive real part, growing oscillation
- [ ] Time-history sketches; nonlinear limit

## A13.4 Explain friction-induced vibration

**At the blackboard.** Mass $`m`$ with spring $`k`$ and damper $`c`$, on a belt moving at $`V`$, normal load $`N = P`$. Friction drags the mass forward: $`T = f_d(V_r)N`$, with relative (sliding) speed $`V_r = V - \dot{x}`$. At low sliding speed the friction coefficient **decreases** with speed: $`f_d = f_{d0} - aV_r`$.
```math
m\ddot{x} + c\dot{x} + kx = \left(f_{d0} - a(V - \dot{x})\right)N\ \Rightarrow\ m\ddot{x} + (c - aN)\dot{x} + kx = (f_{d0} - aV)N .
```
**What to say.** The constant right-hand side only shifts the equilibrium, $`x_e = (f_{d0} - aV)N/k`$. The falling characteristic gives a **negative field damping** $`c_f = -aN`$: when the mass moves forward with the belt, the sliding speed falls, friction **increases** and pushes it further; when it moves back, friction decreases. If $`aN \gt c`$, $`c_T \lt 0`$: **dynamic instability**, growing oscillation, limited by nonlinearity (**stick–slip**: the mass sticks to the belt, then slips back). Only the falling branch gives $`c_f \lt 0`$; on the flat branch the slider is stable. Examples: violin bow, brake squeal, chalk on a blackboard, chatter in machining, squeaking doors. Cures: more damping, a friction material with a flat or rising characteristic, lower normal load.

**Key points.**

- [ ] Model: belt, sliding speed $`V - \dot{x}`$, falling $`f_d`$
- [ ] Equation with $`(c - aN)\dot{x}`$; constant term only shifts equilibrium
- [ ] Condition $`aN \gt c`$ → dynamic instability; physical mechanism
- [ ] Stick–slip limit cycle; examples and cures

## A13.5 When is a force field conservative? What does it imply for stability?

**What to say.** Conservative if its work between two points does not depend on the path, i.e. it is the gradient of a potential: $`F_x = -\partial V/\partial x`$, $`F_y = -\partial V/\partial y`$. By **Schwarz** (mixed derivatives commute):
```math
\frac{\partial F_y}{\partial x} = -\frac{\partial^2V}{\partial x\,\partial y} = \frac{\partial F_x}{\partial y}\ \Rightarrow\ [k_F] = [k_F]^T .
```
Practical test: compute the two cross derivatives; if they differ, the field is not conservative.

**Implication** (undamped, positional field): $`[k_T]`$ symmetric, so in the biquadratic
```math
\lambda^2_{1,2} = -\frac{\tilde{K}_{xx} + \tilde{K}_{yy}}{2} \pm \sqrt{\left(\frac{\tilde{K}_{xx} - \tilde{K}_{yy}}{2}\right)^2 + \tilde{K}_{xy}\tilde{K}_{yx}}
```
the radicand is $`\ge 0`$ and $`\lambda^2`$ is **real**. Two cases:

- $`[k_T]`$ positive definite: $`\lambda = \pm i\omega_1, \pm i\omega_2`$, stable (by Dirichlet: potential energy minimum), with frequencies shifted by the field;
- $`[k_T]`$ not positive definite: one $`\lambda^2 \gt 0`$, a real positive root: **divergence**.

A conservative field can never give **flutter**: it can only change the stiffness, and destabilise by divergence.

**Key points.**

- [ ] Path-independent work, gradient of a potential
- [ ] Schwarz → symmetric $`[k_F]`$; practical test
- [ ] Real $`\lambda^2`$: stable (positive definite, Dirichlet) or divergence
- [ ] Never flutter

## A13.6 What is flutter? Derive the conditions for a 2-dof system. Where does the energy come from?

**At the blackboard.** Undamped, positional field, $`[\tilde{K}] = [m]^{-1}[k_T]`$:
```math
\det\left(\lambda^2[I] + [\tilde{K}]\right) = 0\ \Rightarrow\ \lambda^4 + (\tilde{K}_{xx} + \tilde{K}_{yy})\lambda^2 + \tilde{K}_{xx}\tilde{K}_{yy} - \tilde{K}_{xy}\tilde{K}_{yx} = 0,
```
```math
\lambda^2_{1,2} = -\frac{\tilde{K}_{xx} + \tilde{K}_{yy}}{2} \pm \sqrt{\left(\frac{\tilde{K}_{xx} - \tilde{K}_{yy}}{2}\right)^2 + \tilde{K}_{xy}\tilde{K}_{yx}} .
```
$`\lambda^2`$ is **complex** when the radicand is negative:
```math
\tilde{K}_{xy}\tilde{K}_{yx} \lt 0\quad\text{and}\quad\left(\frac{\tilde{K}_{xx} - \tilde{K}_{yy}}{2}\right)^2 \lt \lvert\tilde{K}_{xy}\tilde{K}_{yx}\rvert .
```
Then $`\lambda^2 = Me^{\pm i\psi}`$, $`\lambda = \pm\sqrt{M}e^{\pm i\psi/2} = \pm a \pm i\omega`$: four roots at the corners of a rectangle in the complex plane, **two with positive real part** → unstable. This is **flutter**. Conditions in words: **non-symmetric** stiffness (non-conservative field) with cross terms of **opposite sign**, strong enough compared with the difference of the diagonal terms (i.e. the two frequencies must be close: frequency coalescence).

**What to say.** Time history: oscillation with growing amplitude; in the $`x`$–$`y`$ plane the mass runs on a growing **elliptical spiral**. **Energy source:** the field is non-conservative, so its work over a **closed orbit** is not zero, and its sign depends on the direction of travel: one mode is travelled in the direction where the field injects energy (grows), the other where it removes it (decays). The energy comes from the external source of the field (the air stream on a wing, the forward motion of the vehicle in L14). Not negative damping: $`[c_F] = 0`$ here. Name from aircraft wings (bending–torsion coupling).

**Key points.**

- [ ] Characteristic equation and biquadratic
- [ ] Conditions: opposite-sign cross terms, larger than half the diagonal difference squared
- [ ] Complex $`\lambda^2`$ → $`\pm a \pm i\omega`$, two roots with $`\mathrm{Re} \gt 0`$ (rectangle sketch)
- [ ] Energy: non-zero work on closed orbits, direction-dependent; external source

## A13.7 Why is Lyapunov inconclusive when the linearised system is only marginally stable?

**Answer.** When some eigenvalues have **zero real part** ($`\pm i\omega`$) and the others negative, the linearised system neither decays nor grows along those modes: a constant-amplitude oscillation. The linearisation neglected the higher-order (nonlinear) terms. When the linear part gives a definite growth or decay, small nonlinear terms cannot change it (for small perturbations); when the linear part is exactly neutral, the **small nonlinear terms decide**: they can make the amplitude slowly grow (unstable) or slowly decay (asymptotically stable). So another method is needed: Lyapunov's second (direct) method with an energy-like function, or for conservative systems **Dirichlet's theorem** (a minimum of the potential energy is a stable equilibrium). Typical case: undamped system with a conservative field and $`[k_T]`$ positive definite.

**Key points.**

- [ ] Zero real part: neutral linear behaviour
- [ ] Neglected nonlinear terms decide the sign of the slow growth or decay
- [ ] Other methods: direct method, Dirichlet

## A13.8 Follow-up: undamped, conservative field, [k_T] positive definite: asymptotically stable?

**Answer.** No, only **stable**. The roots are $`\pm i\omega_1`$, $`\pm i\omega_2`$: the motion after a perturbation is a constant-amplitude oscillation that never decays, because **nothing dissipates energy** (no damping and a conservative field: total energy is constant). Lyapunov's first method is inconclusive for the nonlinear system; **Dirichlet** confirms stability, since the potential energy has a minimum. Asymptotic stability needs some dissipation (positive damping).

**Key points.**

- [ ] Imaginary roots → stable, not asymptotically
- [ ] No dissipation: energy constant
- [ ] Dirichlet for the nonlinear system

## A13.9 Follow-up: is flutter negative damping?

**Answer.** No. In the flutter analysis $`[c_F] = [0]`$: the instability comes from the **non-symmetric stiffness** $`[k_F]`$ (positional, non-conservative field). Each equation alone could be stable; it is the **coupling** of two modes through cross terms of opposite sign that makes the two frequencies merge and one complex pair move to the right half-plane. The energy is exchanged along **closed elliptical orbits**: the field does net work on a closed path. Negative damping instead is a **velocity**-dependent force in phase with the velocity, possible with 1 dof (friction, galloping). Flutter needs **at least 2 dof**.

**Key points.**

- [ ] Non-symmetric stiffness, not velocity-dependent force
- [ ] Coupling of two modes, frequency coalescence
- [ ] Work on closed orbits; needs at least 2 dof (vs 1 dof for negative damping)

## A13.10 Follow-up: how does structural damping change flutter?

**Answer.** Without damping, any non-conservative field satisfying the two conditions makes the system unstable (the roots come in pairs $`\pm\lambda`$, so a complex $`\lambda^2`$ always gives one root with positive real part). Structural damping **shifts all roots to the left**: after coalescence the unstable root starts from a negative real part, so the system becomes unstable only when the field is strong enough to push it across the imaginary axis. So damping gives a **threshold**: flutter only above a critical field intensity, i.e. a **critical speed** (wings, railway wheelsets, bridges). Note: in some cases damping can even lower the threshold (destabilising effect of damping), so it is not always safe to assume it helps.

**Key points.**

- [ ] Undamped: unstable as soon as the conditions hold
- [ ] Damping moves roots left → threshold
- [ ] Critical speed; examples

## Score sheet (L13)

| Question | Score (0–2) |
| --- | --- |
| A13.1 Force field | |
| A13.2 Lyapunov | |
| A13.3 Divergence and dynamic instability | |
| A13.4 Friction-induced vibration | |
| A13.5 Conservative field | |
| A13.6 Flutter | |
| A13.7 Lyapunov inconclusive | |
| A13.8 Only stable, not asymptotically | |
| A13.9 Flutter vs negative damping | |
| A13.10 Damping and flutter threshold | |
| **Total** | **/ 20** |

**Level:** 17–20, ready for a top answer on L13; 12–16, solid, revise the points you missed; below 12, study L13 §13.2–13.7 again (the three instabilities and their causes are the basis of L14).
