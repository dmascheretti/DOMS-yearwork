# A07 — Model answers: oral questions of L07

*Questions: L07, "Likely oral questions" and the follow-ups in its Exam box · Theory: L07 §7.1–7.8*

Use them as in A01: answer first, then compare, tick the key points, score 0–2 per question, and add up at the end. Notation as in L07: transverse displacement $`v(x,t)`$, moment of inertia $`I`$ (the exam texts use $`w`$ and $`J`$).

## A07.1 Derive the bending equation of motion

**Kinematics.** Euler–Bernoulli: sections stay plane and perpendicular to the deformed axis. The section translates by $`v(x)`$ and rotates by $`\vartheta = \partial v/\partial x`$; a point at height $`y`$ moves axially by $`u = -y\,\partial v/\partial x`$.

**Strain, stress, moment.**
```math
\varepsilon_x = \frac{\partial u}{\partial x} = -y\frac{\partial^2v}{\partial x^2},\qquad \sigma_x = -Ey\frac{\partial^2v}{\partial x^2},\qquad N = \int_A\sigma_x\,dA = 0\ \text{(symmetric section)},
```
```math
M = -\int_A\sigma_xy\,dA = EI\frac{\partial^2v}{\partial x^2},\qquad I = \int_Ay^2\,dA .
```

**Element $`dx`$** with $`T`$, $`M`$ on both faces and the inertia force $`-m\,dx\,\ddot{v}`$ (no inertia torque).

- Moment balance about the centre, dropping $`dx^2`$: $`T = \partial M/\partial x = EI\,\partial^3v/\partial x^3`$.
- Vertical balance: $`\partial T/\partial x = -m\,\partial^2v/\partial t^2`$.

Combine:
```math
EI\frac{\partial^4v}{\partial x^4} + m\frac{\partial^2v}{\partial t^2} = 0 .
```
**Comment.** 4th order in space (needs 4 boundary conditions), 2nd in time. Not the wave equation: bending waves are **dispersive** (speed grows with frequency), so only stationary solutions are studied. Signs of $`T`$, $`M`$ depend on the convention in the figure; the final equation does not.

**Key points.**

- [ ] Kinematics: plane sections perpendicular to the axis, $`u = -y\,v'`$
- [ ] $`\varepsilon_x = -y\,v''`$, $`N = 0`$ by symmetry, $`M = EI\,v''`$
- [ ] Element: moment balance → $`T = M'`$; vertical balance with inertia
- [ ] Final equation; 4th order → 4 BCs; dispersive

## A07.2 Euler–Bernoulli assumptions; when are they not valid?

**What to say.** On top of the general ones (small displacements, linear elastic homogeneous isotropic material, constant section, no dissipation, forces at the ends):

- **slender beam**, $`h/L \lesssim 1/10`$, so that:
  - **shear deformation is negligible** (the section stays perpendicular to the deformed axis, $`\gamma_{xy} = 0`$);
  - **rotatory inertia is negligible** (no inertia torque on the element);
- **plane, decoupled bending**: doubly symmetric section, so the two bending planes and torsion are decoupled;
- **no static axial force** (a preload changes the bending stiffness).

**Not valid:** for **thick** (stocky) beams, $`h/L`$ of order 1/10 or more, and for **higher modes** even of slender beams: the half-wavelength $`L/k`$ becomes comparable with $`h`$, so shear and rotatory inertia matter. Then use **Timoshenko** theory (shear deformation and rotatory inertia included), which gives **lower** frequencies than Euler–Bernoulli (EB overestimates the stiffness). Also not valid with non-symmetric sections (coupling with torsion), large displacements, or an axial preload.

**Key points.**

- [ ] Slenderness $`h/L \ll 1`$
- [ ] Shear deformation and rotatory inertia neglected
- [ ] Doubly symmetric section, no axial preload
- [ ] Fails for stocky beams and high modes → Timoshenko (lower frequencies)

## A07.3 Boundary conditions for clamped, free, pinned; geometric vs natural

**At the blackboard.**

