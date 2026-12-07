# L06 — Axial vibration of beams

*Handwritten notes pp. 106–115 · Lecture notes Lesson 6*

**In one sentence:** axial vibration obeys the 1D wave equation; in an infinite medium the solution is two waves travelling at $`c = \sqrt{E/\rho}`$, in a finite beam reflections create standing waves, and the boundary conditions give infinitely many natural frequencies and mode shapes.

## 6.1 Assumptions (pp. 106–107)

> **In class (pp. 106–107, recalled on p. 116):**
> 1. small displacements;
> 2. **linear** elastic constitutive law;
> 3. **isotropic and homogeneous** material, **constant section** (behaviour does not depend on direction or position);
> 4. **forces applied only at the boundaries** (the ends);
> 5. **no dissipation**.
>
> Total mass $`m_{tot} = mL`$, with $`m = \rho A`$ the **mass per unit length** [kg/m].

Reference (lecture notes §1): $`x`$ along the beam axis, $`y`$ and $`z`$ along the **principal axes** of the section (irrelevant here, essential for bending in L07); $`u, v, w`$ are the displacements along $`x, y, z`$. All external forces act along the axis, so the only internal force is the axial force $`N`$ (positive in tension). De Saint-Venant: $`\sigma_x = N/A`$ uniform on the section, all other stresses zero.

Strains: $`\varepsilon_x = \sigma_x/E = N/(EA)`$, $`\varepsilon_y = \varepsilon_z = -\nu\sigma_x/E`$. The transversal contraction is neglected ($`\varepsilon_x \gg \varepsilon_y, \varepsilon_z`$, p. 107), so every point of a section moves by the same $`u(x,t)`$.

## 6.2 Equation of motion (pp. 108–109)

1. **Constitutive relation.** $`\varepsilon_x = \partial u/\partial x`$, so
```math
N = EA\,\varepsilon_x = EA\frac{\partial u}{\partial x}.
```

> **In class (p. 108):** for a whole bar of length $`L_0`$ with uniform strain, $`N = EA\frac{\Delta L}{L_0} = k_{ax}\Delta L`$: the **axial stiffness** $`k_{ax} = EA/L_0`$. This is the link with the lumped springs of L01.

2. **D'Alembert on the element $`dx`$** (p. 109): forces $`-N(x)`$ on the left face, $`+N(x + dx)`$ on the right, inertia $`-m\,dx\,\ddot{u}`$:
```math
-N(x) + N(x + dx) - m\,dx\frac{\partial^2u}{\partial t^2} = 0\ \Rightarrow\ -N + N + \frac{\partial N}{\partial x}dx - m\,dx\,\ddot{u} = 0
```
```math
\Rightarrow\ \frac{\partial N}{\partial x} = m\frac{\partial^2u}{\partial t^2}.
```
3. **Substitute $`N`$:**
```math
\boxed{EA\frac{\partial^2u}{\partial x^2} = m\frac{\partial^2u}{\partial t^2}\quad\Longleftrightarrow\quad\frac{\partial^2u}{\partial t^2} = c^2\frac{\partial^2u}{\partial x^2},\qquad c = \sqrt{\frac{EA}{m}} = \sqrt{\frac{E}{\rho}}}
```
   $`c`$ is the **speed of propagation** of an axial perturbation. It depends only on the material ($`m = \rho A`$, so $`A`$ cancels); for steel $`c \simeq 5000`$ m/s. The same equation describes torsion of shafts (L08), taut strings and 1D acoustics.

**Discrete vs continuous:** $`n`$ functions $`x_i(t)`$ and $`n`$ ODEs become one function $`u(x,t)`$ (infinitely many coordinates, one per section) and one PDE: the limit $`n \to \infty`$.

## 6.3 Propagative solution (pp. 109–111)

```math
u(x,t) = f_1(x - ct) + f_2(x + ct)\qquad(f_1, f_2 \text{ arbitrary, twice differentiable}).
```
**Check (p. 110):** with $`s_1 = x - ct`$, $`s_2 = x + ct`$: $`\frac{\partial^2u}{\partial x^2} = f_1''(s_1) + f_2''(s_2)`$ and $`\frac{\partial^2u}{\partial t^2} = c^2f_1''(s_1) + c^2f_2''(s_2)`$, so the equation is satisfied.

