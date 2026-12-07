# A04 — Model answers: oral questions of L04

*Questions: L04, "Likely oral questions" and the follow-ups in its Exam box · Theory: L04 §4.1–4.4*

Use them as in A01: answer first, then compare, tick the key points, score 0–2 per question, and add up at the end.

## A04.1 Why identify modal parameters?

**What to say.** A numerical model (lumped or FEM) always contains uncertain parameters: joint stiffness, boundary conditions, and above all **damping**, which cannot be computed from drawings. Identification measures the real system and extracts its modal parameters ($`\omega_i`$, $`h_i`$, $`\underline{X}_0^{(i)}`$). Uses:

- **Model updating:** tune the uncertain parameters of the model so that its $`\omega_i`$ and modes match the measured ones.
- **Model validation:** check that the updated model reproduces the real behaviour (also outside the identification data), so it can then be trusted for predictions and design changes.
- **Direct use without a model:** understand a real problem (which mode resonates, where its nodes are), diagnose damage (a change of $`\omega_i`$), give $`h_i`$ to a model (e.g. Rayleigh $`\alpha`$, $`\beta`$, L03).

The simplest identification, the logarithmic decrement, gives only damping and works for 1 dof (A04.8); the FRF-based methods give all modal parameters.

**Key points.**

- [ ] Uncertain parameters in models; damping cannot be computed
- [ ] Model updating and validation
- [ ] Direct use: diagnosis, understanding, damping values for models

## A04.2 Derive the modal expression of the FRF

**At the blackboard.** Force on coordinate $`k`$ only, $`\underline{f} = \{0, \dots, F_k, \dots, 0\}^Te^{i\Omega t}`$; modal coordinates $`\underline{x} = [\Phi]\underline{q}`$, damping diagonal. Modal force $`\bar{f}_i = \underline{X}_0^{(i)T}\underline{f} = X_{0k}^{(i)}F_ke^{i\Omega t}`$. Each modal equation is a 1-dof system:
```math
\bar{m}_{ii}\ddot{q}_i + \bar{c}_{ii}\dot{q}_i + \bar{k}_{ii}q_i = X_{0k}^{(i)}F_ke^{i\Omega t}\ \Rightarrow\ Q_i = \frac{X_{0k}^{(i)}F_k}{-\Omega^2\bar{m}_{ii} + i\Omega\bar{c}_{ii} + \bar{k}_{ii}}.
```
Back to the physical coordinate $`j`$: $`X_j = \sum_iX_{0j}^{(i)}Q_i`$, so
```math
G_{jk}(i\Omega) = \frac{X_j}{F_k} = \sum_{i=1}^{n}\frac{X_{0j}^{(i)}X_{0k}^{(i)}}{-\Omega^2\bar{m}_{ii} + i\Omega\bar{c}_{ii} + \bar{k}_{ii}} .
```
**Comment.** A sum of $`n`$ single-dof FRFs, each weighted by the mode shape at the output $`j`$ and at the input $`k`$. It contains **all** modal parameters ($`\omega_i^2 = \bar{k}_{ii}/\bar{m}_{ii}`$, $`h_i`$, shapes), so fitting it to a measured FRF identifies them. Consequences you can read: if $`k`$ or $`j`$ is a node of mode $`i`$, that peak disappears (A03.4); $`G_{jk} = G_{kj}`$ (reciprocity, from the symmetric numerator); with one input and many outputs (SIMO) the factor $`X_{0k}^{(i)}`$ is common, so the ratio between outputs gives the shape.

**Key points.**

- [ ] Modal force $`X_{0k}^{(i)}F_k`$ and 1-dof solution $`Q_i`$
- [ ] Back to physical coordinates and the final formula
- [ ] Interpretation: sum of 1-dof FRFs weighted by the shapes at input and output
- [ ] Consequences: nodes, reciprocity, all parameters inside

## A04.3 How do you measure an FRF with a hammer? What limits the frequency range?

