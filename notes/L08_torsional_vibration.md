# L08 — Torsional vibration of beams

*Handwritten notes pp. 136–144 · Lecture notes Lesson 8*

**In one sentence:** torsion of a shaft with a polar-symmetric section is mathematically identical to axial vibration: the same wave equation, with the rotation $`\vartheta(x,t)`$ instead of $`u`$ and $`c_t = \sqrt{G/\rho}`$ instead of $`\sqrt{E/\rho}`$.

## 8.1 Assumptions (p. 136)

1. Small displacements;
2. linear constitutive law;
3. homogeneous material and constant section;
4. forces (moments) only at the boundaries;
5. no dissipation;
6. **section with polar symmetry** (every line through the centre is a symmetry axis): no warping, each section rotates rigidly about the axis, described by the single function $`\vartheta(x,t)`$. Because of the polar symmetry the orientation of the $`y`$, $`z`$ axes in the section is arbitrary.

## 8.2 Kinematics, strains and stresses (pp. 136–139)

A section at $`x`$ rotates by $`\vartheta(x)`$ about the axis. A point at $`(y, z)`$ moves on a circle of radius $`r = \sqrt{y^2 + z^2}`$ (p. 136):
```math
u = 0,\qquad v = -z\,\vartheta(x),\qquad w = y\,\vartheta(x).
```
**Strains (p. 137).** $`\varepsilon_x = \partial u/\partial x = 0`$, $`\varepsilon_y = \partial v/\partial y = 0`$, $`\varepsilon_z = \partial w/\partial z = 0`$, and
```math
\gamma_{xy} = \frac{\partial u}{\partial y} + \frac{\partial v}{\partial x} = -z\frac{\partial\vartheta}{\partial x},\qquad \gamma_{yz} = \frac{\partial v}{\partial z} + \frac{\partial w}{\partial y} = -\vartheta + \vartheta = 0,\qquad \gamma_{zx} = \frac{\partial w}{\partial x} + \frac{\partial u}{\partial z} = y\frac{\partial\vartheta}{\partial x}.
```

**Stresses:** only shear,
```math
\tau_{xy} = G\gamma_{xy} = -Gz\frac{\partial\vartheta}{\partial x},\qquad \tau_{xz} = G\gamma_{zx} = Gy\frac{\partial\vartheta}{\partial x}.
```

> **In class (p. 138):** the vector sum of the two components is **circumferential** (tangent to the circle through the point) and its magnitude $`\tau = Gr\,\vartheta'`$ grows **linearly with the distance from the centre**. Two symmetric points $`P`$, $`P'`$ have opposite $`\tau`$.

**Internal forces (pp. 138–139).** No normal stress, so $`N = 0`$ and both bending moments are zero ($`M_y = M_z = 0`$): torsion is decoupled from axial and bending. The shear forces $`T_y = \int\tau_{xy}dA`$ and $`T_z = \int\tau_{xz}dA`$ vanish because the stress distributions are antisymmetric on a symmetric section. The only internal force is the **torsional moment**:
```math
M_t = \int_A\left(-\tau_{xy}z + \tau_{xz}y\right)dA = G\frac{\partial\vartheta}{\partial x}\int_A(y^2 + z^2)\,dA = GI_P\frac{\partial\vartheta}{\partial x},
```
```math
I_P = \int_A(y^2 + z^2)\,dA = \int_Ar^2\,dA .
```
```math
I_P = \frac{\pi D^4}{32}\ \text{(solid)},\qquad I_P = \frac{\pi(D_e^4 - D_i^4)}{32}\ \text{(hollow)}.
```
$`GI_P`$ is the **torsional stiffness**. For a non-circular section $`M_t = GI_T\,\vartheta'`$ with the torsional constant $`I_T \neq I_P`$ (from handbooks) and the section warps.

## 8.3 Equation of motion (pp. 140–141)

Inertia of the slice $`dx`$: its polar mass moment of inertia is
```math
dJ_P = \int r^2\rho\,dV = \rho\,dx\int_Ar^2\,dA = \rho I_P\,dx,
```
and the inertia moment is $`-\rho I_P\,dx\,\ddot\vartheta`$. D'Alembert on the slice:
```math
-M_t(x) - \rho I_P\,dx\frac{\partial^2\vartheta}{\partial t^2} + M_t(x + dx) = 0\ \Rightarrow\ \frac{\partial M_t}{\partial x} = \rho I_P\frac{\partial^2\vartheta}{\partial t^2}.
```
With $`M_t = GI_T\vartheta'`$:
```math
\boxed{GI_T\frac{\partial^2\vartheta}{\partial x^2} = \rho I_P\frac{\partial^2\vartheta}{\partial t^2}\quad\Longleftrightarrow\quad\frac{\partial^2\vartheta}{\partial t^2} = c_t^2\frac{\partial^2\vartheta}{\partial x^2},\qquad c_t = \sqrt{\frac{GI_T}{\rho I_P}}}
```
For a polar-symmetric section ($`I_T = I_P`$): $`c_t = \sqrt{G/\rho}`$, material only.

