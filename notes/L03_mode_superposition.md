# L03 — The mode superposition approach

*Handwritten notes pp. 71–83 · Lecture notes Lesson 3*

**In one sentence:** with the change of coordinates $`\underline{x} = [\Phi]\underline{q}`$ the mass and stiffness matrices become diagonal (always), and the damping matrix too under proportional damping, so an n-dof system splits into $`n`$ independent 1-dof systems whose solution is known from L02.

## 3.1 Why a new set of coordinates

For many dof the forced solution needs the inversion of an $`n\times n`$ complex matrix: easy for a computer, but it gives **no physical insight**. The modal approach describes the motion as a superposition of $`n`$ single-dof motions, each with known analytical solution.

Any non-singular $`[A]`$ defines new coordinates $`\underline{x} = [A]\underline{\tilde{x}}`$. The best choice makes $`[m]`$, $`[c]`$, $`[k]`$ diagonal: that choice is the **modal matrix** $`[\Phi]`$ (non-singular, L02). The new coordinates $`\underline{q}`$ are the **modal** (or principal) **coordinates** (handwritten p. 71):
```math
\underline{x} = [\Phi]\underline{q},\qquad \dot{\underline{x}} = [\Phi]\dot{\underline{q}}\quad([\Phi]\ \text{is constant in time}).
```

## 3.2 The equations in modal coordinates (pp. 71–73)

Substitute into the energies:
```math
T = \tfrac12\dot{\underline{x}}^T[m]\dot{\underline{x}} = \tfrac12\dot{\underline{q}}^T[\Phi]^T[m][\Phi]\dot{\underline{q}},\quad D = \tfrac12\dot{\underline{q}}^T[\Phi]^T[c][\Phi]\dot{\underline{q}},\quad V = \tfrac12\underline{q}^T[\Phi]^T[k][\Phi]\underline{q},
```
```math
\delta W = \delta\underline{x}^T\underline{f} = \delta\underline{q}^T[\Phi]^T\underline{f}.
```
Lagrange with $`\underline{q}`$ as coordinates gives
```math
[\bar{m}]\ddot{\underline{q}} + [\bar{c}]\dot{\underline{q}} + [\bar{k}]\underline{q} = \underline{\bar{f}},\qquad [\bar{m}] = [\Phi]^T[m][\Phi],\ [\bar{c}] = [\Phi]^T[c][\Phi],\ [\bar{k}] = [\Phi]^T[k][\Phi],\ \underline{\bar{f}} = [\Phi]^T\underline{f}.
```
Element $`jl`$: $`\bar{m}_{jl} = \underline{X}_0^{(j)T}[m]\underline{X}_0^{(l)}`$, same for $`\bar{k}_{jl}`$.

## 3.3 Orthogonality of the modes (p. 72) — proof to know by heart

Write the eigenproblem for modes $`j`$ and $`l`$:
```math
-\omega_j^2[m]\underline{X}_0^{(j)} + [k]\underline{X}_0^{(j)} = \underline{0},\qquad -\omega_l^2[m]\underline{X}_0^{(l)} + [k]\underline{X}_0^{(l)} = \underline{0}.
```

1. Pre-multiply the first by $`\underline{X}_0^{(l)T}`$ and the second by $`\underline{X}_0^{(j)T}`$:
```math
-\omega_j^2\underline{X}_0^{(l)T}[m]\underline{X}_0^{(j)} + \underline{X}_0^{(l)T}[k]\underline{X}_0^{(j)} = 0,\qquad -\omega_l^2\underline{X}_0^{(j)T}[m]\underline{X}_0^{(l)} + \underline{X}_0^{(j)T}[k]\underline{X}_0^{(l)} = 0.
```

2. Transpose the first (a scalar equals its transpose). Because $`[m]`$ and $`[k]`$ are **symmetric**, $`\underline{X}_0^{(l)T}[m]\underline{X}_0^{(j)} = \underline{X}_0^{(j)T}[m]\underline{X}_0^{(l)}`$, and the same for $`[k]`$.
3. Subtract: the stiffness terms cancel,
```math
\left(\omega_l^2 - \omega_j^2\right)\underline{X}_0^{(j)T}[m]\underline{X}_0^{(l)} = 0.
```

4. If $`\omega_j \neq \omega_l`$: $`\bar{m}_{jl} = 0`$; substituting back, also $`\bar{k}_{jl} = 0`$.

