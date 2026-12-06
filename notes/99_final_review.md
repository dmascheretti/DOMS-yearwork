# Final review — the whole course in one chapter

*Use this chapter in the last two weeks before the exam. It adds no new theory: every item points back to the chapter where it is derived. Read it, close it, and try to rebuild each item at the blackboard.*

**In one sentence:** the course builds the matrices $`[m]`$, $`[c]`$, $`[k]`$ of a linearised system (lumped, continuous or finite-element), solves the eigenproblem for natural frequencies and modes, uses the modes to decouple the forced response, extracts them from measurements, and finally asks when the eigenvalues have a positive real part (instability).

## R.1 The course as one story

The same questions are asked three times: for lumped systems, for continuous beams and for finite-element models.

| Question | Lumped systems | Continuous beams | Finite elements |
| --- | --- | --- | --- |
| Model | Lagrange; $`[m]`$, $`[c]`$, $`[k]`$ from Jacobians and Hessians (L01) | PDE from the equilibrium of an element $`dx`$ (L06–L08) | element matrices from shape functions, then assembly (L10–L11) |
| Free motion | $`\det(-\omega^2[m] + [k]) = 0`$, $`n`$ modes (L02) | $`\det[H(\gamma)] = 0`$, infinitely many modes (L06–L07) | as lumped, $`n`$ = number of free dof (L10) |
| Orthogonality | $`\underline{X}_0^{(j)T}[m]\underline{X}_0^{(l)} = 0`$ (L03) | $`\int_0^Lm\,\varphi_j\varphi_l\,dx = 0`$ (L06, L09) | as lumped |
| Decoupling | $`\underline{x} = [\Phi]\underline{q}`$ (L03) | $`v = \underline{\Phi}^T(x)\underline{q}(t)`$, truncated (L09) | modal reduction of $`[m_{FF}]`$, $`[k_{FF}]`$ (L10) |
| Forced motion | FRF matrix $`[G(i\Omega)]`$ (L02) | modal forces $`f_k = \varphi_k(\bar{x})F`$ (L09) | $`[G(i\Omega)]`$ of the free dof (L10) |
| Damping | $`[c]`$ from dampers, or Rayleigh (L01, L03) | modal $`h_j`$ from tests (L09) | Rayleigh fit $`\alpha`$, $`\beta`$ (L10) |
| From the test | identification of $`\omega_i`$, $`h_i`$, modes (L04) | same | model updating |

Two extensions close the course: the kinetic energy of a rigid body in 3D (L12), and the stability of systems under force fields, where the matrices are no longer symmetric or positive definite (L13–L14).

## R.2 Formula sheet

Write every line from memory; whatever you cannot write is what to review next.

### L01 — Lumped systems

```math
\frac{d}{dt}\left(\frac{\partial T}{\partial\dot{\underline{x}}}\right)^T - \left(\frac{\partial T}{\partial\underline{x}}\right)^T + \left(\frac{\partial D}{\partial\dot{\underline{x}}}\right)^T + \left(\frac{\partial V}{\partial\underline{x}}\right)^T = \underline{f},\qquad \delta W = \delta\underline{x}^T\underline{f}
```

```math
m(x)\ddot{x} + \tfrac12\frac{dm}{dx}\dot{x}^2 + c(x)\dot{x} - f_c(x) = f(x,t),\qquad m(x) = \sum_i\left(m_i\lambda_{mix}^2 + m_i\lambda_{miy}^2 + J_i\lambda_{mi\theta}^2\right)
```

```math
k = \underbrace{k\lambda_k^2}_{k_{el,I}} + \underbrace{k\Delta_0\nu_k}_{k_{el,II}} + \underbrace{\textstyle\sum_im_ig\,\nu_{gi}}_{k_g}
```

```math
[m_0] = [\lambda_m]^T[m_{ph}][\lambda_m],\quad [c_0] = [\lambda_c]^T[c_{ph}][\lambda_c],\quad [k_{el,I}] = [\lambda_k]^T[k_{ph}][\lambda_k],\quad \underline{f} = [\lambda_f]^T\underline{F}_{ph}
```

```math
[k_{el,II}] = \sum_i\Delta_{i0}k_i[\nu_{ki}],\qquad [k_g] = \sum_im_ig\,[\nu_{hi}],\qquad \frac{\partial}{\partial\underline{x}}\left(\underline{x}^T[A]\underline{x}\right) = 2\underline{x}^T[A]\ \ ([A] = [A]^T)
```

