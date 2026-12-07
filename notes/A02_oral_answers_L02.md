# A02 — Model answers: oral questions of L02

*Questions: L02, "Likely oral questions" and the follow-ups in its Exam box · Theory: L02 §2.1–2.6*

Use them as in A01: answer first, then compare, tick the key points, score 0–2 per question, and add up at the end.

## A02.1 Free motion of a damped 1-dof system: discuss all cases

**What to say and write.** Equation $`m\ddot{x} + c\dot{x} + kx = 0`$ with $`m, c, k \gt 0`$ (stable equilibrium). Try $`x = X_0e^{\lambda t}`$: $`(m\lambda^2 + c\lambda + k)X_0e^{\lambda t} = 0`$; $`X_0 = 0`$ is the trivial solution (rest), so non-trivial motion needs the **characteristic equation**:
```math
m\lambda^2 + c\lambda + k = 0\quad\Rightarrow\quad \lambda_{1,2} = -\frac{c}{2m} \pm \sqrt{\left(\frac{c}{2m}\right)^2 - \frac{k}{m}} = -h\omega \pm \omega\sqrt{h^2 - 1},
```
with $`\omega = \sqrt{k/m}`$, critical damping $`c_{cr} = 2m\omega`$, damping ratio $`h = c/c_{cr}`$. The sign of the square root gives the cases.

| Case | Roots | Free motion |
| --- | --- | --- |
| $`c = 0`$ | $`\pm i\omega`$ | $`x = A\cos\omega t + B\sin\omega t = C\cos(\omega t + \varphi)`$: harmonic, never decays |
| $`0 \lt h \lt 1`$ | $`-h\omega \pm i\omega_d`$, $`\omega_d = \omega\sqrt{1 - h^2}`$ | $`x = Ce^{-h\omega t}\cos(\omega_dt + \varphi)`$: oscillation decaying inside an exponential envelope |
| $`h = 1`$ | $`-\omega`$ (double) | $`x = (A + Bt)e^{-\omega t}`$: fastest return to rest without oscillating |
| $`h \gt 1`$ | two real negative roots | $`x = X_{01}e^{-\alpha_1t} + X_{02}e^{-\alpha_2t}`$: no oscillation, slower and slower as $`h`$ grows |

Points to say:

- The solution must be **real**: in the undamped and underdamped cases the two constants are complex conjugate, which gives the cos/sin form.
- The constants come from the initial conditions: e.g. $`A = x_{in}`$, $`B = (\dot{x}_{in} + h\omega x_{in})/\omega_d`$ in the underdamped case.
- $`c_{cr}`$ is the **minimum** damping for which the free motion does not oscillate.
- The eigenvalues tell everything without solving: real part = decay rate, imaginary part = frequency of oscillation. As $`h`$ grows from 0 the two roots move from $`\pm i\omega`$ along a circle of radius $`\omega`$ ($`\lvert\lambda\rvert^2 = h^2\omega^2 + \omega^2(1 - h^2) = \omega^2`$), meet at $`-\omega`$ for $`h = 1`$, then split along the negative real axis.
- Structures have $`h \approx 0.01`$–$`0.05`$, so $`\omega_d \simeq \omega`$. The logarithmic decrement $`\delta = \ln(x_k/x_{k+1}) = 2\pi h/\sqrt{1 - h^2} \simeq 2\pi h`$ measures $`h`$ from a free decay.
- With damping $`x_g \to 0`$: the free motion is a transient.

Sketch the four time histories.

**Key points.**

- [ ] Characteristic equation and roots; definitions of $`\omega`$, $`c_{cr}`$, $`h`$
- [ ] All four cases with the form of $`x(t)`$ (and a sketch)
- [ ] $`\omega_d = \omega\sqrt{1 - h^2}`$, decay rate $`h\omega`$
- [ ] Real solution from complex-conjugate constants; constants from the initial conditions
- [ ] $`c_{cr}`$ as minimum damping without oscillation; meaning of real and imaginary parts