So $`[\bar{m}]`$ and $`[\bar{k}]`$ are **diagonal**. The proof assumes distinct frequencies; a more general proof extends the result to repeated frequencies (one can always choose orthogonal modes in the repeated eigenspace). From the diagonal entries: $`\omega_j^2 = \bar{k}_{jj}/\bar{m}_{jj}`$. If the modes are scaled so that $`\bar{m}_{jj} = 1`$ (**mass normalisation**), then $`[\bar{m}] = [I]`$ and $`[\bar{k}] = \mathrm{diag}(\omega_j^2)`$. The modal masses depend on the normalisation; the $`\omega_j`$ do not.

## 3.4 Damping: when is it diagonal too? (pp. 73–74)

Not in general: orthogonality is not guaranteed for $`[c]`$. The key case is **proportional (Rayleigh) damping**:
```math
[c] = \alpha[m] + \beta[k]\quad\Rightarrow\quad[\bar{c}] = \alpha[\bar{m}] + \beta[\bar{k}]\ \text{(diagonal)},\qquad \alpha\ [\mathrm{s^{-1}}],\ \beta\ [\mathrm{s}].
```
It is used when the real dissipation is unknown or too complex to model (e.g. the internal damping of structures, L09–L10). Each modal equation is a 1-dof system:
```math
\bar{m}_{jj}\ddot{q}_j + \bar{c}_{jj}\dot{q}_j + \bar{k}_{jj}q_j = \bar{f}_j(t),\qquad h_j = \frac{\bar{c}_{jj}}{2\bar{m}_{jj}\omega_j} = \frac{\alpha}{2\omega_j} + \frac{\beta\omega_j}{2}.
```

> **In class (p. 73):** with general (non-proportional) damping the modes of the damped system are **complex**; without damping (or with proportional damping) they are real. If the off-diagonal terms of $`[\bar{c}]`$ are small (low damping) they can be neglected.

**Low or high damping, now quantitatively (promised in L02).** In modal coordinates each mode is a 1-dof system with its own $`h_j`$: mode $`j`$ gives a decaying oscillation if $`h_j \lt 1`$, a non-oscillatory decay if $`h_j \ge 1`$. A system is "lightly damped" when all $`h_j \ll 1`$ (typically a few percent for structures); then the coupling terms $`\bar{c}_{jl}`$ have little effect and are neglected. Note how Rayleigh damping behaves: the $`\alpha`$ part dominates the low modes ($`h \propto 1/\omega_j`$), the $`\beta`$ part the high modes ($`h \propto \omega_j`$), so high modes are always heavily damped by $`\beta`$.

## 3.5 The 4-step procedure

1. From $`[m]`$, $`[k]`$ compute $`\omega_j`$ and the modes → $`[\Phi]`$.
2. Transform into $`n`$ decoupled 1-dof equations.
3. Solve each one analytically (L02): $`q_j = q_{jg} + q_{jp}`$.
4. Go back to physical coordinates: $`\underline{x} = [\Phi]\underline{q} = \underline{X}_0^{(1)}q_1 + \underline{X}_0^{(2)}q_2 + \dots + \underline{X}_0^{(n)}q_n`$.

Step 4 is needed because modal coordinates do not describe physical quantities (displacements of points, rotations).

**Extra: free motion and initial conditions in modal coordinates.** Each $`q_j`$ oscillates on its own: undamped $`q_j = A_j\cos\omega_jt + B_j\sin\omega_jt`$, so $`\underline{x}(t) = \sum_j\underline{X}_0^{(j)}q_j(t)`$ is exactly the L02 free motion. The initial values are $`\underline{q}(0) = [\Phi]^{-1}\underline{x}_{in}`$; with orthogonality no inversion is needed: pre-multiply $`\underline{x}_{in} = \sum_l\underline{X}_0^{(l)}q_l(0)`$ by $`\underline{X}_0^{(j)T}[m]`$, all terms with $`l \neq j`$ vanish, and
```math
q_j(0) = \frac{\underline{X}_0^{(j)T}[m]\,\underline{x}_{in}}{\bar{m}_{jj}},\qquad \dot{q}_j(0) = \frac{\underline{X}_0^{(j)T}[m]\,\underline{v}_{in}}{\bar{m}_{jj}}.
```

## 3.6 Physical insight (pp. 74–76)

**Motion as a sum of modal shapes.** $`\underline{x} = \sum_j\underline{X}_0^{(j)}q_j`$: each mode contributes its shape, with amplitude $`q_j`$, with no cross-influence.

