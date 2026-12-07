# L07 — Bending vibration of beams

*Handwritten notes pp. 115–135 · Lecture notes Lesson 7*

> **In class (p. 116):** **bending is the second problem of the written exam.**

**In one sentence:** the Euler–Bernoulli beam gives a PDE of 4th order in space; separation of variables gives a combination of $`\cos`$, $`\sin`$, $`\cosh`$, $`\sinh`$; four boundary conditions (two per end) give a homogeneous system $`[H(\gamma)]\underline{X} = \underline{0}`$ whose determinant fixes the natural frequencies.

*Notation:* in class the transverse displacement is $`v(x,t)`$ along $`y`$, with moment of inertia $`I`$ (or $`J`$). The lecture notes use $`w`$ along $`z`$. They are the same thing.

## 7.1 Assumptions (pp. 116–117)

The four assumptions of L06 (linear constitutive law, homogeneous material and constant section, forces at the boundaries, no dissipation), plus for bending:

5. **Slender beam**, $`h/L \ll 1`$ (in practice $`h/L \lesssim 1/10`$): **Euler–Bernoulli theory**:
   - **shear strain negligible** (deformation due to $`T`$ ≪ deformation due to $`M`$);
   - **rotatory inertia negligible** (no inertia torque on the element).
6. **Plane bending, decoupled**: the section has two axes of symmetry, so bending in the two planes and torsion are decoupled. (A weaker condition is enough for the two bending planes, $`y`$ and $`z`$ along the principal axes of the section, but the course takes the doubly symmetric section for simplicity.) Then only the motion in one plane is studied and the other bending displacement is zero.
7. **No static axial force**: a preload changes the bending stiffness (Cheli–Diana §3.3.1; see the Extras below), not treated in the course.

Only **stationary** solutions are studied: propagative bending solutions are harder (4th-order equation, dispersion, see Extras) and, as for axial vibration, less relevant in engineering practice.

For thick beams ($`h/L \sim 1/10`$ or more) one uses Timoshenko theory (shear and rotatory inertia included).

> **In class (pp. 116–117):** cantilever with a tip force $`F`$: $`N = 0`$ (no axial force!), $`T = F`$, $`M = Fx`$. The load can be split into a **shear-force** part and a **bending-moment** part (superposition, linear problem). For a slender beam the shear deformation is negligible, so we study **pure bending**.

## 7.2 Kinematics and stresses of pure bending (pp. 118–120)

**Kinematics (p. 118).** Sections stay plane and **perpendicular to the deformed axis** (shear strain neglected). The section at $`x`$ translates by $`v(x)`$ and rotates by
```math
\vartheta = \frac{\partial v}{\partial x}\quad(\text{small displacements}).
```
A point at height $`y`$ in the section moves by
```math
u = -y\sin\vartheta \simeq -y\frac{\partial v}{\partial x},\qquad v_P = v + y\cos\vartheta - y \simeq v,\qquad w = 0 .
```

**Strains (p. 119).**
```math
\varepsilon_x = \frac{\partial u}{\partial x} = -y\frac{\partial^2v}{\partial x^2},\qquad \varepsilon_y = \varepsilon_z = 0,\qquad \gamma_{xy} = \frac{\partial u}{\partial y} + \frac{\partial v}{\partial x} = -\frac{\partial v}{\partial x} + \frac{\partial v}{\partial x} = 0,\quad \gamma_{yz} = \gamma_{zx} = 0 .
```

> **In class (p. 118):** "shear strain produces distortion, BUT the section is always ⟂ to the axis ⇒ shear strain can be neglected".

**Stress:** $`\sigma_x = E\varepsilon_x = -Ey\frac{\partial^2v}{\partial x^2}`$, linear across the section, zero on the neutral axis.

