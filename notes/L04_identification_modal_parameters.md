# L04 — Identification of modal parameters

*Handwritten notes pp. 84–94 · Lecture notes Lesson 4*

**In one sentence:** measure the FRF of the real system and fit the modal expression of the FRF to it, to extract natural frequencies, damping ratios and mode shapes; this closes the loop between numerical model and experiment.

## 4.1 Why identify (p. 84)

> **In class (p. 84):** the goal is to compare numerical and experimental results and reduce the error between them: **model identification**, then **model updating** (tune the parameters of the model) and **model validation** (check that the model reproduces the real behaviour). The identified modal parameters are also useful on their own, to understand and improve a real system without a model.

The simplest identification is the **logarithmic decrement** (L02), but it gives only damping, and for n dof the modes are mixed in the free decay. Here we use the FRF.

## 4.2 Analytical FRF in modal form (pp. 84–85)

System $`[m]\ddot{\underline{x}} + [c]\dot{\underline{x}} + [k]\underline{x} = \underline{f}`$, single harmonic force on coordinate $`k`$ (**SIMO**: single input, multiple outputs):
```math
\underline{f} = \{0, \dots, F_k, \dots, 0\}^Te^{i\Omega t}.
```
Modal coordinates $`\underline{x} = [\Phi]\underline{q}`$, damping assumed diagonalised. Modal force on mode $`i`$: $`\bar{f}_i = X_{0k}^{(i)}F_ke^{i\Omega t}`$. Each modal equation:
```math
\bar{m}_{ii}\ddot{q}_i + \bar{c}_{ii}\dot{q}_i + \bar{k}_{ii}q_i = X_{0k}^{(i)}F_ke^{i\Omega t}\ \Rightarrow\ q_i = Q_ie^{i\Omega t},\quad Q_i = \frac{X_{0k}^{(i)}F_k}{-\Omega^2\bar{m}_{ii} + i\Omega\bar{c}_{ii} + \bar{k}_{ii}}.
```
Response at coordinate $`j`$: $`x_j = \sum_iX_{0j}^{(i)}q_i = X_je^{i\Omega t}`$. So
```math
\boxed{G_{jk}(i\Omega) = \frac{X_j}{F_k} = \sum_{i=1}^{n}\frac{X_{0j}^{(i)}X_{0k}^{(i)}}{-\Omega^2\bar{m}_{ii} + i\Omega\bar{c}_{ii} + \bar{k}_{ii}}}
```
A sum of $`n`$ single-dof FRFs, each weighted by the mode shape at the output ($`j`$) and at the input ($`k`$). It contains every modal parameter, so fitting it to measurements identifies them.

> **In class (p. 85):** written on the board as $`x_j = \sum_i X_{0j}^{(i)}Q_i`$, "from modal to physical notation".

## 4.3 Measuring the FRF (pp. 86–89)

**Harmonic excitation (p. 86–87).** A shaker applies $`f_k = F_{k0}\cos\Omega t`$; at steady state $`x_j = \lvert X_{j0}\rvert\cos(\Omega t + \varphi_j)`$. The phase comes from the delay $`\Delta t`$ between the force peak and the response peak:
```math
\varphi_j = -\frac{\Delta t}{T}2\pi = -\Delta t\,\Omega,\qquad G^{exp}_{jk}(i\Omega) = \frac{\lvert X_{j0}\rvert}{F_{k0}}e^{i\varphi_j}.
```
Repeat for many $`\Omega`$ (step by step), or use a **swept sine** (slowly increasing frequency) to cover the band in one test (p. 87).

**Impulsive excitation (pp. 87–88).** An ideal Dirac impulse has a **flat spectrum**: one hit excites all frequencies. A real hammer impact lasts $`\Delta T \neq 0`$ (half-sine shape): its spectrum is roughly flat up to about $`2\pi/\Delta T`$ and then drops.

> **In class (p. 88):** changing the **tip** of the hammer changes $`\Delta T`$: a stiffer tip gives a shorter impact and a wider band; a softer tip concentrates the energy at low frequency.

**Digital acquisition (pp. 88–89).** Signals are sampled at $`f_s`$ for a duration $`T`$: $`n_s = f_sT`$ samples, then a DFT. The spectrum is defined at multiples of $`f_0 = 1/T`$ (**frequency resolution**), up to the Shannon limit $`f_s/2`$:
```math
G^{exp}_{jk}(il\Omega_0) = \frac{\lvert X_j(il\Omega_0)\rvert}{\lvert F_k(il\Omega_0)\rvert}e^{i\varphi_l},\qquad lf_0 < \frac{f_s}{2}\ \Rightarrow\ l < \frac{n_s}{2}.
```
Discard the frequency lines where the force spectrum is too small (poor signal-to-noise ratio).