**Resonant mode (p. 75).** If $`\Omega \simeq \omega_i`$, the modes are well separated and damping is low, $`q_i`$ dominates: $`\underline{x} \simeq \underline{X}_0^{(i)}q_i`$. The system vibrates in the shape of mode $`i`$; the largest amplitudes are where that mode has its largest entries.

**Modal force and nodes (pp. 75–76).** For a force on one coordinate $`k`$, $`\underline{f} = \{0, \dots, f_k, \dots, 0\}^T`$:
```math
\bar{f}_i = \underline{X}_0^{(i)T}\underline{f} = X_{0k}^{(i)}f_k .
```
A **nodal point** of mode $`i`$ is a point that does not move in that mode ($`X_{0k}^{(i)} = 0`$).

> **In class (p. 76):** if the force is applied at a node of mode $`i`$, then $`\bar{f}_i = 0`$: no energy enters that mode, so **it cannot be excited** (controlled) from there, even at $`\Omega = \omega_i`$. Dually, a sensor placed at a node does not **observe** that mode: no resonance peak appears on that coordinate. To excite a mode strongly, push where its shape is largest.

## 3.7 Worked example: two masses with dampers (pp. 76–83)

Masses $`m`$, $`m`$; springs $`k`$, $`2k`$, $`k`$; dampers $`c`$, $`2c`$, $`c`$; force $`f = F_0\cos\Omega t`$ on mass 1.
```math
[m] = \begin{bmatrix}m & 0\\ 0 & m\end{bmatrix},\quad [c] = \begin{bmatrix}3c & -2c\\ -2c & 3c\end{bmatrix},\quad [k] = \begin{bmatrix}3k & -2k\\ -2k & 3k\end{bmatrix},\quad \underline{f} = \begin{Bmatrix}F_0\\ 0\end{Bmatrix}e^{i\Omega t}.
```
From L02: $`\omega_1 = \sqrt{k/m}`$, $`\omega_2 = \sqrt{5k/m}`$ and
```math
[\Phi] = \begin{bmatrix}1 & 1\\ 1 & -1\end{bmatrix}.
```
Note $`[c] = (c/k)[k]`$: proportional damping with $`\alpha = 0`$, $`\beta = c/k`$.

**Modal matrices (p. 77):**
```math
[\bar{m}] = \begin{bmatrix}2m & 0\\ 0 & 2m\end{bmatrix},\quad [\bar{k}] = \begin{bmatrix}2k & 0\\ 0 & 10k\end{bmatrix},\quad [\bar{c}] = \begin{bmatrix}2c & 0\\ 0 & 10c\end{bmatrix},\quad \underline{\bar{f}} = [\Phi]^T\underline{f} = \begin{Bmatrix}F_0\\ F_0\end{Bmatrix}e^{i\Omega t}.
```
Check: $`\bar{k}_{11}/\bar{m}_{11} = k/m = \omega_1^2`$, $`\bar{k}_{22}/\bar{m}_{22} = 5k/m = \omega_2^2`$.

**Decoupled equations:**
```math
2m\ddot{q}_1 + 2c\dot{q}_1 + 2kq_1 = F_0e^{i\Omega t},\qquad 2m\ddot{q}_2 + 10c\dot{q}_2 + 10kq_2 = F_0e^{i\Omega t}.
```

**Undamped steady state (p. 78):**
```math
q_{10} = \frac{F_0}{2k}\frac{1}{1 - (\Omega/\omega_1)^2},\qquad q_{20} = \frac{F_0}{10k}\frac{1}{1 - (\Omega/\omega_2)^2}.
```
Back to physical coordinates: $`x_1 = q_1 + q_2`$, $`x_2 = q_1 - q_2`$.

Why only the particular integral, if without damping the free motion never dies out? The lecture notes answer: think of a **very light** damping, negligible when computing the steady state, but enough to bring the transient to zero after a long enough time. Without damping, $`q_{10}`$ and $`q_{20}`$ are real (positive or negative), so they are plotted directly as real-valued curves instead of Bode diagrams: absolute value = amplitude, sign = phase $`0`$ or $`-\pi`$.

