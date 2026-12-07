# A10 — Model answers: oral questions of L10

*Questions: L10, "Likely oral questions" and the follow-ups in its Exam box · Theory: L10 §10.1–10.2 and steps 1–10*

Use them as in A01: answer first, then compare, tick the key points, score 0–2 per question, and add up at the end.

## A10.1 Why FEM? Advantages over the analytical approach?

**What to say.** The analytical approach of L07 needs, for a system of beams, one general solution per beam (axial and bending), all the boundary and continuity conditions, a new $`[H(\omega)]`$ for **every geometry**, and a transcendental $`\det[H] = 0`$. In frames, axial and bending motions of different beams couple at the joints. Impractical. The modal approach of L09 needs the exact modes, known only for simple geometries.

FEM is a **discretisation**: the motion of every section is written through the displacements of a finite number of **nodes**, using standard **shape functions**. Advantages:

- **general**: any geometry, any combination of beams, masses, springs, constraints;
- **systematic**: the same element matrices for every element, transformed and assembled automatically, so it is easy to code; libraries exist and it integrates with CAD;
- the result is an ordinary n-dof system $`[m]\ddot{\underline{x}} + [c]\dot{\underline{x}} + [k]\underline{x} = \underline{f}`$, solved with the tools of L02–L03;
- **physical** coordinates (nodal displacements and rotations), and reactions come out directly.

Price: it is **approximate** (accurate only in the frequency range for which the mesh is designed) and gives many dof.

**Key points.**

- [ ] Limits of the analytical method (new $`[H]`$ per geometry, coupling in frames)
- [ ] Discretisation through nodes and shape functions
- [ ] Advantages: general, systematic, n-dof system, physical coordinates
- [ ] Approximate; valid in a frequency range

## A10.2 How do you choose the mesh?

**What to say.** Two rules.

1. **A node at every discontinuity:** change of section ($`m`$, $`EA`$, $`EI`$), joint between beams with different directions, hinge, constraint, lumped mass or spring, point of application of a force (or of a measured response).
2. **Limit the length of each element.** The shape functions are the exact **static** solution, so each element must work in its **quasi-static** range, well below its own first natural frequency (pinned–pinned element):
```math
\Omega_{max} \ll \omega_{1,k} = \left(\frac{\pi}{L_k}\right)^2\sqrt{\frac{EI_k}{m_k}},\qquad \omega_{1,k} = s\,\Omega_{max}\ \Rightarrow\ L_{max} = \sqrt{\frac{\pi^2}{s\,\Omega_{max}}\sqrt{\frac{EI_k}{m_k}}},
```
with safety coefficient $`s \simeq 1.5`$–$`3`$ and $`\Omega_{max} = 2\pi f_{max}`$. Beams longer than $`L_{max}`$ are split into several elements.

**Contrast with the modal approach:** there $`\omega_{n+1} \gg \Omega_{max}`$ (the neglected **modes** are quasi-static); here $`\omega_{1,k} \gg \Omega_{max}`$ (each **element** is quasi-static). Consequence: only the FE natural frequencies inside $`[0, \Omega_{max}]`$ are reliable.

**Key points.**

- [ ] Rule 1: nodes at all discontinuities (list them)
- [ ] Rule 2: element quasi-static, $`\omega_{1,k} = s\,\Omega_{max}`$, $`L_{max}`$ formula
- [ ] Why: shape functions exact only in statics
- [ ] Difference from the modal criterion; only frequencies below $`\Omega_{max}`$ reliable

## A10.3 Derive the shape functions of a beam element; why are they exact in statics?

**At the blackboard.** Local nodal displacements $`\underline{x}_k^L = \{u_i, v_i, \vartheta_i, u_j, v_j, \vartheta_j\}^T`$.

