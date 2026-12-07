# A03 — Model answers: oral questions of L03

*Questions: L03, "Likely oral questions" and the follow-ups in its Exam box · Theory: L03 §3.1–3.7*

Use them as in A01: answer first, then compare, tick the key points, score 0–2 per question, and add up at the end.

## A03.1 What is the modal approach and why is it useful?

**What to say.** For an n-dof system the forced response needs the inversion of an $`n\times n`$ complex matrix $`-\Omega^2[m] + i\Omega[c] + [k]`$ at every frequency: easy for a computer, but it gives no physical insight. The modal approach is a **change of coordinates** with the modal matrix (columns = mode shapes, constant in time):
```math
\underline{x} = [\Phi]\underline{q} = \underline{X}_0^{(1)}q_1 + \underline{X}_0^{(2)}q_2 + \dots + \underline{X}_0^{(n)}q_n .
```
Substituting into $`T`$, $`D`$, $`V`$ and $`\delta W`$ and applying Lagrange in $`\underline{q}`$:
```math
[\bar{m}]\ddot{\underline{q}} + [\bar{c}]\dot{\underline{q}} + [\bar{k}]\underline{q} = \underline{\bar{f}},\qquad [\bar{m}] = [\Phi]^T[m][\Phi],\ [\bar{k}] = [\Phi]^T[k][\Phi],\ [\bar{c}] = [\Phi]^T[c][\Phi],\ \underline{\bar{f}} = [\Phi]^T\underline{f}.
```
$`[\bar{m}]`$ and $`[\bar{k}]`$ are **always diagonal** (orthogonality, A03.2), $`[\bar{c}]`$ is diagonal with proportional damping. Then the system splits into $`n`$ independent 1-dof equations, each solved with L02:
```math
\bar{m}_{jj}\ddot{q}_j + \bar{c}_{jj}\dot{q}_j + \bar{k}_{jj}q_j = \bar{f}_j(t).
```
**The 4 steps:** (1) eigenproblem → $`\omega_j`$, $`[\Phi]`$; (2) modal matrices and forces; (3) solve each 1-dof equation; (4) go back with $`\underline{x} = [\Phi]\underline{q}`$ (needed because $`q_j`$ are not physical quantities).

**Why useful.**

- Physical insight: the motion is a **sum of modal shapes**, each with its own amplitude and no cross-influence.
- Each mode is a known 1-dof system: we know where its resonance is ($`\omega_j`$), how high ($`\bar{f}_j/(2h_j\bar{k}_{jj})`$), and its damping ratio $`h_j`$.
- **Reduction:** only the few modes in the frequency band of the excitation matter (A03.9), so a model with many dof (FEM: thousands) is reduced to a few equations.
- It is the basis of experimental modal analysis (L04) and of the modal approach for continuous systems (L09).

**Key points.**

- [ ] Change of coordinates $`\underline{x} = [\Phi]\underline{q}`$ with constant $`[\Phi]`$
- [ ] Transformed matrices $`[\Phi]^T[\cdot][\Phi]`$ and modal force $`[\Phi]^T\underline{f}`$ (from $`\delta W`$)
- [ ] Diagonal → $`n`$ decoupled 1-dof systems; the 4 steps, including the return to physical coordinates
- [ ] Usefulness: insight, superposition of shapes, reduction to few modes

## A03.2 Prove the orthogonality of the modes

**At the blackboard.** Eigenproblem for modes $`j`$ and $`l`$:
```math
-\omega_j^2[m]\underline{X}_0^{(j)} + [k]\underline{X}_0^{(j)} = \underline{0},\qquad -\omega_l^2[m]\underline{X}_0^{(l)} + [k]\underline{X}_0^{(l)} = \underline{0}.
```

1. Pre-multiply the first by $`\underline{X}_0^{(l)T}`$, the second by $`\underline{X}_0^{(j)T}`$:
```math
-\omega_j^2\underline{X}_0^{(l)T}[m]\underline{X}_0^{(j)} + \underline{X}_0^{(l)T}[k]\underline{X}_0^{(j)} = 0,\qquad -\omega_l^2\underline{X}_0^{(j)T}[m]\underline{X}_0^{(l)} + \underline{X}_0^{(j)T}[k]\underline{X}_0^{(l)} = 0.
```