**Internal forces (p. 120).**
```math
N = \int_A\sigma_x\,dA = -E\frac{\partial^2v}{\partial x^2}\int_Ay\,dA = 0,
```
because the section is symmetric (the area above the neutral axis equals the area below);
```math
T = \int_A\tau_{xy}\,dA = 0\ \text{(in this model)},\qquad M = -\int_A\sigma_xy\,dA = E\frac{\partial^2v}{\partial x^2}\int_Ay^2\,dA = EI\frac{\partial^2v}{\partial x^2}.
```
```math
\boxed{M = EI\frac{\partial^2v}{\partial x^2}},\qquad I = \int_Ay^2\,dA\ [\mathrm{m^4}]\ \text{(area moment of inertia)}.
```
Rectangle $`b\times h`$ bending in the plane of $`h`$: $`I = bh^3/12`$ (and $`hb^3/12`$ in the other plane: the beam is stiffer in the plane of its height). Solid circle: $`I = \pi D^4/64`$. $`EI`$ is the **bending stiffness**.

## 7.3 Equation of motion (pp. 121–122)

Element $`dx`$ with $`T(x)`$, $`M(x)`$ on the left face, $`T(x + dx)`$, $`M(x + dx)`$ on the right, inertia force $`-m\,dx\,\ddot{v}`$ at the centre (no inertia torque: rotatory inertia neglected).

**Moment balance about the centre $`C`$ (p. 121):**
```math
-M(x) - T(x)\frac{dx}{2} - T(x + dx)\frac{dx}{2} + M(x + dx) = 0 .
```
Expanding $`M(x + dx) = M + \frac{\partial M}{\partial x}dx`$, $`T(x + dx) = T + \frac{\partial T}{\partial x}dx`$ and dropping the term in $`dx^2`$:
```math
\frac{\partial M}{\partial x}dx - T\,dx = 0\ \Rightarrow\ \boxed{T = \frac{\partial M}{\partial x} = EI\frac{\partial^3v}{\partial x^3}}
```
**Vertical balance (p. 122):**
```math
T(x) - m\,dx\frac{\partial^2v}{\partial t^2} - T(x + dx) = 0\ \Rightarrow\ \frac{\partial T}{\partial x} = -m\frac{\partial^2v}{\partial t^2}.
```
**Combine:**
```math
\boxed{EI\frac{\partial^4v}{\partial x^4} = -m\frac{\partial^2v}{\partial t^2}}
```
(The signs depend on the convention for $`T`$ and $`M`$ in the figure; the final equation does not.) Unlike axial vibration this is **not** the wave equation: bending waves are dispersive (their speed depends on frequency), which is why only stationary solutions are studied.

## 7.4 Stationary solution (pp. 122–124)

$`v(x,t) = \alpha(x)\beta(t)`$: $`EI\alpha''''\beta = -m\alpha\ddot\beta`$, so
```math
\frac{\ddot\beta}{\beta} = -\frac{EI}{m}\frac{\alpha^{IV}}{\alpha} = -\omega^2 .
```
**Time:** $`\ddot\beta + \omega^2\beta = 0`$ → $`\beta = \beta_0\cos(\omega t + \varphi)`$.
**Space:** $`\alpha^{IV} - \frac{m\omega^2}{EI}\alpha = 0`$. Define
```math
\boxed{\gamma^4 = \frac{m\omega^2}{EI}}\qquad\Rightarrow\qquad\alpha^{IV} - \gamma^4\alpha = 0 .
```
Try $`\alpha = \alpha_0e^{\lambda_xx}`$: $`(\lambda_x^4 - \gamma^4)\alpha_0e^{\lambda_xx} = 0`$, so $`\lambda_x^4 = \gamma^4`$:
```math
\lambda_{1,2} = \pm i\gamma,\qquad \lambda_{3,4} = \pm\gamma .
```

> **In class (p. 123):** real roots $`\pm\gamma`$ are **no problem of stability**: they are in **space**, not in time.

