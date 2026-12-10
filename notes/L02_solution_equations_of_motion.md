# L02 — Solution of the equations of motion (1 dof and n dof)

*Handwritten notes pp. 34–70 · Lecture notes Lesson 2*

**In one sentence:** the response is the general solution of the homogeneous equation (free motion, which dies out with damping) plus a particular solution (the steady-state forced motion); free motion gives natural frequencies and modes, forced motion gives the frequency response function (FRF).

## 2.1 One degree of freedom: structure of the solution

```math
m\ddot{x} + c\dot{x} + kx = f(t),\qquad m, c, k > 0
```

$`m`$ and $`c`$ are always positive for inertial and viscous forces; $`k \gt 0`$ if the system is linear or linearised around a **stable** equilibrium (handwritten p. 34). $`m, c, k`$ can be *equivalent* (generalised) parameters of a more complex system.

```math
x(t) = x_g(t) + x_p(t)
```
$`x_g`$: general solution of the homogeneous equation (free motion); $`x_p`$: one particular solution of the complete equation.

## 2.2 Free motion (pp. 35–40)

Try $`x = X_0e^{\lambda t}`$: $`\dot{x} = \lambda X_0e^{\lambda t}`$, $`\ddot{x} = \lambda^2X_0e^{\lambda t}`$, so
```math
(m\lambda^2 + c\lambda + k)\,X_0e^{\lambda t} = 0 .
```
$`e^{\lambda t} \neq 0`$; $`X_0 = 0`$ is the **trivial solution** (system at rest). Non-trivial solutions need the **characteristic equation** $`m\lambda^2 + c\lambda + k = 0`$, whose roots are the **eigenvalues**:
```math
\lambda_{1,2} = -\frac{c}{2m} \pm \sqrt{\left(\frac{c}{2m}\right)^2 - \frac{k}{m}} .
```

Definitions: natural (circular) frequency $`\omega = \sqrt{k/m}`$ [rad/s], $`f = \omega/2\pi`$ [Hz]; **critical damping** $`c_{cr} = 2m\omega`$; **damping ratio** $`h = c/c_{cr} = c/(2m\omega)`$.

### Case 1: undamped, $`c = 0`$ (pp. 36–37)

$`\lambda_{1,2} = \pm i\omega`$. The general solution $`x = X_{01}e^{-i\omega t} + X_{02}e^{i\omega t}`$ must be **real**, so the constants are complex conjugate: $`X_{01} = \frac{A + iB}{2}`$, $`X_{02} = \frac{A - iB}{2}`$. With Euler's formula $`e^{i\alpha} = \cos\alpha + i\sin\alpha`$:
```math
x(t) = A\cos\omega t + B\sin\omega t = C\cos(\omega t + \varphi),\qquad C = \sqrt{A^2 + B^2},\ \varphi = -\tan^{-1}(B/A).
```
Initial conditions $`x(0) = x_{in}`$, $`\dot{x}(0) = \dot{x}_{in}`$ give $`A = x_{in}`$ and $`B\omega = \dot{x}_{in}`$:
```math
x(t) = x_{in}\cos\omega t + \frac{\dot{x}_{in}}{\omega}\sin\omega t .
```
A harmonic oscillation of period $`T = 2\pi/\omega`$ that never decays. $`\omega`$ depends only on $`m`$ and $`k`$ (**natural frequency**); $`A, B`$ only on the initial conditions.

### Case 2: underdamped, $`0 \lt c \lt 2m\omega`$ (pp. 38–39)

```math
\lambda_{1,2} = -h\omega \pm i\omega\sqrt{1 - h^2} = -\alpha \pm i\omega_d,\qquad \alpha = h\omega,\quad \omega_d = \omega\sqrt{1-h^2}
```
```math
x(t) = e^{-\alpha t}\left[A\cos\omega_d t + B\sin\omega_d t\right] = Ce^{-\alpha t}\cos(\omega_d t + \varphi).
```
A decaying oscillation at the **damped natural frequency** $`\omega_d`$. For $`h \simeq 0.01`$, $`\omega_d \simeq \omega`$. Initial conditions: $`x(0) = A = x_{in}`$ and $`\dot{x}(0) = -\alpha A + \omega_dB = \dot{x}_{in}`$, so $`B = (\dot{x}_{in} + \alpha x_{in})/\omega_d`$.

