# A11 — Model answers: oral questions of L11

*Questions: L11, "Likely oral questions" and the follow-ups in its Exam box · Theory: L11 §11.1–11.6*

Use them as in A01: answer first, then compare, tick the key points, score 0–2 per question, and add up at the end.

## A11.1 When do you need solid elements? What changes compared with beams?

**What to say.** Beams (one dimension prevails) and plates/shells (one dimension small) rest on kinematic assumptions: a beam section moves as a rigid body. When **no dimension prevails** (compact bodies: engine blocks, joints, thick components, local stress concentrations) these assumptions fail and we need **3D (solid) elements**: tetrahedra or hexahedra.

**What changes:**

| | Beam element | Solid element (hexahedron) |
| --- | --- | --- |
| nodal dof | $`u, v, \vartheta`$ (displacements + rotation) | $`u, v, w`$ only |
| nodes per element | 2 | 8 (vertices) |
| element dof | 6 (plane) | 24 |
| shape functions | linear (axial), cubic (bending), exact in statics | trilinear in $`(\xi, \eta, \zeta)`$ |
| constitutive law | $`EA`$, $`EI`$ | full 3D Hooke, $`6\times6`$ matrix $`[E]`$ |
| geometry | straight element, rotation local → global | distorted shape, isoparametric mapping |

**What stays the same:** the recipe of L10: shape functions → $`T`$ and $`V`$ → element matrices → assembly → damping → partition → solution. No local → global rotation is needed (the dof are already along global axes). Price: many dof (3 per node, several elements through the thickness).

**Key points.**

- [ ] When: no dimension prevails; beam/plate kinematics invalid
- [ ] Only displacements as nodal dof
- [ ] 8 nodes, 24 dof, trilinear shape functions, 3D Hooke, isoparametric mapping
- [ ] Same L10 recipe; cost

## A11.2 Write the shape functions of the 8-node hexahedron and prove their property

**At the blackboard.** Master cube $`(\xi, \eta, \zeta) \in [-1, 1]^3`$, node $`i`$ at $`(\xi_i, \eta_i, \zeta_i)`$ with each coordinate $`\pm1`$ (node 1 at $`(-1, -1, -1)`$, node 2 at $`(1, -1, -1)`$, …). Displacement of a point: $`u = \sum_if_iu_i`$, and the same for $`v`$, $`w`$.
```math
f_i(\xi,\eta,\zeta) = \frac18(1 + \xi\xi_i)(1 + \eta\eta_i)(1 + \zeta\zeta_i).
```
**Property:** $`f_i(\text{node } j) = \delta_{ij}`$ (Kronecker delta), needed so that the displacement at node $`j`$ is exactly $`u_j`$.

- At its own node, $`\xi = \xi_i`$ and $`\xi_i^2 = 1`$: each factor is 2, $`f_i = \frac18\cdot2\cdot2\cdot2 = 1`$.
- At any other node $`j`$, at least one coordinate has the opposite sign, e.g. $`\xi_j = -\xi_i`$: that factor is $`1 - 1 = 0`$, so $`f_i = 0`$.

**Further properties.** Each $`f_i`$ is linear in each coordinate separately (8 terms: $`1, \xi, \eta, \zeta, \xi\eta, \eta\zeta, \zeta\xi, \xi\eta\zeta`$, for 8 nodes); $`\sum_if_i = 1`$ everywhere, so a rigid translation is represented exactly; along an edge only the two end functions are non-zero and vary linearly, so two elements sharing a face have the same displacement on it (**compatible** mesh, no gaps). Matrix form: $`\underline{u} = [f]\underline{x}_k`$, with $`[f]`$ of size $`3\times24`$.

**Key points.**

- [ ] Master cube and node coordinates $`\pm1`$
- [ ] Trilinear formula
- [ ] Proof: 1 at own node, 0 at the others (one factor vanishes)
- [ ] Trilinear terms, sum equal to 1, compatibility; $`[f]`$ $`3\times24`$