$`\alpha = \alpha_{01}e^{-i\gamma x} + \alpha_{02}e^{i\gamma x} + \alpha_{03}e^{-\gamma x} + \alpha_{04}e^{\gamma x}`$. For a real solution choose (p. 124)
```math
\alpha_{01} = \frac{A + iB}{2},\quad \alpha_{02} = \frac{A - iB}{2}\ \text{(complex conjugates)},\qquad \alpha_{03} = \frac{C - D}{2},\quad \alpha_{04} = \frac{C + D}{2}.
```
With Euler's formula the first pair gives $`A\cos\gamma x + B\sin\gamma x`$; with $`\cosh\gamma x = \frac{e^{\gamma x} + e^{-\gamma x}}{2}`$, $`\sinh\gamma x = \frac{e^{\gamma x} - e^{-\gamma x}}{2}`$ the second pair gives $`C\cosh\gamma x + D\sinh\gamma x`$:
```math
\boxed{v(x,t) = \left[A\cos\gamma x + B\sin\gamma x + C\cosh\gamma x + D\sinh\gamma x\right]\cos(\omega t + \varphi)}
```
($`\beta_0`$ absorbed into $`A, B, C, D`$). Valid for any boundary conditions.

Useful derivatives (common factor $`\cos(\omega t + \varphi)`$ omitted):
```math
v' = \gamma\left[-A\sin\gamma x + B\cos\gamma x + C\sinh\gamma x + D\cosh\gamma x\right],
```
```math
v'' = \gamma^2\left[-A\cos\gamma x - B\sin\gamma x + C\cosh\gamma x + D\sinh\gamma x\right],
```
```math
v''' = \gamma^3\left[A\sin\gamma x - B\cos\gamma x + C\sinh\gamma x + D\cosh\gamma x\right].
```

## 7.5 Boundary conditions (pp. 124–127)

The number of boundary conditions equals the order of the space derivative: **4**, two per end.

| End | Conditions | Type |
| --- | --- | --- |
| Clamped | $`v = 0`$, $`\partial v/\partial x = 0`$ | two **geometric** (constraint) |
| Free | $`M = 0`$ → $`EI\,v'' = 0`$; $`T = 0`$ → $`EI\,v''' = 0`$ | two **natural** (equilibrium) |
| Pinned (hinge) | $`v = 0`$; $`M = 0`$ → $`v'' = 0`$ | one geometric, one natural |

Whether a clamp or pin also blocks the **axial** displacement does not matter here: axial motion is decoupled from bending (lecture notes §4.1). Other end conditions (end mass, end spring, …) are in Cheli–Diana and are treated the same way, writing the equilibrium of the end element including the extra force.

**Derivation of the free-end conditions (pp. 125–126).** Take the end element $`[0, dx]`$ of a beam free at $`x = 0`$: no force on its left face, $`T(dx)`$ and $`M(dx)`$ on its right face, inertia $`-m\,dx\,\ddot{v}`$ at its centre.
```math
\text{vertical: } -m\,dx\,\ddot{v} - T(0 + dx) = 0\ \Rightarrow\ -m\,dx\,\ddot{v} - T(0) - \frac{\partial T}{\partial x}dx = 0,
```
```math
\text{moments about the right face: } M(0 + dx) + m\,dx\,\frac{dx}{2}\ddot{v} = 0\ \Rightarrow\ M(0) + \frac{\partial M}{\partial x}dx + m\frac{dx^2}{2}\ddot{v} = 0 .
```
As $`dx \to 0`$ every term containing $`dx`$ vanishes, leaving $`T(0) = 0`$ and $`M(0) = 0`$, i.e. $`EI\,v'''(0) = 0`$ and $`EI\,v''(0) = 0`$.

> **In class (p. 126–127):** at a clamp you **cannot** write natural conditions: the equilibrium equations would contain the unknown clamp reaction force and moment. At a hinge ("like in the clamp" for $`v`$, p. 127) only the moment equation is usable: $`M(0) = EI\,v''(0) = 0`$.

