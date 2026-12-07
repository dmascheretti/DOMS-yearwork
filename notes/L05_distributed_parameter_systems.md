# L05 — Introduction to distributed-parameter systems

*Handwritten notes pp. 94–105 · Lecture notes Lesson 5*

> **In class (p. 94):** from here on the topics are **not in the in-course test**.

**In one sentence:** when inertia and elasticity cannot be separated into rigid bodies and massless springs, the body must be treated as deformable: strain, stress and the constitutive law describe it, and beams make the problem one-dimensional because each section moves as a rigid body.

## 5.1 Lumped or distributed? It depends on the frequency range

A lumped model needs parts that behave as rigid bodies and parts that act as massless springs and dampers. When this split is impossible (e.g. the shaft of a turbine–generator in bending), mass and stiffness are spread through the body: a **distributed-parameter system**. The choice depends on the aim and on the **frequency band**: a car body is rigid for comfort and handling up to 10–15 Hz, but not for noise up to some kHz (panels, doors, roof vibrate).

## 5.2 Rigid vs deformable body (p. 94–95)

A body is **rigid** if all points keep the same distances and the same angles (p. 94). In 2D a rigid motion needs 3 parameters (2 translations of a point + 1 rotation). A **deformable** body changes lengths and angles (p. 95: "this is not a rigid body, the angles have changed"), so we need a non-dimensional measure of these changes: the **strains**.

## 5.3 Strain, small displacements (pp. 95–99)

Displacement field in 2D: $`u(x,y)`$ along $`x`$, $`v(x,y)`$ along $`y`$; small, so powers above one are neglected.

**Normal strain along x (p. 95).** Take $`u = u(x)`$, $`v = 0`$. The segment $`AD`$ of length $`dx`$ becomes $`A'D'`$:
```math
\varepsilon_x = \frac{\overline{A'D'} - \overline{AD}}{\overline{AD}} = \frac{\left[dx + u(x + dx) - u(x)\right] - dx}{dx} = \frac{u(x) + \frac{\partial u}{\partial x}dx - u(x)}{dx} = \frac{\partial u}{\partial x}.
```
**Normal strain along y (p. 96).** With $`u = 0`$, $`v = v(y)`$: $`\varepsilon_y = \frac{v(y + dy) - v(y)}{dy} = \frac{\partial v}{\partial y}`$.

**Shear strain (pp. 97–98).** For a general $`u(x,y)`$, $`v(x,y)`$ the rectangle becomes a parallelogram; the angles $`\gamma_1`$, $`\gamma_2`$ between the deformed sides and the axes are small, so $`\tan\gamma \simeq \gamma`$:
```math
\gamma_1 = \frac{v(x + dx, y) - v(x, y)}{dx} = \frac{\partial v}{\partial x},\qquad \gamma_2 = \frac{u(x, y + dy) - u(x, y)}{dy} = \frac{\partial u}{\partial y},
```
```math
\gamma_{xy} = \gamma_1 + \gamma_2 = \frac{\partial u}{\partial y} + \frac{\partial v}{\partial x}.
```
$`\varepsilon`$ measures changes of **length**, $`\gamma`$ changes of **angle** (relative rotation of two fibres). In 2D, $`\varepsilon_x`$, $`\varepsilon_y`$, $`\gamma_{xy}`$ give the strain of any fibre.

**3D (pp. 98–99).** With $`u, v, w`$ along $`x, y, z`$:
```math
\varepsilon_x = \frac{\partial u}{\partial x},\ \varepsilon_y = \frac{\partial v}{\partial y},\ \varepsilon_z = \frac{\partial w}{\partial z},\qquad \gamma_{xy} = \frac{\partial u}{\partial y} + \frac{\partial v}{\partial x},\ \gamma_{yz} = \frac{\partial v}{\partial z} + \frac{\partial w}{\partial y},\ \gamma_{zx} = \frac{\partial w}{\partial x} + \frac{\partial u}{\partial z}.
```

> **In class (p. 99):** "with these 6 equations we can describe motion in 3D space": 3 normal strains + 3 shear strains.

## 5.4 Stress (pp. 99–102)

Force per unit area on an infinitesimal face, in $`\mathrm{Pa} = \mathrm{N/m^2}`$ (or $`\mathrm{MPa} = \mathrm{N/mm^2}`$). On the face with normal $`x`$ of a thin plate (thickness $`s`$):
```math
\sigma_x = \frac{dF_{x,n}}{s\,dy}\ \text{(normal stress)},\qquad \tau_{xy} = \frac{dF_{x,t}}{s\,dy}\ \text{(shear stress)}.
```
First index: normal to the face; second: direction of the force. In 3D (p. 100) there are 3 components per face: $`\sigma_x = \frac{dF_{x,n}}{dy\,dz}`$, $`\tau_{xy}`$, $`\tau_{xz}`$, and so on. The face with normal $`-x`$ carries opposite stresses (Newton's third law).

**Symmetry of the stress tensor (p. 101–102).** Moment balance of the element $`dx\,dy\,s`$ about its centre $`C`$ ($`\sigma_x`$, $`\sigma_y`$ pass through $`C`$ and give no moment):
```math
\tau_{xy}s\,dy\frac{dx}{2} - \tau_{yx}s\,dx\frac{dy}{2} + \tau_{xy}s\,dy\frac{dx}{2} - \tau_{yx}s\,dx\frac{dy}{2} = 0\ \Rightarrow\ \tau_{xy} = \tau_{yx}.
```
In 3D also $`\tau_{yz} = \tau_{zy}`$, $`\tau_{zx} = \tau_{xz}`$. In dynamics the inertia moment of the element is proportional to $`dx\,dy\,(dx^2 + dy^2)`$: a higher-order infinitesimal, so symmetry still holds. The stress tensor
```math
[\sigma] = \begin{bmatrix}\sigma_x & \tau_{xy} & \tau_{xz}\\ \tau_{yx} & \sigma_y & \tau_{yz}\\ \tau_{zx} & \tau_{zy} & \sigma_z\end{bmatrix}
```
is symmetric: **6 independent components**, matching the 6 strains.

## 5.5 Constitutive law (pp. 102–104)

**Tensile test (p. 102–103).** A specimen with section $`A`$ is pulled by $`F`$; $`\sigma = F/A`$ is measured against $`\varepsilon`$. Real behaviour: a nonlinear curve with **hysteresis** (loading and unloading branches differ, energy is dissipated). Below the **yield strength** $`\sigma_{yield}`$ (limit of the elastic zone) hysteresis is small; above it, unloading leaves a **residual plastic deformation**, up to the failure point.

> **In class (p. 103):** typical values: $`E \simeq 2.1\cdot10^5`$ MPa for steel, $`\sigma_{yield} \sim 10^2`$ MPa order (depends on the material).

Below the proportionality limit: **Hooke's law** $`\sigma = E\varepsilon`$ ($`E`$ = Young's modulus, MPa). It neglects hysteresis, so dissipation is reintroduced later with simplified models (proportional damping, L03, L09, L10).

