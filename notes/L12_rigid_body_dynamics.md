# L12 — Dynamics of a rigid body in space

*Handwritten notes pp. 186–199 · Lecture notes Lesson 12*

**In one sentence:** in 3D the moment of inertia becomes a $`3\times3`$ **inertia tensor** and orientation needs an ordered sequence of three angles (Cardan), because finite rotations do not commute; the kinetic energy is still König's $`\frac12mv_G^2 + \frac12\underline{\omega}^T[J_G]\underline{\omega}`$, and applied to a rotor on a fixed axis it gives the two **balancing conditions**.

## 12.1 Velocity of a point in matrix form (p. 186)

Rivals' theorem: $`\vec{v}_P = \vec{v}_G + \vec{\omega}\wedge(P - G)`$, with $`G`$ the centre of mass. With $`P - G = \{x_P, y_P, z_P\}^T`$ the cross product becomes a matrix product:
```math
\underline{v}_P = \underline{v}_G + [\tilde{x}_{PG}]\,\underline{\omega},\qquad [\tilde{x}_{PG}] = \begin{bmatrix}0 & z_P & -y_P\\ -z_P & 0 & x_P\\ y_P & -x_P & 0\end{bmatrix}\ \ (\text{skew-symmetric: }[\tilde{x}]^T = -[\tilde{x}]).
```
Check of the first row: $`z_P\omega_y - y_P\omega_z = (\vec{\omega}\wedge\vec{r})_x`$. $`[\tilde{x}]`$ multiplies $`\underline{\omega}`$, so it represents $`-(P - G)\wedge`$, which equals $`\vec{\omega}\wedge(P - G)`$.

## 12.2 Kinetic energy and inertia tensor (pp. 187–188)

```math
T = \frac12\int_{Vol}\rho\,\underline{v}_P^T\underline{v}_P\,dVol = \frac12\int_{Vol}\rho\left(\underline{v}_G + [\tilde{x}_{PG}]\underline{\omega}\right)^T\left(\underline{v}_G + [\tilde{x}_{PG}]\underline{\omega}\right)dVol .
```
$`\underline{v}_G`$ and $`\underline{\omega}`$ are the same for every point, so they come out of the integrals. **Four terms:**
```math
T = \frac12\underline{v}_G^T\left(\int\rho\,dVol\right)\underline{v}_G + \frac12\underline{v}_G^T\left(\int\rho[\tilde{x}_{PG}]dVol\right)\underline{\omega}
```
```math
+ \frac12\underline{\omega}^T\left(\int\rho[\tilde{x}_{PG}]^TdVol\right)\underline{v}_G + \frac12\underline{\omega}^T\left(\int\rho[\tilde{x}_{PG}]^T[\tilde{x}_{PG}]dVol\right)\underline{\omega}.
```

- First term: $`\int\rho\,dVol = m`$.
- Second and third terms: $`\int\rho[\tilde{x}]dVol`$ contains $`\int\rho x\,dVol`$, $`\int\rho y\,dVol`$, $`\int\rho z\,dVol`$, the first moments about $`G`$, which are **zero** by definition of centre of mass.

> **In class (p. 187):** "same mass for the definition of centre of mass": $`\int y\rho\,dVol = 0`$ (the part above the axis through $`G`$ balances the part below), both for $`x`$ and $`y`$ (and $`z`$) ⇒ "these terms can be removed".

- Fourth term (p. 188):
```math
[\tilde{x}]^T[\tilde{x}] = \begin{bmatrix}y^2 + z^2 & -xy & -xz\\ -xy & x^2 + z^2 & -yz\\ -xz & -yz & x^2 + y^2\end{bmatrix}
```
```math
\Rightarrow\ [J_G] = \int\rho[\tilde{x}]^T[\tilde{x}]\,dVol = \begin{bmatrix}J_{Gxx} & J_{Gxy} & J_{Gxz}\\ J_{Gyx} & J_{Gyy} & J_{Gyz}\\ J_{Gzx} & J_{Gzy} & J_{Gzz}\end{bmatrix}.
```