**Meaning (pp. 110–111).** Take $`f_2 = 0`$. At $`t = 0`$, $`s_1 = x`$: $`f_1(x)`$ is the initial deformation. At time $`t`$ the same value of $`s_1`$ is found at $`x = s_1 + ct`$: the waveform has **moved by $`ct`$ to the right**, unchanged. $`f_2(x + ct)`$ moves to the left. An initial deformation launches two waves in opposite directions. Useful for infinite media (sound).

## 6.4 Stationary solution: separation of variables (pp. 111–113)

In a finite beam the waves reflect at the ends and interfere, giving **standing waves**: a fixed shape modulated in time,
```math
u(x,t) = \alpha(x)\,\beta(t).
```

> **In class (p. 111):** sketch of $`\alpha(x)`$ multiplied by $`\beta = 1`$, $`0.5`$, $`-0.5`$: the shape stays, only the amplitude changes.

Substituting: $`\ddot{u} = \alpha\ddot\beta`$, $`u'' = \alpha''\beta`$, so $`\alpha\ddot\beta = c^2\alpha''\beta`$:
```math
\frac{\ddot\beta(t)}{\beta(t)} = c^2\frac{\alpha''(x)}{\alpha(x)} = -\omega^2 .
```
The left side depends only on $`t`$, the right only on $`x`$: both equal **a constant**.

**Why the constant must be negative (p. 112).** $`\ddot\beta + \omega^2\beta = 0`$ has $`\beta = \beta_0e^{\lambda t}`$ with $`\lambda^2 + \omega^2 = 0`$, $`\lambda = \pm i\omega`$: harmonic, like $`m\ddot{x} + kx = 0`$. With $`+\omega^2`$ we would get $`\lambda^2 - \omega^2 = 0`$, $`\lambda = \pm\omega`$: a real positive root, exponential growth, an **unstable** motion, impossible for a conservative, stable system.

**Time part:** $`\beta(t) = C\cos(\omega t + \varphi)`$.
**Space part (p. 113):** $`\alpha'' + (\omega/c)^2\alpha = 0`$, $`\alpha = \alpha_0e^{\lambda_xx}`$, $`\lambda_x^2 + (\omega/c)^2 = 0`$, $`\lambda_x = \pm i\omega/c`$:
```math
\alpha(x) = A\cos\frac{\omega x}{c} + B\sin\frac{\omega x}{c}\qquad(\omega/c \text{ in } \mathrm{m^{-1}}).
```
```math
u(x,t) = \left[A\cos\frac{\omega x}{c} + B\sin\frac{\omega x}{c}\right]\cos(\omega t + \varphi)\quad(C \text{ absorbed into } A, B).
```
Valid for any boundary conditions: the boundary conditions give the frequencies. The space part is written as $`A\cos + B\sin`$ (not $`C\cos(\cdot + \varphi)`$ as in time) on purpose: each boundary condition then kills or fixes one constant directly ($`u(0) = 0`$ gives $`A = 0`$ at once).

## 6.5 Clamped–clamped beam (pp. 114–115)

$`u(0,t) = 0\ \forall t`$ → $`A\cos(\omega t + \varphi) = 0\ \forall t`$ → $`A = 0`$.
$`u(L,t) = 0\ \forall t`$ → $`B\sin\frac{\omega L}{c} = 0`$. $`B = 0`$ is the trivial solution (no motion), so
```math
\sin\frac{\omega L}{c} = 0\ \Rightarrow\ \frac{\omega L}{c} = k\pi\ \Rightarrow\ \boxed{\omega_k = \frac{k\pi}{L}c = \frac{k\pi}{L}\sqrt{\frac{E}{\rho}},\quad \alpha_k(x) = B_k\sin\frac{k\pi x}{L},\quad k = 1, 2, \dots}
```

> **In class (p. 114):** "∞ dof → ∞ $`\omega_k`$; $`n`$ dof → $`n`$ $`\omega_k`$". The frequencies are **evenly spaced**: $`\omega_2 = 2\omega_1`$, $`\omega_k = k\omega_1`$.