> **In class (pp. 79–80):** near $`\omega_1`$ the two masses move **in phase** (mode 1 dominates); near $`\omega_2`$ in **counter-phase** (mode 2 dominates). Both $`x_{10}`$ and $`x_{20}`$ have two poles (the resonances), but **only $`x_{10}`$ has a zero**: the **anti-resonance**, where the amplitude goes to zero and the phase jumps by $`+\pi`$ (the "dual" of a resonance, where the amplitude goes to infinity and the phase drops by $`\pi`$). Phase is $`0`$ where the real-valued response is positive, $`-\pi`$ where it is negative.

**Extra: where is the anti-resonance, and why?** Set $`x_{10} = q_{10} + q_{20} = 0`$ with $`s = \Omega^2m/k`$:
```math
\frac{1}{2(1 - s)} + \frac{1}{10(1 - s/5)} = 0\ \Rightarrow\ 10 - 2s = -2 + 2s\ \Rightarrow\ s = 3,\qquad \Omega_a = \sqrt{3k/m}.
```
$`3k/m`$ is the natural frequency of **mass 2 alone with mass 1 held fixed** (springs $`2k + k`$). At $`\Omega_a`$, mass 2 vibrates in such a way that the force it transmits through the $`2k`$ spring exactly balances $`F_0`$, so mass 1 stays still: mass 2 acts as a **dynamic vibration absorber**. This is why the anti-resonance appears in the driving-point FRF (force and response on the same mass).

**Lesson of the example (lecture notes §3).** There are frequency ranges where the motion is predicted, to a first approximation, by **one mode only**: around $`\omega_1`$ the masses move with about the same amplitude and in phase (mode 1), around $`\omega_2`$ with about the same amplitude in counter-phase (mode 2). The system then behaves like a single-dof system. The anti-resonance of mass 1 is the "boundary" between the range dominated by mode 1 and the range dominated by mode 2.

**Damped case (p. 81).** The modal coordinates are complex: $`q_{j0} = \lvert q_{j0}\rvert e^{i\angle q_{j0}}`$,
```math
q_{10} = \frac{F_0/2k}{1 - (\Omega/\omega_1)^2 + 2ih_1(\Omega/\omega_1)},
```
```math
q_{20} = \frac{F_0/10k}{1 - (\Omega/\omega_2)^2 + 2ih_2(\Omega/\omega_2)},
```
```math
h_1 = \frac{c}{2m\omega_1},\ h_2 = \frac{5c}{2m\omega_2}.
```
The sums $`x_1 = q_1 + q_2`$, $`x_2 = q_1 - q_2`$ are done in complex algebra (p. 82). With light damping the picture is the same as undamped, but the peaks are finite, the phase changes are smooth, and the anti-resonance is a sharp minimum (not zero) with a phase increase of about $`+\pi`$ (p. 83).

## On your blackboard (L03)

- [ ] $`\underline{x} = [\Phi]\underline{q}`$ and the transformed matrices $`[\Phi]^T[\cdot][\Phi]`$, $`\underline{\bar{f}} = [\Phi]^T\underline{f}`$
- [ ] Orthogonality proof in 4 steps
- [ ] Rayleigh damping and $`h_j = \alpha/(2\omega_j) + \beta\omega_j/2`$
- [ ] Modal force $`\bar{f}_i = X_{0k}^{(i)}f_k`$; node → not excitable / not observable
- [ ] Two-mass example: modal matrices, Bode diagrams of $`q_1, q_2, x_1, x_2`$, anti-resonance at $`\sqrt{3k/m}`$

## Likely oral questions (L03)

> **Model answers:** chapter **A03** at the end of the notes (`notes/A03_oral_answers_L03.md`), with a checklist of key points and a score sheet. Answer first, then compare.

1. **What is the modal approach and why is it useful?**
2. **Prove the orthogonality of the modes.** Stress that symmetry of $`[m]`$, $`[k]`$ is essential.
3. **When is $`[c]`$ diagonalised?** Proportional damping; why it is used.
4. **What is a node? What happens if you push there?**
5. **What is an anti-resonance? Where can you find one?** Driving-point FRF, between two resonances; vibration absorber interpretation.
6. **Why does the system vibrate in a modal shape near resonance?**

> **Exam:** "is $`[\Phi]`$ unique?" (no: each column has arbitrary scaling; $`\omega_j`$ do not depend on it); "and if damping is not proportional?" (off-diagonal $`\bar{c}`$; neglect if small, otherwise complex modes from the state-space problem); "how many modes do you need?" (those with $`\omega_j`$ within or slightly above the excitation band; the higher ones respond quasi-statically, L09).
