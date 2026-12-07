# A12 — Model answers: oral questions of L12

*Questions: L12, "Likely oral questions" and the follow-ups in its Exam box · Theory: L12 §12.1–12.5*

Use them as in A01: answer first, then compare, tick the key points, score 0–2 per question, and add up at the end.

## A12.1 Derive the kinetic energy of a rigid body in space

**At the blackboard.** Rivals between a point $`P`$ and the centre of mass $`G`$, with the cross product as a skew-symmetric matrix:
```math
\underline{v}_P = \underline{v}_G + [\tilde{x}_{PG}]\,\underline{\omega},\qquad [\tilde{x}_{PG}] = \begin{bmatrix}0 & z_P & -y_P\\ -z_P & 0 & x_P\\ y_P & -x_P & 0\end{bmatrix}\quad(P - G = \{x_P, y_P, z_P\}).
```
```math
T = \frac12\int_{Vol}\rho\,\underline{v}_P^T\underline{v}_P\,dVol = \frac12\int\rho\left(\underline{v}_G + [\tilde{x}]\underline{\omega}\right)^T\left(\underline{v}_G + [\tilde{x}]\underline{\omega}\right)dVol .
```
$`\underline{v}_G`$ and $`\underline{\omega}`$ are the same for all points and come out of the integrals. Four terms:

- $`\frac12\underline{v}_G^T(\int\rho\,dVol)\underline{v}_G = \frac12m\underline{v}_G^T\underline{v}_G`$;
- two cross terms with $`\int\rho[\tilde{x}]\,dVol`$, whose entries are $`\int\rho x\,dVol`$, $`\int\rho y\,dVol`$, $`\int\rho z\,dVol`$: the first moments about $`G`$, **zero by definition of centre of mass**;
- $`\frac12\underline{\omega}^T(\int\rho[\tilde{x}]^T[\tilde{x}]\,dVol)\underline{\omega}`$, which defines the inertia tensor.

**König's theorem:**
```math
T = \frac12m\,\underline{v}_G^T\underline{v}_G + \frac12\underline{\omega}^T[J_G]\underline{\omega},\qquad [J_G] = \int\rho[\tilde{x}]^T[\tilde{x}]\,dVol .
```
In practice: translations in the global frame, rotations in the body frame, $`T = \frac12m(\underline{v}_G^G)^T\underline{v}_G^G + \frac12(\underline{\omega}^L)^T[J_G^L]\underline{\omega}^L`$. Planar limit: $`\frac12mv_G^2 + \frac12J_{Gzz}\dot{\rho}^2`$ (L01).

**Key points.**

- [ ] Rivals in matrix form with the skew matrix
- [ ] Four terms; the cross terms vanish because $`G`$ is the centre of mass
- [ ] $`[J_G] = \int\rho[\tilde{x}]^T[\tilde{x}]`$
- [ ] König's formula; frames used; planar limit

## A12.2 What is the inertia tensor? What are principal axes? How do you find them?

**What to say.**
```math
[J_G] = \begin{bmatrix}J_{xx} & J_{xy} & J_{xz}\\ J_{yx} & J_{yy} & J_{yz}\\ J_{zx} & J_{zy} & J_{zz}\end{bmatrix},\qquad J_{xx} = \int\rho(y^2 + z^2)\,dVol,\quad J_{xy} = -\int\rho xy\,dVol,\ \dots
```
Diagonal: **moments of inertia** (mass times squared distance from each axis). Off-diagonal: **products of inertia** (sign convention: here with the minus inside). It is the 3D generalisation of $`J`$: it maps $`\underline{\omega}`$ into the angular momentum, $`\underline{K}_G = [J_G]\underline{\omega}`$, which in general is **not parallel** to $`\underline{\omega}`$. Symmetric and positive definite. Its entries depend on the axes: constant in the **body** frame, variable in the global frame.

**Principal axes:** the axes in which $`[J_G]`$ is diagonal (products of inertia zero). Since $`[J_G]`$ is symmetric, its eigenvalues are real (principal moments) and its eigenvectors are orthogonal (principal directions): solve $`([J_G] - J[I])\underline{e} = \underline{0}`$, $`\det([J_G] - J[I]) = 0`$. Shortcut: a **symmetry plane** of the body contains two principal axes and is perpendicular to the third (the products with respect to that plane vanish); an axis of symmetry is principal. About a principal axis, rotation gives $`\underline{K}`$ parallel to $`\underline{\omega}`$: no rotating couple (key for balancing, A12.7).

**Key points.**

- [ ] Definition of moments and products of inertia
- [ ] Symmetric, positive definite; $`\underline{K} = [J]\underline{\omega}`$ not parallel to $`\underline{\omega}`$
- [ ] Principal axes = eigenvectors (real, orthogonal because symmetric)
- [ ] Symmetry shortcut; constant in the body frame