**Practical remarks from the lecture notes (§2–3):**

- The response is often measured with **accelerometers**, not displacement transducers; displacements then come from a double time integration, done carefully to avoid **drift** from spurious low-frequency content (topic of mechanical-measurement courses).
- The acquisition length $`T`$ is a choice of the experimenter, not a property of the excitation (unlike the period of a harmonic force): it fixes the resolution $`f_0 = 1/T`$. A longer record gives finer frequency lines, which matters for lightly damped, narrow peaks.
- Other excitations exist (e.g. random), see Cheli–Diana; the course treats only harmonic and impulsive.
- Fitting the analytical FRF over the **whole** band at once is hard (many parameters, strongly nonlinear): this is why the identification is done one mode at a time (§4.4).

## 4.4 Identification, one mode at a time (p. 90)

If the natural frequencies are **well separated** and the system is **lightly damped**, near each resonance only the resonant term matters.

> **In class (p. 90):** sketch of $`\lvert G_{jk}\rvert`$ with three modes: around $`\omega_2`$ the total is the resonant contribution of mode 2, plus mode 3 in its **quasi-static** range (almost constant), plus mode 1 in its **seismographic** range (decreasing as $`1/\Omega^2`$).

### Method A: residual minimisation (pp. 90–92)

```math
G_{jk}(i\Omega) \simeq \underbrace{\frac{A_j + iB_j}{-\Omega^2\bar{m}_{ii} + i\Omega\bar{c}_{ii} + \bar{k}_{ii}}}_{\text{resonant mode}} + \underbrace{(C_j + iD_j)}_{\text{higher modes (quasi-static)}} + \underbrace{\frac{E_j + iF_j}{\Omega^2}}_{\text{lower modes (seismographic)}}
```
Gains are complex because, with non-proportional damping, the decoupling needs **complex modes** (L03). Error $`\varepsilon = G^{analytical} - G^{exp}`$ at $`n_f`$ frequency lines and $`n_m`$ outputs; minimise $`\sum\lvert\varepsilon\rvert^2`$ (nonlinear least squares, iterative). Unknowns: $`\bar{m}_{ii}, \bar{c}_{ii}, \bar{k}_{ii}`$ and $`A_j, B_j, C_j, D_j, E_j, F_j`$ for each output: $`3 + 6n_m`$, with $`n_f\times n_m`$ equations.

**Checks (pp. 91–92):** $`B_j \ll A_j`$ (real modes are acceptable, i.e. low damping) and $`C_j, D_j, E_j, F_j \ll A_j`$ (residuals small). $`A_j`$ gives the mode shape at $`j`$ (times the common factor $`X_{0k}^{(i)}`$). If a check fails, reject the result. Repeating the fit in the band around each resonance identifies all the modes of interest. Method A is the more accurate (milder approximation) but needs a computer and a minimisation algorithm; Method B (below) works with a pencil on a measured FRF.

### Method B: analytical formulae (pp. 92–94)

Keep only the resonant term (single-dof approximation):
```math
G_{jk}(i\Omega) \simeq \frac{X_{0j}^{(i)}X_{0k}^{(i)}}{-\Omega^2\bar{m}_{ii} + i\Omega\bar{c}_{ii} + \bar{k}_{ii}}.
```

**Natural frequency.** The peak is at $`\omega_i\sqrt{1 - 2h_i^2} \simeq \omega_i`$ for low damping (p. 92: $`\omega_{di} \simeq \omega_i`$ if $`h`$ is very low).

**Damping — phase derivative (p. 93).** With $`a = \Omega/\omega_i`$: $`\angle G = -\arctan b`$, $`b = \frac{2h_ia}{1 - a^2}`$.
```math
\frac{d\angle G}{da} = -\frac{1}{1 + b^2}\frac{db}{da},\qquad \frac{db}{da} = 2h_i\frac{(1 - a^2) + 2a^2}{(1 - a^2)^2} = \frac{2h_i(1 + a^2)}{(1 - a^2)^2}
```
```math
\Rightarrow\ \frac{d\angle G}{da} = -\frac{2h_i(1 + a^2)}{(1 - a^2)^2 + 4h_i^2a^2}\ \xrightarrow{a = 1}\ -\frac{1}{h_i},\qquad \boxed{\left.\frac{d\angle G}{d\Omega}\right|_{\omega_i} = -\frac{1}{h_i\omega_i}}
```
Low damping → steep phase drop. Average over several outputs $`j`$ to reduce the error.

