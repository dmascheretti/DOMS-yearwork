# A08 — Model answers: oral questions of L08

*Questions: L08, "Likely oral questions", plus one follow-up from the extra of §8.4 · Theory: L08 §8.1–8.4*

Use them as in A01: answer first, then compare, tick the key points, score 0–2 per question, and add up at the end.

## A08.1 Derive the equation of torsional vibration

**Assumptions.** Those of L06 (small displacements, linear elastic homogeneous material, constant section, moments only at the ends, no dissipation) plus a **polar-symmetric section**: no warping, each section rotates rigidly by $`\vartheta(x,t)`$.

**Kinematics and strains.** A point at $`(y, z)`$ moves on a circle: $`u = 0`$, $`v = -z\vartheta`$, $`w = y\vartheta`$. Then $`\varepsilon_x = \varepsilon_y = \varepsilon_z = 0`$, $`\gamma_{yz} = -\vartheta + \vartheta = 0`$, and
```math
\gamma_{xy} = -z\frac{\partial\vartheta}{\partial x},\qquad \gamma_{zx} = y\frac{\partial\vartheta}{\partial x},\qquad \tau_{xy} = -Gz\vartheta',\quad \tau_{xz} = Gy\vartheta'.
```
Only shear stress, **circumferential**, with magnitude $`\tau = Gr\vartheta'`$ growing linearly with the radius.

**Torsional moment.**
```math
M_t = \int_A\left(-\tau_{xy}z + \tau_{xz}y\right)dA = G\vartheta'\int_A(y^2 + z^2)\,dA = GI_P\frac{\partial\vartheta}{\partial x},\qquad I_P = \frac{\pi D^4}{32}\ \text{(solid)}.
```

**Slice $`dx`$.** Polar mass moment of inertia $`dJ_P = \rho I_P\,dx`$; d'Alembert:
```math
-M_t(x) + M_t(x + dx) - \rho I_P\,dx\,\ddot{\vartheta} = 0\ \Rightarrow\ \frac{\partial M_t}{\partial x} = \rho I_P\frac{\partial^2\vartheta}{\partial t^2}\ \Rightarrow\ \frac{\partial^2\vartheta}{\partial t^2} = c_t^2\frac{\partial^2\vartheta}{\partial x^2},\quad c_t = \sqrt{\frac{G}{\rho}}.
```
The wave equation again.

**Key points.**

- [ ] Assumptions, polar symmetry (no warping)
- [ ] Kinematics $`v = -z\vartheta`$, $`w = y\vartheta`$; only $`\gamma_{xy}`$, $`\gamma_{zx}`$
- [ ] Circumferential $`\tau = Gr\vartheta'`$; $`M_t = GI_P\vartheta'`$
- [ ] Slice inertia $`\rho I_P\,dx`$ and the wave equation with $`c_t = \sqrt{G/\rho}`$

## A08.2 Why is torsion decoupled from bending and axial?

**What to say.** Look at the internal forces produced by a torsional deformation:

- **no normal stress** ($`\varepsilon_x = 0`$, $`\sigma_x = 0`$), so the axial force $`N`$ and the two bending moments $`M_y`$, $`M_z`$ are zero;
- the shear stresses $`\tau_{xy} = -Gz\vartheta'`$ and $`\tau_{xz} = Gy\vartheta'`$ are **antisymmetric** over a symmetric section (opposite at symmetric points), so the shear forces $`T_y`$, $`T_z`$ are zero;
- the only resultant is $`M_t`$.

Conversely, axial and bending deformations produce no torsional moment on a section with these symmetries. So torsion produces only torsion and can be studied alone. This needs the **shear centre to coincide with the centroid** (sections with two axes of symmetry, or polar symmetry); otherwise a transverse load also twists the beam (e.g. a channel section), and bending and torsion couple. In frames, the torsion of one beam can be the bending of another at a joint.

**Key points.**

- [ ] $`\sigma_x = 0`$ → $`N = M_y = M_z = 0`$
- [ ] Antisymmetric shear on a symmetric section → $`T_y = T_z = 0`$
- [ ] Only $`M_t`$; reciprocal statement
- [ ] Condition: shear centre at the centroid; counter-example

## A08.3 What changes for a non-circular section?

**What to say.** Without polar symmetry the section does not stay plane: it **warps** (axial displacements $`u(y, z)\vartheta'`$ out of its plane). If warping is free (de Saint-Venant torsion):
```math
M_t = GI_T\frac{\partial\vartheta}{\partial x},\qquad I_T \lt I_P,
```
with the **torsional constant** $`I_T`$ from handbooks (rectangle: $`I_T = \beta bh^3`$; thin open section: $`I_T \simeq \tfrac13\sum bt^3`$, very small). The inertia is still $`\rho I_P`$, so
```math
c_t = \sqrt{\frac{GI_T}{\rho I_P}} \lt \sqrt{\frac{G}{\rho}} :
```
the wave speed and the frequencies now depend on the **shape** of the section and are lower. The shear stress is no longer circumferential and linear in $`r`$ (it is maximum at the middle of the long side of a rectangle). If warping is **restrained** (e.g. at a clamp) there are extra axial stresses and extra stiffness (warping torsion), and with a non-symmetric section torsion couples with bending. Closed thin-walled sections are much stiffer in torsion than open ones with the same material.

**Key points.**

