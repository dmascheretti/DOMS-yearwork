# L11 — Solid finite elements

*Handwritten notes pp. 177–185 · Lecture notes Lesson 11 (slides)*

**In one sentence:** when no dimension of the body prevails, beams and plates no longer apply and we use 3D (solid) elements whose only nodal unknowns are the three displacements $`u, v, w`$; the recipe is the same as L10 (shape functions → $`T`$, $`V`$ → element matrices → assembly), with two new ingredients: the full 3D Hooke's law and the **isoparametric mapping** for elements of arbitrary shape.

## 11.1 What changes from beams (p. 177)

> **In class (p. 177):** "We just considered FEM applied to beams. What changes with solids?" Two possible geometries: **tetrahedron** and **hexahedron**. The course uses the hexahedron, first with a particular geometry (a **cube**). Minimum number of nodes = number of vertices = 8. At every node we have independent variables: the dofs are only the **displacements** $`u`$, $`v`$, $`w`$ (sketch of node 3 with $`u_3`$, $`v_3`$, $`w_3`$).

| Element type | Examples | Nodal dofs |
| --- | --- | --- |
| 1D | beam, truss | displacements + rotations |
| 2D | plate, shell | displacements + rotations |
| 3D (solid) | tetrahedron, hexahedron | displacements only $`(u, v, w)`$ |

Why no rotations: a beam section is a rigid line or plane, so it needs a rotation to be described; a material point of a 3D continuum has only 3 dof, and its local rotations are given by the displacement gradients.

## 11.2 The 8-node hexahedron (pp. 177–180)

**Master element:** a cube in natural coordinates $`(\xi, \eta, \zeta) \in [-1, 1]^3`$, nodes at the corners: node 1 $`= (-1, -1, -1)`$, node 2 $`= (1, -1, -1)`$, … Element dofs (p. 178):
```math
\underline{x}_k = \{u_1, v_1, w_1,\ u_2, v_2, w_2,\ \dots,\ u_8, v_8, w_8\}^T\qquad(8\ \text{nodes} \times 3\ \text{dof} = 24 \times 1).
```

Displacements of a generic point $`P`$ inside the element:
```math
u(\xi,\eta,\zeta,t) = \sum_{i=1}^8f_i(\xi,\eta,\zeta)\,u_i(t),\qquad v = \sum_{i=1}^8f_iv_i,\qquad w = \sum_{i=1}^8f_iw_i .
```

**Property of the shape functions (p. 179).** At node 1 the displacement must be $`u_1`$ ("boundary condition"), so
```math
f_i(\xi_j, \eta_j, \zeta_j) = \delta_{ij} = \begin{cases}1 & i = j\\ 0 & i \neq j\end{cases}\qquad(\text{Kronecker delta, "not Dirac"}).
```
The **trilinear** functions satisfy it:
```math
\boxed{f_i(\xi,\eta,\zeta) = \frac18(1 + \xi\xi_i)(1 + \eta\eta_i)(1 + \zeta\zeta_i)}
```

> **In class (p. 179):** check for $`i = 1`$, $`(\xi_1, \eta_1, \zeta_1) = (-1, -1, -1)`$: $`f_1(\xi_1, \eta_1, \zeta_1) = \frac18\cdot2\cdot2\cdot2 = 1`$. At node 2, $`\xi_2\xi_1 = -1`$ so the first factor is zero: $`f_1(\xi_2, \eta_2, \zeta_2) = 0`$. At every other node at least one coordinate has the opposite sign, so $`f_1 = 0`$ there.

Each $`f_i`$ is linear in each coordinate separately (it contains $`1, \xi, \eta, \zeta, \xi\eta, \eta\zeta, \zeta\xi, \xi\eta\zeta`$: 8 terms for 8 nodes). Along an edge only two $`f_i`$ are non-zero and vary linearly, so two adjacent elements that share a face have the same displacement on it: the mesh is **compatible** (no gaps).

**Matrix form (p. 180):**
```math
\underbrace{\underline{u}}_{3\times1} = \begin{Bmatrix}u\\ v\\ w\end{Bmatrix} = \underbrace{[f(\xi,\eta,\zeta)]}_{3\times24}\underbrace{\underline{x}_k}_{24\times1},\qquad [f] = \begin{bmatrix}f_1 & 0 & 0 & \cdots & f_8 & 0 & 0\\ 0 & f_1 & 0 & \cdots & 0 & f_8 & 0\\ 0 & 0 & f_1 & \cdots & 0 & 0 & f_8\end{bmatrix}.
```