### Case 3: overdamped, $`c \gt 2m\omega`$ ($`h \gt 1`$) (p. 39)

Two real negative roots $`\lambda_{1,2} = -h\omega \pm \omega\sqrt{h^2 - 1} = -\alpha_1, -\alpha_2`$ (both negative because the root is smaller than $`h\omega`$ when $`k \gt 0`$):
```math
x(t) = X_{01}e^{-\alpha_1t} + X_{02}e^{-\alpha_2t}\quad\text{(non-oscillatory decay)}.
```
Here $`X_{01}, X_{02}`$ are real; from $`X_{01} + X_{02} = x_{in}`$ and $`-\alpha_1X_{01} - \alpha_2X_{02} = \dot{x}_{in}`$: $`X_{01} = \dfrac{\alpha_2x_{in} + \dot{x}_{in}}{\alpha_2 - \alpha_1}`$, $`X_{02} = -\dfrac{\alpha_1x_{in} + \dot{x}_{in}}{\alpha_2 - \alpha_1}`$.

**Critical damping** is the **minimum** damping for which free motion is not oscillatory ($`h = 1`$: double root $`\lambda = -\omega`$, $`x = (A + Bt)e^{-\omega t}`$).

> **In class (p. 40):** the eigenvalues tell you the dynamic behaviour without solving anything: real part negative → decay; imaginary part → oscillation frequency. Since $`\lim_{t\to\infty}x_g = 0`$ (with damping), $`x(t) \to x_p(t)`$: the **stationary** (steady-state) solution.

**Extra (useful at the oral): logarithmic decrement.** In case 2 the ratio of two successive peaks is $`x_k/x_{k+1} = e^{\alpha T_d}`$ with $`T_d = 2\pi/\omega_d`$, so
```math
\delta = \ln\frac{x_k}{x_{k+1}} = \frac{2\pi h}{\sqrt{1-h^2}} \simeq 2\pi h .
```
It measures damping from a free decay; it is the simplest identification method (L04).

## 2.3 Forced motion of 1 dof

### Constant force (pp. 40–41)

$`f = F_0`$: try $`x_p = \text{const}`$, so $`kx_p = F_0`$, $`x_p = F_0/k`$ (the **static deflection**).

> **In class (p. 41):** e.g. $`F_0 = M_{tot}g`$ on a vehicle suspension: $`x_p = M_{tot}g/k`$, the static compression. The full response $`x = e^{-\alpha t}[A\cos\omega_dt + B\sin\omega_dt] + F_0/k`$ oscillates and settles at $`F_0/k`$ (step response with overshoot).

### Harmonic force: the complex trick (pp. 41–44)

$`f(t) = F_0\cos\Omega t`$ ($`\Omega`$: excitation frequency, $`\omega`$: natural frequency). Write the cosine equation for $`x`$ and the sine equation for $`y`$, multiply the second by $`i`$ and add: with $`x^* = x + iy`$,
```math
m\ddot{x}^* + c\dot{x}^* + kx^* = F_0e^{i\Omega t}.
```
Try $`x^* = X_0e^{i\Omega t}`$ ($`X_0`$ complex): $`\dot{x}^* = i\Omega X_0e^{i\Omega t}`$, $`\ddot{x}^* = -\Omega^2X_0e^{i\Omega t}`$:
```math
(-\Omega^2m + i\Omega c + k)X_0 = F_0 \quad\Rightarrow\quad X_0 = \underbrace{\frac{1}{-\Omega^2m + i\Omega c + k}}_{G(i\Omega)}F_0 .
```
With $`X_0 = \lvert X_0\rvert e^{i\psi}`$: $`x_p = \mathrm{Re}(X_0e^{i\Omega t}) = \lvert X_0\rvert\cos(\Omega t + \psi)`$, amplitude $`\lvert X_0\rvert = \lvert G\rvert F_0`$, phase $`\psi = \angle G`$.

