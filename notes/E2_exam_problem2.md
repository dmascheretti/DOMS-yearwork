# E2 — Written exam, Problem 2: bending vibration of beams

*Exam toolkit · Training lectures Ex10–Ex14 · Past tests 2023–2026 · MATLAB: `exam_templates/P2_example_*.m`, `H_*.m`, `beam_*.m`*

**In one sentence:** write the general solution in every span, one boundary condition per unknown, collect them in $`[H(\gamma)]`$, find the zeros of $`\det[H]`$ numerically, and build the FRF by mode superposition with modal mass and stiffness that include the lumped elements.

Problem 2 is the most mechanical part of the exam: 18 of 18 past tests asked the same three points, on beams built from a small set of features (two spans, springs, clamps, rigid bodies, pins, internal hinges). Theory: L07 (bending, boundary conditions, systems of beams) and L09 (modal approach).

*Notation:* the exam uses $`w(x)`$ for the transverse displacement (L07 uses $`v`$); $`w`$ up, $`x`$ to the right, $`M = EI\,w''`$, $`T = EI\,w'''`$ as in L07.

## E2.1 The three points

| Point | Asked | Delivered |
| --- | --- | --- |
| 1 | boundary conditions and the square matrix $`[H]`$ | paper |
| 2 | natural frequencies in 0–100/200/300 Hz and mode shapes | values on paper, one `.fig` per mode |
| 3 | Bode diagram (log scale) of an FRF by mode superposition, $`h`$ = 0.01–0.02 for all modes | `.fig` |

## E2.2 General solution

In each span (domain) $`j`$, with a **local** abscissa $`x`$ from 0 at its **left** end to $`L_j`$ at its right end:
```math
w_j(x) = A_j\cos\gamma x + B_j\sin\gamma x + C_j\cosh\gamma x + D_j\sinh\gamma x,\qquad \gamma^4 = \frac{\omega^2 m}{EI} .
```
The derivatives, each divided by its power of $`\gamma`$ (abbreviations $`c = \cos\gamma x`$, $`s = \sin\gamma x`$, $`ch = \cosh\gamma x`$, $`sh = \sinh\gamma x`$):

| Quantity | Coefficient of A | of B | of C | of D | At $`x = 0`$ |
| --- | --- | --- | --- | --- | --- |
| $`w`$ | $`c`$ | $`s`$ | $`ch`$ | $`sh`$ | $`A + C`$ |
| $`w'/\gamma`$ | $`-s`$ | $`c`$ | $`sh`$ | $`ch`$ | $`B + D`$ |
| $`w''/\gamma^2`$ | $`-c`$ | $`-s`$ | $`ch`$ | $`sh`$ | $`-A + C`$ |
| $`w'''/\gamma^3`$ | $`s`$ | $`-c`$ | $`sh`$ | $`ch`$ | $`-B + D`$ |

Learn this table: every row of $`[H]`$ is a line of it (at $`x = 0`$ or at $`x = L_j`$), possibly combined with a lumped term.

## E2.3 Boundary and matching conditions

**Constraints** (geometric conditions, plus the natural ones that remain):

| Where | Feature | Conditions |
| --- | --- | --- |
| end | clamp | $`w = 0`$, $`w' = 0`$ |
| end | pin | $`w = 0`$, $`w'' = 0`$ |
| end | free | $`w'' = 0`$, $`w''' = 0`$ |
| end | sliding sleeve (rotation blocked, translation free) | $`w' = 0`$, $`w''' = 0`$ |
| between spans | nothing (only a change of domain) | $`w`$, $`w'`$, $`w''`$, $`w'''`$ continuous |
| between spans | intermediate pin support | $`w_1(L_1) = 0`$, $`w_2(0) = 0`$, $`w'`$ and $`w''`$ continuous |
| between spans | internal hinge | $`w`$ continuous, $`w_1'' = 0`$, $`w_2'' = 0`$, shear balance (below) |
| between spans | internal hinge on a pin | $`w_1 = 0`$, $`w_2 = 0`$, $`w_1'' = 0`$, $`w_2'' = 0`$ |
| between spans | internal sliding sleeve | $`w'`$ and $`w''`$ continuous, $`w_1''' = 0`$, $`w_2''' = 0`$ |