## 11.3 Mass matrix (pp. 180–181)

$`\underline{u} = [f]\underline{x}_k(t)`$ → $`\dot{\underline{u}} = [f]\dot{\underline{x}}_k(t)`$ ($`[f]`$ does not depend on time):
```math
T_k = \frac12\int_{Vol}\rho\,\dot{\underline{u}}^T\dot{\underline{u}}\,dVol = \frac12\dot{\underline{x}}_k^T\underbrace{\left(\int_{Vol}[f]^T\rho\,[f]\,dVol\right)}_{[m_k]\ (24\times24)}\dot{\underline{x}}_k .
```
$`[m_k]`$ is constant, symmetric and positive definite.

## 11.4 Stiffness matrix (pp. 181–183)

**Clapeyron (p. 181).** The potential energy is only the elastic contribution:
```math
V_k = V_{el,k} = \frac12\int_{Vol}\underline{\varepsilon}^T\underline{\sigma}\,dVol,\qquad \underline{\varepsilon} = \begin{Bmatrix}\varepsilon_x\\ \varepsilon_y\\ \varepsilon_z\\ \gamma_{xy}\\ \gamma_{yz}\\ \gamma_{zx}\end{Bmatrix},\quad \underline{\sigma} = \begin{Bmatrix}\sigma_x\\ \sigma_y\\ \sigma_z\\ \tau_{xy}\\ \tau_{yz}\\ \tau_{zx}\end{Bmatrix}\quad(6\times1).
```
The first three entries of $`\underline{\sigma}`$ are **normal** stresses and the last three are **shear** stresses, paired with the normal strains and the shear angles of $`\underline{\varepsilon}`$. Each product $`\sigma_x\varepsilon_x`$, $`\tau_{xy}\gamma_{xy}`$ is work per unit volume, so $`\frac12\underline{\varepsilon}^T\underline{\sigma}`$ is the strain-energy density.

**Constitutive law (p. 182).** Generalised Hooke's law (L05): $`\varepsilon_x = \frac{1}{E}\sigma_x - \frac{\nu}{E}\sigma_y - \frac{\nu}{E}\sigma_z`$ (and cyclic), $`\gamma_{xy} = \frac{1}{G}\tau_{xy}`$ (and cyclic), i.e. $`\underline{\varepsilon} = [E]^{-1}\underline{\sigma}`$ with
```math
[E]^{-1} = \begin{bmatrix}\frac1E & -\frac{\nu}{E} & -\frac{\nu}{E} & 0 & 0 & 0\\ -\frac{\nu}{E} & \frac1E & -\frac{\nu}{E} & 0 & 0 & 0\\ -\frac{\nu}{E} & -\frac{\nu}{E} & \frac1E & 0 & 0 & 0\\ 0 & 0 & 0 & \frac1G & 0 & 0\\ 0 & 0 & 0 & 0 & \frac1G & 0\\ 0 & 0 & 0 & 0 & 0 & \frac1G\end{bmatrix}.
```
Inverting: $`\underline{\sigma} = [E]\underline{\varepsilon}`$, with $`[G] = G[I]`$, $`G = \dfrac{E}{2(1 + \nu)}`$, and
```math
[E] = \begin{bmatrix}[E_1] & [0]\\ [0] & [G]\end{bmatrix},\qquad [E_1] = \frac{E}{(1 + \nu)(1 - 2\nu)}\begin{bmatrix}1 - \nu & \nu & \nu\\ \nu & 1 - \nu & \nu\\ \nu & \nu & 1 - \nu\end{bmatrix}.
```
So $`V_k = \frac12\int\underline{\varepsilon}^T[E]\underline{\varepsilon}\,dVol`$. "We need the relation between $`\underline{\varepsilon}`$ and $`\underline{x}_k`$!"

**Strain–displacement (p. 183).** $`\varepsilon_x = \partial u/\partial x`$, $`\varepsilon_y = \partial v/\partial y`$, $`\varepsilon_z = \partial w/\partial z`$, $`\gamma_{xy} = \partial u/\partial y + \partial v/\partial x`$, $`\gamma_{yz} = \partial v/\partial z + \partial w/\partial y`$, $`\gamma_{zx} = \partial w/\partial x + \partial u/\partial z`$:
```math
\underline{\varepsilon} = [D]\underline{u},\qquad [D] = \begin{bmatrix}\partial/\partial x & 0 & 0\\ 0 & \partial/\partial y & 0\\ 0 & 0 & \partial/\partial z\\ \partial/\partial y & \partial/\partial x & 0\\ 0 & \partial/\partial z & \partial/\partial y\\ \partial/\partial z & 0 & \partial/\partial x\end{bmatrix}\ (6\times3).
```