**König's theorem:**
```math
\boxed{T = \frac12\underline{v}_G^T[m]\underline{v}_G + \frac12\underline{\omega}^T[J_G]\underline{\omega}},\qquad [m] = m[I]_{3\times3}.
```

**Inertia tensor.**

- Moments of inertia: $`J_{Gxx} = \int\rho(y^2 + z^2)dVol`$ (distance from the $`x`$ axis squared), similarly $`J_{Gyy}`$, $`J_{Gzz}`$; e.g. $`\int(x^2 + y^2)\rho\,dVol = J_{Gzz}`$ (p. 188).
- Products of inertia: $`J_{Gxy} = J_{Gyx} = -\int\rho xy\,dVol`$, etc. (some books define them without the minus sign and put it in the matrix).
- $`[J_G]`$ is **symmetric** and positive definite. Its entries depend on the axes. **Principal axes of inertia:** the eigenvectors of $`[J_G]`$ (real and orthogonal because the matrix is symmetric); in principal axes $`[J_G]`$ is diagonal. If the body has symmetry planes, the principal axes lie in them (the products of inertia with respect to a symmetry plane are zero).

> **In class (p. 188):** two references, **global** $`(x^G, y^G, z^G)`$ and **local** (body-fixed, $`x^L, y^L, z^L`$). In the local frame "all this block is fixed, so each point is not a function of $`t`$": $`[J_G^L]`$ is **constant**. In the global frame it changes with the orientation. So: translations in the global frame, rotations in the local frame:
> ```math
> T = \frac12\left(\underline{v}_G^G\right)^T[m]\,\underline{v}_G^G + \frac12\left(\underline{\omega}^L\right)^T[J_G^L]\,\underline{\omega}^L .
> ```

## 12.3 Orientation: Cardan angles (pp. 189–191)

Three successive rotations, **in this order**:

1. $`\sigma`$ about $`x^G`$ → frame I ($`x^I = x^G`$);
2. $`\beta`$ about $`y^I`$ → frame II ($`y^{II} = y^I`$);
3. $`\rho`$ about $`z^{II}`$ → local frame L ($`z^L = z^{II}`$).

The order matters because finite rotations are **not commutative** (rotate a book by 90° about $`x`$ then about $`y`$, and then in the opposite order: two different final positions). Infinitesimal rotations, and therefore angular velocities, do add as vectors.

**Rotation matrices.** Notation: $`\underline{a}^X = [\Lambda_{X\text{-}Y}]\,\underline{a}^Y`$ gives the components of a vector in frame X from those in frame Y.
```math
[\Lambda_{G\text{-}I}] = \begin{bmatrix}1 & 0 & 0\\ 0 & \cos\sigma & -\sin\sigma\\ 0 & \sin\sigma & \cos\sigma\end{bmatrix},
```
```math
[\Lambda_{I\text{-}II}] = \begin{bmatrix}\cos\beta & 0 & \sin\beta\\ 0 & 1 & 0\\ -\sin\beta & 0 & \cos\beta\end{bmatrix},\quad [\Lambda_{II\text{-}L}] = \begin{bmatrix}\cos\rho & -\sin\rho & 0\\ \sin\rho & \cos\rho & 0\\ 0 & 0 & 1\end{bmatrix}.
```
Check of the first matrix: the unit vector $`y^I`$ is $`y^G`$ rotated by $`\sigma`$ about $`x`$, so in G it has components $`\{0, \cos\sigma, \sin\sigma\}`$, which is the second column.
```math
\underline{a}^G = [\Lambda_{G\text{-}I}][\Lambda_{I\text{-}II}][\Lambda_{II\text{-}L}]\,\underline{a}^L = [\Lambda_{G\text{-}L}]\,\underline{a}^L,\qquad \underline{a}^L = [\Lambda_{G\text{-}L}]^{-1}\underline{a}^G = [\Lambda_{G\text{-}L}]^T\underline{a}^G = [\Lambda_{L\text{-}G}]\,\underline{a}^G .
```
Each elementary matrix is orthogonal, so the product is orthogonal and its inverse is its transpose (p. 191). Written out (with $`c_\sigma = \cos\sigma`$, $`s_\sigma = \sin\sigma`$, …):
```math
[\Lambda_{G\text{-}L}] = \begin{bmatrix}c_\beta c_\rho & -c_\beta s_\rho & s_\beta\\ c_\sigma s_\rho + s_\sigma s_\beta c_\rho & c_\sigma c_\rho - s_\sigma s_\beta s_\rho & -s_\sigma c_\beta\\ s_\sigma s_\rho - c_\sigma s_\beta c_\rho & s_\sigma c_\rho + c_\sigma s_\beta s_\rho & c_\sigma c_\beta\end{bmatrix}.
```