**Lumped elements: one sign rule.** Group every lumped element at a point into a *dynamic stiffness*:
```math
k_d = k - \omega^2 M,\qquad k_{\theta d} = k_t - \omega^2 J ,
```
for translation (spring $`k`$, mass $`M`$) and rotation (torsional spring $`k_t`$, moment of inertia $`J`$).
Then the conditions are:

| Position | Force (shear) condition | Moment condition |
| --- | --- | --- |
| left end, $`x = 0`$ | $`EI\,w'''(0) = -k_d\,w(0)`$ | $`EI\,w''(0) = k_{\theta d}\,w'(0)`$ |
| right end, $`x = L`$ | $`EI\,w'''(L) = k_d\,w(L)`$ | $`EI\,w''(L) = -k_{\theta d}\,w'(L)`$ |
| between spans 1 and 2 | $`EI\,w_1'''(L_1) - EI\,w_2'''(0) = k_d\,w`$ | $`EI\,w_1''(L_1) - EI\,w_2''(0) = -k_{\theta d}\,w'`$ |

At a point between spans add the continuity of $`w`$ and $`w'`$ (unless there is a hinge). Examples: a spring at the right end, $`EI\,w'''(L) = k\,w(L)`$; a mass at the left end, $`EI\,w'''(0) = \omega^2M\,w(0)`$; a rigid body between the spans, $`EI\,w_1''' - EI\,w_2''' = -\omega^2M\,w`$ and $`EI\,w_1'' - EI\,w_2'' = \omega^2J\,w'`$.

**Why (and how to rebuild the signs in the exam).** Virtual work: integrating $`\delta\int\tfrac12EI\,w''^2dx`$ by parts twice leaves the boundary terms $`\left[EI\,w''\,\delta w' - EI\,w'''\,\delta w\right]_0^L`$. A lumped element adds $`k_d\,w\,\delta w`$ and $`k_{\theta d}\,w'\,\delta w'`$ (a spring stores energy; the inertia force of a mass in harmonic motion is $`+\omega^2Mw`$, i.e. $`-\omega^2M`$ in the stiffness). Setting to zero the coefficient of each free variation ($`\delta w`$, $`\delta w'`$) gives the table. The rule has been checked against every H function of the official solutions.

**Massless lever carrying a mass** (1 test): a mass $`M`$ on a lever with arm $`b`$, connected to the beam at arm $`a`$, moves $`b/a`$ times the beam point: it is an equivalent mass $`M(b/a)^2`$ at that point (e.g. arms $`a`$ and $`2a`$: $`4M`$).

**Count:** 2 conditions at each end, 4 at each junction: $`4\times`$(number of spans) in total, the size of $`[H]`$.

## E2.4 Point 1: building [H]

1. Draw the beam, split it into spans at every discontinuity (support, hinge, lumped element, end of a span), give each span its local $`x`$ **from its left end**.
2. Unknowns $`\underline{X} = \{A_1, B_1, C_1, D_1, A_2, \dots\}^T`$.
3. One row per condition. **Divide each row by the power of $`\gamma`$** of the derivative it contains ($`w'''`$ rows by $`EI\gamma^3`$, $`w''`$ rows by $`EI\gamma^2`$, $`w'`$ rows by $`\gamma`$). The trigonometric entries then depend only on $`\gamma L`$, and the lumped terms become dimensionless: the shear condition contains $`\frac{k_d}{EI\gamma^3}\,w`$ and the moment condition $`\frac{k_{\theta d}}{EI\gamma}\cdot\frac{w'}{\gamma}`$, with

