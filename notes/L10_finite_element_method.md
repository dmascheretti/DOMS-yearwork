# L10 — The Finite Element Method for beam systems

*Handwritten notes pp. 154–176 · Lecture notes Lesson 10 (slides)*

**In one sentence:** divide the structure into elements, describe the motion inside each element with **shape functions** of the nodal displacements, build the element mass and stiffness matrices with energies, transform them to global axes and assemble them: the result is an n-dof system $`[m]\ddot{\underline{x}} + [c]\dot{\underline{x}} + [k]\underline{x} = \underline{f}`$ that a computer solves for any geometry.

## 10.1 Why FEM (pp. 154–155)

> **In class (pp. 154–155):** for a **system of beams** (a frame) the classical method of L07 needs one solution per beam, e.g. $`u(x_i,t) = [A\cos(\gamma x_i) + B\sin(\gamma x_i)]\cos(\omega t + \varphi)`$ for axial and $`v = [C\cos + D\sin + E\cosh + F\sinh]\cos(\omega t + \varphi)`$ for bending, plus all the boundary and continuity conditions, then $`\det[H(\omega)] = 0`$. With beams on different axes axial and bending couple, and every new structure needs a new $`[H]`$: impractical.

FEM gives an **approximate but general** formulation, easy to code; libraries exist and it integrates with CAD. It is a **discretisation** technique: the motion of every section is expressed through the motion of a finite number of **nodal sections** (nodes), which become the unknowns. The course covers planar beam systems with axial and bending motion.

## 10.2 The ten steps (p. 156)

1. Division into finite elements (**mesh**).
2. Global and local reference systems.
3. Remove the constraints, introduce the (unknown) constraint forces.
4. Shape functions.
5. Element energies in the local reference: $`[m_k^L]`$, $`[k_k^L]`$, $`\underline{F}_k^L`$.
6. Local → global transformation.
7. Numbering and **assembly** → $`[m]`$, $`[k]`$.
8. Structural damping $`[c] = \alpha[m] + \beta[k]`$.
9. Reintroduce the constraints, partition the matrices: $`[m]\ddot{\underline{x}} + [c]\dot{\underline{x}} + [k]\underline{x} = \underline{f}`$ with $`\underline{x} = \{\underline{x}_F;\ \underline{x}_C\}`$.
10. Solution of the equations of motion.

## Step 1: mesh (pp. 157–158, 163)

**Rule 1 — put a node at every discontinuity:** change of section ($`m`$, $`EA`$, $`EI`$), intersection of beams with different directions, hinge, lumped spring, lumped mass (p. 157).

**Rule 2 — limit the element length.** The shape functions are the **exact static** solution of a beam loaded at its ends, so FEM is exact for static nodal loads. In dynamics each element must work in its **quasi-static range**, well below its own first natural frequency:
```math
\Omega_{max} \ll \omega_{1,k} = \left(\frac{\pi}{L_k}\right)^2\sqrt{\frac{EI_k}{m_k}}\ \ \text{(pinned–pinned element)}
```
```math
\Rightarrow\quad L_k < L_{max} = \sqrt{\frac{\pi^2}{s\,\Omega_{max}}\sqrt{\frac{EI_k}{m_k}}}
```
with a **safety coefficient** $`s \simeq 1.5`$–$`3`$ ($`\omega_{1,k} = s\,\Omega_{max}`$), and $`\Omega_{max} = 2\pi f_{max}`$.

> **In class (p. 158):** "different from the modal approach!" In the modal approach we need $`\omega_{n+1} \gg \Omega_{max}`$ (the neglected **modes** are quasi-static); in FEM we need $`\Omega_{max} \ll \omega_{1,k}`$ (each **element** is quasi-static). "$`L`$ of a single finite element should be lower than a max value."

## Steps 2–3: references and constraints (pp. 159, 163–164)

A **global** reference $`(x^G, y^G)`$ for the whole structure; for each element a **local** reference with $`x^L`$ along the element axis (from node $`i`$ to node $`j`$) and $`y^L`$ rotated $`+90°`$. Constraints are removed and replaced by their reactions ($`H`$, $`V`$, $`M`$ at a clamp), so every node starts with 3 dof: $`u`$, $`v`$, $`\vartheta`$.

## Step 4: shape functions (pp. 160–162)