| End | Conditions | Type |
| --- | --- | --- |
| clamped | $`v = 0`$, $`v' = 0`$ | two geometric |
| free | $`M = EI\,v'' = 0`$, $`T = EI\,v''' = 0`$ | two natural |
| pinned | $`v = 0`$, $`M = EI\,v'' = 0`$ | one geometric, one natural |

**What to say.** Two conditions per end (4th order). **Geometric** (kinematic) conditions come from the constraint: what the support prevents (displacement, rotation). **Natural** (dynamic) conditions come from the **equilibrium of the end element** where no reaction acts. Derivation for a free end at $`x = 0`$: element $`[0, dx]`$ with $`T(dx)`$, $`M(dx)`$ on the right face and the inertia force:
```math
-m\,dx\,\ddot{v} - T(0) - \frac{\partial T}{\partial x}dx = 0,\qquad M(0) + \frac{\partial M}{\partial x}dx + m\frac{dx^2}{2}\ddot{v} = 0 ;
```
as $`dx \to 0`$: $`T(0) = 0`$, $`M(0) = 0`$. At a clamp you **cannot** write natural conditions: the equilibrium would contain the unknown reaction force and moment. At a pin only the moment equation is free of reactions. Other ends (lumped mass, spring) are handled the same way, adding the extra force to the equilibrium of the end element.

**Key points.**

- [ ] The table, two per end
- [ ] Geometric = from the constraint; natural = equilibrium of the end element
- [ ] Free-end derivation with $`dx \to 0`$
- [ ] Why no natural condition at a clamp (unknown reactions); end mass/spring by extension

## A07.4 Natural frequencies of a pinned–pinned beam (full derivation)

**At the blackboard.** $`v = \alpha(x)\beta(t)`$ gives $`\ddot{\beta}/\beta = -(EI/m)\alpha^{IV}/\alpha = -\omega^2`$. Space equation $`\alpha^{IV} - \gamma^4\alpha = 0`$ with
```math
\gamma^4 = \frac{m\omega^2}{EI},\qquad \lambda_x^4 = \gamma^4\ \Rightarrow\ \lambda_x = \pm i\gamma,\ \pm\gamma,
```
```math
v(x,t) = \left[A\cos\gamma x + B\sin\gamma x + C\cosh\gamma x + D\sinh\gamma x\right]\cos(\omega t + \varphi).
```
Conditions $`v(0) = v''(0) = v(L) = v''(L) = 0`$:

1. $`v(0) = 0`$: $`A + C = 0`$; $`v''(0) = 0`$: $`-A + C = 0`$ → $`A = C = 0`$.
2. $`v(L) = 0`$: $`B\sin\gamma L + D\sinh\gamma L = 0`$; $`v''(L) = 0`$: $`-B\sin\gamma L + D\sinh\gamma L = 0`$.
3. Adding: $`2D\sinh\gamma L = 0`$, $`\gamma L \neq 0`$ → $`D = 0`$.
4. $`B\sin\gamma L = 0`$ with $`B \neq 0`$ (non-trivial):
```math
\sin\gamma L = 0\ \Rightarrow\ \gamma_kL = k\pi\ \Rightarrow\ \omega_k = \left(\frac{k\pi}{L}\right)^2\sqrt{\frac{EI}{m}},\qquad \alpha_k(x) = \sin\frac{k\pi x}{L}.
```

**Comment.** $`\omega_k \propto k^2`$: $`\omega_2 = 4\omega_1`$, $`\omega_3 = 9\omega_1`$. Same shapes as the clamped–clamped bar in axial vibration; mode $`k`$ has $`k - 1`$ internal nodes. Free motion $`v = \sum_kB_k\sin(k\pi x/L)\cos(\omega_kt + \varphi_k)`$. Sketch the first three modes.

**Key points.**

- [ ] Separation, $`\gamma^4 = m\omega^2/EI`$, the four roots and the general solution
- [ ] The four BCs and the elimination $`A = C = D = 0`$
- [ ] Non-trivial → $`\sin\gamma L = 0`$ → $`\omega_k`$ formula
- [ ] $`\omega_k \propto k^2`$, mode shapes and nodes