## 7.6 Pinned–pinned beam (pp. 127–130)

Conditions: $`v(0) = 0`$, $`v''(0) = 0`$, $`v(L) = 0`$, $`v''(L) = 0`$ (for all $`t`$).

1. $`v(0) = 0`$: $`A + C = 0`$.
2. $`v''(0) = 0`$: $`\gamma^2(-A + C) = 0`$. With (1): $`A = C = 0`$.
3. $`v(L) = 0`$: $`B\sin\gamma L + D\sinh\gamma L = 0`$.
4. $`v''(L) = 0`$: $`\gamma^2(-B\sin\gamma L + D\sinh\gamma L) = 0`$.

Adding equations 3 and 4: $`2D\sinh\gamma L = 0`$; $`\sinh`$ is zero only at zero and $`\gamma L \neq 0`$, so $`D = 0`$. Then $`B\sin\gamma L = 0`$; $`B = 0`$ would give $`A = B = C = D = 0`$ (trivial), so
```math
\sin\gamma L = 0\ \Rightarrow\ \gamma_kL = k\pi\ \Rightarrow\ \frac{m\omega^2}{EI} = \left(\frac{k\pi}{L}\right)^4
```
```math
\boxed{\omega_k = \left(\frac{k\pi}{L}\right)^2\sqrt{\frac{EI}{m}}}\qquad \alpha_k(x) = \sin\frac{k\pi x}{L}
```
```math
v_k(x,t) = B_k\sin\frac{k\pi x}{L}\cos(\omega_kt + \varphi_k),\qquad v(x,t) = \sum_{k=1}^{\infty}B_k\sin\frac{k\pi x}{L}\cos(\omega_kt + \varphi_k).
```

> **In class (p. 129):** $`\omega_1 = \frac{\pi^2}{L^2}\sqrt{\frac{EI}{m}}`$, $`\omega_2 = 4\omega_1`$, $`\omega_3 = 9\omega_1`$, $`\omega_4 = 16\omega_1`$. **For bending $`\omega_k \propto k^2`$ → $`\omega_2 = 4\omega_1`$; for axial $`\omega_k \propto k`$ → $`\omega_2 = 2\omega_1`$.** Same mode shapes as the clamped–clamped bar in axial vibration; mode $`k`$ has $`k - 1`$ internal nodes (p. 130).

Bending frequencies grow with $`k^2`$ (spacing increases) and with $`1/L^2`$: for a slender beam they are much **lower** than the axial ones, which is why bending is usually the critical vibration. *Quantitatively (extra):* first bending (pinned–pinned) over first axial (clamped–clamped) is
```math
\frac{\omega_{1,b}}{\omega_{1,a}} = \frac{(\pi/L)^2\sqrt{EI/m}}{(\pi/L)\sqrt{EA/m}} = \frac{\pi}{L}\sqrt{\frac{I}{A}} = \pi\frac{\rho_g}{L},
```
with $`\rho_g = \sqrt{I/A}`$ the radius of gyration of the section ($`h/\sqrt{12}`$ for a rectangle). For $`h/L = 1/20`$: $`\pi/(20\sqrt{12}) \simeq 0.045`$, i.e. bending is about 20 times lower.

## 7.7 General boundary conditions: the cantilever (pp. 130–133)