> **In class (p. 43):** $`G(i\Omega)`$ is the ratio output/input (displacement/force) as a function of frequency: the **frequency response function**. Link with the Laplace transfer function: $`m\ddot{x} + c\dot{x} + kx = f`$ → $`(ms^2 + cs + k)X(s) = F(s)`$, $`H(s) = \frac{1}{ms^2 + cs + k}`$, and the FRF is $`H`$ evaluated at $`s = i\Omega`$.

Non-dimensional form (divide by $`k`$, use $`\omega^2 = k/m`$, $`c/k = 2h/\omega`$):
```math
\boxed{G(i\Omega) = \frac{1/k}{1 - (\Omega/\omega)^2 + 2ih\,(\Omega/\omega)}}
```
```math
\lvert G\rvert = \frac{1/k}{\sqrt{\left(1 - \frac{\Omega^2}{\omega^2}\right)^2 + \left(2h\frac{\Omega}{\omega}\right)^2}},\qquad \angle G = -\arctan\frac{2h\Omega/\omega}{1 - \Omega^2/\omega^2}.
```

### Bode diagram and the three frequency ranges (pp. 45–48)

Each term of $`-\Omega^2mX_0 + i\Omega cX_0 + kX_0 = F_0`$ is a **phasor** rotating at $`\Omega`$: inertia, damping, elastic force must balance the external force.

| Range | Balance | Magnitude of $`G`$ | Phase |
| --- | --- | --- | --- |
| Quasi-static, $`\Omega \ll \omega`$ | elastic force $`kX_0`$ | $`\simeq 1/k`$ (flat) | $`\simeq 0`$ |
| Resonance, $`\Omega \simeq \omega`$ | inertia and elastic cancel ($`m\Omega^2 = k`$), only damping is left | $`\frac{1}{2hk}`$ | $`-\pi/2`$ |
| Seismographic, $`\Omega \gg \omega`$ | inertia $`m\Omega^2X_0`$ | $`\simeq 1/(m\Omega^2)`$ → 0 | $`\simeq -\pi`$ |

> **In class (pp. 46–48):** ratios of the phasors: $`\lvert F_{in}\rvert/\lvert F_{el}\rvert = \frac{m\Omega^2X_0}{kX_0} = \frac{\Omega^2}{\omega^2}`$ and $`\lvert F_d\rvert/\lvert F_{el}\rvert = \frac{c\Omega}{k} = 2h\frac{\Omega}{\omega}`$. Below resonance the spring dominates, at resonance only damping balances the force, above resonance inertia dominates. At resonance
> ```math
> X_0 = \lvert G(i\omega)\rvert F_0 = \frac{F_0}{k}\frac{1}{2h} = \frac{x_{st}}{2h};\qquad h \simeq 0.01 \Rightarrow X_0 \simeq 50\,x_{st}.
> ```
> The sketch of $`\lvert G\rvert`$ for several $`h`$ and of the phase going from $`0`$ to $`-\pi`$ (steeper for lower $`h`$) is a classic blackboard question.

**What the lecture notes add to the table (Lesson 2, §1.2):**

- **Quasi-static range:** $`m\Omega^2 \ll k`$; with small damping, inertia and damping phasors are negligible, so the force is balanced almost only by the spring. $`G`$ is almost real and positive, and almost independent of $`\Omega`$. The motion is "a sequence of static equilibrium states", as if the force varied so slowly that dynamics can be neglected.
- **Seismographic / suspended range:** $`m\Omega^2 \gg k`$; the force is balanced by inertia. Inertia force $`\propto`$ acceleration $`\propto \Omega^2`$, so $`\lvert G\rvert \propto 1/\Omega^2`$. Phase: the inertia force must oppose the external force; it is opposite to the acceleration, which is in counter-phase with the displacement, so the displacement is at $`-\pi`$ from the force. The name comes from the seismograph (a mass on a soft suspension stays still in absolute space above its natural frequency) and from suspended systems (vibration isolation works above resonance).
- **Resonance:** $`m\Omega^2 = k`$; inertia and elastic phasors cancel, damping alone balances the force. With little damping a **large displacement** is needed to produce a damping force $`c\Omega X_0`$ equal to $`F_0`$: the resonance peak. For $`c = h = 0`$ the peak becomes a **vertical asymptote** and the FRF is not defined at $`\Omega = \omega`$ (the response then grows linearly in time, $`x_p = \frac{F_0}{2m\omega}t\sin\omega t`$).