### L02 — Solution of the equations of motion

```math
\omega = \sqrt{k/m},\quad c_{cr} = 2m\omega,\quad h = \frac{c}{c_{cr}},\quad \lambda_{1,2} = -h\omega \pm i\omega\sqrt{1 - h^2},\quad \omega_d = \omega\sqrt{1 - h^2}
```

```math
G(i\Omega) = \frac{1}{-\Omega^2m + i\Omega c + k} = \frac{1/k}{1 - (\Omega/\omega)^2 + 2ih\,\Omega/\omega}
```
```math
\lvert G(i\omega)\rvert = \frac{1}{2hk},\qquad \Omega_{peak} = \omega\sqrt{1 - 2h^2}
```

```math
\delta = \ln\frac{x_k}{x_{k+1}} = \frac{2\pi h}{\sqrt{1 - h^2}} \simeq 2\pi h,\qquad x_p(t) = \frac{F_m}{k} + \sum_l\lvert G(il\Omega_0)\rvert C_l\cos\left(l\Omega_0t + \varphi_l + \angle G(il\Omega_0)\right)
```

```math
\det\left(-\omega^2[m] + [k]\right) = 0,\qquad \underline{x}(t) = \sum_j\underline{X}_0^{(j)}C_j\cos(\omega_jt + \varphi_j)
```
```math
[G(i\Omega)] = \left(-\Omega^2[m] + i\Omega[c] + [k]\right)^{-1}
```

```math
\dot{\underline{z}} = [A]\underline{z},\qquad [A] = -[P]^{-1}[Q],\qquad [P] = \begin{bmatrix}[m] & [0]\\ [0] & [m]\end{bmatrix},\quad [Q] = \begin{bmatrix}[c] & [k]\\ -[m] & [0]\end{bmatrix},\quad \underline{z} = \begin{Bmatrix}\dot{\underline{x}}\\ \underline{x}\end{Bmatrix}
```

### L03 — Mode superposition

```math
\underline{x} = [\Phi]\underline{q},\qquad [\bar{m}] = [\Phi]^T[m][\Phi],\quad [\bar{k}] = [\Phi]^T[k][\Phi],\quad [\bar{c}] = [\Phi]^T[c][\Phi],\quad \underline{\bar{f}} = [\Phi]^T\underline{f}
```

```math
\left(\omega_l^2 - \omega_j^2\right)\underline{X}_0^{(j)T}[m]\underline{X}_0^{(l)} = 0,\qquad \omega_j^2 = \frac{\bar{k}_{jj}}{\bar{m}_{jj}}
```

```math
[c] = \alpha[m] + \beta[k]\ \Rightarrow\ h_j = \frac{\alpha}{2\omega_j} + \frac{\beta\omega_j}{2},\qquad \bar{f}_i = X_{0k}^{(i)}f_k\ \ (\text{force on coordinate } k)
```

### L04 — Identification

```math
G_{jk}(i\Omega) = \sum_{i=1}^{n}\frac{X_{0j}^{(i)}X_{0k}^{(i)}}{-\Omega^2\bar{m}_{ii} + i\Omega\bar{c}_{ii} + \bar{k}_{ii}}
```

```math
\left.\frac{d\angle G}{d\Omega}\right|_{\omega_i} = -\frac{1}{h_i\omega_i},\qquad h_i \simeq \frac{\omega_2 - \omega_1}{2\omega_i}\ (\text{half-power points}),\qquad G_{jk}(i\omega_i) = -i\,\frac{X_{0k}^{(i)}}{\omega_i\bar{c}_{ii}}X_{0j}^{(i)}
```

Digital acquisition: resolution $`f_0 = 1/T`$, $`n_s = f_sT`$ samples, lines up to $`f_s/2`$ (Shannon).

### L05 — Continuum mechanics

```math
\varepsilon_x = \frac{\partial u}{\partial x},\qquad \gamma_{xy} = \frac{\partial u}{\partial y} + \frac{\partial v}{\partial x}
```
```math
\varepsilon_x = \frac{1}{E}\left[\sigma_x - \nu(\sigma_y + \sigma_z)\right],\qquad \gamma_{xy} = \frac{\tau_{xy}}{G},\qquad G = \frac{E}{2(1 + \nu)}
```