## A11.3 Derive the mass and stiffness matrices of a solid element

**Mass.** $`\underline{u} = [f]\underline{x}_k(t)`$, $`\dot{\underline{u}} = [f]\dot{\underline{x}}_k`$:
```math
T_k = \frac12\int_{Vol}\rho\,\dot{\underline{u}}^T\dot{\underline{u}}\,dVol = \frac12\dot{\underline{x}}_k^T\left(\int_{Vol}[f]^T\rho[f]\,dVol\right)\dot{\underline{x}}_k\ \Rightarrow\ [m_k] = \int_{Vol}[f]^T\rho[f]\,dVol\ (24\times24).
```
**Stiffness.** Clapeyron: $`V_k = \frac12\int\underline{\varepsilon}^T\underline{\sigma}\,dVol`$ with $`\underline{\varepsilon}`$, $`\underline{\sigma}`$ vectors of 6 components. Constitutive law $`\underline{\sigma} = [E]\underline{\varepsilon}`$. Strain–displacement $`\underline{\varepsilon} = [D]\underline{u}`$, with $`[D]`$ the $`6\times3`$ operator of the derivatives ($`\partial/\partial x`$ on $`u`$ for $`\varepsilon_x`$, …, $`\partial/\partial y`$ on $`u`$ and $`\partial/\partial x`$ on $`v`$ for $`\gamma_{xy}`$, …). So $`\underline{\varepsilon} = [D][f]\underline{x}_k = [B]\underline{x}_k`$, $`[B]`$ of size $`6\times24`$:
```math
V_k = \frac12\underline{x}_k^T\left(\int_{Vol}[B]^T[E][B]\,dVol\right)\underline{x}_k\ \Rightarrow\ [k_k] = \int_{Vol}[B]^T[E][B]\,dVol\ (24\times24).
```
Both symmetric; $`[m_k]`$ positive definite, $`[k_k]`$ positive semi-definite (A11.7). Same structure as the beam: $`\int\underline{f}''EI\underline{f}''^T`$ there, $`\int[B]^T[E][B]`$ here. For a distorted element the integrals are done on the master cube with $`dVol = \det[J]\,d\xi\,d\eta\,d\zeta`$ and Gauss quadrature ($`2\times2\times2`$ points).

**Key points.**

- [ ] $`T_k`$ with $`[f]`$ → $`[m_k] = \int[f]^T\rho[f]`$
- [ ] Clapeyron with 6-component vectors
- [ ] $`\underline{\varepsilon} = [D]\underline{u} = [B]\underline{x}_k`$
- [ ] $`[k_k] = \int[B]^T[E][B]`$; sizes; parallel with the beam

## A11.4 Write the constitutive matrix. Which entries are normal and which shear?

**At the blackboard.** Generalised Hooke (L05), $`\underline{\varepsilon} = [E]^{-1}\underline{\sigma}`$ with $`\underline{\sigma} = \{\sigma_x, \sigma_y, \sigma_z, \tau_{xy}, \tau_{yz}, \tau_{zx}\}^T`$:
```math
[E]^{-1} = \begin{bmatrix}\frac1E & -\frac{\nu}{E} & -\frac{\nu}{E} & 0 & 0 & 0\\ -\frac{\nu}{E} & \frac1E & -\frac{\nu}{E} & 0 & 0 & 0\\ -\frac{\nu}{E} & -\frac{\nu}{E} & \frac1E & 0 & 0 & 0\\ 0 & 0 & 0 & \frac1G & 0 & 0\\ 0 & 0 & 0 & 0 & \frac1G & 0\\ 0 & 0 & 0 & 0 & 0 & \frac1G\end{bmatrix}.
```
Inverting:
```math
[E] = \begin{bmatrix}[E_1] & [0]\\ [0] & G[I]\end{bmatrix},\qquad [E_1] = \frac{E}{(1 + \nu)(1 - 2\nu)}\begin{bmatrix}1 - \nu & \nu & \nu\\ \nu & 1 - \nu & \nu\\ \nu & \nu & 1 - \nu\end{bmatrix},\qquad G = \frac{E}{2(1 + \nu)}.
```
**What to say.** The upper-left $`3\times3`$ block links **normal** stresses and normal strains: full, because of the Poisson effect (a strain in $`x`$ comes with stresses in $`y`$ and $`z`$). The lower-right block links **shear** stresses and shear angles: diagonal, $`\tau = G\gamma`$. The off-diagonal blocks are **zero**: for an isotropic material, normal and shear are uncoupled. Symmetric (as needed for a strain energy), two independent constants ($`E`$, $`\nu`$). As $`\nu \to 0.5`$ (incompressible) $`[E_1]`$ blows up: special elements are needed for rubber-like materials.