**Extra: exact peak location.** $`\lvert G\rvert`$ is maximum where $`\frac{d}{d\Omega}\left[(1 - r^2)^2 + 4h^2r^2\right] = 0`$ with $`r = \Omega/\omega`$: $`-4r(1 - r^2) + 8h^2r = 0`$ → $`r^2 = 1 - 2h^2`$:
```math
\Omega_{peak} = \omega\sqrt{1 - 2h^2},\qquad \lvert G\rvert_{max} = \frac{1/k}{2h\sqrt{1 - h^2}}\quad(\text{exists only for } h < 1/\sqrt2 \simeq 0.707).
```
Do not confuse it with $`\omega_d = \omega\sqrt{1 - h^2}`$ (free damped oscillation).

### Periodic force (pp. 49–51)

A periodic force $`f(t + T) = f(t)`$ is a Fourier series with fundamental $`\Omega_0 = 2\pi/T`$:
```math
f(t) = F_m + \sum_{l=1}^{\infty}\left(A_l\cos l\Omega_0t + B_l\sin l\Omega_0t\right) = F_m + \sum_{l}C_l\cos(l\Omega_0t + \varphi_l).
```
The equation is linear, so superpose the response to each harmonic:
```math
x_p(t) = \frac{F_m}{k} + \sum_l\lvert G(il\Omega_0)\rvert C_l\cos\!\left(l\Omega_0t + \varphi_l + \angle G(il\Omega_0)\right).
```

> **In class (pp. 49–51):** four diagrams: (A) $`\lvert G\rvert`$ with its peak at $`\omega`$; (B) the line spectrum $`C_l`$ of the force at $`\Omega_0, 2\Omega_0, 3\Omega_0\dots`$; (C) the phase of $`G`$; (D) the response spectrum = **multiplication of (A) and (B)**. A harmonic $`l\Omega_0`$ close to $`\omega`$ is strongly amplified even if the fundamental is far from resonance.

**Remarks from the lecture notes (§5):**

- **Distortion.** The response is periodic with the same period $`T`$, but its waveform differs from the force: $`\lvert G\rvert`$ and $`\angle G`$ change from harmonic to harmonic. "The system generates a distortion of the output (vibration) with respect to the input (force)."
- **Truncation.** In practice only $`N`$ harmonics are kept, $`x(t) \simeq X_0 + \sum_{k=1}^{N}X_k\cos(k\Omega_0t + \psi_k)`$, with $`X_0 = F_0/k`$, $`X_k = \lvert G(ik\Omega_0)\rvert F_k`$, $`\psi_k = \angle G(ik\Omega_0) + \varphi_k`$. Since $`\lvert G\rvert \to 0`$ for $`\Omega \to \infty`$, the neglected harmonics must lie well inside the seismographic range:
```math
N\Omega_0 \gg \omega = \sqrt{k/m}.
```
- **Procedure (time → frequency → time).** Fourier series of the force (force **spectrum**) → multiply by the FRF harmonic by harmonic (response spectrum) → sum the harmonics back in the time domain.

**Transient force with the DFT (slides "Periodic excitation – Fourier series and Fourier transform").** Letting $`T \to \infty`$, the Fourier series becomes the **Fourier transform** $`F(\Omega) = \int_{-\infty}^{\infty} f(t)e^{-i\Omega t}dt`$, and the response is $`X(\Omega) = G(i\Omega)F(\Omega)`$. These integrals can be computed only in very simple cases, and not at all for a measured force, so in practice one uses $`N`$ samples $`f_j`$ at $`t_j = j\Delta t`$, over $`T = N\Delta t`$, and the **Discrete Fourier Transform**:
```math
\bar F_k = \sum_{j=0}^{N-1} f_j\,e^{-i2\pi kj/N},\qquad \bar X_k = G(i\Omega_k)\,\bar F_k,\qquad \Omega_k = \frac{2\pi k}{T},
```
```math
x_j = \frac{1}{N}\sum_{k=0}^{N-1}\bar X_k\,e^{i2\pi kj/N},\qquad \bar X_{N-k} = \mathrm{conj}(\bar X_k),\qquad k = 1 \dots N_F = \mathrm{floor}(N/2 - 1).
```