**Axial, linear:** $`u = a + b\xi`$; $`u(0) = u_i`$, $`u(L) = u_j`$:
```math
u(\xi) = \left(1 - \frac{\xi}{L}\right)u_i + \frac{\xi}{L}u_j .
```
**Bending, cubic:** $`v = a + b\xi + c\xi^2 + d\xi^3`$; $`v(0) = v_i`$, $`v'(0) = \vartheta_i`$, $`v(L) = v_j`$, $`v'(L) = \vartheta_j`$ give $`a = v_i`$, $`b = \vartheta_i`$ and $`c`$, $`d`$ from the last two. Collecting by nodal dof (Hermite cubics):
```math
f_{v1} = 1 - 3\frac{\xi^2}{L^2} + 2\frac{\xi^3}{L^3},\quad f_{v2} = \xi - 2\frac{\xi^2}{L} + \frac{\xi^3}{L^2},\quad f_{v3} = 3\frac{\xi^2}{L^2} - 2\frac{\xi^3}{L^3},\quad f_{v4} = -\frac{\xi^2}{L} + \frac{\xi^3}{L^2}.
```
Each one is 1 for its own dof and 0 for the other three; $`u = \underline{f}_u^T\underline{x}_k^L`$, $`v = \underline{f}_v^T\underline{x}_k^L`$.

**Why exact in statics.** For a beam loaded **only at its ends** (no distributed load, no inertia): equilibrium gives constant $`N`$ and constant $`T`$; $`N = EAu'`$ constant → $`u`$ **linear**; $`T = EIv'''`$ constant → $`v`$ **cubic**. So the shape functions are the exact static deflection for nodal loads. In dynamics the inertia forces are distributed along the element and the true shape is not a cubic: the approximation is good only if inertia is small, i.e. the element is quasi-static (A10.2).

**Key points.**

- [ ] Nodal dof vector, 3 per node
- [ ] Linear axial with the two conditions
- [ ] Cubic bending with the four conditions; Hermite functions (1 at own dof, 0 at others)
- [ ] Exact static solution: constant $`N`$ → linear, constant $`T`$ → cubic
- [ ] In dynamics only approximate → element length limit

## A10.4 How are the element matrices obtained?

**What to say.** Substitute the shape functions into the energies of the element and read the quadratic forms.

**Kinetic energy:**
```math
T_k = \frac12\int_0^{L_k}m\left(\dot{u}^2 + \dot{v}^2\right)d\xi = \frac12\dot{\underline{x}}_k^{L\,T}\left[\int_0^{L_k}\underline{f}_u\,m\,\underline{f}_u^Td\xi + \int_0^{L_k}\underline{f}_v\,m\,\underline{f}_v^Td\xi\right]\dot{\underline{x}}_k^L .
```
**Elastic energy** (gravity neglected: static configuration):
```math
V_k = \frac12\int_0^{L_k}EA(u')^2d\xi + \frac12\int_0^{L_k}EI(v'')^2d\xi = \frac12\underline{x}_k^{L\,T}\left[\int\underline{f}_u'EA\,\underline{f}_u'^Td\xi + \int\underline{f}_v''EI\,\underline{f}_v''^Td\xi\right]\underline{x}_k^L .
```
Both $`6\times6`$, symmetric. Example entries, with $`s = \xi/L`$:
```math
k_{v_iv_i} = \frac{36EI}{L^3}\int_0^1(1 - 2s)^2ds = \frac{12EI}{L^3},\qquad m_{v_iv_i} = mL\int_0^1(1 - 3s^2 + 2s^3)^2ds = \frac{13}{35}mL .
```
Axial block (dofs $`u_i`$, $`u_j`$):
```math
\frac{EA}{L}\begin{bmatrix}1 & -1\\ -1 & 1\end{bmatrix},\qquad mL\begin{bmatrix}1/3 & 1/6\\ 1/6 & 1/3\end{bmatrix}.
```
The mass matrix is **consistent** (same shape functions as the stiffness). **Forces** from the virtual work: $`\underline{F}_k^L = \underline{f}_u(\bar{\xi})f_x + \underline{f}_v(\bar{\xi})f_y`$ for a point load, $`\int(\underline{f}_up_x + \underline{f}_vp_y)d\xi`$ for a distributed load (equivalent nodal loads).