2. Transpose the first (a scalar equals its transpose). Because $`[m]^T = [m]`$ and $`[k]^T = [k]`$, $`\underline{X}_0^{(l)T}[m]\underline{X}_0^{(j)} = \underline{X}_0^{(j)T}[m]\underline{X}_0^{(l)}`$, and the same with $`[k]`$.
3. Subtract: the stiffness terms cancel,
```math
\left(\omega_l^2 - \omega_j^2\right)\underline{X}_0^{(j)T}[m]\underline{X}_0^{(l)} = 0 .
```

4. If $`\omega_j \neq \omega_l`$: $`\bar{m}_{jl} = 0`$; substituting into either equation of step 1, also $`\bar{k}_{jl} = 0`$.

**What to say.** The **symmetry** of $`[m]`$ and $`[k]`$ is essential: it is what makes the two stiffness terms equal in step 2. It holds because $`T`$ and $`V`$ are quadratic forms (L01); it fails with non-conservative force fields (L13), whose stiffness matrix is not symmetric, and then the modes are not orthogonal. The diagonal terms give $`\omega_j^2 = \bar{k}_{jj}/\bar{m}_{jj}`$. With **repeated** frequencies the proof does not apply, but in the repeated eigenspace one can always choose orthogonal modes. With mass normalisation ($`\bar{m}_{jj} = 1`$): $`[\bar{m}] = [I]`$, $`[\bar{k}] = \mathrm{diag}(\omega_j^2)`$.

**Key points.**

- [ ] The two eigenproblems and the cross pre-multiplication
- [ ] Transpose + symmetry of $`[m]`$, $`[k]`$ (say explicitly why it is needed)
- [ ] $`(\omega_l^2 - \omega_j^2)\bar{m}_{jl} = 0`$ → $`\bar{m}_{jl} = 0`$, then $`\bar{k}_{jl} = 0`$
- [ ] Hypothesis of distinct frequencies; remark on repeated ones
- [ ] $`\omega_j^2 = \bar{k}_{jj}/\bar{m}_{jj}`$, mass normalisation

## A03.3 When is [c] diagonalised? Proportional damping

**What to say.** Orthogonality is proven only for $`[m]`$ and $`[k]`$; nothing guarantees $`\underline{X}_0^{(j)T}[c]\underline{X}_0^{(l)} = 0`$. It is guaranteed if $`[c]`$ is a linear combination of $`[m]`$ and $`[k]`$ (**proportional** or **Rayleigh** damping):
```math
[c] = \alpha[m] + \beta[k]\quad\Rightarrow\quad[\bar{c}] = \alpha[\bar{m}] + \beta[\bar{k}]\ \text{diagonal},\qquad \alpha\ [\mathrm{s^{-1}}],\ \beta\ [\mathrm{s}].
```
Modal damping ratio:
```math
h_j = \frac{\bar{c}_{jj}}{2\bar{m}_{jj}\omega_j} = \frac{\alpha}{2\omega_j} + \frac{\beta\omega_j}{2}.
```
**Why it is used.** The real dissipation of a structure (internal hysteresis of the material, friction in joints) is unknown or too complex to model with discrete dampers. Rayleigh damping is a convenient **model**: two parameters $`\alpha`$, $`\beta`$ chosen to match the measured $`h`$ of two modes (from L04). The $`\alpha`$ part dominates the low modes ($`h \propto 1/\omega`$), the $`\beta`$ part the high modes ($`h \propto \omega`$). Example in L03: $`[c] = (c/k)[k]`$, so $`\alpha = 0`$, $`\beta = c/k`$ and $`[\bar{c}] = \mathrm{diag}(2c, 10c)`$.

**Key points.**

- [ ] Orthogonality does not cover $`[c]`$ in general
- [ ] $`[c] = \alpha[m] + \beta[k]`$ → $`[\bar{c}]`$ diagonal, units of $`\alpha`$, $`\beta`$
- [ ] $`h_j = \alpha/(2\omega_j) + \beta\omega_j/2`$ and its trend with $`\omega_j`$
- [ ] Why: real dissipation unknown; tune $`\alpha`$, $`\beta`$ on two measured modes

## A03.4 What is a node? What happens if you push there?

**What to say.** A **nodal point** of mode $`i`$ is a coordinate $`k`$ that does not move in that mode: $`X_{0k}^{(i)} = 0`$. For a force on coordinate $`k`$ only, the modal force is
```math
\bar{f}_i = \underline{X}_0^{(i)T}\underline{f} = X_{0k}^{(i)}f_k .
```
If you push at a node of mode $`i`$, $`\bar{f}_i = 0`$: the force does no work on that mode ($`\delta W = \delta q_i\bar{f}_i`$), no energy enters it, so mode $`i`$ is **not excited** (not controllable from there), even at $`\Omega = \omega_i`$: no resonance peak at $`\omega_i`$. **Dually**, a sensor at a node does not **observe** mode $`i`$: the peak does not appear on that coordinate. Practical consequences: to excite a mode strongly, or to measure it (L04), push and measure where its shape is **large**; to avoid exciting a mode, put the source (a motor, a support) at its node.