Element nodal displacements in local axes:
```math
\underline{x}_k^L = \{u_i, v_i, \vartheta_i, u_j, v_j, \vartheta_j\}^T\quad(\text{axial, transverse, rotation at the two ends}).
```

**Axial: linear (p. 160).** $`u(\xi) = a + b\xi`$, $`\xi \in [0, L_k]`$. Conditions $`u(0) = u_i`$ → $`a = u_i`$; $`u(L_k) = u_j`$ → $`b = (u_j - u_i)/L_k`$:
```math
u(\xi,t) = \left(1 - \frac{\xi}{L_k}\right)u_i + \frac{\xi}{L_k}u_j = \underline{f}_u^T(\xi)\,\underline{x}_k^L,\qquad \underline{f}_u = \left\{1 - \tfrac{\xi}{L_k},\ 0,\ 0,\ \tfrac{\xi}{L_k},\ 0,\ 0\right\}^T .
```

**Bending: cubic (p. 161).** $`v(\xi) = a + b\xi + c\xi^2 + d\xi^3`$, four conditions $`v(0) = v_i`$, $`v'(0) = \vartheta_i`$, $`v(L) = v_j`$, $`v'(L) = \vartheta_j`$:
```math
a = v_i,\quad b = \vartheta_i,\quad c = \frac{3(v_j - v_i)}{L^2} - \frac{2\vartheta_i + \vartheta_j}{L},\quad d = \frac{2(v_i - v_j)}{L^3} + \frac{\vartheta_i + \vartheta_j}{L^2}.
```
Collecting the coefficient of each nodal dof (Hermite cubics):
```math
f_{v1} = 1 - 3\frac{\xi^2}{L^2} + 2\frac{\xi^3}{L^3},\quad f_{v2} = \xi - 2\frac{\xi^2}{L} + \frac{\xi^3}{L^2},\quad f_{v3} = 3\frac{\xi^2}{L^2} - 2\frac{\xi^3}{L^3},\quad f_{v4} = -\frac{\xi^2}{L} + \frac{\xi^3}{L^2},
```
```math
v(\xi,t) = \underline{f}_v^T(\xi)\,\underline{x}_k^L,\qquad \underline{f}_v = \{0,\ f_{v1},\ f_{v2},\ 0,\ f_{v3},\ f_{v4}\}^T .
```

> **In class (p. 162): why linear and cubic?** For a beam loaded only at its ends: $`N = EA\,u'`$ is constant → $`u`$ is **linear**; $`T = EI\,v'''`$ is constant → $`v`$ is **cubic**. These are the exact static solutions. "$`u(\xi)`$ and $`v(\xi)`$ are valid only if $`\omega_{1,k} \gg \Omega_{max}`$!" — this is why $`L_{max}`$ matters.

## Step 5: element matrices in the local reference (pp. 164–169)

**Kinetic energy (pp. 164–165).**
```math
T_k = \frac12\int_0^{L_k}m_k\left(\dot{u}^2 + \dot{v}^2\right)d\xi = \frac12\dot{\underline{x}}_k^{L\,T}\underbrace{\left[\int_0^{L_k}\underline{f}_um_k\underline{f}_u^Td\xi + \int_0^{L_k}\underline{f}_vm_k\underline{f}_v^Td\xi\right]}_{[m_k^L]\ (6\times6,\ \text{symmetric})}\dot{\underline{x}}_k^L .
```

**Potential energy (pp. 165–166).** Gravity neglected (static configuration); elastic energy of axial and bending deformation:
```math
V_k = \frac12\int_0^{L_k}EA\left(\frac{\partial u}{\partial\xi}\right)^2d\xi + \frac12\int_0^{L_k}EI\left(\frac{\partial^2v}{\partial\xi^2}\right)^2d\xi
```
```math
V_k = \frac12\underline{x}_k^{L\,T}\underbrace{\left[\int\underline{f}_u'EA\,\underline{f}_u'^Td\xi + \int\underline{f}_v''EI\,\underline{f}_v''^Td\xi\right]}_{[k_k^L]}\underline{x}_k^L .
```