> **In class (p. 183):** for the cube element the physical and natural coordinates coincide ("$`x = \xi`$, $`y = \eta`$, $`z = \zeta`$"), so the derivatives are taken directly with respect to $`\xi`$, $`\eta`$, $`\zeta`$. Section 11.6 removes this simplification.

Then $`\underline{\varepsilon} = [D][f]\underline{x}_k = [B]\underline{x}_k`$ with $`[B] = [D][f]`$ ($`6\times24`$, derivatives of the shape functions), and
```math
V_k = \frac12\int_{Vol}\underline{\varepsilon}^T[E]\underline{\varepsilon}\,dVol = \frac12\underline{x}_k^T\underbrace{\left(\int_{Vol}[B]^T[E][B]\,dVol\right)}_{[k_k]\ (24\times24)}\underline{x}_k .
```
Same structure as the beam: $`\int[f'']^TEI[f'']`$ there, $`\int[B]^T[E][B]`$ here.

## 11.5 Assembly and equations of motion (p. 184)

Exactly as in L10, steps 7–10: $`[m] = \sum_k[E_k]^T[m_k][E_k]`$, $`[k] = \sum_k[E_k]^T[k_k][E_k]`$, external forces through virtual work, $`[c] = \alpha[m] + \beta[k]`$, partition into free and constrained dofs:
```math
[m]\ddot{\underline{x}} + [c]\dot{\underline{x}} + [k]\underline{x} = \underline{f},\qquad [m] = \begin{bmatrix}[m_{FF}] & [m_{FC}]\\ [m_{CF}] & [m_{CC}]\end{bmatrix}.
```
No local → global rotation is needed: the nodal dofs are already displacements along the global axes.

## 11.6 Distorted elements: isoparametric mapping (pp. 184–185)

> **In class (p. 184):** "Until now we have considered a perfect world, but it is not like that in reality": real meshes are made of **distorted hexahedra**.

The master cube is mapped onto the real element with the node coordinates $`(x_i, y_i, z_i)`$:
```math
x(\xi,\eta,\zeta) = \sum_{i=1}^8N_i(\xi,\eta,\zeta)\,x_i,\qquad y = \sum_{i=1}^8N_iy_i,\qquad z = \sum_{i=1}^8N_iz_i .
```
**Isoparametric** element: the same functions for geometry and displacements, $`N_i = f_i`$. Each point $`P`$ of the cube goes to a point $`P'`$ of the real element.

**Problem 1: derivatives.** $`[B]`$ needs $`\partial f_i/\partial x`$, but the $`f_i`$ are known as functions of $`\xi, \eta, \zeta`$. Chain rule:
```math
\frac{\partial f_i}{\partial\xi} = \frac{\partial f_i}{\partial x}\frac{\partial x}{\partial\xi} + \frac{\partial f_i}{\partial y}\frac{\partial y}{\partial\xi} + \frac{\partial f_i}{\partial z}\frac{\partial z}{\partial\xi}\quad(\text{same for }\eta,\ \zeta),
```
```math
\begin{Bmatrix}\partial f_i/\partial\xi\\ \partial f_i/\partial\eta\\ \partial f_i/\partial\zeta\end{Bmatrix} = \underbrace{\begin{bmatrix}\partial x/\partial\xi & \partial y/\partial\xi & \partial z/\partial\xi\\ \partial x/\partial\eta & \partial y/\partial\eta & \partial z/\partial\eta\\ \partial x/\partial\zeta & \partial y/\partial\zeta & \partial z/\partial\zeta\end{bmatrix}}_{[J]\ (3\times3)}\begin{Bmatrix}\partial f_i/\partial x\\ \partial f_i/\partial y\\ \partial f_i/\partial z\end{Bmatrix}\ \Rightarrow\ \begin{Bmatrix}\partial f_i/\partial x\\ \partial f_i/\partial y\\ \partial f_i/\partial z\end{Bmatrix} = [J]^{-1}\begin{Bmatrix}\partial f_i/\partial\xi\\ \partial f_i/\partial\eta\\ \partial f_i/\partial\zeta\end{Bmatrix}.
```
The entries of $`[J]`$ are easy to compute from the mapping: $`\partial x/\partial\xi = \sum_i(\partial N_i/\partial\xi)\,x_i`$, etc.