**What to say.** Hit the structure at point $`k`$ with an instrumented hammer (force cell in the tip), measure the response at points $`j`$ (usually accelerometers). Both signals are sampled at $`f_s`$ for a time $`T`$ ($`n_s = f_sT`$ samples) and transformed with the DFT; at each frequency line
```math
G^{exp}_{jk}(il\Omega_0) = \frac{X_j(il\Omega_0)}{F_k(il\Omega_0)},\qquad f_0 = \frac{1}{T},\quad lf_0 \lt \frac{f_s}{2}.
```
An ideal impulse has a flat spectrum (excites all frequencies with one hit); a real impact lasts $`\Delta T`$ (half-sine), and its spectrum is flat only up to about $`2\pi/\Delta T`$, then drops. **Limits:**

- **Tip stiffness:** it sets $`\Delta T`$; a stiff tip (steel) gives a short impact and a wide band, a soft tip (rubber) concentrates the energy at low frequency.
- **Shannon:** nothing above $`f_s/2`$ can be represented (and higher content must be filtered out to avoid aliasing).
- **Resolution** $`f_0 = 1/T`$: the record must be long enough to describe narrow peaks of lightly damped modes ($`\omega_2 - \omega_1 = 2h\omega_i`$ must contain several lines).
- **Signal-to-noise:** lines where the force spectrum is small give unreliable ratios and are discarded.

Alternative: a shaker with harmonic force, one frequency at a time or swept sine; the phase comes from the delay, $`\varphi = -\Delta t\,\Omega`$. Slower but with a better signal-to-noise ratio.

**Key points.**

- [ ] Procedure: hammer with force cell, accelerometers, DFT, ratio of spectra
- [ ] Real impulse: flat spectrum only up to about $`2\pi/\Delta T`$; role of the tip
- [ ] Shannon $`f_s/2`$ and resolution $`1/T`$
- [ ] Discard lines with low force (signal-to-noise)

## A04.4 Why one mode at a time? When does it fail?

**What to say.** Fitting the full analytical FRF to the whole band at once means many parameters and a strongly nonlinear least-squares problem, hard to converge. But if the modes are **well separated** and **damping is low**, near $`\omega_i`$ the resonant term is amplified by $`1/(2h_i)`$ while the others are small and smooth: mode $`i - 1`$ and below are in their seismographic range (decreasing as $`1/\Omega^2`$), mode $`i + 1`$ and above in their quasi-static range (nearly constant). So in a band around $`\omega_i`$ the system behaves like **one dof** plus small corrections, and each mode can be identified separately.

**It fails** when the modes are **close** (two peaks overlap: the contribution of the neighbour is not small and not smooth) or damping is **high** (wide peaks that overlap, and the non-resonant terms are no longer negligible). Then one needs multi-mode fitting (several resonant terms in the same band). It also fails for a mode not seen at the chosen input or output (node).

**Key points.**

- [ ] Full fit: many parameters, nonlinear
- [ ] Near $`\omega_i`$ the resonant term dominates; others seismographic below, quasi-static above
- [ ] Conditions: separated modes, low damping
- [ ] Failure: close modes or high damping → multi-mode fit; nodes

## A04.5 Explain the residual terms

**At the blackboard.** Approximated FRF in the band around $`\omega_i`$ (Method A):
```math
G_{jk}(i\Omega) \simeq \frac{A_j + iB_j}{-\Omega^2\bar{m}_{ii} + i\Omega\bar{c}_{ii} + \bar{k}_{ii}} + (C_j + iD_j) + \frac{E_j + iF_j}{\Omega^2}.
```

**What to say.**

- **First term:** the resonant mode. The gain is complex because with non-proportional damping the modes are complex (L03); $`A_j`$ is the mode shape at $`j`$ (times the common factor $`X_{0k}^{(i)}`$).
- **Constant term $`C_j + iD_j`$:** the **higher** modes, for which $`\Omega \ll \omega_l`$: quasi-static, their FRF is about $`X_{0j}^{(l)}X_{0k}^{(l)}/\bar{k}_{ll}`$, constant in the band.
- **Term in $`1/\Omega^2`$:** the **lower** modes, for which $`\Omega \gg \omega_l`$: seismographic, their FRF is about $`-X_{0j}^{(l)}X_{0k}^{(l)}/(\Omega^2\bar{m}_{ll})`$.

Then minimise $`\sum\lvert G^{analytical} - G^{exp}\rvert^2`$ over the $`n_f`$ lines and $`n_m`$ outputs; unknowns $`\bar{m}_{ii}`$, $`\bar{c}_{ii}`$, $`\bar{k}_{ii}`$ plus 6 per output. **Checks:** $`B_j \ll A_j`$ (real modes acceptable, low damping) and $`C_j, D_j, E_j, F_j \ll A_j`$ (residuals small, i.e. the mode is really dominant); otherwise reject the result.