Clamped at $`x = 0`$, free at $`x = L`$: $`v(0) = 0`$, $`v'(0) = 0`$, $`EI\,v''(L) = 0`$, $`EI\,v'''(L) = 0`$. Substituting:
```math
\begin{cases}A + C = 0\\ B + D = 0\\ -A\cos\gamma L - B\sin\gamma L + C\cosh\gamma L + D\sinh\gamma L = 0\\ A\sin\gamma L - B\cos\gamma L + C\sinh\gamma L + D\cosh\gamma L = 0\end{cases}\quad\Longleftrightarrow\quad[H(\gamma)]\underline{X} = \underline{0},
```
```math
[H(\gamma)] = \begin{bmatrix}1 & 0 & 1 & 0\\ 0 & 1 & 0 & 1\\ -\cos\gamma L & -\sin\gamma L & \cosh\gamma L & \sinh\gamma L\\ \sin\gamma L & -\cos\gamma L & \sinh\gamma L & \cosh\gamma L\end{bmatrix},\qquad \underline{X} = \{A, B, C, D\}^T .
```
The right-hand side is zero (homogeneous) and $`[H]`$ depends on $`\gamma`$. Non-trivial solutions:
```math
\det[H(\gamma)] = 0 .
```
*Frequency equation (worked out):* with $`C = -A`$, $`D = -B`$ the last two rows become $`-A(\cos + \cosh) - B(\sin + \sinh) = 0`$ and $`A(\sin - \sinh) - B(\cos + \cosh) = 0`$; the determinant is $`(\cos + \cosh)^2 + (\sin + \sinh)(\sin - \sinh) = 2 + 2\cos\gamma L\cosh\gamma L`$:
```math
\boxed{\cos\gamma L\,\cosh\gamma L = -1}
```
```math
\gamma_1L = 1.875,\ \gamma_2L = 4.694,\ \gamma_3L = 7.855,\ \gamma_kL \simeq \frac{(2k - 1)\pi}{2}\ (k \geq 3),
```
```math
\omega_k = \gamma_k^2\sqrt{\frac{EI}{m}}.
```

**The general procedure (p. 132):**

1. Write the general solution and the boundary conditions.
2. Collect them as $`[H(\gamma)]\underline{X} = \underline{0}`$.
3. Non-trivial solution: $`\det[H(\gamma)] = 0`$, a transcendental equation with infinitely many roots $`\gamma_k`$ (numerical solution); $`\omega_k`$ from $`\gamma_k^4 = m\omega_k^2/EI`$.
4. $`[H(\gamma_k)]`$ is singular: set $`A_k = 1`$ and solve for $`B_k, C_k, D_k`$.
5. $`\alpha_k(x)`$ is the mode of vibration associated with $`\omega_k`$.

The pinned–pinned case is the same procedure, except that $`\det[H] = 0`$ reduces to $`\sin\gamma L = 0`$, solvable by hand.

## 7.8 Systems of beams (pp. 133–135)

Why it matters (lecture notes §4.3): real beams have **discontinuities** along the axis (changes of section, intermediate constraints, concentrated masses or springs). Examples: the shaft line of a steam turbine + generator (HP, IP, LP stages and generator) resting on several bearings, modelled in first approximation as pins; a railway or road viaduct as a continuous beam on several piers. Each span between two discontinuities is a separate beam, and the spans are connected by **matching conditions**.

**Beam on three supports** (continuous over a central pin, or two spans with different sections). The assumptions of 7.4 hold on each span separately, so write one solution per span, with coordinates $`x_1 \in [0, L_1]`$, $`x_2 \in [0, L_2]`$:
```math
v_1 = \left[A_1\cos\gamma_1x_1 + B_1\sin\gamma_1x_1 + C_1\cosh\gamma_1x_1 + D_1\sinh\gamma_1x_1\right]\cos(\omega t + \varphi),
```
```math
v_2 = \left[A_2\cos\gamma_2x_2 + B_2\sin\gamma_2x_2 + C_2\cosh\gamma_2x_2 + D_2\sinh\gamma_2x_2\right]\cos(\omega t + \varphi).
```
The time part is the **same** ($`\omega`$, $`\varphi`$): the two spans move together.

> **In class (p. 134):** $`\gamma`$ is the same in the two spans only if $`m`$ and $`EI`$ are the same; with different sections, $`\gamma_1^4 = m_1\omega^2/EI_1 \neq \gamma_2^4 = m_2\omega^2/EI_2`$, but $`\omega`$ is still common. A concentrated force in the middle of a beam is handled the same way: split the beam at the load point.