## A07.5 Cantilever, or beam on several supports: the procedure

**Procedure.**

1. Write the general solution (per span if there are discontinuities).
2. Write the boundary conditions (and the matching conditions between spans) and collect them as $`[H(\gamma)]\underline{X} = \underline{0}`$.
3. Non-trivial solution: $`\det[H(\gamma)] = 0`$, a transcendental equation with infinitely many roots $`\gamma_k`$, solved numerically; $`\omega_k = \gamma_k^2\sqrt{EI/m}`$.
4. $`[H(\gamma_k)]`$ is singular: set one constant (e.g. $`A_k = 1`$) and solve for the others → mode shape $`\alpha_k(x)`$.

**Cantilever** (clamped at 0, free at $`L`$): $`A + C = 0`$, $`B + D = 0`$, $`v''(L) = 0`$, $`v'''(L) = 0`$:
```math
[H(\gamma)] = \begin{bmatrix}1 & 0 & 1 & 0\\ 0 & 1 & 0 & 1\\ -\cos\gamma L & -\sin\gamma L & \cosh\gamma L & \sinh\gamma L\\ \sin\gamma L & -\cos\gamma L & \sinh\gamma L & \cosh\gamma L\end{bmatrix},\qquad \cos\gamma L\cosh\gamma L = -1,
```
with $`\gamma_1L = 1.875`$, $`\gamma_2L = 4.694`$, $`\gamma_3L = 7.855`$, then $`\gamma_kL \simeq (2k - 1)\pi/2`$.

**Beam on three supports** (two spans, pinned ends, pin in between): two solutions $`v_1(x_1)`$, $`v_2(x_2)`$ with the **same** $`\omega`$ and $`\varphi`$ (and $`\gamma_1 \neq \gamma_2`$ if the sections differ): 8 unknowns, 8 conditions:

- ends: $`v_1(0) = 0`$, $`v_1''(0) = 0`$, $`v_2(L_2) = 0`$, $`v_2''(L_2) = 0`$;
- central support: $`v_1(L_1) = 0`$, $`v_2(0) = 0`$;
- continuity of rotation $`v_1'(L_1) = v_2'(0)`$;
- moment equilibrium across the support $`EI_1v_1''(L_1) = EI_2v_2''(0)`$.

Then $`8\times8`$ $`[H]`$ and the same steps.

**Key points.**

- [ ] The 4 steps: general solution, $`[H]\underline{X} = \underline{0}`$, $`\det = 0`$ numerically, mode from the null vector
- [ ] Cantilever conditions, $`[H]`$, $`\cos\gamma L\cosh\gamma L = -1`$, $`\gamma_1L = 1.875`$
- [ ] Systems of beams: one solution per span, common $`\omega`$, matching conditions
- [ ] The 8 conditions at the central support (continuity of $`v'`$ and of $`M`$)

## A07.6 Compare axial and bending frequencies

**What to say.**

| | Axial (clamped–clamped) | Bending (pinned–pinned) |
| --- | --- | --- |
| equation | wave equation, 2nd order in $`x`$ | 4th order in $`x`$, dispersive |
| frequencies | $`\omega_k = (k\pi/L)\sqrt{EA/m}`$ | $`\omega_k = (k\pi/L)^2\sqrt{EI/m}`$ |
| spacing | $`\propto k`$: $`\omega_2 = 2\omega_1`$ | $`\propto k^2`$: $`\omega_2 = 4\omega_1`$ |
| length | $`\propto 1/L`$ | $`\propto 1/L^2`$ |
| section | independent of $`A`$ | depends on $`\sqrt{I/A}`$ |

Ratio of the first frequencies:
```math
\frac{\omega_{1,b}}{\omega_{1,a}} = \frac{\pi}{L}\sqrt{\frac{I}{A}} = \pi\frac{\rho_g}{L},
```
with $`\rho_g = h/\sqrt{12}`$ for a rectangle: for $`h/L = 1/20`$ bending is about 20 times lower. So for slender beams bending modes fall in the low-frequency band and are usually the **critical** ones.