## A02.2 Derive the FRF and comment on its Bode diagram

**Derivation.** Force $`f = F_0\cos\Omega t`$. Write the same equation with $`F_0\sin\Omega t`$ for a variable $`y`$, multiply it by $`i`$ and add: with $`x^* = x + iy`$, $`m\ddot{x}^* + c\dot{x}^* + kx^* = F_0e^{i\Omega t}`$. Try $`x^* = X_0e^{i\Omega t}`$ with complex $`X_0`$:
```math
(-\Omega^2m + i\Omega c + k)X_0 = F_0\quad\Rightarrow\quad X_0 = G(i\Omega)F_0,
```
```math
G(i\Omega) = \frac{1}{-\Omega^2m + i\Omega c + k} = \frac{1/k}{1 - r^2 + 2ihr},\qquad r = \frac{\Omega}{\omega},
```
```math
\lvert G\rvert = \frac{1/k}{\sqrt{(1 - r^2)^2 + (2hr)^2}},\qquad \angle G = -\arctan\frac{2hr}{1 - r^2}\ \ (\text{from } 0 \text{ to } -\pi) .
```
The steady-state response is $`x_p = \mathrm{Re}(X_0e^{i\Omega t}) = \lvert G\rvert F_0\cos(\Omega t + \angle G)`$: same frequency as the force, amplitude and phase from $`G`$. $`G`$ is the Laplace transfer function $`1/(ms^2 + cs + k)`$ at $`s = i\Omega`$.

**Comment: phasors.** $`-\Omega^2mX_0`$ (inertia), $`i\Omega cX_0`$ (damping, 90° ahead of the displacement) and $`kX_0`$ (elastic) must add up to $`F_0`$. Their ratios to the elastic force are $`r^2`$ (inertia) and $`2hr`$ (damping), so:

| Range | What balances the force | $`\lvert G\rvert`$ | Phase |
| --- | --- | --- | --- |
| quasi-static, $`\Omega \ll \omega`$ | the spring | $`\simeq 1/k`$, flat | $`\simeq 0`$ |
| resonance, $`\Omega = \omega`$ | inertia and spring cancel; only damping is left | $`1/(2hk)`$ | $`-\pi/2`$ |
| seismographic, $`\Omega \gg \omega`$ | inertia | $`\simeq 1/(m\Omega^2)`$, falls as $`\Omega^{-2}`$ | $`\to -\pi`$ |

At resonance a **large** displacement is needed to make a damping force $`c\Omega X_0`$ equal to $`F_0`$: $`X_0 = x_{st}/(2h)`$, with $`x_{st} = F_0/k`$; for $`h = 0.01`$ that is 50 times the static deflection. Lower damping: higher and narrower peak, steeper phase change; for $`h = 0`$ the peak becomes a vertical asymptote and the phase jumps from 0 to $`-\pi`$. The exact peak is at $`\Omega = \omega\sqrt{1 - 2h^2}`$ (A02.8). Names: quasi-static = sequence of static equilibria; seismographic = the mass stays almost still in absolute space (seismograph, vibration isolation works above resonance).

Draw $`\lvert G\rvert`$ (log scale) and the phase for two or three values of $`h`$, and the three phasor diagrams.

**Key points.**

- [ ] Complex trick, $`G(i\Omega)`$ in dimensional and non-dimensional form
- [ ] Modulus and phase formulas; response at the frequency of the force
- [ ] Phasor balance and the three ranges with magnitude and phase
- [ ] Resonance amplitude $`x_{st}/(2h)`$, phase $`-\pi/2`$; effect of $`h`$
- [ ] Bode sketch for several $`h`$

## A02.3 How do you find natural frequencies and modes? Why are the frequencies real?