### L06 — Axial vibration

```math
N = EA\frac{\partial u}{\partial x},\qquad EA\frac{\partial^2u}{\partial x^2} = m\frac{\partial^2u}{\partial t^2},\qquad c = \sqrt{\frac{E}{\rho}},\qquad u = \left[A\cos\frac{\omega x}{c} + B\sin\frac{\omega x}{c}\right]\cos(\omega t + \varphi)
```

Clamped–clamped and free–free: $`\omega_k = k\pi c/L`$ (free–free also $`\omega_0 = 0`$); clamped–free: $`\omega_k = (2k - 1)\pi c/(2L)`$.

### L07 — Bending vibration

```math
M = EI\frac{\partial^2v}{\partial x^2},\qquad T = \frac{\partial M}{\partial x},\qquad EI\frac{\partial^4v}{\partial x^4} = -m\frac{\partial^2v}{\partial t^2},\qquad \gamma^4 = \frac{m\omega^2}{EI}
```

```math
v(x,t) = \left[A\cos\gamma x + B\sin\gamma x + C\cosh\gamma x + D\sinh\gamma x\right]\cos(\omega t + \varphi)
```

Pinned–pinned: $`\omega_k = (k\pi/L)^2\sqrt{EI/m}`$, modes $`\sin(k\pi x/L)`$. Cantilever: $`\cos\gamma L\cosh\gamma L = -1`$, $`\gamma_1L = 1.875`$, $`\gamma_2L = 4.694`$. Boundary conditions: clamp $`v = v' = 0`$; pin $`v = v'' = 0`$; free $`v'' = v''' = 0`$.

### L08 — Torsional vibration

```math
M_t = GI_P\frac{\partial\vartheta}{\partial x},\qquad GI_P\frac{\partial^2\vartheta}{\partial x^2} = \rho I_P\frac{\partial^2\vartheta}{\partial t^2},\qquad c_t = \sqrt{\frac{G}{\rho}},\qquad I_P = \frac{\pi D^4}{32}
```

### L09 — Modal approach for continuous systems

```math
v(x,t) = \sum_{k=1}^{n}\varphi_k(x)q_k(t),\qquad \bar{m}_{ij} = \int_0^Lm\,\varphi_i\varphi_j\,dx,\qquad \bar{k}_{ij} = \int_0^LEI\,\varphi_i''\varphi_j''\,dx
```

```math
\text{pinned–pinned: } \bar{m}_{kk} = \frac{mL}{2},\quad \bar{k}_{kk} = EI\left(\frac{k\pi}{L}\right)^4\frac{L}{2}
```
```math
f_k = \varphi_k(\bar{x})F,\qquad \bar{c}_{kk} = 2h_k\bar{m}_{kk}\omega_k,\qquad \omega_{n+1} \gg \Omega_{max}
```

### L10 — Finite elements for beams

```math
f_{v1} = 1 - 3\frac{\xi^2}{L^2} + 2\frac{\xi^3}{L^3},\quad f_{v2} = \xi - 2\frac{\xi^2}{L} + \frac{\xi^3}{L^2},\quad f_{v3} = 3\frac{\xi^2}{L^2} - 2\frac{\xi^3}{L^3},\quad f_{v4} = -\frac{\xi^2}{L} + \frac{\xi^3}{L^2}
```

```math
k_{22} = \int_0^LEI\left(f_{v1}''\right)^2d\xi = \frac{12EI}{L^3},\qquad k_{axial} = \frac{EA}{L},\qquad m_{22} = \frac{13}{35}mL,\qquad [k_k^G] = [\Lambda_k]^T[k_k^L][\Lambda_k]
```

```math
[m_{FF}]\ddot{\underline{x}}_F + [c_{FF}]\dot{\underline{x}}_F + [k_{FF}]\underline{x}_F = \underline{f}_F - \left([m_{FC}]\ddot{\underline{x}}_C + [c_{FC}]\dot{\underline{x}}_C + [k_{FC}]\underline{x}_C\right)
```

Element length: $`\omega_{1,element} \gg \Omega_{max}`$ (the shape functions are static solutions).

### L11 — Solid elements