**Key points.**

- [ ] $`[E]^{-1}`$ with $`1/E`$, $`-\nu/E`$, $`1/G`$
- [ ] $`[E]`$ with $`[E_1]`$ and $`G[I]`$
- [ ] Normal block full (Poisson), shear block diagonal, zero coupling blocks (isotropy)
- [ ] Symmetric, two constants; incompressible limit

## A11.5 What is an isoparametric element? What is the Jacobian used for?

**What to say.** Real meshes contain **distorted** hexahedra, not cubes. The master cube is mapped onto the real element with the node coordinates:
```math
x(\xi,\eta,\zeta) = \sum_{i=1}^8N_ix_i,\qquad y = \sum_{i=1}^8N_iy_i,\qquad z = \sum_{i=1}^8N_iz_i .
```
**Isoparametric** = the same functions describe the geometry and the displacements: $`N_i = f_i`$.

**The Jacobian is used for two things.**

1. **Derivatives.** $`[B]`$ needs $`\partial f_i/\partial x`$, but the $`f_i`$ are known in $`(\xi, \eta, \zeta)`$. Chain rule:
```math
\begin{Bmatrix}\partial f_i/\partial\xi\\ \partial f_i/\partial\eta\\ \partial f_i/\partial\zeta\end{Bmatrix} = [J]\begin{Bmatrix}\partial f_i/\partial x\\ \partial f_i/\partial y\\ \partial f_i/\partial z\end{Bmatrix},\qquad [J] = \begin{bmatrix}\partial x/\partial\xi & \partial y/\partial\xi & \partial z/\partial\xi\\ \partial x/\partial\eta & \partial y/\partial\eta & \partial z/\partial\eta\\ \partial x/\partial\zeta & \partial y/\partial\zeta & \partial z/\partial\zeta\end{bmatrix},
```
so the physical derivatives are $`[J]^{-1}`$ times the natural ones. $`[J]`$ comes from the mapping: $`\partial x/\partial\xi = \sum_i(\partial N_i/\partial\xi)x_i`$.

2. **Volume.** The integrals are moved to the master cube: $`dVol = \det[J]\,d\xi\,d\eta\,d\zeta`$, then Gauss quadrature.

**Key points.**

- [ ] Mapping master cube → real element with node coordinates
- [ ] Isoparametric: same functions for geometry and displacement
- [ ] Jacobian for derivatives (chain rule, invert $`[J]`$)
- [ ] Jacobian for the volume ($`\det[J]`$), Gauss quadrature

## A11.6 What happens with a badly distorted element?

**Answer.** The mapping must be one-to-one: $`\det[J] \gt 0`$ everywhere in the element. If the element is too distorted (e.g. **two nodes coincide**, a face folds over, an angle exceeds 180°), $`\det[J] = 0`$ (or negative) somewhere: $`[J]`$ is **singular**, it cannot be inverted for the derivatives, and the volume integral is wrong (zero or negative volume). Even before that limit, a very distorted or elongated element makes $`[J]`$ **ill-conditioned**: large numerical errors in $`[B]`$, an element that is too stiff or too soft, poor accuracy. That is why mesh generators check element quality (aspect ratio, angles, $`\det[J] \gt 0`$ at the Gauss points) and why you should refine or remesh where quality is poor.