> **In class (p. 190):** the three matrices are written exactly as above, but labelled $`[\Lambda_{I\text{-}G}]`$, $`[\Lambda_{II\text{-}I}]`$, $`[\Lambda_{L\text{-}II}]`$ with "$`\underline{a}^I = [\Lambda_{I\text{-}G}]\underline{a}^G`$". With those entries they bring components from the **new** frame back to the **old** one, as in the formula above; the matrices from old to new are their transposes. The rest of the class (pp. 191–199: $`[A^G]`$, $`[A^L]`$, $`v_G^G = v_O^G + [\Lambda_{G\text{-}L}][\tilde{x}_G^L]\omega^L`$, $`[E]`$) uses them consistently with this notation, and all those results are correct. If asked, state your convention first and check it on one column.

**Angular velocity (pp. 191–192).** $`\vec{\omega}`$ is the sum of three vectors: $`\dot\sigma`$ along $`x^G`$, $`\dot\beta`$ along $`y^I`$, $`\dot\rho`$ along $`z^{II} = z^L`$. Projecting each on the same frame:
```math
\underline{\omega}^G = \begin{Bmatrix}\dot\sigma\\ 0\\ 0\end{Bmatrix} + [\Lambda_{G\text{-}I}]\left(\begin{Bmatrix}0\\ \dot\beta\\ 0\end{Bmatrix} + [\Lambda_{I\text{-}II}]\begin{Bmatrix}0\\ 0\\ \dot\rho\end{Bmatrix}\right) = [A^G]\,\dot{\underline{\theta}},\qquad [A^G] = \begin{bmatrix}1 & 0 & \sin\beta\\ 0 & \cos\sigma & -\sin\sigma\cos\beta\\ 0 & \sin\sigma & \cos\sigma\cos\beta\end{bmatrix},
```
```math
\underline{\omega}^L = \begin{Bmatrix}0\\ 0\\ \dot\rho\end{Bmatrix} + [\Lambda_{L\text{-}II}]\left(\begin{Bmatrix}0\\ \dot\beta\\ 0\end{Bmatrix} + [\Lambda_{II\text{-}I}]\begin{Bmatrix}\dot\sigma\\ 0\\ 0\end{Bmatrix}\right) = [A^L]\,\dot{\underline{\theta}},\qquad [A^L] = \begin{bmatrix}\cos\rho\cos\beta & \sin\rho & 0\\ -\sin\rho\cos\beta & \cos\rho & 0\\ \sin\beta & 0 & 1\end{bmatrix},
```
with $`\underline{\theta} = \{\sigma, \beta, \rho\}^T`$. **The derivatives of the Cardan angles are not the components of $`\underline{\omega}`$**: you need $`[A]`$. For $`\sigma = \beta = 0`$, $`[A^G] = [I]`$.