**Key points.**

- [ ] Definition $`X_{0k}^{(i)} = 0`$
- [ ] $`\bar{f}_i = X_{0k}^{(i)}f_k = 0`$ → no work, mode not excited even at resonance
- [ ] Dual: a sensor at a node does not see the mode
- [ ] Practical use (where to excite and measure, where to place sources)

## A03.5 What is an anti-resonance? Where can you find one?

**What to say.** An anti-resonance is a frequency where the response of one coordinate goes to **zero** (undamped) or to a sharp **minimum** (damped), and the phase **increases** by about $`+\pi`$: the dual of a resonance (amplitude to infinity, phase drop of $`\pi`$). Mathematically it is a **zero** of the FRF, a resonance is a pole. In modal terms, the contributions of two modes cancel. Two-mass example (force on mass 1, $`s = \Omega^2m/k`$):
```math
x_{10} = q_{10} + q_{20} = \frac{F_0}{2k}\frac{1}{1 - s} + \frac{F_0}{10k}\frac{1}{1 - s/5} = 0\ \Rightarrow\ s = 3,\qquad \Omega_a = \sqrt{3k/m}.
```
**Where.** Typically in the **driving-point** FRF (force and response on the same coordinate), **between two resonances**: there the two modal contributions have opposite signs (above $`\omega_1`$ mode 1 is in counter-phase, below $`\omega_2`$ mode 2 is in phase) and cancel. In a transfer FRF ($`x_2`$ for a force on mass 1) the modal contributions $`q_1 - q_2`$ have the same sign between the resonances: no anti-resonance there.

**Physical interpretation.** $`3k/m`$ is the natural frequency of mass 2 alone with mass 1 held fixed (springs $`2k + k`$). At $`\Omega_a`$ mass 2 vibrates so that the force it transmits through the $`2k`$ spring exactly balances $`F_0`$: mass 1 stays still, mass 2 is a **dynamic vibration absorber**. The anti-resonance is also the boundary between the range dominated by mode 1 and the range dominated by mode 2.

**Key points.**

- [ ] Definition: zero / sharp minimum of the response, phase $`+\pi`$ (dual of resonance)
- [ ] Cancellation of two modal contributions; the calculation $`\Omega_a = \sqrt{3k/m}`$
- [ ] Driving-point FRF, between two resonances; why not in the transfer FRF
- [ ] Vibration absorber: natural frequency of the rest of the system with the driven point fixed

## A03.6 Why does the system vibrate in a modal shape near resonance?

**What to say.** $`\underline{x} = \sum_j\underline{X}_0^{(j)}q_j`$. Each $`q_j`$ is a 1-dof response with amplitude
```math
\lvert q_{j0}\rvert = \frac{\lvert\bar{f}_j\rvert/\bar{k}_{jj}}{\sqrt{(1 - (\Omega/\omega_j)^2)^2 + (2h_j\Omega/\omega_j)^2}}.
```
At $`\Omega = \omega_i`$ the term $`i`$ is amplified by $`1/(2h_i)`$ (e.g. 50 for $`h = 0.01`$), while the others stay at about their quasi-static value $`\bar{f}_j/\bar{k}_{jj}`$ times a factor of order one. So $`q_i`$ dominates and $`\underline{x} \simeq \underline{X}_0^{(i)}q_i`$: the system moves in the shape of mode $`i`$, with phase $`-\pi/2`$ with respect to the modal force; the largest amplitudes are where mode $`i`$ has its largest entries.

**Conditions:** low damping, modes **well separated** (if $`\omega_{i+1}`$ is close, its term is amplified too), and mode $`i`$ actually excited ($`\bar{f}_i \neq 0`$, force not at a node). This is what makes the experimental identification of L04 possible (one mode at a time) and why in the example the two masses move in phase near $`\omega_1`$ and in counter-phase near $`\omega_2`$.

**Key points.**

- [ ] Superposition $`\sum_j\underline{X}_0^{(j)}q_j`$ with 1-dof amplitudes
- [ ] Resonant term amplified by $`1/(2h_i)`$, the others quasi-static
- [ ] Conditions: low damping, separated modes, $`\bar{f}_i \neq 0`$
- [ ] Example: in phase near $`\omega_1`$, counter-phase near $`\omega_2`$