**Method.** $`[m]\ddot{\underline{x}} + [k]\underline{x} = \underline{0}`$. Try $`\underline{x} = \underline{X}_0e^{i\omega t}`$:
```math
\left(-\omega^2[m] + [k]\right)\underline{X}_0 = \underline{0},\qquad \det\left(-\omega^2[m] + [k]\right) = 0 ,
```
a polynomial of degree $`n`$ in $`\omega^2`$: its roots are the $`n`$ natural frequencies $`\omega_j`$. At each $`\omega_j`$ the matrix is singular **by construction**: one equation depends on the others; drop it, set one entry of $`\underline{X}_0`$ to 1 and solve the others → the mode $`\underline{X}_0^{(j)}`$, defined up to a constant. In practice: $`\omega_j^2`$ and modes are the eigenvalues and eigenvectors of $`[m]^{-1}[k]`$ (`eig(M\K)` in MATLAB); expanding the determinant by hand is fine only for 2 dof.

**Why real.** $`[m]`$ and $`[k]`$ are **real symmetric** (Jacobian$`^T`$ × diagonal × Jacobian, plus Hessians, which are symmetric) and **positive definite**: $`[m]`$ because every motion has $`T \gt 0`$; $`[k]`$ because a **stable** equilibrium is a minimum of $`V`$ (Lagrange–Dirichlet). Proof: from $`[k]\underline{X} = \omega^2[m]\underline{X}`$, pre-multiply by the conjugate transpose $`\underline{\bar{X}}^T`$:
```math
\omega^2 = \frac{\underline{\bar{X}}^T[k]\underline{X}}{\underline{\bar{X}}^T[m]\underline{X}} .
```
For a real symmetric matrix $`\underline{\bar{X}}^T[A]\underline{X}`$ is real (it equals its own conjugate), and positive if $`[A]`$ is positive definite. So $`\omega^2`$ is real and positive, $`\omega`$ is real, and $`\lambda = \pm i\omega`$ is purely imaginary: undamped harmonic oscillations that never grow or decay. The modes are real too (real matrix with a real eigenvalue). If $`[k]`$ is not positive definite (unstable equilibrium) some $`\omega^2 \lt 0`$, and the motion diverges.

**Key points.**

- [ ] Trial solution, $`(-\omega^2[m] + [k])\underline{X}_0 = \underline{0}`$, determinant = 0
- [ ] Mode from the singular system (drop one equation, fix one entry); defined up to a constant
- [ ] Eigenproblem of $`[m]^{-1}[k]`$
- [ ] Symmetric and positive definite, with the **reasons** ($`T \gt 0`$; stable equilibrium = minimum of $`V`$)
- [ ] The Rayleigh-quotient proof that $`\omega^2`$ is real and positive

## A02.4 Physical meaning of a mode

**What to say.** A mode is the **shape of a synchronous free motion**. If the system starts from a displacement proportional to $`\underline{X}_0^{(j)}`$ with zero velocity, all coordinates oscillate harmonically at the **same** frequency $`\omega_j`$, passing through zero and through their maximum at the same instants: the ratio of the absolute values of two entries is the ratio of the amplitudes, and the relative sign is the relative phase (same sign: in phase; opposite sign: counter-phase). Only the shape is defined, not the amplitude.

**Example** (two masses $`m`$, springs $`k`$–$`2k`$–$`k`$):
```math
\begin{bmatrix}m & 0\\ 0 & m\end{bmatrix}\ddot{\underline{x}} + \begin{bmatrix}3k & -2k\\ -2k & 3k\end{bmatrix}\underline{x} = \underline{0},
```
```math
\omega_1 = \sqrt{k/m},\ \underline{X}^{(1)} = \{1,\ 1\}^T;\qquad \omega_2 = \sqrt{5k/m},\ \underline{X}^{(2)} = \{1,\ -1\}^T .
```
Mode 1: the masses move together, the central spring is not deformed, each mass feels only its outer spring: $`\omega_1 = \sqrt{k/m}`$. Mode 2: the masses move in opposition, the central spring is stretched by $`2x`$, each mass feels $`k + 2\cdot2k = 5k`$: $`\omega_2 = \sqrt{5k/m}`$. The middle of the central spring does not move in mode 2: a **node**. Draw the snapshots at $`t = 0`$, $`T/4`$, $`T/2`$.