**Key points.**

- [ ] Both formulas
- [ ] $`k`$ vs $`k^2`$, $`1/L`$ vs $`1/L^2`$
- [ ] Ratio $`\pi\rho_g/L`$, bending much lower for slender beams
- [ ] Bending usually critical

## A07.7 Follow-up: why can't you write vertical equilibrium at the intermediate support?

**Answer.** The pin exerts an **unknown reaction force** on the beam. The vertical equilibrium of the element across the support would contain it: $`T_2(0) - T_1(L_1) + R = 0`$, one more unknown, so it adds no information about $`A_1, \dots, D_2`$. The displacement condition replaces it: the pin prevents vertical motion, so $`v_1(L_1) = 0`$ and $`v_2(0) = 0`$ (two geometric conditions). The moment equilibrium **can** be written, because the pin does not transmit moment: $`EI_1v_1''(L_1) = EI_2v_2''(0)`$. (Without a support, e.g. a change of section in free span, we would write continuity of $`v`$ and $`v'`$ and equilibrium of both $`M`$ and $`T`$.) The reaction can be computed afterwards from the jump in $`T`$.

**Key points.**

- [ ] Unknown reaction in the vertical equilibrium
- [ ] Replaced by $`v_1(L_1) = v_2(0) = 0`$
- [ ] Moment equilibrium usable (pin transmits no moment)
- [ ] Without support: continuity of $`v`$, $`v'`$, equilibrium of $`M`$ and $`T`$

## A07.8 Follow-up: why is the procedure for systems of beams impractical?

**Answer.** Every span adds 4 unknowns: $`[H]`$ grows as $`4\times`$ number of spans and must be **written by hand for each new geometry** (new conditions, new matrix). The determinant is a transcendental function of $`\gamma`$, with roots that are hard to find numerically (very large $`\cosh`$, $`\sinh`$ terms, ill-conditioning). In **frames** (beams along different axes) the bending of one beam is coupled with the axial motion of the other at each joint, so axial and bending solutions must be written together. Forced responses with distributed loads are also awkward. This motivates the **Finite Element Method** (L10): standard element matrices, automatic assembly, any geometry.

**Key points.**

- [ ] New $`[H]`$ for each geometry, size $`4\times`$ spans
- [ ] Transcendental determinant, numerical difficulties
- [ ] Frames couple axial and bending
- [ ] → FEM

## A07.9 Follow-up: real roots in λx, is that an instability?

**Answer.** No. The roots $`\lambda_x = \pm\gamma`$ are in **space**, not in time: they give $`\cosh\gamma x`$ and $`\sinh\gamma x`$, functions of the position along a beam of finite length, which are perfectly bounded on $`[0, L]`$. Stability is decided by the **time** equation, $`\ddot{\beta} + \omega^2\beta = 0`$, whose roots $`\pm i\omega`$ are imaginary: harmonic motion, stable. The hyperbolic terms describe the "near-field" deformation close to the supports and decay away from them (for higher modes they matter only near the ends, which is why $`\gamma_kL \to (2k - 1)\pi/2`$).

**Key points.**

- [ ] Space roots, not time roots
- [ ] Bounded on a finite beam
- [ ] Stability from the time equation ($`\pm i\omega`$)
- [ ] Hyperbolic terms: local effect near the ends

## Score sheet (L07)

| Question | Score (0–2) |
| --- | --- |
| A07.1 Equation of motion | |
| A07.2 Euler–Bernoulli assumptions | |
| A07.3 Boundary conditions | |
| A07.4 Pinned–pinned | |
| A07.5 Cantilever / several supports | |
| A07.6 Axial vs bending | |
| A07.7 No vertical equilibrium at the support | |
| A07.8 Systems of beams impractical | |
| A07.9 Real roots in space | |
| **Total** | **/ 18** |

**Level:** 15–18, ready for a top answer on L07; 11–14, solid, revise the points you missed; below 11, study L07 §7.3–7.8 again (bending is Problem 2 of the written exam, so this chapter matters twice).
