# A06 — Model answers: oral questions of L06

*Questions: L06, "Likely oral questions" and the follow-ups in its Exam box · Theory: L06 §6.1–6.6*

Use them as in A01: answer first, then compare, tick the key points, score 0–2 per question, and add up at the end.

## A06.1 Derive the equation of axial vibration

**What to say and write.** Assumptions: small displacements; linear elastic, isotropic, homogeneous material; constant section; forces only at the ends; no dissipation. Every point of a section moves by the same $`u(x,t)`$ (transverse contraction neglected); the only internal force is $`N`$ (positive in tension), with uniform $`\sigma_x = N/A`$.

1. **Constitutive relation:** $`\varepsilon_x = \partial u/\partial x`$, so $`N = EA\,\partial u/\partial x`$ (for a whole bar, $`N = (EA/L)\Delta L`$: the axial spring of L01).
2. **D'Alembert on the element $`dx`$:** $`-N(x)`$ on the left face, $`+N(x + dx)`$ on the right, inertia $`-m\,dx\,\ddot{u}`$ with $`m = \rho A`$:
```math
-N + N + \frac{\partial N}{\partial x}dx - m\,dx\frac{\partial^2u}{\partial t^2} = 0\ \Rightarrow\ \frac{\partial N}{\partial x} = m\frac{\partial^2u}{\partial t^2}.
```

3. **Substitute $`N`$:**
```math
EA\frac{\partial^2u}{\partial x^2} = m\frac{\partial^2u}{\partial t^2}\quad\Longleftrightarrow\quad \frac{\partial^2u}{\partial t^2} = c^2\frac{\partial^2u}{\partial x^2},\qquad c = \sqrt{\frac{EA}{m}} = \sqrt{\frac{E}{\rho}}.
```
The 1D **wave equation**. Draw the element with the two forces and the inertia force.

**Key points.**

- [ ] Assumptions (including forces only at the ends, no damping)
- [ ] $`N = EA\,u'`$ from the constitutive law
- [ ] Equilibrium of the element with the inertia force, first-order expansion of $`N(x + dx)`$
- [ ] Wave equation and $`c`$

## A06.2 What is c and what does it depend on?

**What to say.** $`c = \sqrt{EA/m} = \sqrt{E/\rho}`$, in m/s: the **speed of propagation** of an axial perturbation (a compression wave) along the bar. It depends **only on the material**: stiffness over density. Since $`m = \rho A`$, the area cancels. Steel: $`\sqrt{2.1\cdot10^{11}/7800} \simeq 5200`$ m/s; aluminium about the same (lower $`E`$ and lower $`\rho`$). It is **not** the velocity of the material points ($`\dot{u}`$, small), it is the velocity of the waveform. In the stationary solution it sets the frequencies: $`\omega_k \propto c/L`$.

**Key points.**

- [ ] Wave speed, not particle velocity
- [ ] $`\sqrt{E/\rho}`$: only material, independent of $`A`$
- [ ] Order of magnitude for steel
- [ ] Sets the scale of the natural frequencies

## A06.3 Propagative vs stationary solution: when do you use each?