**Key points.**

- [ ] $`\det[J] \gt 0`$ required (one-to-one mapping)
- [ ] Coinciding nodes → $`\det[J] = 0`$, singular $`[J]`$
- [ ] Ill-conditioning before the limit → numerical errors
- [ ] Mesh quality checks

## A11.7 Follow-up: why is [k_k] singular?

**Answer.** A free element (no constraints) can move as a **rigid body**: 3 translations and 3 rotations. These motions give $`\underline{\varepsilon} = \underline{0}`$, so no strain energy: $`V_k = \frac12\underline{x}_k^T[k_k]\underline{x}_k = 0`$ for $`\underline{x}_k \neq \underline{0}`$. Hence $`[k_k]`$ is only positive **semi**-definite, with **6 zero eigenvalues** (rigid-body modes). The same holds for the assembled $`[k]`$ of an unconstrained structure. The constraints remove the rigid motions: $`[k_{FF}]`$ becomes positive definite and invertible. Same as a free–free beam with $`\omega_0 = 0`$ (L06, L08). (In 2D beam elements: 3 rigid-body modes.)

**Key points.**

- [ ] Rigid-body motions give zero strain
- [ ] 6 zero eigenvalues (3 translations + 3 rotations)
- [ ] Constraints make $`[k_{FF}]`$ positive definite; link with free–free $`\omega = 0`$

## A11.8 Follow-up: why only displacements and no rotations?

**Answer.** A material **point** of a 3D continuum has 3 dof: its displacements $`u, v, w`$. Rotations are not independent variables: the local rotation of the material is given by the **displacement gradients** (e.g. $`\frac12(\partial v/\partial x - \partial u/\partial y)`$ about $`z`$). In a beam, instead, a whole **section** is a rigid body represented by one node on the axis, so its rotation is an independent dof needed to describe the axial displacement of the points off the axis ($`u = -y\vartheta`$). In a solid element every point is described directly, so the rotation of a face is given by the different displacements of its nodes.

**Key points.**

- [ ] A point has 3 dof
- [ ] Rotations from displacement gradients
- [ ] Beam: rigid section → rotation needed as a dof

## A11.9 Follow-up: which matrix do you compute directly, [J] or [J]^-1?

**Answer.** $`[J]`$. Its entries come directly from the mapping, $`\partial x/\partial\xi = \sum_i(\partial N_i/\partial\xi)x_i`$ etc., because $`x, y, z`$ are known functions of $`\xi, \eta, \zeta`$. The inverse mapping $`\xi(x, y, z)`$ is **not available in closed form** (trilinear equations), so $`\partial\xi/\partial x`$ cannot be computed directly. So: compute $`[J]`$ at each Gauss point, invert it numerically ($`3\times3`$), and use $`[J]^{-1}`$ to get $`\partial f_i/\partial x`$, $`\partial f_i/\partial y`$, $`\partial f_i/\partial z`$. (The matrix of $`\partial\xi/\partial x`$ entries written in class is $`[J]^{-1}`$.) For the undistorted cube $`[J] = [I]`$ up to a scale.

**Key points.**

- [ ] $`[J]`$ from the mapping, entries as sums over the nodes
- [ ] Inverse mapping not in closed form
- [ ] Invert numerically at each Gauss point

## Score sheet (L11)

| Question | Score (0–2) |
| --- | --- |
| A11.1 When solid elements | |
| A11.2 Shape functions | |
| A11.3 Mass and stiffness | |
| A11.4 Constitutive matrix | |
| A11.5 Isoparametric, Jacobian | |
| A11.6 Distorted element | |
| A11.7 Singular [k_k] | |
| A11.8 Only displacements | |
| A11.9 [J] or its inverse | |
| **Total** | **/ 18** |

**Level:** 15–18, ready for a top answer on L11; 11–14, solid, revise the points you missed; below 11, study L11 §11.2–11.6 again (the recipe is L10's, so learn the differences: 3D Hooke and the Jacobian).