- In MATLAB these are `fft` and `ifft`, with the same scalings. The Fourier-series coefficients are $`\bar F_k/N`$.
- The highest frequency is $`\Omega_{N/2} = \pi/\Delta t`$, i.e. half the sampling frequency (Shannon).
- **Key remark:** the inverse DFT repeats the samples with period $`T`$, so the DFT always treats the force as **periodic**, with period $`T`$. For a transient, $`T`$ must be long enough for the response to die out; otherwise the tail of the "previous" pulse is still there at $`t = 0`$. This is why point 6 of the yearwork asks for several $`T`$.

**Classification of forces (lecture notes §4).**

1. **Constant** (permanent loads): conservative; they go in the static solution or disappear with a proper choice of the reference (L01).
2. **Periodic**, $`f(t + T) = f(t)`$: a sum of harmonics, so the harmonic response is the building block.
3. **Transient** (nonzero only for a finite time: shocks, impacts): in the course only with the DFT (above), which treats the force as periodic with a long period $`T`$. The Laplace transform and the convolution integral are outside the course (Meirovitch).
4. **Random** (described only statistically: road roughness on a vehicle, turbulent wind on an aircraft or a flexible structure): outside the course, same tools.

## 2.4 n dof: free undamped motion (pp. 51–64)

```math
[m]\ddot{\underline{x}} + [k]\underline{x} = \underline{0}
```

**$`[m]`$ and $`[k]`$ are symmetric and positive definite (p. 52).** Symmetric: $`[m]^T = ([\lambda_m]^T[m_{ph}][\lambda_m])^T = [m]`$. Positive definite ($`\underline{x}^T[A]\underline{x} \gt 0\ \forall\underline{x} \neq \underline{0}`$): $`T = \tfrac12\dot{\underline{x}}^T[m]\dot{\underline{x}} \gt 0`$ for any motion; $`V = \tfrac12\underline{x}^T[k]\underline{x} \gt 0`$ because a **stable** equilibrium is a minimum of the potential energy (Dirichlet). Consequence: the eigenvalues are purely imaginary, $`\lambda = \pm i\omega`$.

Try $`\underline{x} = \underline{X}_0e^{i\omega t}`$ (p. 52–53): $`\ddot{\underline{x}} = -\omega^2\underline{X}_0e^{i\omega t}`$, so
```math
\left(-\omega^2[m] + [k]\right)\underline{X}_0 = \underline{0}.
```
$`\underline{X}_0 = \underline{0}`$ is trivial. Non-trivial solutions need
```math
\det\left(-\omega^2[m] + [k]\right) = 0\quad\Rightarrow\quad a_{2n}\omega^{2n} + a_{2n-2}\omega^{2n-2} + \dots + a_0 = 0
```
whose roots are $`\pm\omega_j`$, $`j = 1\dots n`$: the **natural frequencies**. For each $`\omega_j`$ the matrix is singular **by construction**: one equation depends on the others; drop it, set one entry of $`\underline{X}_0`$ to 1 (arbitrary), and solve for the others → the **mode of vibration** $`\underline{X}_0^{(j)}`$, defined up to a constant.

General free motion (p. 53–55):
```math
\underline{x}(t) = \sum_{j=1}^{n}\underline{X}_0^{(j)}\left(A_j\cos\omega_jt + B_j\sin\omega_jt\right) = \sum_{j=1}^{n}\underline{X}_0^{(j)}C_j\cos(\omega_jt + \varphi_j).
```
$`\omega_j`$ and $`\underline{X}_0^{(j)}`$ depend only on $`[m]`$ and $`[k]`$ (system properties); $`A_j, B_j`$ only on the initial conditions.

### Worked example: two masses, springs k – 2k – k (pp. 56–62)