- [ ] Warping: sections do not stay plane
- [ ] $`M_t = GI_T\vartheta'`$ with $`I_T \lt I_P`$ from handbooks
- [ ] $`c_t = \sqrt{GI_T/(\rho I_P)}`$: depends on the shape, lower frequencies
- [ ] Restrained warping, coupling, open vs closed sections

## A08.4 Compare torsional and axial vibration

**What to say.** Mathematically identical: same wave equation, same solutions (propagative and stationary), same boundary-condition table, same frequency formulas. The correspondence:

| Axial | Torsional |
| --- | --- |
| $`u(x,t)`$ | $`\vartheta(x,t)`$ |
| $`N = EA\,u'`$ | $`M_t = GI_P\,\vartheta'`$ |
| $`m = \rho A`$ | $`\rho I_P`$ |
| $`c = \sqrt{E/\rho}`$ | $`c_t = \sqrt{G/\rho}`$ |
| clamped: $`u = 0`$; free: $`u' = 0`$ | fixed: $`\vartheta = 0`$; free: $`\vartheta' = 0`$ |

Fixed–fixed: $`\omega_k = k\pi c_t/L`$, modes $`\sin(k\pi x/L)`$; free–free: same frequencies plus $`\omega_0 = 0`$, modes $`\cos(k\pi x/L)`$. **Differences:** $`G = E/(2(1 + \nu))`$, so $`c_t/c = 1/\sqrt{2(1 + \nu)} \simeq 0.62`$ for steel: torsional waves are slower and torsional frequencies about 40 % lower than axial for the same length and end conditions. Both are independent of the section size (polar-symmetric section), but torsion depends on the shape if the section is not circular (A08.3). Typical application: shaft lines of engines, turbines and generators with discs (torsional resonances of drive trains).

**Key points.**

- [ ] Same equation, same solutions; the correspondence table
- [ ] Frequency formulas for fixed–fixed and free–free
- [ ] $`c_t/c = 1/\sqrt{2(1 + \nu)} \simeq 0.62`$
- [ ] Shape dependence for non-circular sections; applications

## A08.5 Free–free shaft: what is the first mode?

**Answer.** Conditions $`M_t(0) = M_t(L) = 0`$, i.e. $`\vartheta'(0) = \vartheta'(L) = 0`$. With $`\vartheta = [A\cos(\omega x/c_t) + B\sin(\omega x/c_t)]\cos(\omega t + \varphi)`$: $`x = 0`$ gives $`B = 0`$; $`x = L`$ gives $`\sin(\omega L/c_t) = 0`$, so $`\omega_k = k\pi c_t/L`$, modes $`\cos(k\pi x/L)`$. The **first** is $`k = 0`$: $`\omega_0 = 0`$, constant shape, a **rigid rotation** of the whole shaft, with no twist and no elastic moment (it corresponds to a singular stiffness matrix in a discrete model). The first **elastic** mode is $`k = 1`$: $`\omega_1 = \pi c_t/L`$, $`\cos(\pi x/L)`$, with a node at mid-length: the two halves rotate in opposite directions. Physical example: a shaft line with no connection to ground (a drive train between two free discs).

**Key points.**

- [ ] Natural conditions $`\vartheta' = 0`$ at both ends and the frequency equation
- [ ] $`k = 0`$: $`\omega_0 = 0`$, rigid rotation
- [ ] First elastic mode $`\cos(\pi x/L)`$, node at the middle

## A08.6 Follow-up: shaft fixed at one end with a disc at the other

**Answer.** Fixed at $`x = 0`$: $`\vartheta = B\sin(\omega x/c_t)`$. At $`x = L`$ the disc of inertia $`J`$ is loaded by the shaft: $`J\ddot{\vartheta}(L) = -GI_P\vartheta'(L)`$, a natural condition **with inertia**. Substituting, with $`\beta = \omega L/c_t`$:
```math
GI_P\frac{\omega}{c_t}\cos\beta = J\omega^2\sin\beta\quad\Rightarrow\quad \beta\tan\beta = \frac{\rho I_PL}{J} = \frac{J_{shaft}}{J}.
```
A transcendental equation (graphical or numerical solution). If the shaft inertia is small compared with the disc ($`J_{shaft} \ll J`$), $`\beta`$ is small, $`\tan\beta \simeq \beta`$, and
```math
\omega^2 = \frac{GI_P}{LJ} = \frac{k_t}{J},\qquad k_t = \frac{GI_P}{L}:
```
the lumped 1-dof model (massless torsional spring + disc) of L01. The continuous and lumped models agree when one inertia dominates; the continuous model also gives the higher modes.

**Key points.**

- [ ] End condition from the moment balance of the disc
- [ ] $`\beta\tan\beta = J_{shaft}/J`$
- [ ] Limit $`J_{shaft} \ll J`$ → $`\omega = \sqrt{k_t/J}`$, link with lumped models

## Score sheet (L08)

| Question | Score (0–2) |
| --- | --- |
| A08.1 Equation of motion | |
| A08.2 Decoupling | |
| A08.3 Non-circular section | |
| A08.4 Torsion vs axial | |
| A08.5 Free–free first mode | |
| A08.6 Disc at the end | |
| **Total** | **/ 12** |

**Level:** 10–12, ready for a top answer on L08; 7–9, solid, revise the points you missed; below 7, study L08 §8.2–8.4 again (everything follows from L06 with the substitution table).