Resulting matrices (dofs $`u_i, v_i, \vartheta_i, u_j, v_j, \vartheta_j`$; $`L = L_k`$):
```math
[k_k^L] = \begin{bmatrix}\frac{EA}{L} & 0 & 0 & -\frac{EA}{L} & 0 & 0\\ 0 & \frac{12EI}{L^3} & \frac{6EI}{L^2} & 0 & -\frac{12EI}{L^3} & \frac{6EI}{L^2}\\ 0 & \frac{6EI}{L^2} & \frac{4EI}{L} & 0 & -\frac{6EI}{L^2} & \frac{2EI}{L}\\ -\frac{EA}{L} & 0 & 0 & \frac{EA}{L} & 0 & 0\\ 0 & -\frac{12EI}{L^3} & -\frac{6EI}{L^2} & 0 & \frac{12EI}{L^3} & -\frac{6EI}{L^2}\\ 0 & \frac{6EI}{L^2} & \frac{2EI}{L} & 0 & -\frac{6EI}{L^2} & \frac{4EI}{L}\end{bmatrix}
```
```math
[m_k^L] = mL\begin{bmatrix}\frac13 & 0 & 0 & \frac16 & 0 & 0\\ 0 & \frac{13}{35} & \frac{11L}{210} & 0 & \frac{9}{70} & -\frac{13L}{420}\\ 0 & \frac{11L}{210} & \frac{L^2}{105} & 0 & \frac{13L}{420} & -\frac{L^2}{140}\\ \frac16 & 0 & 0 & \frac13 & 0 & 0\\ 0 & \frac{9}{70} & \frac{13L}{420} & 0 & \frac{13}{35} & -\frac{11L}{210}\\ 0 & -\frac{13L}{420} & -\frac{L^2}{140} & 0 & -\frac{11L}{210} & \frac{L^2}{105}\end{bmatrix}
```
(signs of the rotation terms depend on the sign convention of $`\vartheta`$). It is called the **consistent** mass matrix because it uses the same shape functions as the stiffness.

**How two entries come out (worth showing at the oral).** With $`s = \xi/L`$:
```math
k_{v_iv_i} = \int_0^LEI(f_{v1}'')^2d\xi
```
```math
= EI\int_0^1\left(\frac{-6 + 12s}{L^2}\right)^2L\,ds = \frac{36EI}{L^3}\int_0^1(1 - 2s)^2ds = \frac{36EI}{L^3}\cdot\frac13 = \frac{12EI}{L^3},
```
```math
m_{v_iv_i} = \int_0^Lm\,f_{v1}^2d\xi = mL\int_0^1(1 - 3s^2 + 2s^3)^2ds = \frac{13}{35}mL .
```

**Virtual work of the forces (pp. 167–169).**

- Concentrated force $`(f_x^L, f_y^L)`$ at $`\bar\xi`$ inside the element: $`\delta W = \delta u(\bar\xi)f_x^L + \delta v(\bar\xi)f_y^L = \delta\underline{x}_k^{L\,T}\left[\underline{f}_u(\bar\xi)f_x^L + \underline{f}_v(\bar\xi)f_y^L\right] = \delta\underline{x}_k^{L\,T}\underline{F}_k^L`$.

> **In class (p. 168):** particular case $`\bar\xi = 0`$: $`\underline{f}_u(0) = \{1, 0, 0, 0, 0, 0\}^T`$, $`\underline{f}_v(0) = \{0, 1, 0, 0, 0, 0\}^T`$, so the force goes entirely to node $`i`$. A force on a node is simply applied to the global nodal dof.

- Distributed load $`p_x(\xi)`$, $`p_y(\xi)`$ on $`[\xi_1, \xi_2]`$: $`\underline{F}_k^L = \int_{\xi_1}^{\xi_2}\left[\underline{f}_u(\xi)p_x(\xi) + \underline{f}_v(\xi)p_y(\xi)\right]d\xi`$ (equivalent nodal loads), in general on $`[0, L_k]`$.
- Reactions: $`\delta W_R = \delta\underline{x}_C^T\underline{R}`$ (constrained nodal dofs times reactions) (p. 167).

## Step 6: local → global (pp. 169–170)

For an element at angle $`\alpha_k`$ from $`x^G`$, at each node:
```math
\begin{Bmatrix}u_i^L\\ v_i^L\\ \vartheta_i^L\end{Bmatrix} = \underbrace{\begin{bmatrix}\cos\alpha_k & \sin\alpha_k & 0\\ -\sin\alpha_k & \cos\alpha_k & 0\\ 0 & 0 & 1\end{bmatrix}}_{[\lambda_k]}\begin{Bmatrix}u_i^G\\ v_i^G\\ \vartheta_i^G\end{Bmatrix},\qquad \underline{x}_k^L = [\Lambda_k]\underline{x}_k^G,\ [\Lambda_k] = \begin{bmatrix}[\lambda_k] & [0]\\ [0] & [\lambda_k]\end{bmatrix}.
```
$`[\Lambda_k]`$ is constant (small displacements do not change the slope of the elements). Substituting:
```math
[m_k^G] = [\Lambda_k]^T[m_k^L][\Lambda_k],\qquad [k_k^G] = [\Lambda_k]^T[k_k^L][\Lambda_k],\qquad \underline{F}_k^G = [\Lambda_k]^T\underline{F}_k^L .
```