| Lumped element | Enters | Dimensionless term |
| --- | --- | --- |
| spring $`k`$ | $`k_d/(EI\gamma^3)`$ | $`+k/(EI\gamma^3)`$ |
| mass $`M`$ | $`k_d/(EI\gamma^3)`$ | $`-M\gamma/m`$ |
| torsional spring $`k_t`$ | $`k_{\theta d}/(EI\gamma)`$ | $`+k_t/(EI\gamma)`$ |
| inertia $`J`$ | $`k_{\theta d}/(EI\gamma)`$ | $`-J\gamma^3/m`$ |

   (using $`\omega^2 = EI\gamma^4/m`$: $`\omega^2M/(EI\gamma^3) = M\gamma/m`$, $`\omega^2J/(EI\gamma) = J\gamma^3/m`$.)
4. $`[H]\underline{X} = \underline{0}`$ has non-zero solutions only if $`\det[H(\gamma)] = 0`$: the **frequency equation**.

In MATLAB the function `H = H_xxx(gL, p)` fills $`[H]`$ one row per line, `H(r, cols) = [...]`, with the condition written as a comment. Copy the same rows on paper.

## E2.5 Point 2: natural frequencies and modes (the numerical lab)

The course's numerical lab (training lecture Ex12) does it in four steps; the template follows the same steps.

1. **Range.** $`f_{max}`$ of the text → $`\gamma_{max}L = L\,(\omega_{max}^2m/EI)^{1/4}`$.
2. **Isolate the zeros.** Compute $`\det[H]`$ on a fine grid of $`\gamma L`$ in $`(0, \gamma_{max}L]`$ and look for sign changes. $`\det[H]`$ is continuous, so a sign change brackets a zero (`beam_roots`, 2000 points).
3. **Refine** each zero inside its bracket: bisection (course script) or `fzero` (template). Then $`f_i = \frac{\gamma_i^2}{2\pi}\sqrt{EI/m}`$.
4. **Mode shape.** At $`\gamma_i`$ the matrix is singular. The course script sets one coefficient to 1, drops one equation (it tries every choice of row and column and keeps the reduced matrix with the largest determinant, so that it never drops an independent equation) and solves the remaining square system. The template takes the null vector from the singular value decomposition, `[~,S,V] = svd(H); X = V(:,end)`, which needs no choice. Then evaluate $`w`$ span by span (`beam_shape`) and scale it to a maximum of 1.

Checks: the smallest singular value divided by the largest should be $`\sim 10^{-10}`$ or less at a true root; two zeros closer than the grid step are missed (refine the grid if a mode seems to be missing); $`\gamma = 0`$ is excluded (a free beam also has rigid-body modes at zero frequency).

**Symmetric systems.** If the beam and its supports are symmetric, the modes are alternately symmetric and antisymmetric. A symmetric mode has $`w' = 0`$ at the centre (it behaves like a half-beam clamped in rotation there), an antisymmetric one has $`w'' = 0`$ (like a pinned half-beam). This is a quick plausibility check of the mode plots.

## E2.6 Point 3: FRF by mode superposition

From L09, with the modes $`W_i(x)`$ of point 2 (any scale):
```math
m_i = \int_0^L m\,W_i^2\,dx + \sum M\,W_i^2(x_M) + \sum J\,W_i'^2(x_J),
```
```math
k_i = \int_0^L EI\,W_i''^2\,dx + \sum k\,W_i^2(x_k) + \sum k_t\,W_i'^2(x_{kt}),
```
```math
c_i = 2h\sqrt{m_ik_i},\qquad \frac{w(x_{out})}{F(x_{in})} = \sum_{i=1}^{n}\frac{W_i(x_{out})\,W_i(x_{in})}{-\Omega^2m_i + i\Omega c_i + k_i} .
```