Coordinates $`x_1, x_2`$ (absolute displacements). Elongations (positive when extended): $`\Delta l_1 = x_1`$, $`\Delta l_2 = x_2 - x_1`$, $`\Delta l_3 = -x_2`$.
```math
T = \tfrac12m\dot{x}_1^2 + \tfrac12m\dot{x}_2^2,\quad D = 0,\quad V = \tfrac12kx_1^2 + \tfrac12(2k)(x_2 - x_1)^2 + \tfrac12kx_2^2,\quad \delta W = 0 .
```
Lagrange: $`m\ddot{x}_1 + 3kx_1 - 2kx_2 = 0`$, $`m\ddot{x}_2 - 2kx_1 + 3kx_2 = 0`$:
```math
\begin{bmatrix}m & 0\\ 0 & m\end{bmatrix}\ddot{\underline{x}} + \begin{bmatrix}3k & -2k\\ -2k & 3k\end{bmatrix}\underline{x} = \underline{0}.
```
Characteristic equation:
```math
\det\begin{bmatrix}-\omega^2m + 3k & -2k\\ -2k & -\omega^2m + 3k\end{bmatrix} = (3k - \omega^2m)^2 - 4k^2 = 0\quad\Longleftrightarrow\quad m^2\omega^4 - 6km\omega^2 + 5k^2 = 0,
```
so
```math
\omega^2 = \frac{3k}{m} \pm \sqrt{\frac{9k^2}{m^2} - \frac{5k^2}{m^2}} = \frac{3k}{m} \pm \frac{2k}{m}\quad\Rightarrow\quad \omega_1 = \sqrt{\frac{k}{m}},\quad \omega_2 = \sqrt{\frac{5k}{m}}.
```
Substituting $`\omega_1^2 = k/m`$ (mode 1) and $`\omega_2^2 = 5k/m`$ (mode 2):
```math
\begin{bmatrix}2k & -2k\\ -2k & 2k\end{bmatrix}\underline{X}_0^{(1)} = \underline{0},\qquad\begin{bmatrix}-2k & -2k\\ -2k & -2k\end{bmatrix}\underline{X}_0^{(2)} = \underline{0}.
```
Mode 1: the two rows are the same equation, $`X_{01}^{(1)} = X_{02}^{(1)}`$; setting the first entry to 1: $`\underline{X}_0^{(1)} = \{1,\ 1\}^T`$.
Mode 2: $`X_{02}^{(2)} = -X_{01}^{(2)}`$, so $`\underline{X}_0^{(2)} = \{1,\ -1\}^T`$.

**Physical meaning of a mode (pp. 61–62).** Ratio of the absolute values = ratio of the amplitudes; relative sign = relative phase (same sign: in phase; opposite: counter-phase). Mode 1: the masses move together, the central spring is not deformed. Mode 2: they move in opposition. Undamped modes are real, so coordinates are always exactly in phase or exactly in counter-phase.

```math
x_1(t) = C_1\cos(\omega_1t + \varphi_1) + C_2\cos(\omega_2t + \varphi_2),\qquad x_2(t) = C_1\cos(\omega_1t + \varphi_1) - C_2\cos(\omega_2t + \varphi_2).
```

### The modal matrix and initial conditions (pp. 63–64)

```math
[\Phi] = \left[\underline{X}_0^{(1)}\ \underline{X}_0^{(2)}\ \cdots\ \underline{X}_0^{(n)}\right]\quad(n\times n).
```
The modes are eigenvectors, hence linearly independent: $`[\Phi]`$ is **non-singular**. Initial conditions:
```math
\underline{x}(0) = \sum_j\underline{X}_0^{(j)}A_j = [\Phi]\underline{A} = \underline{x}_{in},\qquad \dot{\underline{x}}(0) = \sum_j\underline{X}_0^{(j)}\omega_jB_j = [\Phi]\underline{B}^* = \underline{v}_{in},
```
with $`\underline{B}^* = \{\omega_1B_1, \dots, \omega_nB_n\}^T`$. So $`\underline{A} = [\Phi]^{-1}\underline{x}_{in}`$, $`\underline{B}^* = [\Phi]^{-1}\underline{v}_{in}`$.