```math
f_i(\xi,\eta,\zeta) = \frac18(1 + \xi\xi_i)(1 + \eta\eta_i)(1 + \zeta\zeta_i),\qquad [B] = [D][f]
```
```math
[k_k] = \int_{Vol}[B]^T[E][B]\,dVol,\qquad dVol = \det[J]\,d\xi\,d\eta\,d\zeta
```

### L12 — Rigid body in space

```math
\underline{v}_P = \underline{v}_G + [\tilde{x}_{PG}]\underline{\omega},\qquad T = \frac12m\,\underline{v}_G^T\underline{v}_G + \frac12\underline{\omega}^T[J_G]\underline{\omega},\qquad \underline{\omega}^L = [A^L]\dot{\underline{\theta}}
```

Balanced rotor $`\iff`$ $`e = 0`$ and $`J_{xz} = J_{yz} = 0`$ (centre of mass on the axis, axis principal); reactions grow with $`\Omega^2`$.

### L13 — Stability under force fields

```math
k_f = -\left.\frac{\partial F}{\partial x}\right|_e,\qquad c_f = -\left.\frac{\partial F}{\partial\dot{x}}\right|_e,\qquad m_s\ddot{\bar{x}} + (c_s + c_f)\dot{\bar{x}} + (k_s + k_f)\bar{x} = 0
```

```math
\text{flutter (no damping): } \tilde{K}_{xy}\tilde{K}_{yx} < 0\ \text{ and }\ \left(\frac{\tilde{K}_{xx} - \tilde{K}_{yy}}{2}\right)^2 < \lvert\tilde{K}_{xy}\tilde{K}_{yx}\rvert
```

```math
\lambda_{1,2} = -\frac{c_T}{2m_s} \pm \sqrt{\left(\frac{c_T}{2m_s}\right)^2 - \frac{k_T}{m_s}},\qquad c_T = c_s + c_f,\quad k_T = k_s + k_f
```

Cases (numbered as in class): 1) $`k_T \gt 0`$, $`c_T \gt 0`$ asymptotically stable; 2) $`k_T \lt 0`$, $`c_T \gt 0`$ divergence; 3) $`k_T \gt 0`$, $`c_T \lt 0`$ dynamic instability; 4) both negative, divergence. $`c_T = 0`$ with $`k_T \gt 0`$: linearised only marginally stable, no conclusion.

Friction slider: $`m\ddot{x} + (c - \alpha P)\dot{x} + kx = (f_{d0} - \alpha V)P`$, unstable if $`\alpha P \gt c`$.

### L14 — Ground vehicles

```math
\varepsilon = \frac{V - \omega R}{V},\qquad \delta = \frac{L}{R}\left(1 + KV^2\right),\qquad K = \frac{m}{L^2}\left(\frac{b}{C_f} - \frac{a}{C_r}\right),\qquad V_{cr} = \sqrt{-\frac{1}{K}}\ (K < 0)
```

Car stability: $`p\lambda^2 + q\lambda + r = 0`$ with $`p, q \gt 0`$ and $`r = \frac{C_fC_rL^2}{V}(1 + KV^2)`$: divergence when $`r \lt 0`$, i.e. oversteer above $`V_{cr}`$.

```math
\text{Klingel: } L_K = 2\pi\sqrt{\frac{sR_0}{\gamma}},\qquad f = \frac{V}{L_K};\qquad [c_F] \propto \frac{1}{V}
```

## R.3 Derivations to perform at the blackboard

Each is a classic oral request. The key steps are listed; the full derivation is in the chapter.

