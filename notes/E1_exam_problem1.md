# E1 — Written exam, Problem 1: lumped-parameter systems

*Exam toolkit · Training lectures Ex2–Ex9 and Ex_additional · Past tests 2022–2026 · MATLAB: `exam_templates/P1_example_*.m`*

**In one sentence:** every Problem 1 is the same recipe: coordinates and kinematics, $`[m]`$, $`[c]`$, $`[k]`$ from Jacobians and Hessians at equilibrium, `eig`, an FRF loop, then one constraint force by dynamic equilibrium and one static question.

This chapter collects what the exercise sessions add to L01–L02: inputs given as **imposed displacements**, **constraint and contact forces**, **loss of contact** and **preloads**. The statistics of the past tests are in the chapter *Written exam: what is asked*; the method below follows the official solutions (handwritten equations + MATLAB scripts).

*Notation:* as in L01, $`\underline{x}`$ are the independent coordinates (the exam scripts call them `q`), $`[\lambda]`$ are Jacobians at equilibrium, $`\Delta l_e`$ is the static elongation (preload) of a spring, $`\Delta l`$ its increment. In MATLAB the Jacobian $`[\lambda_m]`$ is `Lm`, $`[\lambda_k]`$ is `Lk`, and so on.

## E1.1 The five points

| Point | Asked | Method | Delivered |
| --- | --- | --- | --- |
| 1 | linearised equations of motion | kinematics → $`T, D, V, \delta W`$ → matrices (E1.3) | paper |
| 2 | natural frequencies and modes, undamped | `eig(M\K)` (E1.5) | paper (values) + script |
| 3 | FRF of a displacement and of a spring–damper force | complex loop over $`\Omega`$ (E1.6) | script + 2 `.fig` |
| 4 | FRF of a constraint or contact force | dynamic equilibrium, or partition (E1.7) | script + 1–2 `.fig` |
| 5 | static question: preloads, loss of contact | $`\partial V/\partial\underline{x} = \underline{0}`$, or $`N_{st}`$ vs $`N_{dyn}`$ (E1.8) | paper + script |

Order of work: do point 1 completely on paper, then type the matrices into the template and **run the self-check** (E1.4): it tells you at once if a Jacobian or a Hessian is wrong, before you spend time on the FRFs.

## E1.2 Step 0: degrees of freedom, coordinates, kinematics

**Count the dof.** $`n = 3\times(\text{rigid bodies}) - (\text{constraint equations})`$. Each constraint removes:

| Constraint | Removes |
| --- | --- |
| hinge (to ground or between bodies) | 2 |
| slider or cart on a guide | 2 |
| welded joint | 3 |
| disk rolling **without sliding** | 2 (no penetration + no slip) |
| massless bar between two hinges | 1 (fixed distance) |
| imposed motion $`y_0 e^{i\Omega t}`$ of a constraint | 1 (the coordinate is known) |

**Choose the coordinates** among the angles and displacements marked in the figure: the equilibrium values ($`\theta_e`$, $`\psi_e`$, …) are given for exactly those, so use them.

**Write the nonlinear positions** of every centre of mass and every spring end as functions of the coordinates. With origin at a fixed point and $`y`$ up. Then differentiate: the first derivatives at equilibrium are the Jacobians; the second derivatives are needed only for the **heights** of the masses and the **lengths** of the springs (E1.3).

**Rolling without sliding.** The contact point has zero velocity (fixed guide) or the velocity of the guide (moving guide). For a disk of radius $`r`$:

| Guide | Centre C moves on | Absolute rotation of the disk |
| --- | --- | --- |
| flat ground | straight line, $`x_C`$ | $`\varphi = x_C/r`$ |
| **outside** a circle of radius $`R_G`$ (on it or under it) | circle of radius $`R = R_G + r`$, angle $`\psi`$ | $`\varphi = \frac{R_G + r}{r}\psi`$, **same** sense as $`\psi`$ |
| **inside** a circle of radius $`R_G`$ | circle of radius $`R = R_G - r`$ | $`\varphi = \frac{R_G - r}{r}\psi`$, **opposite** sense to $`\psi`$ |
| a moving bar | — | contact point of the disk has the velocity of the bar's point |