**Key points.**

- [ ] The three terms and their physical origin (resonant, higher quasi-static, lower seismographic)
- [ ] Why the gains are complex
- [ ] Least squares, number of unknowns
- [ ] The two checks

## A04.6 Derive the half-power (or phase-derivative) formula

**Half power.** Single-dof approximation, normalised: $`\lvert G\rvert^2 \propto 1/((1 - a^2)^2 + 4h^2a^2)`$, $`a = \Omega/\omega_i`$. At the peak the denominator is about $`4h^2`$; the half-power points (where $`\lvert G\rvert = \lvert G\rvert_{max}/\sqrt2`$, energy $`\propto\lvert G\rvert^2`$ halved) satisfy
```math
(1 - a^2)^2 + 4h^2a^2 = 8h^2 .
```
With $`a^2 = 1 + \delta`$: $`\delta^2 + 4h^2\delta - 4h^2 = 0`$, so $`\delta = -2h^2 \pm 2h\sqrt{1 + h^2} \simeq \pm2h`$ for $`h \ll 1`$. Then $`a_2^2 - a_1^2 \simeq 4h`$ and, with $`\omega_2 + \omega_1 \simeq 2\omega_i`$,
```math
h_i \simeq \frac{\omega_2^2 - \omega_1^2}{4\omega_i^2} \simeq \frac{\omega_2 - \omega_1}{2\omega_i}.
```

**Phase derivative.** $`\angle G = -\arctan b`$, $`b = 2ha/(1 - a^2)`$:
```math
\frac{d\angle G}{da} = -\frac{1}{1 + b^2}\frac{db}{da} = -\frac{2h(1 + a^2)}{(1 - a^2)^2 + 4h^2a^2}\ \xrightarrow{a = 1}\ -\frac{1}{h},\qquad \left.\frac{d\angle G}{d\Omega}\right|_{\omega_i} = -\frac{1}{h_i\omega_i}.
```

**Comment.** Both assume low damping and one dominant mode. Low damping = narrow peak and steep phase. Average over several outputs. The frequency itself: peak at $`\omega_i\sqrt{1 - 2h_i^2} \simeq \omega_i`$, or where the phase is $`-\pi/2`$.

**Key points.**

- [ ] Definition of half-power points ($`1/\sqrt2`$ of the peak)
- [ ] Equation $`(1 - a^2)^2 + 4h^2a^2 = 8h^2`$ and the small-$`h`$ solution
- [ ] Result $`h \simeq (\omega_2 - \omega_1)/(2\omega_i)`$
- [ ] Or: phase derivative $`-1/(h_i\omega_i)`$ with the derivation
- [ ] Hypotheses: low damping, single dominant mode

## A04.7 Why the imaginary part for the mode shape?

**At the blackboard.** At $`\Omega = \omega_i`$, $`\bar{k}_{ii} - \omega_i^2\bar{m}_{ii} = 0`$, so the resonant term is purely imaginary:
```math
G_{jk}(i\omega_i) \simeq \frac{X_{0j}^{(i)}X_{0k}^{(i)}}{i\omega_i\bar{c}_{ii}} = -i\,\frac{X_{0k}^{(i)}}{\omega_i\bar{c}_{ii}}\,X_{0j}^{(i)} .
```
**What to say.** The imaginary part of $`G_{jk}`$ at $`\omega_i`$, over the outputs $`j`$, is proportional to the mode shape (common factor removed by normalising). Use the imaginary part and **not the modulus** because:

- the non-resonant modes are in their quasi-static or seismographic range, with phase about $`0`$ or $`-\pi`$: their contribution is nearly **real**, so the imaginary part rejects it, the modulus does not;
- the imaginary part keeps the **sign**, i.e. whether point $`j`$ moves in phase or in counter-phase with the others; the modulus loses it and cannot show the nodes between parts moving in opposite directions.

**Key points.**