1. **Nonlinear 1-dof equation** (L01 §1.5): $`T`$ with Jacobians → $`m(x)`$; Lagrange gives $`m\ddot{x} + \frac12m'\dot{x}^2`$; $`D`$ → $`c(x)`$; $`V`$ → $`f_c`$; $`\delta W`$ → $`f(x,t)`$.
2. **Linearisation of the elastic term** (L01 §1.6): $`\Delta`$ to second order, $`V_{el}`$ to second order, the three terms (constant, linear cancelled by stationarity, quadratic), $`k_{el,I} + k_{el,II}`$.
3. **Gravitational stiffness** (L01): $`V_g = \sum m_igh_i`$, Hessian of the heights; pendulum $`k_g = mgl`$, inverted $`-mgl`$.
4. **Matrix form for n dof** (L01 §1.7): $`\partial(\underline{x}^T[A]\underline{x})/\partial\underline{x} = 2\underline{x}^T[A]`$, then $`[m_0]`$, $`[c_0]`$, $`[k]`$, $`\underline{f}`$.
5. **FRF of a 1-dof system** (L02): complex trick, $`G(i\Omega)`$, non-dimensional form, Bode diagram with the three ranges explained by phasors.
6. **Natural frequencies and modes of the 2-dof example** (L02): $`\omega_1 = \sqrt{k/m}`$, $`\omega_2 = \sqrt{5k/m}`$, modes $`\{1, 1\}`$, $`\{1, -1\}`$.
7. **Orthogonality of the modes** (L03): two eigenproblems, pre-multiply, transpose using symmetry, subtract.
8. **Anti-resonance of the 2-dof system** (L03): $`x_{10} = q_{10} + q_{20} = 0`$ → $`\Omega_a = \sqrt{3k/m}`$, vibration absorber.
9. **Damping from the phase slope and from the half-power points** (L04).
10. **Axial wave equation** (L06): constitutive law, D'Alembert on $`dx`$, $`c = \sqrt{E/\rho}`$; propagative solution; separation of variables; clamped–clamped.
11. **Bending equation** (L07): kinematics of the section, $`\sigma_x = -Ez\,v''`$, $`M = EIv''`$, force and moment balance of $`dx`$, $`EIv'''' = -m\ddot{v}`$.
12. **Pinned–pinned beam** (L07): four conditions, $`A = C = D = 0`$, $`\sin\gamma L = 0`$, $`\omega_k \propto k^2`$.
13. **Free-end conditions** (L07): equilibrium of the end element, $`dx \to 0`$.
14. **Modal approach for the beam** (L09): $`T`$ → $`[\bar{m}]`$, Clapeyron → $`V = \frac12\int EI(v'')^2dx`$ → $`[\bar{k}]`$, orthogonality, modal forces.
15. **FEM for a beam element** (L10): shape functions, $`T_k`$ and $`V_k`$ → $`[m_k^L]`$, $`[k_k^L]`$, the entry $`12EI/L^3`$, rotation, assembly, partition.
16. **Rotor balancing** (L12): keep 6 coordinates, Lagrangian components of the reactions, results for forces and moments.
17. **Stability of 1 dof under a force field** (L13): $`k_f`$, $`c_f`$, the four cases; friction slider.
18. **Flutter of the 2-dof system** (L13): biquadratic equation, conservative vs non-conservative field, roots on a rectangle.
19. **Bicycle model** (L14): $`\delta = L/R + \alpha_f - \alpha_r`$, axle forces, $`K`$, $`V_{cr}`$.
20. **Brush model** (L14): bristle deformation $`\partial u/\partial\xi = -\varepsilon`$, adhesion and slip, $`T(\varepsilon)`$.

## R.4 Cross-chapter oral questions, with model answers

The professor often starts from one chapter and then jumps across. Each answer below is a skeleton: say it in 3–5 minutes, with at least one formula and one sketch.

**Q1. Lumped vs continuous systems: what is the same and what changes?**
Same: linear equations, an eigenproblem gives natural frequencies and modes, the modes are orthogonal with respect to mass and stiffness, the forced response is a modal superposition. Changes: $`n`$ ODEs become one PDE; $`\det(-\omega^2[m] + [k]) = 0`$ becomes a boundary-value problem $`\det[H(\gamma)] = 0`$; $`n`$ modes become infinitely many, so the modal series must be truncated ($`\omega_{n+1} \gg \Omega_{max}`$). Links: L02, L03, L06, L07, L09.

**Q2. Three ways to get the natural frequencies of a beam. Compare them.**
Analytical (L07): exact, but only for simple geometries; every new geometry needs a new $`[H(\gamma)]`$. Modal approach (L09): uses the exact modes as global shape functions, keeps the first $`n`$ frequencies exactly, but the modes must be known. FEM (L10): local polynomial shape functions on short elements, any geometry, approximate in dynamics, converging as the elements get shorter ($`\omega_{1,element} \gg \Omega_{max}`$).

**Q3. Where does the symmetry of $`[m]`$ and $`[k]`$ come from, and what if $`[k]`$ is not symmetric?**
$`[m] = [\lambda_m]^T[m_{ph}][\lambda_m]`$ and $`[k_{el,I}] = [\lambda_k]^T[k_{ph}][\lambda_k]`$ are symmetric by construction; the Hessian terms are symmetric by Schwarz (L01). Symmetry gives real frequencies and orthogonal modes (L02–L03). A non-conservative force field gives a non-symmetric $`[k_F]`$ (L13): $`\lambda^2`$ can become complex and the system flutters (wheelset hunting, L14).