**Key points.**

- [ ] Shape functions into $`T_k`$ and $`V_k`$ → integrals $`\int\underline{f}m\underline{f}^T`$, $`\int\underline{f}''EI\underline{f}''^T`$
- [ ] $`6\times6`$ symmetric; consistent mass
- [ ] At least one entry computed ($`12EI/L^3`$ or $`13mL/35`$)
- [ ] Nodal forces from virtual work (point and distributed loads)

## A10.5 Explain assembly

**What to say.** First transform each element to **global** axes. For an element at angle $`\alpha_k`$, at each node $`\{u, v, \vartheta\}^L = [\lambda_k]\{u, v, \vartheta\}^G`$:
```math
[\lambda_k] = \begin{bmatrix}\cos\alpha_k & \sin\alpha_k & 0\\ -\sin\alpha_k & \cos\alpha_k & 0\\ 0 & 0 & 1\end{bmatrix},\qquad [m_k^G] = [\Lambda_k]^T[m_k^L][\Lambda_k],\quad [k_k^G] = [\Lambda_k]^T[k_k^L][\Lambda_k].
```
Then number all nodal dof in one vector, free first and constrained last, $`\underline{x} = \{\underline{x}_F;\ \underline{x}_C\}`$. The **extraction matrix** $`[E_k]`$ (0 and 1) picks the dofs of element $`k`$: $`\underline{x}_k^G = [E_k]\underline{x}`$. The total energy is the sum of the element energies:
```math
T = \sum_k\frac12\dot{\underline{x}}^T[E_k]^T[m_k^G][E_k]\dot{\underline{x}}\ \Rightarrow\ [m] = \sum_k[E_k]^T[m_k^G][E_k],\qquad [k] = \sum_k[E_k]^T[k_k^G][E_k].
```
**In practice:** each $`3\times3`$ block of the element matrix goes into the rows and columns of its nodes; where two elements **share a node**, their blocks **overlap and are summed**. The result is sparse and banded. Forces are assembled the same way.

**Key points.**

- [ ] Local → global with $`[\lambda_k]`$, $`[\Lambda_k]^T[\cdot][\Lambda_k]`$
- [ ] Global numbering, free first then constrained
- [ ] Extraction matrix and sum of energies → $`\sum[E_k]^T[\cdot][E_k]`$
- [ ] Practical picture: blocks summed at shared nodes

## A10.6 How do you handle constraints and compute reactions?

**What to say.** At the start the constraints are **removed** and replaced by their unknown reactions, so every node has 3 dof and the matrices are built in a general way. The reactions enter through their virtual work $`\delta\underline{x}_C^T\underline{R}`$. After assembly, partition:
```math
\begin{bmatrix}[m_{FF}] & [m_{FC}]\\ [m_{CF}] & [m_{CC}]\end{bmatrix}\begin{Bmatrix}\ddot{\underline{x}}_F\\ \ddot{\underline{x}}_C\end{Bmatrix} + [c]\{\dot{\underline{x}}\} + [k]\{\underline{x}\} = \begin{Bmatrix}\underline{f}_F\\ \underline{f}_C + \underline{R}\end{Bmatrix}.
```
**First row:** $`\underline{x}_C`$ is known (zero, or imposed), so it gives the motion:
```math
[m_{FF}]\ddot{\underline{x}}_F + [c_{FF}]\dot{\underline{x}}_F + [k_{FF}]\underline{x}_F = \underline{f}_F - \left([m_{FC}]\ddot{\underline{x}}_C + [c_{FC}]\dot{\underline{x}}_C + [k_{FC}]\underline{x}_C\right).
```
**Second row:** once $`\underline{x}_F`$ is known, it gives the reactions:
```math
\underline{R} = [m_{CF}]\ddot{\underline{x}}_F + [c_{CF}]\dot{\underline{x}}_F + [k_{CF}]\underline{x}_F + [m_{CC}]\ddot{\underline{x}}_C + [c_{CC}]\dot{\underline{x}}_C + [k_{CC}]\underline{x}_C - \underline{f}_C .
```
With fixed constraints ($`\underline{x}_C = 0`$) and harmonic motion: $`\underline{R}_0 = (-\Omega^2[m_{CF}] + i\Omega[c_{CF}] + [k_{CF}])\underline{X}_{F0} - \underline{F}_{C0}`$. Natural frequencies from $`[m_{FF}]`$, $`[k_{FF}]`$ only.