**Damping — half-power points (p. 93).** Normalise $`\lvert G\rvert`$ by its static value. The peak is $`Q = 1/(2h)`$ (quality factor). The half-power points $`\omega_1, \omega_2`$ are where $`\lvert G\rvert = Q/\sqrt2`$ (the "power" $`\propto\lvert G\rvert^2`$ halves). *Derivation (not in the lecture notes):* $`\lvert G\rvert^2 \propto \frac{1}{(1 - a^2)^2 + 4h^2a^2}`$; at the peak the denominator is $`\simeq 4h^2`$; half power means
```math
(1 - a^2)^2 + 4h^2a^2 = 8h^2 .
```
With $`a^2 = 1 + \delta`$: $`\delta^2 + 4h^2\delta - 4h^2 = 0`$, $`\delta = -2h^2 \pm 2h\sqrt{1 + h^2} \simeq \pm2h`$ (for $`h \ll 1`$). So $`a_2^2 - a_1^2 \simeq 4h`$:
```math
\boxed{h_i \simeq \frac{\omega_2^2 - \omega_1^2}{4\omega_i^2} \simeq \frac{\omega_2 - \omega_1}{2\omega_i}}\quad\text{using } \omega_2^2 - \omega_1^2 = (\omega_2 - \omega_1)(\omega_2 + \omega_1) \simeq 2\omega_i(\omega_2 - \omega_1).
```

**Mode shape — imaginary part (pp. 93–94).** At $`\Omega = \omega_i`$, $`\bar{k}_{ii} = \omega_i^2\bar{m}_{ii}`$, so the real part of the denominator vanishes:
```math
G_{jk}(i\omega_i) = \frac{X_{0j}^{(i)}X_{0k}^{(i)}}{i\omega_i\bar{c}_{ii}} = -i\,\frac{X_{0k}^{(i)}}{\omega_i\bar{c}_{ii}}\,X_{0j}^{(i)}.
```
The mode shape at $`j`$ is the **imaginary part** of $`G_{jk}`$ at $`\omega_i`$, times a common factor (removed by normalising, e.g. setting one entry to 1).

> **In class (p. 94):** "we have to consider the **Im part and not the magnitude**!" The non-resonant modes are in their quasi-static or seismographic range, so their contribution is nearly **real** (phase $`\simeq 0`$ or $`-\pi`$); the imaginary part rejects them, the magnitude does not. The imaginary part also keeps the **sign** (relative phase) of the mode shape, which the magnitude loses.

## On your blackboard (L04)

- [ ] Modal FRF $`G_{jk}`$ and its interpretation (sum of 1-dof FRFs weighted by mode shapes)
- [ ] Sketch: total $`\lvert G\rvert`$ with the three single-mode contributions
- [ ] Harmonic test: phase from the delay; hammer test: tip, $`\Delta T`$, spectrum; $`f_0 = 1/T`$, $`f_{max} = f_s/2`$
- [ ] Approximated FRF with the two residual terms; checks
- [ ] Phase derivative and half-power derivations; mode shape from Im $`G`$

## Likely oral questions (L04)

> **Model answers:** chapter **A04** at the end of the notes (`notes/A04_oral_answers_L04.md`), with a checklist of key points and a score sheet. Answer first, then compare.

1. **Why identify modal parameters?** Model updating and validation; direct diagnosis.
2. **Derive the modal expression of the FRF.**
3. **How do you measure an FRF with a hammer? What limits the frequency range?** Tip stiffness, Shannon, resolution, signal-to-noise.
4. **Why one mode at a time? When does it fail?** Separated modes and low damping.
5. **Explain the residual terms.**
6. **Derive the half-power (or phase-derivative) formula.**
7. **Why the imaginary part for the mode shape?**

> **Exam:** "logarithmic decrement and its limits" (damping only; modes mixed in the free decay of an n-dof system); "why is a stiffer tip not always better?" (same energy over a wider band → less energy per line, worse signal-to-noise); "driving point vs transfer FRF" (in the driving point all numerators $`X_{0k}^{(i)2}`$ are positive → an anti-resonance between every two resonances).