Proof for the circle, outside: $`\underline{v}_P = \underline{v}_C + \underline{\omega}\times\overrightarrow{CP} = R\dot\psi\,\underline{e}_t - r\omega\,\underline{e}_t = \underline{0}`$, so $`\omega = (R/r)\dot\psi`$. The official solutions call $`\eta = R/r`$ the transmission ratio.

> **Exam:** the official handwritten solution always starts with: number of dof, chosen coordinates, rolling relation ($`\varphi = \eta\psi`$), nonlinear position of every mass and spring end. Write these four things even if you are short of time.

## E1.3 Point 1: energies and matrices

Write the four functions, exactly as in L01:
```math
T = \tfrac12\sum_i\left(m_i v_{Gi}^2 + J_i\omega_i^2\right),\qquad D = \tfrac12\sum_j c_j\,\dot{\Delta l}_j^2,
```
```math
V = \sum_j\tfrac12 k_j\left(\Delta l_{je} + \Delta l_j\right)^2 + \sum_i m_i g\,y_{Gi},\qquad \delta W = \sum F\,\delta s_F .
```
Then the matrix recipe of L01 §1.7:
```math
[m] = [\lambda_m]^T[m_{ph}][\lambda_m],\qquad [c] = [\lambda_c]^T[c_{ph}][\lambda_c],\qquad [k] = [\lambda_k]^T[k_{ph}][\lambda_k] + [k_g] + [k_{el,II}] .
```

- $`[m_{ph}] = \mathrm{diag}(m_1, m_1, J_1, m_2, m_2, J_2, \dots)`$ for the physical coordinates $`(x_{G1}, y_{G1}, \theta_1, \dots)`$; $`[\lambda_m]`$ has one row per physical coordinate and one column per free coordinate.
- $`[\lambda_k]`$, $`[\lambda_c]`$: one row per spring (damper), the derivative of its elongation. Usually $`[\lambda_c] = [\lambda_k]`$ (spring–damper pairs).
- **Gravity:** $`[k_g] = \sum_i m_i g\,\frac{\partial^2 y_{Gi}}{\partial\underline{x}^2}`$, the Hessian of the heights.
- **Preload:** $`[k_{el,II}] = \sum_j k_j\Delta l_{je}\,\frac{\partial^2\Delta l_j}{\partial\underline{x}^2}`$, the Hessian of the elongations.

Why: expand $`V`$ to second order around equilibrium. For one spring, $`\Delta l \simeq [\lambda_k]\underline{x} + \tfrac12\underline{x}^T[\nu]\underline{x}`$, so
```math
\tfrac12 k\left(\Delta l_e + \Delta l\right)^2 \simeq \text{const} + k\Delta l_e[\lambda_k]\underline{x} + \tfrac12\underline{x}^T\left(k[\lambda_k]^T[\lambda_k] + k\Delta l_e[\nu]\right)\underline{x} .
```
The linear terms of all springs and weights add up to zero (equilibrium); the quadratic ones give $`[k]`$. The Hessians are diagonal when every position depends on one coordinate only; otherwise compute the mixed derivatives too.

**Spring between two moving points.** For small motion, the elongation is the relative displacement projected on the spring axis at equilibrium (first order). The second order part needs the exact length $`\ell = \lvert\overrightarrow{AB}\rvert`$: avoid it if the spring stays horizontal or vertical (then $`\Delta l`$ is a coordinate difference).

**A spring of constant length** (e.g. between the centre of a circular guide and the centre of the disk rolling on it) has $`[\lambda_k] = 0`$ and $`[\nu] = 0`$: no stiffness. Its preload still matters: it is in the **contact force** (E1.9).

**Generalised forces** (the right-hand side):

| Input | Generalised force |
| --- | --- |
| force $`F_0`$ at point P, direction $`\underline{e}`$ | $`\underline{Q} = [\lambda_F]^T F_0`$, $`[\lambda_F]`$ = Jacobian of the displacement of P along $`\underline{e}`$ |
| torque $`C_0`$ on a body of rotation $`\beta`$ | $`\underline{Q} = [\lambda_\beta]^T C_0`$ |
| **end of a spring–damper moved by** $`y_0`$ (simplified approach) | $`\Delta l = [\lambda_k]\underline{x} + \lambda_0 y_0`$ ⇒ $`\underline{Q} = -[\lambda_k]^T(k + i\Omega c)\lambda_0 y_0`$ |
| **constraint moved by** $`y_0`$ (hinge, cart, slider) | general approach: extra coordinate, partition (E1.4) |

