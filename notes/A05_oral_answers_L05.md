# A05 — Model answers: oral questions of L05

*Questions: L05, "Likely oral questions" and the follow-ups in its Exam box · Theory: L05 §5.1–5.6*

Use them as in A01: answer first, then compare, tick the key points, score 0–2 per question, and add up at the end.

## A05.1 When do you need a distributed-parameter model?

**What to say.** A lumped model needs the system to split into parts that behave as **rigid bodies** (mass, no deformation) and parts that act as **massless springs and dampers** (deformation, no inertia). When mass and elasticity are spread through the same body and cannot be separated, we need a **distributed-parameter** (continuous) model: infinite dof, partial differential equations in space and time. Example: the shaft of a turbine–generator in bending; a cable; a bridge deck.

The choice depends on the **frequency range** of interest, not only on the object. A body behaves as rigid if its first natural frequency is well above the excitation band. Car example: for comfort and handling (up to 10–15 Hz) the body is rigid and the car is a lumped model (body + wheels + suspensions); for noise (up to some kHz) the panels, doors and roof vibrate, and the body must be modelled as deformable (beams, plates, FEM).

**Key points.**

- [ ] Lumped = rigid bodies + massless springs; when this split is impossible → distributed
- [ ] Infinite dof, PDE in $`x`$ and $`t`$
- [ ] Depends on the frequency band: rigid if the first natural frequency is above it
- [ ] Car example: comfort (lumped) vs noise (deformable)

## A05.2 Define and derive normal and shear strain

**What to say.** A rigid body keeps lengths and angles; a deformable body changes them. Strains are the non-dimensional measures of these changes. Displacement field $`u(x,y)`$, $`v(x,y)`$, small (first order only).

**Normal strain.** With $`u = u(x)`$, segment $`AD`$ of length $`dx`$ becomes $`A'D'`$:
```math
\varepsilon_x = \frac{\overline{A'D'} - \overline{AD}}{\overline{AD}} = \frac{\left[dx + u(x + dx) - u(x)\right] - dx}{dx} = \frac{\partial u}{\partial x}.
```
Similarly $`\varepsilon_y = \partial v/\partial y`$. It is the relative change of **length** of a fibre.

**Shear strain.** For a general field the rectangle $`dx\,dy`$ becomes a parallelogram; the two sides rotate by small angles ($`\tan\gamma \simeq \gamma`$):
```math
\gamma_1 = \frac{v(x + dx, y) - v(x, y)}{dx} = \frac{\partial v}{\partial x},\qquad \gamma_2 = \frac{\partial u}{\partial y},\qquad \gamma_{xy} = \gamma_1 + \gamma_2 = \frac{\partial u}{\partial y} + \frac{\partial v}{\partial x}.
```
It is the change of the **right angle** between two fibres (their relative rotation). A rigid rotation gives $`\gamma_1 = -\gamma_2`$, so $`\gamma_{xy} = 0`$: correct, no deformation. In 3D: 3 normal strains $`\partial u/\partial x`$, $`\partial v/\partial y`$, $`\partial w/\partial z`$ and 3 shear strains, 6 in total. Draw the three deformed elements.

**Key points.**

- [ ] Strain as non-dimensional measure of length and angle changes; small displacements
- [ ] $`\varepsilon_x = \partial u/\partial x`$ from the deformed segment
- [ ] $`\gamma_{xy} = \partial u/\partial y + \partial v/\partial x`$ from the parallelogram ($`\tan\gamma \simeq \gamma`$)
- [ ] Rigid rotation gives zero shear strain; 6 components in 3D

## A05.3 Why is the stress tensor symmetric? Also in dynamics?

**What to say.** Stress = force per unit area on an infinitesimal face; first index = normal to the face, second = direction of the force. Moment balance of the element $`dx\,dy\,s`$ about its centre: the normal stresses pass through the centre (no moment); the shear stresses on the faces $`\pm x`$ give a couple $`\tau_{xy}(s\,dy)dx`$, those on the faces $`\pm y`$ a couple $`-\tau_{yx}(s\,dx)dy`$:
```math
\tau_{xy}\,s\,dy\,dx - \tau_{yx}\,s\,dx\,dy = 0\ \Rightarrow\ \tau_{xy} = \tau_{yx}.
```
Same in 3D for $`\tau_{yz}`$ and $`\tau_{zx}`$: the tensor has **6 independent components**, matching the 6 strains.

**In dynamics** the balance has an inertia term $`J\ddot{\theta}`$, with $`J = \rho\,s\,dx\,dy\,(dx^2 + dy^2)/12`$: it is of order 4 in the infinitesimals, while the stress couples are of order 2 (per unit thickness, times $`dx\,dy`$). Dividing by $`s\,dx\,dy`$ and letting $`dx, dy \to 0`$, the inertia term vanishes: **symmetry holds also in dynamics**. (Distributed body forces through the centre give no moment either.)

**Key points.**

- [ ] Definition and index convention of stresses
- [ ] Moment balance about the centre; normal stresses give no moment
- [ ] $`\tau_{xy} = \tau_{yx}`$; 6 independent components
- [ ] Dynamics: inertia moment is higher-order infinitesimal → symmetry still holds