## Step 7: numbering and assembly (pp. 170–172)

Order all nodal dofs in one vector, **free first, constrained last**: $`\underline{x} = \{\underline{x}_F;\ \underline{x}_C\}`$. The **extraction matrix** $`[E_k]`$ (only 0 and 1) picks the dofs of element $`k`$: $`\underline{x}_k^G = [E_k]\underline{x}`$. Then
```math
T = \sum_k\frac12\dot{\underline{x}}_k^{G\,T}[m_k^G]\dot{\underline{x}}_k^G = \frac12\dot{\underline{x}}^T\underbrace{\sum_k[E_k]^T[m_k^G][E_k]}_{[m]}\dot{\underline{x}},
```
```math
[k] = \sum_k[E_k]^T[k_k^G][E_k],\qquad \underline{f} = \sum_k[E_k]^T\underline{F}_k^G + \dots
```

> **In class (p. 172):** $`[E_k]^T[m_k^G][E_k]`$ "expands" the $`6\times6`$ element matrix into the size of $`[m]`$, with zeros where the element has no dofs. In practice each $`3\times3`$ block of the element goes into the rows and columns of its nodes, and **where two elements share a node their blocks overlap and are summed** (coloured-block picture of the class example with 6 nodes and elements I–V).

## Step 8: structural damping (pp. 172–175)

Proportional damping $`[c] = \alpha[m] + \beta[k]`$, $`D = \frac12\dot{\underline{x}}^T[c]\dot{\underline{x}}`$. In modal coordinates (orthogonality):
```math
h_i = \frac{\bar{c}_i}{2\bar{m}_i\omega_i} = \frac{\alpha\bar{m}_i + \beta\bar{k}_i}{2\bar{m}_i\omega_i} = \frac{\alpha}{2\omega_i} + \frac{\beta\omega_i}{2}\qquad(\bar{k}_i/\bar{m}_i = \omega_i^2).
```

> **In class (p. 173):** the $`\alpha`$ term decreases as $`1/\omega`$, the $`\beta`$ term grows linearly; their sum is a U-shaped curve through the measured points $`h_1^{exp}, h_2^{exp}, \dots`$

With $`n`$ measured damping ratios and 2 unknowns (p. 174–175):
```math
\underbrace{\begin{bmatrix}\frac{1}{2\omega_1} & \frac{\omega_1}{2}\\ \vdots & \vdots\\ \frac{1}{2\omega_n} & \frac{\omega_n}{2}\end{bmatrix}}_{[A]\ (n\times2)}\begin{Bmatrix}\alpha\\ \beta\end{Bmatrix} = \underbrace{\begin{Bmatrix}h_1^{exp}\\ \vdots\\ h_n^{exp}\end{Bmatrix}}_{\underline{b}}
```
overdetermined. Least squares: residual $`\underline{\varepsilon} = [A]\underline{X} - \underline{b}`$, minimise $`\underline{\varepsilon}^T\underline{\varepsilon}`$:
```math
[A]^T[A]\underline{X} = [A]^T\underline{b}\quad\Rightarrow\quad\underline{X} = \left([A]^T[A]\right)^{-1}[A]^T\underline{b}\ \ (2\times2\ \text{system}).
```

## Step 9: partition and constraints (p. 175)

```math
\begin{bmatrix}[m_{FF}] & [m_{FC}]\\ [m_{CF}] & [m_{CC}]\end{bmatrix}\begin{Bmatrix}\ddot{\underline{x}}_F\\ \ddot{\underline{x}}_C\end{Bmatrix} + [c]\dots + [k]\dots = \begin{Bmatrix}\underline{f}_F\\ \underline{f}_C + \underline{R}\end{Bmatrix}
```
**First row:** $`\underline{x}_C`$ is known (zero, or an imposed motion), so the only unknown is $`\underline{x}_F`$:
```math
[m_{FF}]\ddot{\underline{x}}_F + [c_{FF}]\dot{\underline{x}}_F + [k_{FF}]\underline{x}_F = \underline{f}_F - \left([m_{FC}]\ddot{\underline{x}}_C + [c_{FC}]\dot{\underline{x}}_C + [k_{FC}]\underline{x}_C\right).
```
**Second row:** once $`\underline{x}_F`$ is known, it gives the **reactions** $`\underline{R}`$.