**Key points.**

- [ ] Constraints removed at the start, replaced by reactions (virtual work)
- [ ] Numbering free/constrained and the partition
- [ ] First row → motion (with imposed $`\underline{x}_C`$ on the right side)
- [ ] Second row → reactions; formula

## A10.7 How do you model damping in an FE model?

**What to say.** Real structural damping is unknown; use **proportional (Rayleigh) damping** $`[c] = \alpha[m] + \beta[k]`$, assembled like the other matrices, which stays diagonal in modal coordinates:
```math
h_i = \frac{\alpha}{2\omega_i} + \frac{\beta\omega_i}{2}.
```
$`\alpha`$ term decreasing as $`1/\omega`$, $`\beta`$ term growing linearly: a U-shaped curve. Identify $`\alpha`$, $`\beta`$ from $`n`$ measured damping ratios (L04): $`n`$ equations, 2 unknowns, overdetermined:
```math
[A]\begin{Bmatrix}\alpha\\ \beta\end{Bmatrix} = \underline{b},\quad A_{i1} = \frac{1}{2\omega_i},\ A_{i2} = \frac{\omega_i}{2},\ b_i = h_i^{exp}\quad\Rightarrow\quad \begin{Bmatrix}\alpha\\ \beta\end{Bmatrix} = \left([A]^T[A]\right)^{-1}[A]^T\underline{b}
```
(least squares, minimising $`\underline{\varepsilon}^T\underline{\varepsilon}`$, $`\underline{\varepsilon} = [A]\underline{X} - \underline{b}`$). With exactly two measured modes, solve the $`2\times2`$ system. Concentrated dampers, if present, are added as elements with their own $`[c_k]`$.

**Key points.**

- [ ] $`[c] = \alpha[m] + \beta[k]`$, why (unknown real damping, stays diagonal)
- [ ] $`h_i = \alpha/(2\omega_i) + \beta\omega_i/2`$, U-shaped curve
- [ ] Least-squares fit to measured $`h_i`$ with the normal equations
- [ ] Concentrated dampers as elements

## A10.8 Response to a support motion

**What to say.** The support (constrained dof) moves with a known law, $`\underline{x}_C = \underline{X}_{C0}e^{i\Omega t}`$ (earthquake, a vibrating machine base). From the first row of the partitioned equations the imposed motion acts as a **force** on the free dof:
```math
\left(-\Omega^2[m_{FF}] + i\Omega[c_{FF}] + [k_{FF}]\right)\underline{X}_{F0} = -\left(-\Omega^2[m_{FC}] + i\Omega[c_{FC}] + [k_{FC}]\right)\underline{X}_{C0},
```
```math
\underline{X}_{F0} = [G_C(i\Omega)]\,\underline{X}_{C0},
```
```math
[G_C] = -\left(-\Omega^2[m_{FF}] + i\Omega[c_{FF}] + [k_{FF}]\right)^{-1}\left(-\Omega^2[m_{FC}] + i\Omega[c_{FC}] + [k_{FC}]\right).
```
At $`\Omega \to 0`$ the structure follows the support rigidly (if all supports move together); resonances at the natural frequencies of the constrained structure. The coupling matrices $`[m_{FC}]`$, $`[k_{FC}]`$ are non-zero only for the elements touching the support. The second row then gives the reactions. Coursework link: point 7 of the yearwork (support motion).