> **In class (pp. 62–63):** if the initial displacement has the shape of one mode, only that mode is excited. Example: $`x_1(0) = x_{in}`$, $`x_2(0) = -x_{in}`$, $`\dot{\underline{x}}(0) = \underline{0}`$ → $`C_1 = 0`$: the system oscillates purely in mode 2, at $`\omega_2`$.

**Practical method (p. 65).** Pre-multiply by $`[m]^{-1}`$ (it exists, $`[m]`$ is positive definite):
```math
\left(-\omega^2[I] + [m]^{-1}[k]\right)\underline{X}_0 = \underline{0}\quad\Longleftrightarrow\quad\left(\lambda[I] - [A]\right)\underline{X} = \underline{0},\ [A] = [m]^{-1}[k],\ \lambda = \omega^2 .
```
The $`\omega_j^2`$ are the **eigenvalues** and the modes the **eigenvectors** of $`[m]^{-1}[k]`$. In MATLAB: `[V, D] = eig(inv(M)*K)`. Why bother: expanding $`\det(-\omega^2[m] + [k])`$ by hand is "conceptually the most straightforward" route and fine for 2 dof, but it becomes impossible to manage as $`n`$ grows; well-established numerical methods for eigenvalues and eigenvectors of square matrices exist in every numerical library, and the course uses them in the exercises and the year work.

## 2.5 n dof: free damped motion (pp. 65–69)

```math
[m]\ddot{\underline{x}} + [c]\dot{\underline{x}} + [k]\underline{x} = \underline{0},\qquad \underline{x} = \underline{X}_0e^{\lambda t}\ \Rightarrow\ \left(\lambda^2[m] + \lambda[c] + [k]\right)\underline{X}_0 = \underline{0},\quad \det(\cdot) = 0 .
```
A polynomial of degree $`2n`$ in $`\lambda`$; it is not a standard eigenproblem because of $`\lambda^2`$ and $`\lambda`$ together.

**State-space form (pp. 66–68).** Add the identity $`[m]\dot{\underline{x}} - [m]\dot{\underline{x}} = \underline{0}`$:
```math
\underbrace{\begin{bmatrix}[m] & [0]\\ [0] & [m]\end{bmatrix}}_{[P]}\begin{Bmatrix}\ddot{\underline{x}}\\ \dot{\underline{x}}\end{Bmatrix} + \underbrace{\begin{bmatrix}[c] & [k]\\ -[m] & [0]\end{bmatrix}}_{[Q]}\begin{Bmatrix}\dot{\underline{x}}\\ \underline{x}\end{Bmatrix} = \underline{0}\quad\Rightarrow\quad \dot{\underline{z}} = [A]\underline{z},\quad [A] = -[P]^{-1}[Q],\quad \underline{z} = \begin{Bmatrix}\dot{\underline{x}}\\ \underline{x}\end{Bmatrix}.
```
With $`\underline{z} = \underline{Z}_0e^{\lambda t}`$: $`(\lambda[I] - [A])\underline{Z}_0 = \underline{0}`$, a standard $`2n\times2n`$ eigenproblem.

- **Low damping:** $`n`$ complex-conjugate pairs $`\lambda_{j} = -\alpha_j \pm i\omega_{dj}`$ with $`\alpha_j \gt 0`$ ($`[c]`$ positive definite → dissipative system). The eigenvectors are **complex**: every coordinate has its own phase, so the coordinates reach their maxima at different times (p. 68–69):
```math
x_k(t) = \sum_j\lvert Z_{0k}^{(j)}\rvert e^{-\alpha_jt}C_j\cos\!\left(\omega_{dj}t + \angle Z_{0k}^{(j)} + \varphi_j\right).
```
- **High damping:** some $`\lambda`$ become real and negative: non-oscillatory decaying components. In general $`n^* \le n`$ complex pairs give $`n^*`$ decaying oscillations at $`\omega_{d1}\dots\omega_{dn^*}`$, and the other $`2n - 2n^*`$ real roots give non-oscillatory decaying motions.
- **"Low" or "high" damping?** For a multi-dof system there is no quantitative criterion yet (lecture notes §3): the distinction stays qualitative until modal superposition (L03), where each mode gets its own damping ratio $`h_j`$ and the 1-dof criterion $`h_j \lt 1`$ applies mode by mode.