**Propagative (d'Alembert):**
```math
u(x,t) = f_1(x - ct) + f_2(x + ct).
```
Check: $`u'' = f_1'' + f_2''`$, $`\ddot{u} = c^2(f_1'' + f_2'')`$. $`f_1`$ is a waveform that moves to the right at speed $`c`$ without changing shape ($`s_1 = x - ct`$ constant means $`x = s_1 + ct`$); $`f_2`$ moves to the left. Used for **infinite** (or very long) media, and for short transients before reflections come back: impacts, sound, waves in long pipelines or cables.

**Stationary (separation of variables):** $`u(x,t) = \alpha(x)\beta(t)`$: a fixed shape modulated in time (**standing wave**). In a **finite** beam the travelling waves reflect at the ends and interfere, giving standing waves. Used to find **natural frequencies and modes** and for the steady-state vibration of finite structures: the boundary conditions select discrete frequencies. The two are equivalent: e.g. $`\sin(kx)\cos(\omega t) = \tfrac12[\sin k(x - ct) + \sin k(x + ct)]`$ with $`k = \omega/c`$.

**Key points.**

- [ ] Propagative form, check, meaning (shape moving at $`c`$)
- [ ] When: infinite media, transients before reflections
- [ ] Stationary form, standing waves from reflections
- [ ] When: finite beams, natural frequencies and modes; equivalence

## A06.4 Natural frequencies of a clamped–clamped (or clamped–free, free–free) bar

**At the blackboard.** General stationary solution (from A06.5):
```math
u(x,t) = \left[A\cos\frac{\omega x}{c} + B\sin\frac{\omega x}{c}\right]\cos(\omega t + \varphi).
```
**Clamped–clamped:** $`u(0,t) = 0\ \forall t \Rightarrow A = 0`$; $`u(L,t) = 0 \Rightarrow B\sin(\omega L/c) = 0`$, with $`B \neq 0`$ (non-trivial):
```math
\sin\frac{\omega L}{c} = 0\ \Rightarrow\ \omega_k = \frac{k\pi c}{L} = \frac{k\pi}{L}\sqrt{\frac{E}{\rho}},\qquad \alpha_k(x) = \sin\frac{k\pi x}{L},\quad k = 1, 2, \dots
```

| Case | Conditions | Frequency equation | $`\omega_k`$ | Mode |
| --- | --- | --- | --- | --- |
| clamped–clamped | $`u = 0`$, $`u = 0`$ | $`\sin(\omega L/c) = 0`$ | $`k\pi c/L`$ | $`\sin(k\pi x/L)`$ |
| free–free | $`u' = 0`$, $`u' = 0`$ | $`\sin(\omega L/c) = 0`$ | $`k\pi c/L`$, plus 0 | $`\cos(k\pi x/L)`$ |
| clamped–free | $`u = 0`$, $`u' = 0`$ | $`\cos(\omega L/c) = 0`$ | $`(2k - 1)\pi c/(2L)`$ | $`\sin((2k - 1)\pi x/(2L))`$ |

**Comment.** Infinitely many frequencies (infinite dof), **evenly spaced** in the clamped–clamped and free–free cases. Mode $`k`$ has $`k - 1`$ internal nodes: higher frequency, more winding shape. The clamp is a **geometric** condition ($`u = 0`$), the free end a **natural** one ($`N = EAu' = 0`$, from the equilibrium of the end element). Clamped–free: the first frequency is half that of clamped–clamped (a quarter wave fits in $`L`$). Sketch the first three modes.

**Key points.**

- [ ] General solution and the boundary conditions written for all $`t`$
- [ ] Non-trivial solution → frequency equation; $`\omega_k = k\pi c/L`$
- [ ] Mode shapes and nodes ($`k - 1`$ internal)
- [ ] Other cases: free–free (with 0), clamped–free (odd quarter waves)
- [ ] Geometric vs natural conditions

## A06.5 Why must the separation constant be negative?

**At the blackboard.** Substitute $`u = \alpha(x)\beta(t)`$: $`\alpha\ddot{\beta} = c^2\alpha''\beta`$, so
```math
\frac{\ddot{\beta}(t)}{\beta(t)} = c^2\frac{\alpha''(x)}{\alpha(x)} = \text{const}.
```
The left side depends only on $`t`$, the right only on $`x`$: both must be the same constant. **If negative**, $`-\omega^2`$: $`\ddot{\beta} + \omega^2\beta = 0`$, $`\lambda = \pm i\omega`$, harmonic motion, like $`m\ddot{x} + kx = 0`$. **If positive**, $`+\omega^2`$: $`\lambda = \pm\omega`$, a real positive root, exponential growth: an unstable motion, impossible for a conservative system around a stable equilibrium (energy is conserved, and $`T + V`$ is bounded with positive $`V`$). If zero: $`\beta = a + bt`$, which only appears with rigid-body motion (free–free, $`\omega_0 = 0`$). A further check: with a positive constant, the space equation gives real exponentials that cannot satisfy two homogeneous end conditions except trivially.

**Key points.**

- [ ] Separation: each side depends on one variable → constant
- [ ] Negative → harmonic in time
- [ ] Positive → exponential growth, impossible (conservative, stable)
- [ ] Zero → rigid-body motion only

## A06.6 Compare a continuous system with an n-dof one

**What to say.**

| | n dof | Continuous |
| --- | --- | --- |
| coordinates | $`n`$ functions $`x_i(t)`$ | one function $`u(x,t)`$: one coordinate per section, infinitely many |
| equations | $`n`$ ODEs | one PDE (plus boundary conditions) |
| frequencies | $`n`$, from $`\det(-\omega^2[m] + [k]) = 0`$ | infinitely many, from the boundary conditions (transcendental equation) |
| modes | vectors $`\underline{X}_0^{(i)}`$ | functions $`\alpha_k(x)`$ |
| orthogonality | $`\underline{X}_0^{(j)T}[m]\underline{X}_0^{(l)} = 0`$ | $`\int_0^Lm\,\alpha_j\alpha_l\,dx = 0`$ |
| free motion | $`\sum_i\underline{X}_0^{(i)}C_i\cos(\omega_it + \varphi_i)`$ | $`\sum_k\alpha_k(x)B_k\cos(\omega_kt + \varphi_k)`$ |

The continuous system is the limit $`n \to \infty`$ of a chain of masses and springs. Same concepts: frequencies, modes, nodes, orthogonality, higher modes more winding, response as a sum of modes (L09). In practice only the first few modes matter, so a continuous system is again reduced to a few dof (modal approach, L09) or discretised (FEM, L10).

**Key points.**

- [ ] Coordinates and equations: ODEs vs PDE
- [ ] Finite vs infinite frequencies; determinant vs boundary conditions
- [ ] Vectors vs functions; orthogonality with sums vs integrals
- [ ] Limit $`n \to \infty`$; same concepts; reduction to few modes in practice

## A06.7 Follow-up: why do axial frequencies not depend on A?

**Answer.** Stiffness $`EA`$ and mass per unit length $`m = \rho A`$ both scale with $`A`$: doubling the section doubles both, and their ratio $`c^2 = EA/(\rho A) = E/\rho`$ is unchanged. So $`\omega_k = k\pi c/L`$ depends only on the material and the length. (Same in a 1-dof system: doubling $`k`$ and $`m`$ leaves $`\omega`$ unchanged.) Bending is different: the stiffness is $`EI`$, which scales with $`A`$ times the square of the section size, so the bending frequencies depend on $`\sqrt{I/A}`$ (radius of gyration).

**Key points.**

- [ ] $`EA`$ and $`\rho A`$ both proportional to $`A`$
- [ ] $`\omega_k`$ depends only on $`E/\rho`$ and $`L`$
- [ ] Contrast with bending ($`I/A`$)

## A06.8 Follow-up: free–free bar, what about ω = 0?

**Answer.** Free–free: $`u'(0) = u'(L) = 0`$ gives $`B = 0`$ and $`\sin(\omega L/c) = 0`$, which is also satisfied by $`\omega = 0`$. For $`\omega = 0`$ the space equation is $`\alpha'' = 0`$, $`\alpha = a + bx`$, and $`\alpha' = 0`$ at the ends gives $`\alpha = \text{const}`$: a **rigid translation** of the whole bar, with no deformation, so no elastic restoring force and zero frequency; the time part is $`\beta = a + bt`$ (uniform motion). It corresponds to a singular stiffness matrix in a discrete model (an unconstrained body). The elastic modes are $`\cos(k\pi x/L)`$, $`k \ge 1`$, with $`\omega_k = k\pi c/L`$, the same as clamped–clamped.

**Key points.**

- [ ] $`\omega = 0`$ satisfies the frequency equation
- [ ] Constant shape: rigid translation, no deformation
- [ ] Analogy: singular $`[k]`$ of an unconstrained system

## A06.9 Follow-up: axial vs bending frequencies?

**Answer.** Pinned–pinned bending: $`\omega_k = (k\pi/L)^2\sqrt{EI/m}`$; clamped–clamped axial: $`\omega_k = (k\pi/L)\sqrt{EA/m}`$. Ratio of the first ones:
```math
\frac{\omega_{1,ax}}{\omega_{1,b}} = \frac{L}{\pi}\sqrt{\frac{A}{I}} = \frac{L}{\pi\rho_g},\qquad \rho_g = \sqrt{I/A}\ \text{(radius of gyration)}.
```
For a slender beam $`L/\rho_g`$ is of order 100: axial frequencies are **much higher** (tens of times). So in a low-frequency band the bending modes are excited first and **bending is usually the critical** vibration; axial modes matter only at high frequency or in short, stocky members. Also: axial frequencies grow as $`k`$ (evenly spaced), bending ones as $`k^2`$ (more and more spaced).

**Key points.**

- [ ] Both formulas, ratio $`L/(\pi\rho_g)`$
- [ ] Slender beam → axial much higher, bending critical
- [ ] Spacing: $`k`$ vs $`k^2`$

## Score sheet (L06)

| Question | Score (0–2) |
| --- | --- |
| A06.1 Equation of motion | |
| A06.2 Meaning of c | |
| A06.3 Propagative vs stationary | |
| A06.4 Natural frequencies | |
| A06.5 Negative constant | |
| A06.6 Continuous vs n dof | |
| A06.7 Independence of A | |
| A06.8 Free–free and ω = 0 | |
| A06.9 Axial vs bending | |
| **Total** | **/ 18** |

**Level:** 15–18, ready for a top answer on L06; 11–14, solid, revise the points you missed; below 11, study L06 §6.2 and §6.4–6.6 again (the separation of variables is the same procedure used for bending in L07 and torsion in L08).