## A03.7 Follow-up: is [Φ] unique?

**Answer.** No. Each mode is an eigenvector, defined up to a **scale factor**: if $`\underline{X}_0^{(j)}`$ solves $`(-\omega_j^2[m] + [k])\underline{X}_0 = \underline{0}`$, so does $`a\underline{X}_0^{(j)}`$. So each column of $`[\Phi]`$ has an arbitrary scaling (common choices: one entry equal to 1, or mass normalisation $`\bar{m}_{jj} = 1`$). The modal masses and stiffnesses $`\bar{m}_{jj}`$, $`\bar{k}_{jj}`$ scale with $`a^2`$, but their ratio $`\omega_j^2`$ does not. The physical response $`\underline{x}`$ does not change either: $`\bar{f}_j`$ scales with $`a`$, $`q_j`$ with $`1/a`$, the product $`\underline{X}_0^{(j)}q_j`$ is invariant. The order of the columns is also a convention (increasing $`\omega_j`$). With repeated frequencies, any combination of the modes of the eigenspace is a mode: even the shapes are not unique.

**Key points.**

- [ ] Scale factor per column; normalisation choices
- [ ] $`\bar{m}_{jj}`$, $`\bar{k}_{jj}`$ change, $`\omega_j`$ and $`\underline{x}`$ do not
- [ ] Repeated frequencies: shapes not unique

## A03.8 Follow-up: and if damping is not proportional?

**Answer.** Then $`[\bar{c}]`$ has **off-diagonal** terms: the modal equations stay coupled through damping. Two options:

- **Light damping** (all $`h_j \ll 1`$): the coupling terms $`\bar{c}_{jl}`$ have little effect and are **neglected**; keep only the diagonal and use $`h_j = \bar{c}_{jj}/(2\bar{m}_{jj}\omega_j)`$.
- **High or concentrated damping** (e.g. a large discrete damper): solve the damped eigenproblem in **state space**, $`\underline{z} = \{\dot{\underline{x}};\ \underline{x}\}`$, $`\dot{\underline{z}} = [A]\underline{z}`$, $`\det([A] - \lambda[I]) = 0`$. The modes are **complex**: different points have different phases, so the mode shape is no longer a standing pattern with fixed nodes.

Note: the forced response can always be computed directly with $`(-\Omega^2[m] + i\Omega[c] + [k])^{-1}`$; non-proportional damping only removes the decoupling.

**Key points.**

- [ ] Off-diagonal $`\bar{c}_{jl}`$, equations coupled
- [ ] Neglect them if damping is light
- [ ] Otherwise state-space eigenproblem, complex modes (phases differ between points)

## A03.9 Follow-up: how many modes do you need?

**Answer.** Those whose natural frequencies are **within or slightly above** the frequency band of the excitation (rule of thumb: up to 1.5–2 times the maximum excitation frequency). The higher modes have $`\Omega \ll \omega_j`$: they respond **quasi-statically**, $`q_j \simeq \bar{f}_j/\bar{k}_{jj}`$, small because $`\bar{k}_{jj}`$ grows with $`\omega_j^2`$, and in phase with the force. They can be dropped, or their static contribution added as a residual (L04). Also drop modes not excited ($`\bar{f}_j = 0`$, force at a node) or not observed (sensor at a node). This is what makes the modal approach a **reduction**: an FE model with thousands of dof is described by a few modes (L09–L10).

**Key points.**

- [ ] Modes in the excitation band plus a margin above
- [ ] Higher modes quasi-static and small ($`\bar{k}_{jj} \propto \omega_j^2`$); residual
- [ ] Modes not excited or not observed can be dropped
- [ ] Reduction of large models

## Score sheet (L03)

| Question | Score (0–2) |
| --- | --- |
| A03.1 Modal approach and why | |
| A03.2 Orthogonality proof | |
| A03.3 Proportional damping | |
| A03.4 Nodes | |
| A03.5 Anti-resonance | |
| A03.6 Modal shape near resonance | |
| A03.7 Is [Φ] unique? | |
| A03.8 Non-proportional damping | |
| A03.9 How many modes | |
| **Total** | **/ 18** |

**Level:** 15–18, ready for a top answer on L03; 11–14, solid, revise the points you missed; below 11, study L03 §3.2–3.4 and §3.6–3.7 again (the orthogonality proof is asked very often, and the two-mass example is the standard support for anti-resonance).