**Q4. All the ways a stiffness can be negative or "strange".**
Gravitational stiffness of an inverted pendulum (L01); second-order stiffness of a preloaded spring, which can lower or raise the stiffness (L01); compressive axial preload in a beam, down to buckling (L07, extras); field stiffness $`k_f = -\partial F/\partial x`$ (L13); oversteering car, whose lateral dynamics diverge above $`V_{cr}`$ (L14). A negative total stiffness means divergence.

**Q5. Every damping model in the course.**
Viscous dampers in $`[c]`$ (L01); proportional (Rayleigh) damping $`\alpha[m] + \beta[k]`$ (L03, L10); modal damping $`h_j`$ identified from tests (L04, L09); negative damping from a falling friction characteristic (L13); creep damping proportional to $`1/V`$ in rolling contact (L14). Physical dissipation (material hysteresis, air) is never modelled directly: it is replaced by an equivalent viscous damping.

**Q6. From a measured FRF to a validated model.**
Measure $`G_{jk}`$ with a shaker or a hammer (L04 §4.3); identify $`\omega_i`$, $`h_i`$ and the mode shapes one mode at a time (residual minimisation or analytical formulae); compare with the model's modes (L03 or FEM, L10); tune the uncertain parameters (model updating); validate on data not used for the tuning.

**Q7. The role of Lagrange's equations across the course.**
L01 lumped systems (no reactions, one equation per dof); L03 the same equations in modal coordinates; L09 continuous systems discretised by modes; L10–L11 finite elements ($`T`$, $`V`$, $`\delta W`$ of each element); L12 the rigid body in 3D, where keeping all 6 coordinates also gives the reactions.

**Q8. The meaning of a mode in three contexts.**
A vector of a 2-dof system (L02): amplitude ratios and relative phase. A function of a beam (L06–L07): a shape with nodes. A FEM eigenvector (L10): nodal displacements and rotations, interpolated by the shape functions. Always: the shape in which the system vibrates at that frequency; near resonance the response takes that shape (L03).

**Q9. Three kinds of instability, one example each.**
Divergence, a real positive root (inverted pendulum, oversteering car); dynamic instability by negative damping, complex roots with positive real part (friction slider: violin, brake squeal); flutter, non-symmetric stiffness and energy exchange on closed orbits (wheelset hunting, aircraft wing). Sketch the root positions in the complex plane for each (L13–L14).

**Q10. When is the linearised model enough?**
For small motion around an equilibrium or a steady state (L01). Lyapunov: if the linearised system is asymptotically stable or unstable, the nonlinear one behaves the same; if it is only marginally stable, no conclusion (L13). Counter-example: the wheelset, whose nonlinear critical speed is lower than the linear one (subcritical Hopf bifurcation, L14).

**Q11. Why do modes help in design, and not only in computation?**
Each mode tells where the vibration is large and where there are nodes. A force at a node of mode $`i`$ cannot excite it, a sensor at a node cannot see it (L03, L09). To avoid a resonance you change the frequency (stiffness or mass) or move the force away from the antinodes; to damp a mode you place dampers where the mode moves most.

**Q12. Quasi-static, resonance, seismographic: where does each range appear in the course?**
1-dof FRF (L02); the contribution of non-resonant modes around a resonance (L04: higher modes quasi-static, lower modes seismographic); truncation of modal series (L09: neglected modes must be quasi-static); FEM element length (L10: each element must work in its quasi-static range).

## R.5 Classic traps (collected from the Exam boxes)