**Singularity:** $`\det[A^G] = \det[A^L] = \cos\beta`$, zero for $`\beta = \pm90°`$ (gimbal lock): $`x^G`$ and $`z^L`$ coincide, $`\sigma`$ and $`\rho`$ become rotations about the same axis and one orientation dof is lost.

## 12.4 Free rigid body: 6 coordinates and the mass matrix (pp. 192–194)

Coordinates: 3 translations of a body point $`O`$ (global) + 3 Cardan angles,
```math
\underline{x} = \{x_O^G,\ y_O^G,\ z_O^G,\ \sigma,\ \beta,\ \rho\}^T = \begin{Bmatrix}\underline{x}_O^G\\ \underline{\theta}\end{Bmatrix}.
```
If $`O \neq G`$, Rivals between $`O`$ and $`G`$, with $`[\tilde{x}_G^L]`$ built from $`G - O`$ in the **local** frame (constant there):
```math
\underline{v}_G^G = \underline{v}_O^G + [\Lambda_{G\text{-}L}][\tilde{x}_G^L]\,\underline{\omega}^L = \dot{\underline{x}}_O^G + [\Lambda_{G\text{-}L}][\tilde{x}_G^L][A^L]\dot{\underline{\theta}},\qquad \underline{\omega}^L = [A^L]\dot{\underline{\theta}} .
```
```math
\begin{Bmatrix}\underline{v}_G^G\\ \underline{\omega}^L\end{Bmatrix} = \begin{bmatrix}[I] & [\Lambda_{G\text{-}L}][\tilde{x}_G^L][A^L]\\ [0] & [A^L]\end{bmatrix}\begin{Bmatrix}\dot{\underline{x}}_O^G\\ \dot{\underline{\theta}}\end{Bmatrix},\qquad T = \frac12\begin{Bmatrix}\underline{v}_G^G\\ \underline{\omega}^L\end{Bmatrix}^T\begin{bmatrix}[m] & [0]\\ [0] & [J_G^L]\end{bmatrix}\begin{Bmatrix}\underline{v}_G^G\\ \underline{\omega}^L\end{Bmatrix}.
```
Substituting ($`[m] = m[I]`$ commutes with $`[\Lambda]`$ and $`[\Lambda]^T[\Lambda] = [I]`$):
```math
T = \frac12\dot{\underline{x}}^T[M(\underline{x})]\dot{\underline{x}},\qquad [M] = \begin{bmatrix}[m] & [E]\\ [E]^T & [A^L]^T[J_O^L][A^L]\end{bmatrix},\qquad [E] = [m][\Lambda_{G\text{-}L}][\tilde{x}_G^L][A^L],
```
```math
[J_O^L] = [\tilde{x}_G^L]^T[m][\tilde{x}_G^L] + [J_G^L]\qquad(\text{3D parallel-axis theorem: inertia tensor about } O).
```

- $`[E]`$ couples translations and rotations; it vanishes if $`O = G`$:
```math
O = G:\quad [M] = \begin{bmatrix}[m] & [0]\\ [0] & [A^L]^T[J_G^L][A^L]\end{bmatrix}\quad(\text{block-diagonal}).
```

- $`[M]`$ depends on the angles: the equations of motion are nonlinear (L01: linearise around a reference motion if needed).
- Diagonal of $`[\tilde{x}_G^L]^T m[\tilde{x}_G^L]`$: $`m(y_G^2 + z_G^2)`$, … = Huygens–Steiner in each direction; off-diagonal: $`-mx_Gy_G`$, … for the products.

## 12.5 Worked example: rotor on a fixed axis and balancing (pp. 194–199)