## Step 10: solution (pp. 175–176)

- **Natural frequencies and modes:** $`[m_{FF}]\ddot{\underline{x}}_F + [k_{FF}]\underline{x}_F = \underline{0}`$ → eigenvalues and eigenvectors of $`[m_{FF}]^{-1}[k_{FF}]`$.

> **In class (p. 176):** in the class example, 18 dof − 6 constrained (two clamps) = **12 free dof → 12 natural frequencies**. Only those inside $`[0, \Omega_{max}]`$ are reliable: the higher ones (e.g. $`\omega_7 \dots \omega_{12}`$ in the example) are outside the range the mesh was designed for. Always check the limit, also with software.

- **Forced response:** $`\underline{X}_0 = [G(i\Omega)]\underline{F}_0`$, $`[G(i\Omega)] = \left(-\Omega^2[m_{FF}] + i\Omega[c_{FF}] + [k_{FF}]\right)^{-1}`$.
- **Imposed motion of the constraints** (ground or support motion, $`\underline{x}_C = \underline{X}_{C0}e^{i\Omega t}`$):
```math
\underline{X}_0 = -\left(-\Omega^2[m_{FF}] + i\Omega[c_{FF}] + [k_{FF}]\right)^{-1}\left(-\Omega^2[m_{FC}] + i\Omega[c_{FC}] + [k_{FC}]\right)\underline{X}_{C0}
```
```math
= [G_C(i\Omega)]\,\underline{X}_{C0}.
```

## Extras for a top-grade answer

- **FE frequencies are upper bounds** (with consistent mass): the assumed shapes constrain the motion, so the model is stiffer than reality; refining the mesh, the frequencies converge from above.
- **Lumped vs consistent mass:** a lumped (diagonal) mass matrix puts $`mL/2`$ at each node; simpler, but it loses the upper-bound property.
- **Coursework link:** in `dmb_fem2` the `.inp` file is steps 1–3 (nodes with constraint codes, beams with $`m`$, $`EA`$, $`EI`$, damping $`\alpha`$, $`\beta`$); steps 4–10 are done by the software; the exported `_mkr.mat` with the `idb` matrix gives the partitioned matrices for the reactions and the constraint motion.

## On your blackboard (L10)

- [ ] The ten steps in order
- [ ] Mesh rules and $`L_{max}`$ with the reason (quasi-static elements), vs $`\omega_{n+1} \gg \Omega_{max}`$ of the modal approach
- [ ] Axial and bending shape functions, with the conditions used to derive them
- [ ] $`T_k`$, $`V_k`$ → $`[m_k^L]`$, $`[k_k^L]`$; derivation of $`12EI/L^3`$ and $`13mL/35`$
- [ ] Rotation matrix $`[\lambda_k]`$; $`[m^G] = \Lambda^Tm^L\Lambda`$
- [ ] Assembly with $`[E_k]`$, overlapping blocks
- [ ] Rayleigh least-squares fit and the U-shaped $`h(\omega)`$
- [ ] Partition FF/FC/CF/CC: motion and reactions; $`[G_C]`$

## Likely oral questions (L10)

> **Model answers:** chapter **A10** at the end of the notes (`notes/A10_oral_answers_L10.md`), with a checklist of key points and a score sheet. Answer first, then compare.

1. **Why FEM? Advantages over the analytical approach?**
2. **How do you choose the mesh?**
3. **Derive the shape functions of a beam element; why are they exact in statics?**
4. **How are the element matrices obtained?**
5. **Explain assembly.**
6. **How do you handle constraints and compute reactions?**
7. **How do you model damping in an FE model?**
8. **Response to a support motion.**

> **Exam:** "is FEM exact?" (exact for static nodal loads; approximate in dynamics, good if the elements are short enough); "why remove the constraints at the beginning?" (to build the matrices in a general way and recover the reactions at the end); "why a node where two beams meet at an angle?" (axial and bending of the two beams couple there, handled by the local → global transformation).