8 unknowns, 8 conditions (p. 134):

- (1) $`v_1(0) = 0`$, (2) $`EI_1v_1''(0) = 0`$ (pinned at A);
- (3) $`v_2(L_2) = 0`$, (4) $`EI_2v_2''(L_2) = 0`$ (pinned at B);
- (5) $`v_1(L_1) = 0`$, (6) $`v_2(0) = 0`$ (central support);
- (7) $`v_1'(L_1) = v_2'(0)`$ (continuity of rotation);
- (8) $`EI_1v_1''(L_1) = EI_2v_2''(0)`$ (moment equilibrium of the element across the support).

The **vertical** equilibrium at the support cannot be used: it contains the unknown pin reaction. Then $`[H(\gamma)]`$ is $`8\times8`$ and the procedure is the same.

**Frames** (beams not on a common axis, p. 155): bending of one beam is coupled with axial motion of the others, and every new geometry needs a new $`[H]`$. This motivates the **Finite Element Method** (L10).

## Extras for a top-grade answer

- **Axial preload:** a tensile force $`N_0`$ adds $`-N_0v''`$ to the equation and **raises** the bending frequencies; compression lowers them, down to zero at the buckling load. It is the continuous analogue of the second-order (geometric) stiffness of L01.
- **Dispersion:** a harmonic bending wave $`e^{i(\omega t - \gamma x)}`$ travels at $`c = \omega/\gamma = \sqrt{\omega}\,(EI/m)^{1/4}`$, which grows with frequency, so a pulse changes shape while travelling.
- **Order of magnitude check:** for a steel IPE300 pinned–pinned beam of 6 m ($`EI = 1.72\cdot10^7`$ N m², $`m = 42`$ kg/m), $`\omega_1 = (\pi/6)^2\sqrt{1.72\cdot10^7/42} \simeq 175`$ rad/s, $`f_1 \simeq 28`$ Hz.

## On your blackboard (L07)

- [ ] Euler–Bernoulli assumptions and when they fail
- [ ] Kinematics $`u = -y\,v'`$, $`\varepsilon_x = -y\,v''`$, $`M = EI\,v''`$, $`I`$ for rectangle and circle
- [ ] Element with $`T`$, $`M`$; the two balances; $`T = M'`$; $`EI\,v'''' = -m\ddot{v}`$
- [ ] $`\gamma^4 = m\omega^2/EI`$; roots $`\pm i\gamma`$, $`\pm\gamma`$; the $`\cos/\sin/\cosh/\sinh`$ solution
- [ ] Table of boundary conditions, with the free-end derivation
- [ ] Pinned–pinned in full; $`\omega_k \propto k^2`$ vs axial $`\propto k`$
- [ ] Cantilever $`[H(\gamma)]`$, $`\cos\gamma L\cosh\gamma L = -1`$, $`\gamma_1L = 1.875`$
- [ ] Beam on three supports: 8 unknowns and the 8 conditions

## Likely oral questions (L07)

> **Model answers:** chapter **A07** at the end of the notes (`notes/A07_oral_answers_L07.md`), with a checklist of key points and a score sheet. Answer first, then compare.

1. **Derive the bending equation of motion.**
2. **Euler–Bernoulli assumptions; when are they not valid?**
3. **Boundary conditions for clamped, free, pinned; geometric vs natural.**
4. **Natural frequencies of a pinned–pinned beam** (full derivation).
5. **Cantilever, or beam on several supports: the procedure.**
6. **Compare axial and bending frequencies.**

> **Exam:** "why can't you write vertical equilibrium at the intermediate support?" (unknown reaction); "why is the procedure for systems of beams impractical?" (new $`[H]`$ for every geometry, coupling in frames → FEM); "real roots in $`\lambda_x`$: instability?" (no, they are in space, not in time).