**System (p. 194).** A body of generic shape rotates about a fixed axis $`z^G = z^L`$. In $`A`$: **spherical hinge** (3 reactions $`R_{Ax}, R_{Ay}, R_{Az}`$). In $`B`$: **double cart** (blocks $`x`$ and $`y`$, free along $`z`$: $`R_{Bx}, R_{By}`$). $`O`$ is on the axis, $`A`$ at distance $`d_1`$ below it and $`B`$ at $`d_2`$ above it. $`G`$ at distance $`e`$ from the axis, along $`x^L`$: $`\underline{x}_G^L = \{e, 0, 0\}^T`$. 6 dof − 5 doc = **1 dof**: $`\rho`$.

**Trick (p. 195): keep all 6 coordinates.** $`\underline{x} = \{\underline{x}_C;\ x_F\}`$ with $`\underline{x}_C = \{x_O, y_O, z_O, \sigma, \beta\} = \underline{0}`$ (the first five) and $`x_F = \rho`$. Lagrange on all 6:
```math
\frac{d}{dt}\left(\frac{\partial T}{\partial\dot{\underline{x}}}\right)^T - \left(\frac{\partial T}{\partial\underline{x}}\right)^T = \underline{Q}_{nc}
```
gives **one equation of motion and five equations for the reactions**, which enter $`\underline{Q}_{nc}`$ through their virtual work.

**Lagrangian components of the reactions (pp. 195–197).**
```math
\delta W_{nc} = \delta\underline{x}_A^T\underline{R}_A + \delta\underline{x}_B^T\underline{R}_B,\qquad \underline{R}_A = \{R_{Ax}, R_{Ay}, R_{Az}\}^T,\ \underline{R}_B = \{R_{Bx}, R_{By}, 0\}^T,
```
```math
\delta\underline{x}_A^G = \delta\underline{x}_O^G + [\tilde{x}_A^G][A^G]\delta\underline{\theta} = \Big[[I]\ \ [\tilde{x}_A^G][A^G]\Big]\delta\underline{x}\quad(\text{same for }B),
```
```math
[\tilde{x}_A^G] = \begin{bmatrix}0 & -d_1 & 0\\ d_1 & 0 & 0\\ 0 & 0 & 0\end{bmatrix}\ (A - O = \{0, 0, -d_1\}),
```
```math
[\tilde{x}_B^G] = \begin{bmatrix}0 & d_2 & 0\\ -d_2 & 0 & 0\\ 0 & 0 & 0\end{bmatrix}\ (B - O = \{0, 0, d_2\}).
```
With $`\sigma = \beta = 0`$, $`[A^G] = [I]`$, and $`\delta W_{nc} = \delta\underline{x}^T\underline{Q}_{nc}`$ gives (all global):
```math
\underline{Q}_{nc} = \begin{Bmatrix}R_{Ax} + R_{Bx}\\ R_{Ay} + R_{By}\\ R_{Az}\\ d_1R_{Ay} - d_2R_{By}\\ -d_1R_{Ax} + d_2R_{Bx}\\ 0\end{Bmatrix}
```
= resultant of the reactions and their moments about the $`x`$ and $`y`$ axes through $`O`$. The moment about $`z`$ is zero: all reactions cross the axis.

**Mass matrix (pp. 197–198).** With $`\sigma = \beta = 0`$: $`[\Lambda_{G\text{-}L}] = [\Lambda_{II\text{-}L}](\rho)`$, $`[A^L] = [\Lambda_{G\text{-}L}]^T`$, and
```math
[\tilde{x}_G^L] = \begin{bmatrix}0 & 0 & 0\\ 0 & 0 & e\\ 0 & -e & 0\end{bmatrix}:
```
```math
[E] = me\begin{bmatrix}0 & 0 & -\sin\rho\\ 0 & 0 & \cos\rho\\ \sin\rho & -\cos\rho & 0\end{bmatrix},\qquad [J_O^L] = \begin{bmatrix}0 & 0 & 0\\ 0 & me^2 & 0\\ 0 & 0 & me^2\end{bmatrix} + [J_G^L].
```
(The class $`[E]`$ is verified by multiplying the three matrices. The lecture notes print a different 3rd row; it does not matter, because only $`\dot\rho \neq 0`$, so only the 3rd column of $`[E]`$ enters.)