> **In class (p. 185):** the matrix written in the notes has entries $`\partial\xi/\partial x`$, $`\partial\eta/\partial x`$, …: that matrix is $`[J]^{-1}`$ (the derivatives of the natural coordinates with respect to the physical ones). It is not known directly, because the inverse mapping $`\xi(x, y, z)`$ is not available in closed form: you compute $`[J]`$ from the mapping and invert it numerically. If asked, say it this way.

**Problem 2: the volume.** The integrals are done on the master cube:
```math
dVol = \det[J]\,d\xi\,d\eta\,d\zeta,\qquad [k_k] = \int_{-1}^1\!\int_{-1}^1\!\int_{-1}^1[B]^T[E][B]\det[J]\,d\xi\,d\eta\,d\zeta,
```
and the same for $`[m_k]`$. In practice, **Gauss quadrature** ($`2\times2\times2`$ points for the trilinear hexahedron).

**Excessive distortion (p. 185).** $`\det[J] \neq 0`$ is required. If the element is too distorted, e.g. two nodes coincide ("two points coincide"), the mapping is not one-to-one, $`\det[J] = 0`$ and $`[J]`$ is **singular**. Even before that, a badly shaped element makes $`[J]`$ ill-conditioned and "may cause numerical errors". Mesh generators check element quality (aspect ratio, angles, $`\det[J] \gt 0`$ everywhere).

## Extras for a top-grade answer

- **The beam element is the same recipe:** with the beam kinematics (rigid section), $`\underline{\varepsilon}`$ reduces to $`u'`$ and $`-y\,v''`$, and $`\int[B]^T[E][B]\,dVol`$ reduces to $`\int EA\,f_u'f_u'^T + \int EI\,f_v''f_v''^T`$ of L10.
- **Rigid-body modes:** before constraints, $`[k_k]`$ of one element (and $`[k]`$ of the free structure) is singular with 6 zero eigenvalues: 3 translations and 3 rotations give $`\underline{\varepsilon} = 0`$ and no strain energy. Constraints remove them ($`[k_{FF}]`$ positive definite).
- **Cost:** 3 dof per node and several elements through the thickness give very large matrices. For slender parts, beams or shells are far cheaper; solid elements are for compact bodies, joints, local stress concentrations.
- **Tetrahedron:** the 4-node tetrahedron has linear shape functions, so constant strain inside the element (stiffer, needs finer meshes); it is used because any geometry can be meshed automatically with tetrahedra.

## On your blackboard (L11)

- [ ] Master hexahedron, nodes at $`(\pm1, \pm1, \pm1)`$, 24 dof
- [ ] $`f_i = \frac18(1 + \xi\xi_i)(1 + \eta\eta_i)(1 + \zeta\zeta_i)`$ and the check $`f_i(\text{node } j) = \delta_{ij}`$
- [ ] $`\underline{u} = [f]\underline{x}_k`$ (sizes $`3\times1 = 3\times24 \cdot 24\times1`$)
- [ ] $`[m_k] = \int[f]^T\rho[f]\,dVol`$
- [ ] Clapeyron, $`\underline{\sigma}`$ and $`\underline{\varepsilon}`$ (3 normal + 3 shear), $`[E]^{-1}`$ and $`[E]`$
- [ ] $`[D]`$, $`[B] = [D][f]`$, $`[k_k] = \int[B]^T[E][B]\,dVol`$
- [ ] Isoparametric mapping, chain rule with $`[J]`$, $`dVol = \det[J]\,d\xi\,d\eta\,d\zeta`$
- [ ] Distorted element: $`\det[J] = 0`$ when two nodes coincide

## Likely oral questions (L11)

> **Model answers:** chapter **A11** at the end of the notes (`notes/A11_oral_answers_L11.md`), with a checklist of key points and a score sheet. Answer first, then compare.

1. **When do you need solid elements? What changes compared with beams?**
2. **Write the shape functions of the 8-node hexahedron and prove their property.**
3. **Derive the mass and stiffness matrices of a solid element.**
4. **Write the constitutive matrix. Which entries are normal and which shear?**
5. **What is an isoparametric element? What is the Jacobian used for?**
6. **What happens with a badly distorted element?**

> **Exam:** "why is $`[k_k]`$ singular?" (rigid-body motions do not deform the element); "why only displacements and no rotations?" (a point of a continuum has 3 dof); "which matrix do you compute directly, $`[J]`$ or $`[J]^{-1}`$?" ($`[J]`$, from the mapping; then invert).