In the common case $`\Delta l = (\text{point}) - y_0`$, $`\lambda_0 = -1`$ and $`\underline{Q} = [\lambda_k]^T(k + i\Omega c)\,y_0`$: the moving end pushes the system through the spring and the damper.

## E1.4 Imposed motion of a constraint: the general approach

When the moving constraint **carries bodies** (a hinge O that drags a bar, a cart that carries a pendulum), the moving end is not just a spring end: the bodies are accelerated by the constraint. Keep the constraint displacement $`X`$ as an extra coordinate, build all matrices with it, and partition into free ($`F`$) and constrained ($`C`$) coordinates:
```math
\begin{bmatrix}[D_{FF}] & [D_{FC}]\\ [D_{CF}] & D_{CC}\end{bmatrix}\begin{Bmatrix}\underline{x}_F\\ X\end{Bmatrix} = \begin{Bmatrix}\underline{0}\\ R\end{Bmatrix},\qquad [D] = -\Omega^2[m] + i\Omega[c] + [k] .
```

- First row: $`\underline{x}_F = -[D_{FF}]^{-1}[D_{FC}]\,y_0`$. The right-hand side contains $`-(-\Omega^2[m_{FC}] + i\Omega[c_{FC}] + [k_{FC}])y_0`$: inertia, damping and stiffness coupling with the moving constraint.
- Second row: $`R = [D_{CF}]\underline{x}_F + D_{CC}\,y_0`$ is the **force the constraint must apply** along $`X`$ to impose the motion (Lagrange's equation of $`X`$, with the reaction as its generalised force). This gives point 4 for free when the asked reaction is along the imposed motion.
- Natural frequencies (point 2): $`\mathrm{eig}([m_{FF}]^{-1}[k_{FF}])`$, i.e. with the constraint **fixed**.

If the constraint only moves a spring–damper end, $`[m_{FC}] = 0`$ and the general approach gives exactly the simplified one.

**Self-check of point 1 in MATLAB.** The templates write the nonlinear positions as an anonymous function `pos(q)` and the elongations as `dl(q)`, and compare:
```matlab
Lm_num = numjac(pos, qe);                       % must equal Lm
K_num  = Lk_num'*kph*Lk_num + numhess(dl, qe, k.*dLe) + numhess(pos, qe, wg);   % must equal K
```
with `wg = g*[0 m1 0 0 m2 0 ...]'` (weights on the $`y`$ rows). Errors of order $`10^{-10}`$ mean the matrices are right. The same two functions also check the statics: $`\partial V/\partial\underline{x} = [\lambda_k]^T(k\,\Delta l_e) + [\lambda_m]^T\underline{w}_g`$ must be zero.

## E1.5 Point 2: natural frequencies and modes

```matlab
[V, D] = eig(M \ K);   [lambda, order] = sort(diag(D));   V = V(:, order);
fn = sqrt(lambda)/(2*pi);
```

- `eig` does **not** sort: sort before reading the values.
- Scale each mode (largest component = 1) before copying it on paper; say which component is which coordinate.
- With the general approach use $`[m_{FF}]`$, $`[k_{FF}]`$.
- Comment the modes in one line: which coordinate dominates, in phase or in opposition.

## E1.6 Point 3: FRF and outputs

```matlab
for n = 1:length(f)
    W = 2*pi*f(n);
    Dyn = -W^2*M + 1i*W*C + K;
    q = Dyn \ Q;          % Q from E1.3 (or the partition of E1.4)
    ...outputs...
end
```
Outputs are linear combinations of the complex amplitudes:

| Output | Formula |
| --- | --- |
| displacement of a point (e.g. $`y_{G2}`$) | its row of $`[\lambda_m]`$ times $`\underline{x}`$, **plus** $`y_0`$ if the point is carried by the moving constraint |
| acceleration | $`-\Omega^2`$ × displacement |
| force in a spring–damper | $`(k + i\Omega c)\,\Delta l`$, with $`\Delta l = [\lambda_k]_j\underline{x} + \lambda_0 y_0`$: **include $`y_0`$ for the spring with the moving end** |
| elastic force only | $`k\,\Delta l`$ |

Use a unit input ($`y_0 = 1`$, $`F_0 = 1`$): each output is then directly the FRF, with units such as m/m, N/m, rad/N. Plot modulus and phase (`plot_frf`). Check the curves: peaks at the natural frequencies of point 2; at $`\Omega \to 0`$ the static response (for an imposed displacement of a constraint: the system follows rigidly).

## E1.7 Point 4: constraint and contact forces

Reactions do no work in a virtual displacement compatible with the constraints, so they never appear in Lagrange's equations. To compute one, use one of:

**(a) Dynamic equilibrium (D'Alembert), the usual way.** Cut the body (or group of bodies) that carries the constraint; draw all forces: the unknown reaction, springs and dampers $`(k + i\Omega c)\Delta l`$, inertia forces $`-m\,\underline{a}_G`$ and torques $`-J\ddot\theta`$ (with $`\underline{a}_G = -\Omega^2\cdot`$ displacement). Write the equation that contains the wanted unknown and **no other unknown**:

- moments about the point where the other unknown forces pass;
- force balance in the direction perpendicular to the unwanted forces;
- or a larger subsystem whose internal forces cancel (e.g. disk + bar + body: the hinge force between them disappears).

Only the **dynamic** parts appear in the FRF; the static parts (weights, preloads) balance the static reaction.

**(b) Partition** (E1.4): $`R = [D_{CF}]\underline{x}_F + D_{CC}y_0`$, valid for the reaction **along** the imposed motion. The other component (e.g. the vertical force of a hinge moved horizontally) still needs (a).

**(c) Release the constraint**: add the coordinate the constraint blocks (e.g. the normal displacement of the disk) and treat it as an imposed coordinate equal to zero, then apply (b). Exact, but longer than (a): use it only as a check.

**Disk rolling without sliding** (10 of 21 tests). Normal force $`N`$ along the line of centres, tangential force $`T`$ at the contact point.

- $`T`$: **moments about the disk centre C.** If every other force on the disk acts at C (weight, hinge, springs attached at C), only $`T`$ has a moment: $`J\ddot\varphi = \pm T r`$.
- $`N`$: a force balance in a direction that avoids the other unknowns: often the vertical equilibrium of the whole moving system (no horizontal spring, no internal hinge forces).
- Static part: $`T_{st} = 0`$ when nothing applies a moment to the disk at rest; $`N_{st}`$ from the static force balance.

## E1.8 Point 5: statics

**Preloads for a new equilibrium** (13 of 21 tests). At equilibrium $`\partial V/\partial\underline{x} = \underline{0}`$:
```math
\sum_j k_j\Delta l_{je}\frac{\partial\Delta l_j}{\partial\underline{x}} + \sum_i m_i g\frac{\partial y_{Gi}}{\partial\underline{x}} = \underline{0}\qquad\Longleftrightarrow\qquad [\lambda_k]^T\underline{F}_e = -[\lambda_m]^T\underline{w}_g ,
```
with $`\underline{F}_e = \{k_j\Delta l_{je}\}`$. These are $`n`$ **linear** equations in the static spring forces: with $`n`$ unknown preloads, solve; with fewer unknowns, the others are data. Use the Jacobians of the **new** equilibrium position (if the angles change) and the **new** masses. In MATLAB:
```matlab
Fe  = -(Lk(:, free)') \ (Lm(:, free)' * wg_new);    dLe = Fe ./ k;
```
The free-body way (moment balance of each body about its hinge) gives the same equations, and it is what the official handwritten solutions do: do it on paper, and use the matrix form as a check.

**Loss of contact** (6 tests). The normal force is $`N(t) = N_{st} + \Re\{N_{dyn}e^{i\Omega t}\}`$, with $`N_{dyn} = G_N(\Omega)\,y_0`$. Contact holds while $`N(t) \ge 0`$ for all $`t`$, i.e. $`\lvert G_N(\Omega)\rvert y_0 \le N_{st}`$. Over the frequency range of the text the worst case is the peak:
```math
y_{0,max} = \frac{N_{st}}{\max_\Omega\lvert G_N(\Omega)\rvert} .
```
If the text gives one frequency, use $`\lvert G_N\rvert`$ at that frequency. For a cart on the ground or a body resting on a support, the same reasoning applies to its vertical reaction.

**Static reactions** (2 tests): free-body static equilibrium with weights and preloads only.

## E1.9 Worked example 1: test of 12 January 2026 (simplified approach, contact forces)

*Template: `exam_templates/P1_example_jan2026.m`.*

**System.** A disk ($`m_1, J_1, r`$) rolls without sliding **under** a fixed circular guide of radius $`R_G`$, centre O. A spring $`k_1`$ joins O and the disk centre C. A massless bar of length $`2L`$, hinged at C, carries a body ($`M_2, J_2`$) with centre $`G_2`$ at $`2L + a`$ from C. A vertical spring–damper ($`k_2, c_2`$) under the middle A of the bar has its lower end moved by $`y_0e^{i\Omega t}`$. A horizontal spring–damper ($`k_3, c_3`$) joins a wall on the left to C.

**Step 0.** Bodies: disk, body $`M_2`$ (bar massless). $`6 - 2\,(\text{rolling}) - 2\,(\text{hinge C}) = 2`$ dof: $`\psi`$ (angle of OC from the downward vertical) and $`\theta`$ (bar from the horizontal). C moves on a circle of radius $`R = R_G + r`$; the disk rolls on the outside of the guide: $`\varphi = \eta\psi`$, $`\eta = R/r`$.

**Kinematics** (origin O, $`y`$ up):
```math
x_C = R\sin\psi,\quad y_C = -R\cos\psi,\quad x_{G2} = x_C + (2L + a)\cos\theta,\quad y_{G2} = y_C + (2L + a)\sin\theta,
```
```math
\Delta l_2 = y_A - y_0 = -R\cos\psi + L\sin\theta - y_0\ (+\text{const}),\qquad \Delta l_3 = x_C = R\sin\psi\ (+\text{const}) .
```
$`k_1`$ has constant length $`R`$: no stiffness.

**Matrices** ($`\underline{x} = \{\psi, \theta\}^T`$, physical coordinates $`x_C, y_C, \varphi, x_{G2}, y_{G2}, \theta`$):
```math
[\lambda_m] = \begin{bmatrix} R\cos\psi_e & 0\\ R\sin\psi_e & 0\\ \eta & 0\\ R\cos\psi_e & -(2L+a)\sin\theta_e\\ R\sin\psi_e & (2L+a)\cos\theta_e\\ 0 & 1\end{bmatrix},\qquad [\lambda_k] = [\lambda_c] = \begin{bmatrix} R\sin\psi_e & L\cos\theta_e\\ R\cos\psi_e & 0\end{bmatrix},
```
```math
[k_g] = \begin{bmatrix}(m_1 + M_2)gR\cos\psi_e & 0\\ 0 & -M_2g(2L+a)\sin\theta_e\end{bmatrix},
```
```math
[k_{el,II}] = \begin{bmatrix}k_2\Delta l_{2e}R\cos\psi_e - k_3\Delta l_{3e}R\sin\psi_e & 0\\ 0 & -k_2\Delta l_{2e}L\sin\theta_e\end{bmatrix} .
```
Input: $`\underline{Q} = [\lambda_k]_1^T(k_2 + i\Omega c_2)y_0`$ (first row of $`[\lambda_k]`$, i.e. the Jacobian of $`y_A`$).

**Numbers.**
```math
[m] = \begin{bmatrix}209.14 & -4.416\\ -4.416 & 5.523\end{bmatrix},\quad [c] = \begin{bmatrix}31.69 & 1.093\\ 1.093 & 0.5625\end{bmatrix},\quad [k] = \begin{bmatrix}119\,846 & 728.5\\ 728.5 & 375.0\end{bmatrix}
```
(units kg m², N m s, N m). Note that in $`k_{22}`$ the gravity term ($`-25.75`$) and the preload term ($`+25.75`$) cancel: $`k_2`$ carries the weight of $`M_2`$. Compute both anyway.

- **Point 2:** $`f_1 = 1.2942`$ Hz, mode $`\{-0.0096,\ 1\}`$ (bar oscillating, disk almost still); $`f_2 = 3.8708`$ Hz, mode $`\{0.866,\ 1\}`$ (disk and bar together).
- **Point 3:** $`\max\lvert y_{G2}/y_0\rvert = 152.3`$ at 1.29 Hz; $`\max\lvert F_3/y_0\rvert = 1.188\times10^5`$ N/m at 3.87 Hz.
- **Point 4.** Moments about C on the disk (all other forces act at C): $`J_1\ddot\varphi = -T r`$. Vertical equilibrium of disk + bar + $`M_2`$ (the hinge force at C is internal, $`k_3`$ is horizontal, $`k_1`$ has no dynamic force):
```math
-N\cos\psi_e + T\sin\psi_e - F_2 = m_1\ddot y_C + M_2\ddot y_{G2}
```
```math
\Rightarrow\quad N_{dyn} = \frac{T\sin\psi_e - F_2 - m_1\ddot y_C - M_2\ddot y_{G2}}{\cos\psi_e} ,
```
  with $`N`$ the force of the guide on the disk, directed from O to C. Peak $`\lvert N_{dyn}/y_0\rvert = 97\,262`$ N/m at 1.29 Hz.
- **Point 5.** Statics: $`T_{st} = 0`$; moments of the bar about C give $`F_{2e} = -M_2g(2L + a)/L`$; vertical equilibrium gives
```math
N_{st} = \frac{k_1\Delta l_{1e}\cos\psi_e - F_{2e} - (m_1 + M_2)g}{\cos\psi_e} = 1954.3\ \mathrm{N},\qquad y_{0,max} = \frac{1954.3}{97\,262} = 0.0201\ \mathrm{m} .
```

> **Data check:** with the given $`\Delta l_{3e} = -3.3`$ mm the static equation of $`\psi`$ is not satisfied (residual $`-87`$ N m); equilibrium needs $`\Delta l_{3e} = -0.99`$ mm. The official solution uses the data as given, and the effect on the frequencies is below 0.01 %. In the exam: **use the data of the text**, and mention a discrepancy in one line if you notice it.

## E1.10 Worked example 2: test of 10 November 2025 (general approach, hinge reactions, preloads)

*Template: `exam_templates/P1_example_nov2025.m`.*

**System.** Bar OA ($`m_1, J_1`$, length $`2L_1`$) hinged in O; bar AB ($`m_2, J_2`$, length $`2L_2`$) welded to OA in A at a relative angle $`\alpha`$; vertical spring–damper ($`k_1, c_1`$) from B to the ceiling; bar AC ($`m_3, J_3`$, length $`2L_3`$) hinged in A, hanging; horizontal spring–damper ($`k_2, c_2`$) from C to a wall on the right. The hinge O moves horizontally: $`X = y_0e^{i\Omega t}`$.

**Step 0.** 2 free dof, $`\theta`$ (OA from the horizontal) and $`\varphi`$ (AC from the downward vertical), plus the imposed $`X`$: $`\underline{x} = \{\theta, \varphi, X\}^T`$. The hinge O carries all three bodies, so $`[m_{FC}] \ne 0`$: general approach.

**Kinematics:**
```math
x_{G1} = X + L_1\cos\theta,\qquad y_{G1} = L_1\sin\theta,
```
```math
x_{G2} = X + 2L_1\cos\theta + L_2\cos(\theta + \alpha),\qquad y_{G2} = 2L_1\sin\theta + L_2\sin(\theta + \alpha),
```
```math
x_{G3} = X + 2L_1\cos\theta + L_3\sin\varphi,\qquad y_{G3} = 2L_1\sin\theta - L_3\cos\varphi,
```
```math
\Delta l_1 = -y_B,\qquad \Delta l_2 = -x_C ,
```
with $`y_B = 2L_1\sin\theta + 2L_2\sin(\theta + \alpha)`$ and $`x_C = X + 2L_1\cos\theta + 2L_3\sin\varphi`$ (each spring is stretched when its end moves away from its anchor).

**Numbers** (free block and coupling):
```math
[m_{FF}] = \begin{bmatrix}22.23 & 0.75\\ 0.75 & 0.60\end{bmatrix},\qquad [k_{FF}] = \begin{bmatrix}8498.0 & -329.4\\ -329.4 & 560.8\end{bmatrix},
```
```math
[m_{FC}] = \begin{Bmatrix}-5.800\\ 1.061\end{Bmatrix},\qquad [k_{FC}] = \begin{Bmatrix}-776.5\\ 1272.8\end{Bmatrix} .
```

- **Point 2:** $`f_1 = 2.9319`$ Hz, mode $`\{0.612,\ 1\}`$; $`f_2 = 5.2167`$ Hz, mode $`\{-0.074,\ 1\}`$ (mostly the hanging bar AC).
- **Point 3:** $`\max\lvert y_{G2}/y_0\rvert = 21.6`$ at 2.93 Hz; $`\max\lvert F_2/y_0\rvert = 21\,444`$ N/m at 2.93 Hz.
- **Point 4.** Horizontal force at O from the partition, $`H = [D_{CF}]\underline{x}_F + D_{CC}y_0`$; the same from the horizontal equilibrium of all bodies, $`H = \sum m_i\ddot x_{Gi} - F_2`$ (the template checks that the two agree). It grows with $`\Omega^2`$: at high frequency the hinge must accelerate all the mass; its maximum in 0–10 Hz is 68 889 N/m at 10 Hz. Vertical force at O: only by dynamic equilibrium, $`V = \sum m_i\ddot y_{Gi} - F_1`$; peak 32 967 N/m at 2.93 Hz.
- **Point 5** ($`m_3 = 8`$ kg, same position): the equation of $`\varphi`$ gives $`F_{2e} = \tfrac12 m_3g\tan\varphi_e`$, the one of $`\theta`$ gives $`F_{1e}`$:
```math
\begin{aligned}
F_{1e}\left(2L_1\cos\theta_e + 2L_2\cos(\theta_e + \alpha)\right) = {} & m_1gL_1\cos\theta_e + m_2g\left(2L_1\cos\theta_e + L_2\cos(\theta_e + \alpha)\right)\\
& + m_3g\,2L_1\cos\theta_e + F_{2e}\,2L_1\sin\theta_e ,
\end{aligned}
```
  so $`\Delta l_{1e} = 0.044905`$ m and $`\Delta l_{2e} = 0.013080`$ m.

## E1.11 Traps

1. **Forgetting $`y_0`$ in the elongation** of the spring with the moving end: the force in that spring is $`(k + i\Omega c)([\lambda_k]_j\underline{x} - y_0)`$, not $`(k + i\Omega c)[\lambda_k]_j\underline{x}`$.
2. **Forgetting $`[k_{el,II}]`$ or $`[k_g]`$.** Both are needed whenever a preloaded spring or a weight moves along a curved path.
3. **Sign of the preload:** $`\Delta l_e \lt 0`$ is a compressed spring. Define each $`\Delta l`$ so that it is positive in elongation, then use the given values with their sign.
4. **Degrees vs radians:** MATLAB's `sin` takes radians; `pi/6`, not 30.
5. **`eig` output not sorted**; modes of the **free** block only with the general approach.
6. **$`\Omega = 2\pi f`$** in the dynamic stiffness; the frequency vector of the text (e.g. 0–5 Hz, step 0.01 Hz).
7. **Absolute vs relative displacement:** with an imposed constraint motion, a point carried by it moves by $`[\lambda]\underline{x} + y_0`$.
8. **Static parts in point 4:** the FRF contains only the dynamic part; the static part is needed only in point 5.
9. **Units in the plots**: the FRF of a force per unit displacement is in N/m; per unit force, dimensionless.
10. **The simplified approach is wrong** when the moving constraint carries mass: use the general approach.

## On your blackboard (E1)

- [ ] dof count with the constraint table; rolling relation $`\varphi = \frac{R_G \pm r}{r}\psi`$ and its proof
- [ ] $`[m] = \lambda_m^T m_{ph}\lambda_m`$, $`[k] = \lambda_k^Tk_{ph}\lambda_k + \sum mg\,\partial^2y/\partial x^2 + \sum k\Delta l_e\partial^2\Delta l/\partial x^2`$
- [ ] Input from a moving spring end: $`\underline{Q} = [\lambda_k]^T(k + i\Omega c)y_0`$
- [ ] Partition: $`\underline{x}_F = -D_{FF}^{-1}D_{FC}y_0`$, $`R = D_{CF}\underline{x}_F + D_{CC}y_0`$
- [ ] Contact forces of a rolling disk: moments about C for $`T`$, force balance of a well-chosen subsystem for $`N`$
- [ ] $`y_{0,max} = N_{st}/\max\lvert G_N\rvert`$
- [ ] Preloads: $`[\lambda_k]^T\underline{F}_e = -[\lambda_m]^T\underline{w}_g`$