> **In class (p. 141):** compare $`c_{ax} = \sqrt{E/\rho}`$ and $`c_t = \sqrt{G/\rho}`$ with $`G = E/(2(1 + \nu))`$: $`c_t/c_{ax} = 1/\sqrt{2(1+\nu)} \simeq 0.62`$ for steel, so torsional waves are slower.

## 8.4 Solutions (pp. 141–144)

Identical to L06. Propagative: $`\vartheta = f_1(x - c_tt) + f_2(x + c_tt)`$. Stationary:
```math
\vartheta(x,t) = \left[A\cos\frac{\omega x}{c_t} + B\sin\frac{\omega x}{c_t}\right]\cos(\omega t + \varphi).
```

| Boundary | Condition | Type |
| --- | --- | --- |
| Fixed end | $`\vartheta = 0`$ | geometric |
| Free end | $`M_t = 0`$ → $`\partial\vartheta/\partial x = 0`$ | natural |
| End with a disc of inertia $`J`$ | $`GI_P\,\vartheta' = \mp J\ddot\vartheta`$ (moment balance of the disc) | natural, with inertia |

**Fixed–fixed (p. 141).** $`\vartheta(0,t) = 0`$ → $`A = 0`$; $`\vartheta(L,t) = 0`$ → $`B\sin(\omega L/c_t) = 0`$ → $`\sin(\omega L/c_t) = 0`$:
```math
\omega_k = \frac{k\pi}{L}c_t,
```
```math
\vartheta_k = B_k\sin\frac{k\pi x}{L}\cos(\omega_kt + \varphi_k)\quad(\text{same shapes as the axial clamped–clamped bar}).
```

**Free–free (pp. 142–143).** $`M_t(0) = M_t(L) = 0`$ → $`GI_P\vartheta'(0) = 0`$ and $`\vartheta'(L) = 0`$. With
```math
\frac{\partial\vartheta}{\partial x} = \frac{\omega}{c_t}\left[-A\sin\frac{\omega x}{c_t} + B\cos\frac{\omega x}{c_t}\right]\cos(\omega t + \varphi):
```
$`x = 0`$ gives $`B = 0`$; $`x = L`$ gives $`-A\sin(\omega L/c_t) = 0`$ → $`\sin(\omega L/c_t) = 0`$ ("same as before but after derivation"):
```math
\omega_k = \frac{k\pi}{L}c_t,\qquad \vartheta_k = A_k\cos\frac{k\pi x}{L}\cos(\omega_kt + \varphi_k),
```
```math
\vartheta(x,t) = \sum_kA_k\cos\frac{k\pi x}{L}\cos(\omega_kt + \varphi_k).
```

> **In class (p. 143):** $`k = 0`$ gives $`\omega_0 = 0`$ and a constant mode: a **rigid rotation** of the whole shaft, with no distortion.

**Extra: shaft with a disc at the end.** If the shaft (fixed at $`x = 0`$) carries a disc of inertia $`J`$ at $`x = L`$, the condition $`GI_P\vartheta'(L) = -J\ddot\vartheta(L)`$ gives a transcendental frequency equation. If the shaft inertia is negligible compared with the disc, you recover the lumped 1-dof result $`\omega = \sqrt{k_t/J}`$ with $`k_t = GI_P/L`$: the continuous and lumped models agree when one of the inertias dominates.

## On your blackboard (L08)

- [ ] Kinematics $`v = -z\vartheta`$, $`w = y\vartheta`$ and the strains
- [ ] Circumferential shear stress $`\tau = Gr\vartheta'`$ (sketch)
- [ ] $`M_t = GI_P\vartheta'`$, $`I_P`$ for solid and hollow sections
- [ ] Slice balance and the wave equation, $`c_t = \sqrt{G/\rho}`$
- [ ] Fixed–fixed and free–free solutions, rigid mode $`\omega_0 = 0`$
- [ ] Parallel with axial vibration: $`u \leftrightarrow \vartheta`$, $`EA \leftrightarrow GI_P`$, $`m \leftrightarrow \rho I_P`$

## Likely oral questions (L08)

> **Model answers:** chapter **A08** at the end of the notes (`notes/A08_oral_answers_L08.md`), with a checklist of key points and a score sheet. Answer first, then compare.

1. **Derive the equation of torsional vibration.**
2. **Why is torsion decoupled from bending and axial?**
3. **What changes for a non-circular section?** (warping, $`I_T \neq I_P`$)
4. **Compare torsional and axial vibration.**
5. **Free–free shaft: what is the first mode?** (rigid rotation, $`\omega_0 = 0`$)