Undamped modes are **real**: coordinates exactly in phase or in counter-phase. Any free motion is a combination of the modes; that is the basis of the modal approach (L03).

**Key points.**

- [ ] Synchronous harmonic motion at $`\omega_j`$ with fixed shape
- [ ] Ratios = amplitude ratios, signs = phases; scale arbitrary
- [ ] Two-mass example with the physical explanation of $`k`$ and $`5k`$
- [ ] Snapshots, node
- [ ] Real modes (undamped) vs complex modes (damped)

## A02.5 How do the initial conditions enter?

**What to say and write.** The general free motion is
```math
\underline{x}(t) = \sum_{j=1}^{n}\underline{X}_0^{(j)}\left(A_j\cos\omega_jt + B_j\sin\omega_jt\right).
```
$`\omega_j`$ and $`\underline{X}_0^{(j)}`$ depend only on $`[m]`$ and $`[k]`$ (the system); the $`2n`$ constants $`A_j, B_j`$ depend only on the initial conditions. With the modal matrix $`[\Phi] = [\underline{X}_0^{(1)} \cdots \underline{X}_0^{(n)}]`$:
```math
\underline{x}(0) = [\Phi]\underline{A} = \underline{x}_{in},\qquad \dot{\underline{x}}(0) = [\Phi]\underline{B}^* = \underline{v}_{in},\quad \underline{B}^* = \{\omega_1B_1, \dots, \omega_nB_n\}^T,
```
```math
\underline{A} = [\Phi]^{-1}\underline{x}_{in},\qquad \underline{B}^* = [\Phi]^{-1}\underline{v}_{in} .
```
$`[\Phi]`$ is invertible because the modes are linearly independent (eigenvectors of distinct eigenvalues). If the initial displacement has the shape of one mode (and zero velocity), only that mode is excited: in the two-mass example $`\underline{x}(0) = \{x_{in}, -x_{in}\}^T`$ gives a pure oscillation in mode 2 at $`\omega_2`$. Later (L03) the orthogonality of the modes gives each constant directly, $`A_j = \underline{X}^{(j)T}[m]\underline{x}_{in}/m_j`$, without inverting $`[\Phi]`$.

**Key points.**

- [ ] Free motion as a sum of modes with $`2n`$ constants
- [ ] Frequencies and modes from the system, constants from the initial conditions
- [ ] $`[\Phi]\underline{A} = \underline{x}_{in}`$, $`[\Phi]\underline{B}^* = \underline{v}_{in}`$
- [ ] $`[\Phi]`$ invertible, and why
- [ ] Initial shape = one mode → only that mode

## A02.6 What changes with damping?

**What to say and write.** With $`[c]`$: $`\underline{x} = \underline{X}_0e^{\lambda t}`$ gives $`(\lambda^2[m] + \lambda[c] + [k])\underline{X}_0 = \underline{0}`$, a determinant of degree $`2n`$ in $`\lambda`$, not a standard eigenproblem ($`\lambda^2`$ and $`\lambda`$ together). Use the **state-space form**: add the identity $`[m]\dot{\underline{x}} - [m]\dot{\underline{x}} = \underline{0}`$,
```math
\begin{bmatrix}[m] & [0]\\ [0] & [m]\end{bmatrix}\begin{Bmatrix}\ddot{\underline{x}}\\ \dot{\underline{x}}\end{Bmatrix} + \begin{bmatrix}[c] & [k]\\ -[m] & [0]\end{bmatrix}\begin{Bmatrix}\dot{\underline{x}}\\ \underline{x}\end{Bmatrix} = \underline{0}\ \Rightarrow\ \dot{\underline{z}} = [A]\underline{z},\quad [A] = -[P]^{-1}[Q],
```
a standard $`2n\times2n`$ eigenproblem. What changes:

1. **Eigenvalues:** with low damping, $`n`$ complex-conjugate pairs $`\lambda_j = -\alpha_j \pm i\omega_{dj}`$ with $`\alpha_j \gt 0`$ (a positive definite $`[c]`$ dissipates energy): decaying oscillations, $`\omega_{dj} \simeq \omega_j`$. With high damping some roots become real and negative: non-oscillating decays.
2. **Modes become complex:** each coordinate has its own phase, so the coordinates no longer pass through zero together, and there are no fixed nodes:
```math
x_k(t) = \sum_j\lvert Z_{0k}^{(j)}\rvert e^{-\alpha_jt}C_j\cos\!\left(\omega_{dj}t + \angle Z_{0k}^{(j)} + \varphi_j\right).
```

3. **Forced response:** the impedance $`-\Omega^2[m] + i\Omega[c] + [k]`$ is never singular, so the resonance peaks are finite.
4. There is no single "critical damping" for $`n`$ dof until the modal approach (L03), which gives each mode its $`h_j`$. Special case: **proportional damping** $`[c] = \alpha[m] + \beta[k]`$ keeps the real undamped modes (used in the yearwork).

**Key points.**

- [ ] Quadratic eigenproblem; state-space form with $`[P]`$, $`[Q]`$, $`[A]`$
- [ ] Complex-conjugate eigenvalues with negative real part; real roots for high damping
- [ ] Complex modes: different phases, no synchronous motion
- [ ] Finite resonance peaks (impedance never singular)
- [ ] Link to L03: modal damping $`h_j`$, proportional damping keeps real modes

## A02.7 Response to a periodic force

**What to say and write.** A periodic force, $`f(t + T) = f(t)`$, is a Fourier series with fundamental $`\Omega_0 = 2\pi/T`$:
```math
f(t) = F_m + \sum_{l=1}^{\infty}\left(A_l\cos l\Omega_0t + B_l\sin l\Omega_0t\right) = F_m + \sum_{l=1}^{\infty}C_l\cos(l\Omega_0t + \varphi_l),
```
```math
F_m = \frac1T\int_0^Tf\,dt,\qquad A_l = \frac2T\int_0^Tf\cos l\Omega_0t\,dt,\qquad B_l = \frac2T\int_0^Tf\sin l\Omega_0t\,dt,
```
with $`C_l = \sqrt{A_l^2 + B_l^2}`$.
The system is linear, so the steady-state response is the **sum of the responses to each harmonic**:
```math
x_p(t) = \frac{F_m}{k} + \sum_l\lvert G(il\Omega_0)\rvert\,C_l\cos\!\left(l\Omega_0t + \varphi_l + \angle G(il\Omega_0)\right).
```
Comments:

- **Spectra:** line spectrum of the force × $`\lvert G\rvert`$ = line spectrum of the response. A harmonic $`l\Omega_0`$ near $`\omega`$ is strongly amplified even if the fundamental is far from resonance.
- **Distortion:** the response has the same period, but a different waveform, because $`\lvert G\rvert`$ and $`\angle G`$ change from harmonic to harmonic.
- **Truncation:** keep $`N`$ harmonics with $`N\Omega_0 \gg \omega`$ (the neglected ones fall in the seismographic range, where $`\lvert G\rvert \to 0`$).
- **Procedure:** time → frequency (Fourier) → multiply by $`G`$ → back to time.
- With $`n`$ dof: the same, with $`[G(il\Omega_0)]\underline{F}_l`$ for each harmonic. Transient and random forces need Fourier/Laplace transforms or statistics: outside the course.