| Question | Short answer |
| --- | --- |
| Does the linear term of $`V`$ vanish by itself? | No: elastic and gravitational parts cancel together, by stationarity of $`V`$ at equilibrium (L01). |
| Where is the FRF peak? | At $`\omega\sqrt{1 - 2h^2}`$, not at $`\omega_d`$ (L02). |
| Resonance without damping? | The amplitude grows linearly in time; the impedance is singular (L02). |
| Is $`[\Phi]`$ unique? | No: each column has an arbitrary scale; the $`\omega_j`$ do not change (L03). |
| Damping not proportional? | Off-diagonal $`\bar{c}_{jl}`$; neglect if small, else complex modes from the state-space problem (L03). |
| Why is a stiffer hammer tip not always better? | The same energy is spread over a wider band: less energy per line, worse signal-to-noise (L04). |
| Why do axial frequencies not depend on $`A`$? | $`EA`$ and $`\rho A`$ both scale with $`A`$ (L06). |
| Real roots $`\pm\gamma`$ in the bending solution: instability? | No: they are in space ($`\cosh`$, $`\sinh`$), not in time (L07). |
| Why can't you write the vertical equilibrium at an intermediate support? | It contains the unknown reaction (L07). |
| Why $`v''`$ in the bending energy? | Energy $`\frac12M\,d\vartheta`$ with $`d\vartheta = v''dx`$: curvature, not slope (L09). |
| Is FEM exact? | Exact for static nodal loads; approximate in dynamics, good if the elements are short (L10). |
| Why is $`[k_k]`$ of a free element singular? | Rigid-body motions do not deform it (L11). |
| Centre of mass on the axis: are the bearing reactions zero? | Not if the axis is not principal: a rotating couple remains (L12). |
| Undamped, conservative field, $`[k_T]`$ positive definite: asymptotically stable? | No, only stable: nothing dissipates (L13, Dirichlet). |
| Is flutter negative damping? | No: non-symmetric stiffness, energy exchanged along closed orbits (L13). |
| Is the oversteering car a flutter? | No: divergence (L14). |
| Why does the wheelset damping decrease with speed? | Creepage = velocity / $`V`$, so $`[c_F] \propto 1/V`$ (L14). |

## R.6 Sketches to know

- Bode diagram of a 1-dof system for several $`h`$, with the three ranges and the phasor diagrams (L02).
- Free motion for $`h \lt 1`$, $`h = 1`$, $`h \gt 1`$ (L02).
- Line spectra of a periodic force and of the response (L02).
- 2-dof FRFs: two resonances, anti-resonance only in the driving-point FRF (L03).
- Modal superposition sketch of $`\lvert G_{jk}\rvert`$ near a resonance; half-power points (L04).
- Element $`dx`$ with internal forces for axial, bending and torsion (L06–L08).
- First modes of a pinned–pinned beam and of a cantilever, with nodes (L07).
- Beam frame with local and global axes; mesh with node numbering (L10).
- Hexahedral element in physical and natural coordinates (L11).
- Rotor with spherical hinge and double cart; static vs dynamic unbalance (L12).
- Time histories for divergence and dynamic instability; roots in the complex plane for flutter (L13).
- Brush model: adhesion and slip zones, $`T(\varepsilon)`$ (L14).
- $`\delta(V)`$ for understeer, neutral steer and oversteer; Hopf bifurcation diagram for the wheelset (L14).

## R.7 Exam strategy

**Written exam.** Bending vibration of beams is the second problem (L07): practise the full procedure (general solution, boundary conditions, $`[H(\gamma)]`$, frequency equation) on pinned–pinned, cantilever and two-span beams. Practise the lumped-system procedure just as fully (Lagrange, linearisation, matrices, frequencies and modes, FRF): it is the whole in-course test, since the topics from L05 onwards are not part of it.

**Oral exam.** Bring the printed coursework report (FEM of a structure): you may be asked to discuss it, so be ready to explain the mesh, the element length criterion, the damping fit and the modes you found. For each question, follow the same structure:

1. **Definition and assumptions** (what system, which hypotheses: small motion, linear material, slender beam, …).
2. **Model**: the equation, derived on the blackboard, not just stated.
3. **Solution**: the key steps, with one sketch.
4. **Physical meaning**: what the result says (ranges, nodes, stability) and an engineering example.
5. **Link** to another chapter (Section R.4): this is what turns a good answer into an excellent one.

When stuck, go back to the general tools: write $`T`$, $`V`$, $`D`$, $`\delta W`$ and apply Lagrange; or write the equilibrium of an element $`dx`$; or set $`\underline{x} = \underline{X}e^{\lambda t}`$ and look at the roots.

**Last weeks.** Each day pick one chapter: read it, close it, answer its oral questions out loud, rewrite its blackboard list from memory. Every few days do two or three questions from R.4 and the whole formula sheet R.2.