**Derivatives.** Only $`\dot\rho \neq 0`$: $`T = \frac12J_{Ozz}\dot\rho^2`$, "the only term that appears". The third column of $`[A^L]`$ is always $`\{0, 0, 1\}`$, so $`J_{Ozz}`$ does not depend on the coordinates ⇒ $`(\partial T/\partial\underline{x})^T = \underline{0}`$. Then $`(\partial T/\partial\dot{\underline{x}})^T = [M]\dot{\underline{x}} = \{\text{6th column of }[M]\}\,\dot\rho`$, and
```math
\frac{d}{dt}\left(\frac{\partial T}{\partial\dot{\underline{x}}}\right)^T = \underbrace{\begin{Bmatrix}-me\sin\rho\\ me\cos\rho\\ 0\\ J_{Oxz}\cos\rho - J_{Oyz}\sin\rho\\ J_{Oxz}\sin\rho + J_{Oyz}\cos\rho\\ J_{Ozz}\end{Bmatrix}}_{①}\ddot\rho + \underbrace{\begin{Bmatrix}-me\cos\rho\\ -me\sin\rho\\ 0\\ -J_{Oxz}\sin\rho - J_{Oyz}\cos\rho\\ J_{Oxz}\cos\rho - J_{Oyz}\sin\rho\\ 0\end{Bmatrix}}_{②}\dot\rho^2 = \underline{Q}_{nc}.
```
(Column ① is $`[E]`$'s 3rd column on top and $`[A^L]^T[J_O^L]\{0, 0, 1\}^T`$ below; ② is $`d①/d\rho`$.)

**Results (p. 199).**

- **6th row = equation of motion:** $`J_{Ozz}\ddot\rho = 0`$ → $`\dot\rho = \Omega = \text{const}`$ ("no external torque").
- **Rows 1–2 (forces), with $`\ddot\rho = 0`$:** $`R_{Ax} + R_{Bx} = -me\Omega^2\cos\rho`$, $`R_{Ay} + R_{By} = -me\Omega^2\sin\rho`$. This is Newton for $`G`$: the centripetal acceleration $`-e\Omega^2`$ along $`x^L`$. A force rotating with the rotor: **static unbalance**, zero only if $`e = 0`$.
- **Row 3:** $`R_{Az} = 0`$ (gravity neglected).
- **Rows 4–5 (moments):** $`d_1R_{Ay} - d_2R_{By} = -\Omega^2(J_{Oxz}\sin\rho + J_{Oyz}\cos\rho)`$, $`-d_1R_{Ax} + d_2R_{Bx} = \Omega^2(J_{Oxz}\cos\rho - J_{Oyz}\sin\rho)`$: a rotating **couple** that exists even with $`e = 0`$ unless the products of inertia vanish: **dynamic (couple) unbalance**. Note $`J_{Oxz} = J_{Gxz}`$ and $`J_{Oyz} = J_{Gyz}`$ here ($`G`$ on $`x^L`$ adds only diagonal terms).

```math
\boxed{\text{A rotor is balanced (zero rotating reactions)}\iff e = 0\ \text{ and }\ J_{xz} = J_{yz} = 0}
```
i.e. (1) the centre of mass lies on the axis of rotation and (2) the axis of rotation is a **principal axis of inertia**. The reactions grow with $`\Omega^2`$: this is why high-speed rotors must be balanced.

**Physical interpretation (lecture notes §6.3).** The equations come from Lagrange, but each one can be read with Newton/D'Alembert. Rows 1–3 are the **force** balance in $`x^G, y^G, z^G`$: reactions + inertia force of the centre of mass (the centrifugal force $`me\Omega^2`$ along $`x^L`$, rotating with the body). Rows 4–6 are the **moment** balance about $`x^G, y^G, z^G`$ through $`O`$: the moments of the reactions balance the inertia moments produced by the products of inertia rotating with the body; about $`z`$ nothing acts, hence $`J_{Ozz}\ddot\rho = 0`$. This is why the lecture notes stress that the real issue of the example is not the (trivial) motion but the **constraint forces**, which the "keep all 6 coordinates" trick gives directly.

## Extras for a top-grade answer

- **Static vs dynamic balancing in practice:** static unbalance shows without rotation (on knife edges the heavy side goes down) and is corrected with one mass in one plane. Dynamic unbalance shows only when spinning (zero resultant, rotating couple) and needs correction masses in **two planes** (balancing machine).
- **Planar limit:** if the motion is planar ($`\sigma = \beta = 0`$, $`z`$ fixed), $`T`$ reduces to $`\frac12mv_G^2 + \frac12J_{Gzz}\dot\rho^2`$, the L01 formula.
- **Euler's equations** (Newton form, principal axes): $`J_1\dot\omega_1 - (J_2 - J_3)\omega_2\omega_3 = M_1`$ (cyclic). The products $`\omega_i\omega_j`$ are the gyroscopic terms; in the Lagrange approach they come from $`d/dt(\partial T/\partial\dot{\underline{x}})`$ and $`\partial T/\partial\underline{x}`$ through $`[M(\underline{x})]`$.
- **Why Lagrange with constrained coordinates:** it gives the equation of motion and the reactions in one systematic procedure, without free-body diagrams of a 3D body.

## On your blackboard (L12)

- [ ] $`\underline{v}_P = \underline{v}_G + [\tilde{x}_{PG}]\underline{\omega}`$ and the skew matrix
- [ ] $`T`$ in four terms, why the cross terms vanish, König
- [ ] $`[\tilde{x}]^T[\tilde{x}]`$ and $`[J_G]`$: moments, products, symmetry, principal axes
- [ ] Cardan sequence $`\sigma`$ ($`x^G`$), $`\beta`$ ($`y^I`$), $`\rho`$ ($`z^{II}`$) with sketches; the three elementary matrices; orthogonality
- [ ] $`\underline{\omega}^G = [A^G]\dot{\underline{\theta}}`$, $`\underline{\omega}^L = [A^L]\dot{\underline{\theta}}`$, why $`\dot{\underline{\theta}} \neq \underline{\omega}`$, gimbal lock at $`\beta = \pm90°`$
- [ ] Free body: $`\underline{x} = \{\underline{x}_O; \underline{\theta}\}`$, $`[M]`$ with $`[E]`$ and $`[J_O^L]`$; block-diagonal if $`O = G`$
- [ ] Rotor: sketch with $`A`$ (spherical hinge), $`B`$ (double cart), $`d_1`$, $`d_2`$, $`e`$; $`\underline{Q}_{nc}`$; ① and ②; the two balancing conditions

## Likely oral questions (L12)

> **Model answers:** chapter **A12** at the end of the notes (`notes/A12_oral_answers_L12.md`), with a checklist of key points and a score sheet. Answer first, then compare.

1. **Derive the kinetic energy of a rigid body in space.**
2. **What is the inertia tensor? What are principal axes? How do you find them?**
3. **Why can't a 3D orientation be described by three independent rotations like a vector?**
4. **How do you get the angular velocity from the Cardan angles? When does it fail?**
5. **Write the mass matrix of a free rigid body. When is it block-diagonal?**
6. **How do you compute the reactions of a rotor with Lagrange's equations?**
7. **When is a rotor balanced? Static vs dynamic unbalance.**

> **Exam:** "a rotor with the centre of mass on the axis: are the bearing reactions zero?" (not necessarily: if the axis is not principal, a rotating couple remains); "why compute $`[J]`$ in the body frame?" (constant there); "how do the reactions scale with speed?" (with $`\Omega^2`$).