- [ ] At resonance the real part of the denominator vanishes → purely imaginary resonant term
- [ ] Im$`(G_{jk})`$ over $`j`$ ∝ mode shape, common factor $`X_{0k}^{(i)}/(\omega_i\bar{c}_{ii})`$
- [ ] Other modes nearly real → rejected
- [ ] Sign (relative phase) preserved

## A04.8 Follow-up: logarithmic decrement and its limits

**Answer.** Free decay of a 1-dof system, $`x = Ce^{-h\omega t}\cos(\omega_dt + \varphi)`$. Ratio of two successive peaks (one period $`T_d = 2\pi/\omega_d`$ apart):
```math
\delta = \ln\frac{x_k}{x_{k+1}} = h\omega T_d = \frac{2\pi h}{\sqrt{1 - h^2}} \simeq 2\pi h .
```
Better over $`N`$ periods: $`\delta = \frac{1}{N}\ln(x_k/x_{k+N})`$. **Limits:** it gives only **damping** (and $`\omega_d`$ from the period), not mode shapes; for an n-dof system all modes are mixed in the free decay, so the peaks are not those of a single exponential envelope (unless one mode is isolated, e.g. by filtering or by exciting only that mode); it is sensitive to noise and to nonlinear damping (friction gives a linear, not exponential, decay).

**Key points.**

- [ ] Formula $`\delta = \ln(x_k/x_{k+1}) \simeq 2\pi h`$ and its derivation from the envelope
- [ ] Only damping; modes mixed for n dof
- [ ] Noise, nonlinear damping

## A04.9 Follow-up: why is a stiffer tip not always better?

**Answer.** A stiffer tip gives a shorter impact $`\Delta T`$ and spreads the impulse over a **wider** band (up to about $`2\pi/\Delta T`$). For a given hit, the energy is roughly the same, so the energy per frequency line is **lower**: the force spectrum is lower in the band of interest and the signal-to-noise ratio gets worse. It also excites high-frequency modes that are not of interest (and possibly local nonlinearities, double hits). Choose the **softest** tip whose band still covers the modes you want.

**Key points.**

- [ ] Wider band, same energy → less energy per line
- [ ] Worse signal-to-noise in the band of interest
- [ ] Choose the tip that just covers the band

## A04.10 Follow-up: driving point vs transfer FRF

**Answer.** **Driving point:** input and output on the same coordinate, $`G_{kk}`$; **transfer:** different coordinates, $`G_{jk}`$, $`j \neq k`$. In the driving point all numerators are $`X_{0k}^{(i)2} \gt 0`$. Undamped,
```math
G_{kk} = \sum_i\frac{X_{0k}^{(i)2}}{\bar{k}_{ii} - \Omega^2\bar{m}_{ii}},\qquad \frac{dG_{kk}}{d(\Omega^2)} = \sum_i\frac{X_{0k}^{(i)2}\bar{m}_{ii}}{(\bar{k}_{ii} - \Omega^2\bar{m}_{ii})^2} \gt 0 :
```
between two resonances $`G_{kk}`$ grows from $`-\infty`$ to $`+\infty`$, so there is **exactly one anti-resonance between every two resonances**, and the phase alternates. In a transfer FRF the numerators can have either sign, so anti-resonances may or may not appear (L03 example: $`x_2`$ has none). Practical: the driving point is the best check of a measurement (alternating peaks and anti-resonances), and it is needed to scale the modes (it gives $`X_{0k}^{(i)2}`$).

**Key points.**

- [ ] Definitions
- [ ] Positive numerators → anti-resonance between every two resonances (monotonic argument)
- [ ] Transfer FRF: not guaranteed
- [ ] Practical use: check, mode scaling

## Score sheet (L04)

| Question | Score (0–2) |
| --- | --- |
| A04.1 Why identify | |
| A04.2 Modal FRF | |
| A04.3 Hammer test and limits | |
| A04.4 One mode at a time | |
| A04.5 Residual terms | |
| A04.6 Half power / phase derivative | |
| A04.7 Imaginary part for the shape | |
| A04.8 Logarithmic decrement | |
| A04.9 Stiffer tip | |
| A04.10 Driving point vs transfer | |
| **Total** | **/ 20** |

**Level:** 17–20, ready for a top answer on L04; 12–16, solid, revise the points you missed; below 12, study L04 §4.2 and §4.4 again (the modal FRF and the half-power and imaginary-part derivations are the core of this lesson).