- Integrals span by span (`trapz`), **plus every lumped element**: a mass or a body adds to $`m_i`$, a spring adds to $`k_i`$.
- **Check:** $`\sqrt{k_i/m_i}`$ must give back $`\omega_i`$. If a lumped element is forgotten, or a boundary condition has the wrong sign, it does not. The official script prints both columns; so does the template.
- Modes: those found in the range of the text (as in the official solutions).
- Plot $`\lvert w/F\rvert`$ in m/N with `semilogy`, as asked ("log scale").
- If the force acts at a node of a mode ($`W_i(x_{in}) = 0`$), that mode does not appear in the FRF. A co-located FRF ($`x_{in} = x_{out}`$) has an antiresonance between every two resonances.

## E2.7 Worked example 1: test of 12 January 2026

*Template: `exam_templates/P2_example_jan2026.m` + `H_jan2026.m`.*

Two spans of length $`L`$, $`m`$, $`EI`$; spring $`k`$ to ground at both ends; pin in the middle. $`EI = 2\times10^6`$ N m², $`m = 6`$ kg/m, $`L = 3`$ m, $`k = 10^6`$ N/m. Unit force at $`L/2`$ from the left end, output at the left end, 0–200 Hz, $`h = 0.02`$.

**Conditions** ($`\kappa = k/(EI\gamma^3)`$):

1. left end: $`w_1''(0) = 0`$; $`EI\,w_1'''(0) = -k\,w_1(0)`$;
2. pin: $`w_1(L) = 0`$, $`w_2(0) = 0`$, $`w_1'(L) = w_2'(0)`$, $`w_1''(L) = w_2''(0)`$;
3. right end: $`w_2''(L) = 0`$; $`EI\,w_2'''(L) = k\,w_2(L)`$.

With $`c = \cos\gamma L`$, $`s = \sin\gamma L`$, $`ch = \cosh\gamma L`$, $`sh = \sinh\gamma L`$:
```math
[H] = \begin{bmatrix}
-1 & 0 & 1 & 0 & 0 & 0 & 0 & 0\\
\kappa & -1 & \kappa & 1 & 0 & 0 & 0 & 0\\
c & s & ch & sh & 0 & 0 & 0 & 0\\
0 & 0 & 0 & 0 & 1 & 0 & 1 & 0\\
-s & c & sh & ch & 0 & -1 & 0 & -1\\
-c & -s & ch & sh & 1 & 0 & -1 & 0\\
0 & 0 & 0 & 0 & -c & -s & ch & sh\\
0 & 0 & 0 & 0 & s - \kappa c & -c - \kappa s & sh - \kappa ch & ch - \kappa sh
\end{bmatrix}
```

**Results.** $`f_1 = 57.164`$ Hz (antisymmetric: the beam rocks about the pin and bends), $`f_2 = 78.698`$ Hz (symmetric: both ends move together, $`w' = 0`$ at the pin), $`f_3 = 176.223`$ Hz (antisymmetric, with a node inside each span). An independent finite-element model (120 beam elements) gives the same three values. FRF peak: $`7.56\times10^{-6}`$ m/N at 57.1 Hz.

Plausibility: a rigid bar of length $`2L`$ rocking on the two springs would have $`\omega = \sqrt{2kL^2/(m(2L)^3/12)}`$, i.e. 65 Hz; the flexible beam is softer, 57 Hz.

## E2.8 Worked example 2: test of 31 January 2023 (rigid body)

*Template: `exam_templates/P2_example_jan2023.m` + `H_jan2023.m`.*

Two spans of length $`L`$; clamp at the left end; rigid body ($`M`$, $`J`$) at $`x = L`$ joining the spans; free right end. $`EI = 10^5`$ N m², $`m = 10`$ kg/m, $`L = 1`$ m, $`M = 10`$ kg, $`J = 5`$ kg m². Unit force at $`L/2`$, co-located output, 0–100 Hz, $`h = 0.01`$.