**Key points.**

- [ ] Imposed $`\underline{x}_C`$ moved to the right side as an equivalent force
- [ ] Formula for $`[G_C]`$
- [ ] Coupling only through elements at the support; reactions from the second row
- [ ] Physical checks (rigid motion at low frequency, resonances)

## A10.9 Follow-up: is FEM exact?

**Answer.** **Exact in statics** for loads applied at the nodes: the shape functions are the exact static solution of an element loaded at its ends. **Approximate in dynamics**: the distributed inertia forces make the true shape inside each element differ from a cubic. The error is small if each element is quasi-static ($`\omega_{1,k} \gg \Omega_{max}`$); refining the mesh, the results converge. With a consistent mass matrix the FE frequencies are **upper bounds** (the assumed shapes constrain the motion, so the model is too stiff) and converge from above. Only the frequencies inside the band for which the mesh was designed are reliable; the number of FE frequencies (one per free dof) is not the number of physically meaningful ones.

**Key points.**

- [ ] Exact in statics with nodal loads (and why)
- [ ] Approximate in dynamics; good if elements quasi-static; convergence with refinement
- [ ] Upper bounds; only frequencies below $`\Omega_{max}`$ reliable

## A10.10 Follow-up: why remove the constraints at the beginning?

**Answer.** To build the element and global matrices in a **general, automatic** way: every node has the same 3 dof, every element the same $`6\times6`$ matrices, no special cases depending on the type of constraint. The constraint is then imposed at the end by **partitioning**, simply by declaring which dof are known. Two further benefits: the second row of the partitioned system gives the **reactions** directly (needed for the design of supports), and the same matrices handle **imposed motion** of the supports (A10.8), which would be impossible if the constrained dof had been deleted. Changing the constraints means changing only the numbering, not the matrices.

**Key points.**

- [ ] Generality: same dof per node, same element matrices
- [ ] Constraints imposed by partitioning
- [ ] Reactions from the second row; imposed motion possible
- [ ] Changing constraints = only renumbering

## A10.11 Follow-up: why a node where two beams meet at an angle?

**Answer.** The shape functions assume a **straight** element with constant properties: a corner cannot be inside an element. At the joint, the local axes of the two beams differ: the **axial** displacement of one beam is (partly) the **transverse** displacement of the other. Putting a node there, the global dof $`u^G`$, $`v^G`$, $`\vartheta^G`$ are shared, and the local → global transformation $`[\lambda_k]`$ of each element projects them onto its own axial and transverse directions. This automatically couples axial and bending motion of the two beams (the coupling that made the analytical approach of L07 impractical). The rotation $`\vartheta`$ is the same in both systems, so a rigid joint keeps the angle between the beams (a hinge would need separate rotation dof).

**Key points.**

- [ ] Shape functions only for straight elements
- [ ] Axial of one beam = transverse of the other at the joint
- [ ] Shared global dof + $`[\lambda_k]`$ → automatic coupling
- [ ] Rigid joint keeps the angle; hinge needs separate rotations

## Score sheet (L10)

| Question | Score (0–2) |
| --- | --- |
| A10.1 Why FEM | |
| A10.2 Mesh | |
| A10.3 Shape functions | |
| A10.4 Element matrices | |
| A10.5 Assembly | |
| A10.6 Constraints and reactions | |
| A10.7 Damping | |
| A10.8 Support motion | |
| A10.9 Is FEM exact? | |
| A10.10 Why remove constraints | |
| A10.11 Node at a corner | |
| **Total** | **/ 22** |

**Level:** 19–22, ready for a top answer on L10; 14–18, solid, revise the points you missed; below 14, study L10 steps 1–10 again (FEM is the whole yearwork, so expect the oral to start from your tower model).