**Poisson effect (p. 104).** Stretching a bar increases its length and reduces its thickness: $`\varepsilon_y = -\nu\varepsilon_x`$, $`\nu \simeq 0.3`$ for metals (steel $`\nu \simeq 0.28`$).

**Isotropic linear elastic law (generalised Hooke):**
```math
\varepsilon_x = \frac1E\left[\sigma_x - \nu(\sigma_y + \sigma_z)\right],\quad \varepsilon_y = \frac1E\left[\sigma_y - \nu(\sigma_x + \sigma_z)\right],\quad \varepsilon_z = \frac1E\left[\sigma_z - \nu(\sigma_x + \sigma_y)\right],
```
```math
\gamma_{xy} = \frac{\tau_{xy}}{G},\quad \gamma_{yz} = \frac{\tau_{yz}}{G},\quad \gamma_{zx} = \frac{\tau_{zx}}{G},\qquad G = \frac{E}{2(1 + \nu)}\ (\simeq 80\,000\ \text{MPa for steel}).
```
Only **two** independent constants for an isotropic material.

## 5.6 Beams (pp. 105–106)

A beam is a body with one dimension much larger than the others ($`L \gg h, b`$): a section extruded along an axis. **Assumptions of the course** (lecture notes §1), satisfied by a wide variety of real systems: straight axis; constant section; section with two axes of symmetry (so the three modes below are decoupled); homogeneous, isotropic, linear elastic material; small displacements. A general 3D body needs three space coordinates; a beam needs only one, $`x`$ along its axis. Linear elasticity is a choice: a non-conservative (hysteretic) constitutive law would "hugely over-complicate" the study, so damping is added later in simplified form.

**Sign convention for internal forces (lecture notes §6).** Cut the beam at $`x`$: trunk 1 on the left, trunk 2 on the right. The internal forces on the two faces are equal and opposite (action and reaction), so opposite sign conventions are taken on the face with the beam on its left (right end of trunk 1) and on the face with the beam on its right (left end of trunk 2). Then one value of $`N`$, $`T`$, $`M`$ describes the section. $`N \gt 0`$ in **traction**, $`N \lt 0`$ in compression. In 3D there is one more internal force, the torsional moment $`M_t`$.

**Key assumption (p. 105):** each **infinitesimal section moves as a rigid body**. The 3D problem becomes 1D (coordinate $`x`$ along the axis), and the stresses on a section are summarised by their resultants, the **internal forces**: axial force $`N`$ (positive in tension), shear force $`T`$, bending moment $`M`$, torsional moment $`M_t`$.

| Mode | Section motion | Internal force | Lesson |
| --- | --- | --- | --- |
| Axial | translates along the axis | $`N`$ | L06 |
| Bending | translates perpendicular to the axis and rotates | $`T`$, $`M`$ | L07 |
| Torsion | rotates about the axis (+ warping if not polar-symmetric) | $`M_t`$ | L08 |

> **In class (p. 106):** "in the beam the motions in x, y, z are **decoupled**" (sections with two axes of symmetry): axial force → axial motion, $`T`$ and $`M`$ → bending. They can be studied separately and superposed.

## On your blackboard (L05)

- [ ] Element deformed by $`u(x)`$, by $`v(y)`$, and in shear; $`\varepsilon_x = \partial u/\partial x`$, $`\gamma_{xy} = \partial u/\partial y + \partial v/\partial x`$
- [ ] Element with $`\tau_{xy}`$, $`\tau_{yx}`$ and the moment balance → symmetry
- [ ] Tensile-test curve (elastic, yield, plastic, hysteresis)
- [ ] Generalised Hooke's law and $`G = E/(2(1+\nu))`$
- [ ] Beam internal forces and the table of the three deformation modes

## Likely oral questions (L05)

> **Model answers:** chapter **A05** at the end of the notes (`notes/A05_oral_answers_L05.md`), with a checklist of key points and a score sheet. Answer first, then compare.

1. **When do you need a distributed-parameter model?** (frequency range, car example)
2. **Define and derive normal and shear strain.**
3. **Why is the stress tensor symmetric? Also in dynamics?**
4. **Which constitutive law do we use, and what does it neglect?** (hysteresis → damping added separately)
5. **What is a beam and why is it simpler than a generic solid?**

> **Exam:** "how many independent elastic constants for an isotropic material?" (two); "when are axial, bending and torsion coupled?" (non-symmetric sections; frames with beams on different axes, L07, L10).