**Conditions** ($`\beta_M = M\gamma/m`$, $`\beta_J = J\gamma^3/m`$): clamp $`w_1(0) = 0`$, $`w_1'(0) = 0`$; at the body $`w_1(L) = w_2(0)`$, $`w_1'(L) = w_2'(0)`$, $`EI\,w_1''(L) - EI\,w_2''(0) = \omega^2J\,w'`$, $`EI\,w_1'''(L) - EI\,w_2'''(0) = -\omega^2M\,w`$; free end $`w_2''(L) = 0`$, $`w_2'''(L) = 0`$.
```math
[H] = \begin{bmatrix}
1 & 0 & 1 & 0 & 0 & 0 & 0 & 0\\
0 & 1 & 0 & 1 & 0 & 0 & 0 & 0\\
c & s & ch & sh & -1 & 0 & -1 & 0\\
-s & c & sh & ch & 0 & -1 & 0 & -1\\
-c & -s & ch & sh & 1 & -\beta_J & -1 & -\beta_J\\
s & -c & sh & ch & \beta_M & 1 & \beta_M & -1\\
0 & 0 & 0 & 0 & -c & -s & ch & sh\\
0 & 0 & 0 & 0 & s & -c & sh & ch
\end{bmatrix}
```

**Results.** $`f_1 = 11.126`$ Hz (the whole beam bends as a cantilever carrying the body), $`f_2 = 57.637`$ Hz, $`f_3 = 79.894`$ Hz (mostly the outer span, with the body almost still). Same values from finite elements. The modal mass must include $`M\,W_i^2(L) + J\,W_i'^2(L)`$: without it the check $`\sqrt{k_i/m_i} = \omega_i`$ fails. FRF peak: $`1.22\times10^{-5}`$ m/N at 11.12 Hz.

## E2.9 Traps

1. **Local abscissa of span 2 starts at its left end**: the junction is $`w_1(L_1)`$ and $`w_2(0)`$.
2. **Signs of lumped terms**: use the rule of E2.3 ($`k_d = k - \omega^2M`$; left end with a minus in the shear condition, right end with a plus).
3. **Each row divided by the right power of $`\gamma`$**, otherwise $`\det[H]`$ is badly scaled and the lumped coefficients are wrong.
4. **$`\gamma`$ vs $`\gamma L`$**: the scan variable is $`\gamma L`$; $`\gamma = \gamma L/L`$ inside the function.
5. **Lumped elements missing from $`m_i`$ or $`k_i`$** → the check fails, the FRF peaks move.
6. **Force position** "L/2 from the right end" is $`x = 2L - L/2`$ in the global abscissa.
7. **Log scale** for the Bode diagram (`semilogy`), units m/N.
8. **Element-wise operators** in MATLAB (`.^`, `./`) inside the FRF expression.

## On your blackboard (E2)

- [ ] General solution, $`\gamma^4 = \omega^2m/EI`$, the derivative table at $`x = 0`$ and $`x = L`$
- [ ] Constraint table: clamp, pin, free, sleeve, intermediate pin, internal hinge
- [ ] Lumped rule: $`k_d = k - \omega^2M`$; left end $`EI\,w''' = -k_d w`$, right end $`EI\,w''' = k_dw`$, junction $`EI\,w_1''' - EI\,w_2''' = k_dw`$; moments with $`k_{\theta d}`$ and the opposite signs
- [ ] Virtual-work proof of the signs: $`\left[EI\,w''\delta w' - EI\,w'''\delta w\right]_0^L`$
- [ ] Row scaling: $`k/(EI\gamma^3)`$, $`M\gamma/m`$, $`k_t/(EI\gamma)`$, $`J\gamma^3/m`$
- [ ] Numerical lab: scan, refine, null vector, mode plot
- [ ] Modal mass and stiffness with lumped terms; check $`\sqrt{k_i/m_i} = \omega_i`$; FRF sum