## A12.3 Why can't a 3D orientation be described by three independent rotations like a vector?

**What to say.** Because **finite rotations do not commute**: they do not add like vectors. Example: rotate a book by 90° about $`x`$ then 90° about $`y`$; then start again in the opposite order: the two final positions are different. In matrix terms, $`[\Lambda_x][\Lambda_y] \neq [\Lambda_y][\Lambda_x]`$. So orientation needs three angles applied in a **defined order** about defined axes: the **Cardan angles** $`\sigma`$ about $`x^G`$, then $`\beta`$ about the new $`y^I`$, then $`\rho`$ about the new $`z^{II}`$; the total rotation is the product $`[\Lambda_{G\text{-}L}] = [\Lambda_{G\text{-}I}][\Lambda_{I\text{-}II}][\Lambda_{II\text{-}L}]`$, orthogonal, so its inverse is its transpose. **Infinitesimal** rotations instead commute (second-order differences vanish), so angular **velocities** do add as vectors: this is what we use to get $`\underline{\omega}`$ (A12.4).

**Key points.**

- [ ] Finite rotations not commutative (example)
- [ ] Ordered sequence: Cardan angles, axes of each step
- [ ] Product of elementary matrices, orthogonal
- [ ] Infinitesimal rotations and angular velocities do add

## A12.4 How do you get the angular velocity from the Cardan angles? When does it fail?

**What to say.** $`\vec{\omega}`$ is the vector sum of $`\dot{\sigma}`$ along $`x^G`$, $`\dot{\beta}`$ along $`y^I`$ and $`\dot{\rho}`$ along $`z^{II} = z^L`$. These three axes are not orthogonal in general, so each term must be projected on the same frame with the rotation matrices:
```math
\underline{\omega}^G = \begin{Bmatrix}\dot{\sigma}\\ 0\\ 0\end{Bmatrix} + [\Lambda_{G\text{-}I}]\left(\begin{Bmatrix}0\\ \dot{\beta}\\ 0\end{Bmatrix} + [\Lambda_{I\text{-}II}]\begin{Bmatrix}0\\ 0\\ \dot{\rho}\end{Bmatrix}\right) = [A^G]\dot{\underline{\theta}},\qquad [A^G] = \begin{bmatrix}1 & 0 & \sin\beta\\ 0 & \cos\sigma & -\sin\sigma\cos\beta\\ 0 & \sin\sigma & \cos\sigma\cos\beta\end{bmatrix}.
```
Similarly $`\underline{\omega}^L = [A^L]\dot{\underline{\theta}}`$ in the body frame. So **the derivatives of the Cardan angles are not the components of** $`\underline{\omega}`$ (only for $`\sigma = \beta = 0`$, $`[A^G] = [I]`$).

**It fails** when $`\det[A] = \cos\beta = 0`$, i.e. $`\beta = \pm90°`$ (**gimbal lock**): $`z^L`$ becomes parallel to $`x^G`$, $`\sigma`$ and $`\rho`$ are rotations about the same axis, one orientation dof is lost and $`\dot{\underline{\theta}}`$ cannot be found from $`\underline{\omega}`$. Remedy: choose the sequence so that the singularity is far from the expected motion (or use quaternions).

**Key points.**

- [ ] $`\underline{\omega}`$ as sum of three rates about non-orthogonal axes
- [ ] Projection with the elementary matrices → $`[A^G]`$ (or $`[A^L]`$)
- [ ] $`\dot{\underline{\theta}} \neq \underline{\omega}`$
- [ ] $`\det[A] = \cos\beta`$, gimbal lock at $`\beta = \pm90°`$, meaning and remedy

## A12.5 Write the mass matrix of a free rigid body. When is it block-diagonal?

**What to say.** Coordinates: 3 translations of a body point $`O`$ in the global frame + 3 Cardan angles, $`\underline{x} = \{\underline{x}_O^G;\ \underline{\theta}\}`$. Rivals from $`O`$ to $`G`$, with $`G - O`$ constant in the body frame:
```math
\underline{v}_G^G = \dot{\underline{x}}_O^G + [\Lambda_{G\text{-}L}][\tilde{x}_G^L][A^L]\dot{\underline{\theta}},\qquad \underline{\omega}^L = [A^L]\dot{\underline{\theta}} .
```
Into König, $`T = \frac12\dot{\underline{x}}^T[M(\underline{x})]\dot{\underline{x}}`$ with
```math
[M] = \begin{bmatrix}m[I] & [E]\\ [E]^T & [A^L]^T[J_O^L][A^L]\end{bmatrix},\qquad [E] = m[\Lambda_{G\text{-}L}][\tilde{x}_G^L][A^L],\qquad [J_O^L] = [J_G^L] + m[\tilde{x}_G^L]^T[\tilde{x}_G^L].
```
$`[J_O^L]`$ is the inertia tensor about $`O`$ (3D parallel-axis theorem: Huygens–Steiner on the diagonal, $`-mx_Gy_G`$ etc. on the products). $`[E]`$ couples translations and rotations.