Modes (p. 115), with $`B_k = 1`$ by convention: mode 1, all sections in phase, maximum at mid-span; mode 2, the two halves in counter-phase, **node** at $`L/2`$, maxima at $`L/4`$, $`3L/4`$. In general mode $`k`$ has $`k - 1`$ internal nodes (plus the two clamped ends). Higher frequency → more "winding" shape: a general rule for discrete and continuous systems.

General free motion (p. 116):
```math
u(x,t) = \sum_{k=1}^{\infty}B_k\sin\frac{k\pi x}{L}\cos(\omega_kt + \varphi_k),
```
with $`B_k`$, $`\varphi_k`$ from the initial conditions $`u(x,0) = u_0(x)`$, $`\dot{u}(x,0) = v_0(x)`$.

**Extra: how to get $`B_k`$, $`\varphi_k`$.** The modes are orthogonal, $`\int_0^L\sin\frac{k\pi x}{L}\sin\frac{j\pi x}{L}dx = \frac{L}{2}\delta_{kj}`$. Multiply $`u_0(x) = \sum_kB_k\cos\varphi_k\sin\frac{k\pi x}{L}`$ by $`\sin\frac{j\pi x}{L}`$ and integrate: only $`k = j`$ survives,
```math
B_j\cos\varphi_j = \frac{2}{L}\int_0^Lu_0(x)\sin\frac{j\pi x}{L}dx,\qquad -\omega_jB_j\sin\varphi_j = \frac{2}{L}\int_0^Lv_0(x)\sin\frac{j\pi x}{L}dx .
```
It is the continuous version of $`q_j(0) = \underline{X}_0^{(j)T}[m]\underline{x}_{in}/\bar{m}_{jj}`$ (L03), and a Fourier sine series of the initial shape.

## 6.6 Other boundary conditions

| Case | Conditions | Frequency equation | $`\omega_k`$ | Mode |
| --- | --- | --- | --- | --- |
| Clamped–clamped | $`u = 0`$ at both ends | $`\sin(\omega L/c) = 0`$ | $`k\pi c/L`$ | $`\sin(k\pi x/L)`$ |
| Free–free | $`N = 0`$ → $`u' = 0`$ at both ends | $`\sin(\omega L/c) = 0`$ | $`k\pi c/L`$, plus $`\omega_0 = 0`$ (rigid translation) | $`\cos(k\pi x/L)`$ |
| Clamped–free | $`u(0) = 0`$, $`u'(L) = 0`$ | $`\cos(\omega L/c) = 0`$ | $`(2k - 1)\pi c/(2L)`$ | $`\sin\frac{(2k-1)\pi x}{2L}`$ |

A clamp gives a **geometric** condition (on $`u`$); a free end gives a **natural** condition (zero force, on $`u'`$), from the equilibrium of the end element as $`dx \to 0`$.

## On your blackboard (L06)

- [ ] Assumptions; element $`dx`$ with $`N(x)`$, $`N(x + dx)`$, inertia force → wave equation
- [ ] $`N = EA\,u'`$, $`k_{ax} = EA/L`$, $`c = \sqrt{E/\rho}`$ (independent of the section)
- [ ] Propagative solution, two travelling waves
- [ ] Separation of variables; why the constant is $`-\omega^2`$
- [ ] Clamped–clamped: $`\omega_k = k\pi c/L`$, first three modes with nodes; table of other cases

## Likely oral questions (L06)

> **Model answers:** chapter **A06** at the end of the notes (`notes/A06_oral_answers_L06.md`), with a checklist of key points and a score sheet. Answer first, then compare.

1. **Derive the equation of axial vibration.**
2. **What is $`c`$ and what does it depend on?**
3. **Propagative vs stationary solution: when do you use each?**
4. **Natural frequencies of a clamped–clamped (or clamped–free, free–free) bar.**
5. **Why must the separation constant be negative?**
6. **Compare a continuous system with an n-dof one.**

> **Exam:** "why do axial frequencies not depend on $`A`$?" ($`EA`$ and $`\rho A`$ both scale with $`A`$); "free–free: what about $`\omega = 0`$?" (rigid translation); "axial vs bending frequencies?" (axial are much higher for slender beams, so bending is usually critical, L07).