## 2.6 n dof: forced motion and the FRF matrix (pp. 69–70)

Forces: constant (conservative, handled by the choice of equilibrium), periodic (Fourier → harmonics), transient, random. With $`\underline{f} = \underline{F}_0\cos\Omega t = \mathrm{Re}(\underline{F}_0e^{i\Omega t})`$ and $`\underline{x}^* = \underline{X}_0e^{i\Omega t}`$:
```math
\left(-\Omega^2[m] + i\Omega[c] + [k]\right)\underline{X}_0 = \underline{F}_0\quad\Rightarrow\quad\underline{X}_0 = [G(i\Omega)]\,\underline{F}_0,
```
```math
[G(i\Omega)] = \left(-\Omega^2[m] + i\Omega[c] + [k]\right)^{-1}.
```
This is a linear, complex, non-homogeneous algebraic system: by **Cramer's theorem** it has one and only one solution when the matrix is non-singular. As in 1 dof, the complete solution is $`\underline{x} = \underline{x}_g + \underline{x}_p`$; the steady-state part is $`\underline{x}_p = \mathrm{Re}(\underline{X}_0e^{i\Omega t})`$, its amplitude is proportional to $`\underline{F}_0`$, and amplitude and phase depend on $`\Omega`$ through $`[G]`$.
The matrix in brackets is the **mechanical impedance**; its inverse is the **FRF matrix**. **$`G_{ij} = X_i/F_j`$**: response (amplitude and phase) of coordinate $`i`$ to a unit harmonic force on coordinate $`j`$. Each coordinate moves as $`x_k = \lvert X_{0k}\rvert\cos(\Omega t + \psi_k)`$.

With $`[c]`$ positive definite the impedance is never singular (its determinant has a non-zero imaginary part). Without damping it is singular exactly at $`\Omega = \omega_j`$: the response grows linearly in time (ideal resonance).

## On your blackboard (L02)

- [ ] Characteristic equation, the three damping cases with sketches of $`x(t)`$; $`c_{cr}`$, $`h`$, $`\omega_d`$
- [ ] Complex trick → $`G(i\Omega)`$, non-dimensional form, link $`s = i\Omega`$
- [ ] Bode diagram for several $`h`$; phasor diagrams in the three ranges; $`X_0 = x_{st}/(2h)`$ at resonance
- [ ] Periodic force: line spectra, response = FRF × force spectrum
- [ ] n-dof eigenproblem; positive definiteness argument; eig of $`[m]^{-1}[k]`$
- [ ] Two-mass example: $`\omega_1 = \sqrt{k/m}`$, $`\omega_2 = \sqrt{5k/m}`$, modes $`\{1,1\}`$, $`\{1,-1\}`$
- [ ] Initial conditions via $`[\Phi]`$; state-space matrix $`[A] = -[P]^{-1}[Q]`$; impedance and FRF matrix

## Likely oral questions (L02)

> **Model answers:** chapter **A02** at the end of the notes (`notes/A02_oral_answers_L02.md`), with a checklist of key points and a score sheet. Answer first, then compare.

1. **Free motion of a damped 1-dof system: discuss all cases.**
2. **Derive the FRF and comment on its Bode diagram** (three ranges, phasors, resonance amplitude $`x_{st}/2h`$, phase $`-\pi/2`$).
3. **How do you find natural frequencies and modes? Why are the frequencies real?** (symmetric positive definite $`[m]`$, $`[k]`$).
4. **Physical meaning of a mode** (two-mass example, snapshots).
5. **How do initial conditions enter?** Only through $`A_j, B_j`$; $`[\Phi]`$ is invertible.
6. **What changes with damping?** Complex eigenvalues with negative real part, complex modes, phase differences; state space.
7. **Response to a periodic force.**

> **Exam:** "where is the peak of the FRF?" ($`\omega\sqrt{1 - 2h^2}`$, not $`\omega_d`$); "what happens at resonance with no damping?" (amplitude grows linearly, the impedance is singular); "why is the steady-state response at $`\Omega`$ and not at $`\omega`$?" ($`\omega`$ only appears in the transient $`x_g`$).