Draw the four diagrams: $`\lvert G\rvert`$, the force spectrum, the phase, the response spectrum.

**Key points.**

- [ ] Fourier series with the formulas of the coefficients
- [ ] Superposition (because the system is linear): sum of $`\lvert G\rvert C_l\cos(\dots + \angle G)`$
- [ ] Spectra diagram; a harmonic near resonance is amplified
- [ ] Distortion of the waveform
- [ ] Truncation criterion $`N\Omega_0 \gg \omega`$

## A02.8 Follow-up: where is the peak of the FRF?

**Answer.** Maximise $`\lvert G\rvert`$, i.e. minimise $`(1 - r^2)^2 + 4h^2r^2`$: the derivative $`-4r(1 - r^2) + 8h^2r = 0`$ gives $`r^2 = 1 - 2h^2`$:
```math
\Omega_{peak} = \omega\sqrt{1 - 2h^2},\qquad \lvert G\rvert_{max} = \frac{1/k}{2h\sqrt{1 - h^2}} ,
```
which exists only for $`h \lt 1/\sqrt2`$. It is **not** $`\omega_d = \omega\sqrt{1 - h^2}`$ (frequency of the free damped oscillation), and not exactly $`\omega`$ (where the phase is $`-\pi/2`$). For small $`h`$ all three coincide in practice. (Extra: the velocity FRF $`i\Omega G`$ peaks exactly at $`\omega`$.)

**Key points.**

- [ ] Derivation and $`\omega\sqrt{1 - 2h^2}`$
- [ ] Difference from $`\omega_d`$ and $`\omega`$
- [ ] No peak for $`h \ge 1/\sqrt2`$

## A02.9 Follow-up: what happens at resonance without damping?

**Answer.** At $`\Omega = \omega`$ the impedance $`k - \Omega^2m`$ is zero: no steady-state solution $`X_0e^{i\Omega t}`$ exists, and the FRF has a vertical asymptote. The particular solution is
```math
x_p = \frac{F_0}{2m\omega}\,t\sin\omega t
```
(check by substitution): the amplitude **grows linearly in time**, until nonlinearity, damping or failure stops it. With $`n`$ dof: $`\det(-\Omega^2[m] + [k]) = 0`$ at every $`\omega_j`$.

**Key points.**

- [ ] Impedance singular, no harmonic steady state
- [ ] Linear growth $`t\sin\omega t`$
- [ ] Real systems: damping keeps the peak finite ($`x_{st}/2h`$)

## A02.10 Follow-up: why is the steady-state response at Ω and not at ω?

**Answer.** The complete solution is $`x = x_g + x_p`$. The natural frequency $`\omega`$ appears only in the homogeneous part $`x_g`$, which **decays** with damping (a transient). The particular solution is forced to have the frequency of the force: in a linear system a harmonic input gives a harmonic output at the **same** frequency, changed only in amplitude and phase by $`G(i\Omega)`$. During the transient both frequencies are present (beats when $`\Omega \simeq \omega`$).

**Key points.**

- [ ] $`x = x_g + x_p`$; $`\omega`$ only in $`x_g`$, which decays
- [ ] Linear system: same frequency out as in
- [ ] Transient contains both

## Score sheet (L02)

| Question | Score (0–2) |
| --- | --- |
| A02.1 Free motion, all cases | |
| A02.2 FRF and Bode diagram | |
| A02.3 Natural frequencies, modes, why real | |
| A02.4 Physical meaning of a mode | |
| A02.5 Initial conditions | |
| A02.6 Effect of damping | |
| A02.7 Periodic force | |
| A02.8 Peak of the FRF | |
| A02.9 Resonance without damping | |
| A02.10 Steady state at Ω | |
| **Total** | **/ 20** |

**Level:** 17–20, ready for a top answer on L02; 12–16, solid, revise the points you missed; below 12, study L02 §2.2–2.4 again (they are also points 2–3 of Problem 1 in the written exam).