**Block-diagonal** if $`O = G`$ (reference point at the centre of mass): $`[E] = [0]`$. $`[M]`$ depends on the angles (through $`[A^L]`$ and $`[\Lambda]`$): the equations of motion are **nonlinear** (gyroscopic terms); linearise around a reference motion if needed (L01).

**Key points.**

- [ ] 6 coordinates: $`\underline{x}_O^G`$ and Cardan angles
- [ ] $`\underline{v}_G`$ and $`\underline{\omega}^L`$ in terms of $`\dot{\underline{x}}`$
- [ ] $`[M]`$ with $`[E]`$ and $`[J_O^L]`$ (parallel-axis)
- [ ] Block-diagonal iff $`O = G`$; depends on angles → nonlinear

## A12.6 How do you compute the reactions of a rotor with Lagrange's equations?

**What to say.** Rotor on a fixed axis $`z`$: spherical hinge in $`A`$ (3 reactions), double cart in $`B`$ (2 reactions), $`G`$ at distance $`e`$ from the axis. 6 coordinates − 5 constraints = 1 dof ($`\rho`$). **Trick:** keep **all 6 coordinates** in Lagrange, with $`\underline{x}_C = \{x_O, y_O, z_O, \sigma, \beta\} = \underline{0}`$ imposed only **after** differentiating; the reactions enter as non-conservative forces through their virtual work:
```math
\delta W_{nc} = \delta\underline{x}_A^T\underline{R}_A + \delta\underline{x}_B^T\underline{R}_B = \delta\underline{x}^T\underline{Q}_{nc},
```
```math
\underline{Q}_{nc} = \{R_{Ax} + R_{Bx},\ R_{Ay} + R_{By},\ R_{Az},\ d_1R_{Ay} - d_2R_{By},\ -d_1R_{Ax} + d_2R_{Bx},\ 0\}^T :
```
the resultant of the reactions and their moments about $`x`$ and $`y`$ through $`O`$ (zero about $`z`$: they cross the axis). Lagrange with the full $`[M]`$ (only $`\dot{\rho} \neq 0`$, so only its 6th column matters):
```math
\frac{d}{dt}\left(\frac{\partial T}{\partial\dot{\underline{x}}}\right)^T = ①\,\ddot{\rho} + ②\,\dot{\rho}^2 = \underline{Q}_{nc}.
```
**Result:** 6 equations: the **6th** is the equation of motion ($`J_{Ozz}\ddot{\rho} = 0`$, so $`\dot{\rho} = \Omega`$), the other **5** give the **reactions**. With $`\ddot{\rho} = 0`$:
```math
R_{Ax} + R_{Bx} = -me\Omega^2\cos\rho,\qquad R_{Ay} + R_{By} = -me\Omega^2\sin\rho,\qquad R_{Az} = 0,
```
```math
d_1R_{Ay} - d_2R_{By} = -\Omega^2(J_{xz}\sin\rho + J_{yz}\cos\rho),\qquad -d_1R_{Ax} + d_2R_{Bx} = \Omega^2(J_{xz}\cos\rho - J_{yz}\sin\rho).
```
Newton reading: force balance with the centrifugal force of $`G`$; moment balance with the inertia couple from the products of inertia.

**Key points.**

- [ ] System: constraints, 1 dof; keep all 6 coordinates
- [ ] Reactions through virtual work → $`\underline{Q}_{nc}`$ (resultant and moments)
- [ ] 6th row = motion, rows 1–5 = reactions
- [ ] Result: rotating force $`me\Omega^2`$ and couple $`\Omega^2J_{xz}`$, $`\Omega^2J_{yz}`$

## A12.7 When is a rotor balanced? Static vs dynamic unbalance

**What to say.** Balanced = no rotating reactions at the bearings. From A12.6:
```math
\text{balanced}\iff e = 0\ \ \text{and}\ \ J_{xz} = J_{yz} = 0,
```
i.e. (1) the **centre of mass on the axis** and (2) the axis is a **principal axis of inertia**.