## A05.4 Which constitutive law do we use, and what does it neglect?

**What to say.** The tensile test gives $`\sigma = F/A`$ against $`\varepsilon`$: a nonlinear curve with **hysteresis** (loading and unloading differ, the enclosed area is energy dissipated per cycle), a yield limit, then plastic deformation and failure. Below the proportionality limit we use the **linear, elastic, isotropic** law (generalised Hooke):
```math
\varepsilon_x = \frac1E\left[\sigma_x - \nu(\sigma_y + \sigma_z)\right],\quad\dots,\qquad \gamma_{xy} = \frac{\tau_{xy}}{G},\quad\dots,\qquad G = \frac{E}{2(1 + \nu)}.
```
$`E`$ = Young's modulus (steel $`2.1\cdot10^5`$ MPa), $`\nu`$ = Poisson ratio (about 0.3: a stretched bar gets thinner), $`G`$ = shear modulus (steel about 80 000 MPa). Normal stresses give only normal strains, shear stresses only the corresponding shear strain.

**What it neglects:** hysteresis, i.e. the **internal dissipation** of the material (and nonlinearity, plasticity). An elastic law is conservative: there is a potential energy and no damping. A hysteretic law would hugely complicate the equations, so **damping is added separately** with a simplified model: proportional (Rayleigh) damping on the modes (L03, L09, L10), or a modal damping ratio from measurements (L04). Valid for small strains, below yield, homogeneous material.

**Key points.**

- [ ] Tensile test: nonlinear, hysteresis, yield, plastic
- [ ] Generalised Hooke's law with $`E`$, $`\nu`$, $`G = E/(2(1 + \nu))`$
- [ ] Neglects hysteresis → no dissipation in the model
- [ ] Damping reintroduced separately (Rayleigh / modal)

## A05.5 What is a beam and why is it simpler than a generic solid?

**What to say.** A body with one dimension much larger than the other two ($`L \gg h, b`$): a section extruded along an axis. Course assumptions: straight axis, constant section with two axes of symmetry, homogeneous isotropic linear-elastic material, small displacements.

**Why simpler:** each infinitesimal **section moves as a rigid body**. Then the 3D displacement field depends on only one space coordinate $`x`$ (along the axis): a 1D problem, $`w(x,t)`$ instead of $`u(x,y,z,t)`$. The stresses on a section are summarised by their **resultants**, the internal forces: axial force $`N`$, shear force $`T`$, bending moment $`M`$, torsional moment $`M_t`$. With a doubly symmetric section the motions **decouple**:

| Motion | Section | Internal force |
| --- | --- | --- |
| axial | translates along the axis | $`N`$ |
| bending (two planes) | translates across the axis and rotates | $`T`$, $`M`$ |
| torsion | rotates about the axis | $`M_t`$ |

Each is studied separately and superposed (L06, L07, L08).

**Key points.**

- [ ] Definition and the course assumptions
- [ ] Sections move as rigid bodies → 1D problem in $`x`$
- [ ] Internal forces as stress resultants; sign convention ($`N \gt 0`$ in traction)
- [ ] Decoupled axial, bending, torsion (doubly symmetric section)

## A05.6 Follow-up: how many independent elastic constants for an isotropic material?

**Answer.** **Two**: e.g. $`E`$ and $`\nu`$; $`G`$ is not independent, $`G = E/(2(1 + \nu))`$. (An anisotropic material has up to 21; an orthotropic one 9.) Isotropy means the same properties in every direction, so a shear stress cannot produce a normal strain and the law has only two constants.

**Key points.**

- [ ] Two: $`E`$, $`\nu`$
- [ ] $`G = E/(2(1 + \nu))`$ derived from them

## A05.7 Follow-up: when are axial, bending and torsion coupled?

**Answer.** In a single straight beam they are decoupled only under the course assumptions. They **couple** when:

- the section is **not doubly symmetric**: the shear centre does not coincide with the centroid, so a transverse load also twists the beam (bending–torsion, e.g. a channel or an angle section); with no symmetry the two bending planes couple too;
- the beam is **curved** or pre-twisted;
- large displacements (geometric nonlinearity), or an axial preload changes the bending stiffness (L07);
- in **frames**: beams along different axes are joined, so the axial motion of one beam is the bending motion of the other at the joint (L07, L10). This is why frames are handled with FEM and a global reference frame.

**Key points.**

- [ ] Non-symmetric section (shear centre ≠ centroid) → bending–torsion
- [ ] Curved beams, large displacements, axial load
- [ ] Frames: axial of one beam = bending of the other at the joint

## Score sheet (L05)

| Question | Score (0–2) |
| --- | --- |
| A05.1 When distributed | |
| A05.2 Normal and shear strain | |
| A05.3 Symmetric stress tensor | |
| A05.4 Constitutive law | |
| A05.5 Beam | |
| A05.6 Elastic constants | |
| A05.7 Coupling | |
| **Total** | **/ 14** |

**Level:** 12–14, ready for a top answer on L05; 9–11, solid, revise the points you missed; below 9, study L05 §5.3–5.6 again (strain and stress definitions are used in every later lesson, up to the solid elements of L11).