- **Static unbalance:** $`e \neq 0`$. A rotating force $`me\Omega^2`$ (the centrifugal force of $`G`$). Visible **without rotation**: on knife edges the heavy side goes down. Corrected with one mass in one plane.
- **Dynamic (couple) unbalance:** $`e = 0`$ but $`J_{xz}`$ or $`J_{yz} \neq 0`$ (axis not principal, e.g. a disc mounted tilted on the shaft). Zero resultant but a rotating **couple** $`\Omega^2J_{xz}`$, $`\Omega^2J_{yz}`$: the two bearing reactions are equal and opposite. Visible **only when spinning**. Correction needs masses in **two planes** (balancing machine).

Both grow with $`\Omega^2`$: high-speed rotors (turbines, wheels, spindles) must be balanced. Reactions rotating with the rotor are a harmonic excitation at $`\Omega`$ for the supports.

**Key points.**

- [ ] Two conditions: $`e = 0`$, axis principal
- [ ] Static: rotating force $`me\Omega^2`$, visible at rest, one plane
- [ ] Dynamic: rotating couple, only when spinning, two planes
- [ ] $`\Omega^2`$ growth; harmonic excitation of the supports

## A12.8 Follow-up: centre of mass on the axis, are the bearing reactions zero?

**Answer.** Not necessarily. $`e = 0`$ removes the resultant force ($`R_{Ax} + R_{Bx} = 0`$, $`R_{Ay} + R_{By} = 0`$), but if the axis is **not principal** ($`J_{xz}`$ or $`J_{yz} \neq 0`$) a **rotating couple** remains: the angular momentum $`[J]\underline{\omega}`$ is not parallel to $`\underline{\omega}`$ and rotates with the body, so its derivative is a moment that the bearings must provide with two equal and opposite forces, $`R_A = -R_B`$, of magnitude $`\Omega^2\sqrt{J_{xz}^2 + J_{yz}^2}/(d_1 + d_2)`$. Example: a disc mounted slightly tilted on a shaft, or two equal masses on opposite sides of the axis at different heights.

**Key points.**

- [ ] No resultant, but a rotating couple if products of inertia are non-zero
- [ ] Equal and opposite reactions; magnitude with $`d_1 + d_2`$
- [ ] Physical reason: $`\underline{K}`$ not parallel to $`\underline{\omega}`$; example

## A12.9 Follow-up: why compute [J] in the body frame?

**Answer.** In the body (local) frame the mass distribution does not move: the coordinates of every point are **constant**, so $`[J_G^L]`$ is a **constant** matrix, computed once (from CAD or handbooks). In the global frame it changes with the orientation: $`[J_G^G] = [\Lambda_{G\text{-}L}][J_G^L][\Lambda_{G\text{-}L}]^T`$, a function of the angles. That is why König is written with $`\underline{v}_G`$ in the global frame (translations are simplest there) and $`\underline{\omega}`$ in the body frame (rotations, with constant inertia). The price is $`\underline{\omega}^L = [A^L]\dot{\underline{\theta}}`$.

**Key points.**

- [ ] Constant in the body frame
- [ ] Global: $`[\Lambda][J^L][\Lambda]^T`$, changes with orientation
- [ ] Translations global, rotations local

## A12.10 Follow-up: how do the reactions scale with speed?

**Answer.** With $`\Omega^2`$: the unbalance force is $`me\Omega^2`$ (centripetal acceleration $`e\Omega^2`$ of $`G`$), and the unbalance couple is $`\Omega^2J_{xz}`$, $`\Omega^2J_{yz}`$ (both from the term ② $`\dot{\rho}^2`$). Doubling the speed multiplies the reactions by 4. So a small residual unbalance, negligible at low speed, becomes large at high speed: tolerances on balancing are stricter for high-speed rotors (balancing grades are given as $`e\Omega`$). The reactions also **rotate** at $`\Omega`$: a harmonic force on the supports, which can excite their resonances.

**Key points.**

- [ ] $`\propto\Omega^2`$ for both force and couple (term in $`\dot{\rho}^2`$)
- [ ] Consequence for high-speed rotors
- [ ] Rotating at $`\Omega`$: harmonic excitation of supports

## Score sheet (L12)

| Question | Score (0–2) |
| --- | --- |
| A12.1 Kinetic energy (König) | |
| A12.2 Inertia tensor, principal axes | |
| A12.3 Finite rotations | |
| A12.4 Angular velocity, gimbal lock | |
| A12.5 Mass matrix of a free body | |
| A12.6 Rotor reactions with Lagrange | |
| A12.7 Balancing | |
| A12.8 CoM on the axis | |
| A12.9 [J] in the body frame | |
| A12.10 Scaling with speed | |
| **Total** | **/ 20** |

**Level:** 17–20, ready for a top answer on L12; 12–16, solid, revise the points you missed; below 12, study L12 §12.2–12.5 again (König, Cardan angles and the rotor example are the three pillars of this lesson).
