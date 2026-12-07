# L09 — Mode superposition for distributed-parameter systems

*Handwritten notes pp. 144–154 · Lecture notes Lesson 9*

**In one sentence:** write the continuous displacement as a sum of mode shapes times modal coordinates, $`v(x,t) = \sum_k\varphi_k(x)q_k(t)`$, truncate it to $`n`$ modes, and Lagrange gives $`n`$ decoupled 1-dof equations: the beam becomes an equivalent lumped system (**discretisation**).

## 9.1 Modal expansion (pp. 144–145)

> **In class (p. 144):** "L9 – distributed forces, superimposition". We want the response of a beam to forces distributed along it, not only at the ends.

For the pinned–pinned beam in bending (L07): $`\omega_k = (k\pi/L)^2\sqrt{EI/m}`$, modes $`B_k\sin(k\pi x/L)`$ with $`B_k = 1`$. Expand the motion on the modes:
```math
\boxed{v(x,t) = \sum_{k=1}^{\infty}\varphi_k(x)\,q_k(t) = \sum_{k=1}^{\infty}\sin\frac{k\pi x}{L}\,q_k(t)}\qquad q_k(t):\ \text{modal coordinates}.
```

**Why this is legitimate (p. 145).** At a fixed time, extend $`v`$ to $`[-L, 0]`$ as an **odd** function, $`v(-x,t) = -v(x,t)`$, and repeat it with period $`2L`$. A periodic odd function is a Fourier **sine** series:
```math
v(x,t) = \sum_{k}\left[A_k\cos\frac{2\pi kx}{2L} + B_k\sin\frac{2\pi kx}{2L}\right]
```
```math
= \sum_kB_k(t)\sin\frac{k\pi x}{L}\qquad(A_k = 0\ \text{for an odd function}),
```
so the modal expansion is exactly a Fourier series with time-varying coefficients $`B_k(t) = q_k(t)`$. Any shape compatible with the constraints can be represented (in class: even a step). For other boundary conditions an **expansion theorem** (Meirovitch) gives the same guarantee.

## 9.2 Truncation (pp. 146–147)

Keep $`n`$ terms:
```math
v(x,t) \simeq \sum_{k=1}^{n}\varphi_k(x)q_k(t) = \underline{\Phi}^T(x)\,\underline{q}(t),
```
```math
\underline{\Phi}(x) = \{\varphi_1(x), \dots, \varphi_n(x)\}^T,\quad \underline{q}(t) = \{q_1(t), \dots, q_n(t)\}^T .
```
Choose $`n`$ such that
```math
\boxed{\omega_{n+1} \gg \Omega_{max}}\qquad(\Omega_{max}:\ \text{highest frequency of the forces, known})
```

> **In class (p. 146), marked "!exam":** the neglected modes contribute little for two reasons:
> 1. their modal stiffness is very large (for bending $`\bar{k}_{kk} \propto k^4`$), so their **quasi-static** displacement $`\bar{f}_k/\bar{k}_{kk}`$ is small;
> 2. they are excited **below** their resonance, in the quasi-static range, where the dynamic amplification is $`\simeq 1`$: from $`\frac{1}{-\Omega^2\bar{m} + i\Omega\bar{c} + \bar{k}}`$ with $`\Omega \ll \omega_k`$ you get $`\simeq 1/\bar{k}`$.
>
> Sketch: the FRF in $`[0, \Omega_{max}]`$ is made of the resonant peaks of the first $`n`$ modes plus a small, flat quasi-static tail from the higher ones.

Truncating gives **n dof instead of infinitely many**: the continuous beam is replaced by an equivalent lumped-parameter system (p. 147–148).

## 9.3 Equations of motion with Lagrange (pp. 147–152)

```math
\frac{d}{dt}\left(\frac{\partial T}{\partial\dot{\underline{q}}}\right)^T - \left(\frac{\partial T}{\partial\underline{q}}\right)^T + \left(\frac{\partial D}{\partial\dot{\underline{q}}}\right)^T + \left(\frac{\partial V}{\partial\underline{q}}\right)^T = \underline{f}
```

### Kinetic energy (pp. 148–149)

```math
T = \frac12\int_0^Lm\left(\frac{\partial v}{\partial t}\right)^2dx,\qquad \frac{\partial v}{\partial t} = \underline{\Phi}^T(x)\dot{\underline{q}}\ (\text{a scalar, so also } = \dot{\underline{q}}^T\underline{\Phi}),
```
```math
T = \frac12\dot{\underline{q}}^T\left[\int_0^L\underline{\Phi}(x)\,m\,\underline{\Phi}^T(x)\,dx\right]\dot{\underline{q}} = \frac12\dot{\underline{q}}^T[\bar{m}]\dot{\underline{q}},\qquad \bar{m}_{jk} = \int_0^L\varphi_j\,m\,\varphi_k\,dx .
```
Pinned–pinned:
```math
\bar{m}_{jk} = m\int_0^L\sin\frac{j\pi x}{L}\sin\frac{k\pi x}{L}dx = \begin{cases}mL/2 & j = k\\ 0 & j \neq k\end{cases}\qquad\text{(orthogonality of the sines)}.
```
For other boundary conditions an **orthogonality theorem** (Meirovitch) makes $`[\bar{m}]`$ diagonal too.

### Potential energy (pp. 149–151)

**Gravity:** $`V_g`$ is linear in $`v`$, its derivative is a constant that cancels with the static elastic preload if $`v`$ is measured from static equilibrium (same argument as L01): $`V_g`$ can be neglected (p. 149).

**Elastic energy — Clapeyron (p. 150).** The elastic energy is half the work of the elastic forces on the deformation (for a spring $`V_{el} = \frac12F_{el}\Delta l = \frac12k\Delta l^2`$). Per unit volume it is $`\frac12\sigma\varepsilon`$:
```math
V_{el} = \frac12\int_{Vol}\sigma_x\varepsilon_x\,dVol,\qquad \varepsilon_x = -y\frac{\partial^2v}{\partial x^2},\ \sigma_x = E\varepsilon_x
```
```math
V_{el} = \frac12\int_0^L\int_A y^2E\left(\frac{\partial^2v}{\partial x^2}\right)^2dA\,dx = \frac12\int_0^LEI\left(\frac{\partial^2v}{\partial x^2}\right)^2dx
```
(shear deformation neglected; the same result as $`dV = \frac12M\,d\vartheta`$ with $`d\vartheta = v''dx`$, $`M = EIv''`$). With $`v'' = \underline{\Phi}''^T\underline{q}`$:
```math
V = \frac12\underline{q}^T\left[\int_0^L\underline{\Phi}''(x)\,EI\,\underline{\Phi}''^T(x)\,dx\right]\underline{q} = \frac12\underline{q}^T[\bar{k}]\underline{q}.
```
Pinned–pinned (p. 151), with $`\varphi_j'' = -(j\pi/L)^2\sin(j\pi x/L)`$:
```math
\bar{k}_{jk} = EI\left(\frac{j\pi}{L}\right)^2\left(\frac{k\pi}{L}\right)^2\int_0^L\sin\frac{j\pi x}{L}\sin\frac{k\pi x}{L}dx = \begin{cases}EI\left(\dfrac{k\pi}{L}\right)^4\dfrac L2 & j = k\\ 0 & j \neq k\end{cases}
```
Diagonal, and growing with $`k^4`$. Free motion: $`[\bar{m}]\ddot{\underline{q}} + [\bar{k}]\underline{q} = \underline{0}`$, $`n`$ uncoupled equations $`\bar{m}_{kk}\ddot{q}_k + \bar{k}_{kk}q_k = 0`$:
```math
\omega_k = \sqrt{\frac{\bar{k}_{kk}}{\bar{m}_{kk}}} = \sqrt{\frac{EI(k\pi/L)^4L/2}{mL/2}} = \left(\frac{k\pi}{L}\right)^2\sqrt{\frac{EI}{m}}
```
**the exact natural frequencies of L07: the modal approach preserves the first $`n`$ natural frequencies.**

### Damping (p. 152)

Real dissipation (material hysteresis, air) is too complex to model. Use an equivalent viscous damping, diagonal, matched to the **experimental** damping ratios $`h_j`$ (L04):
```math
D = \frac12\dot{\underline{q}}^T[\bar{c}]\dot{\underline{q}},\qquad \bar{c}_{jj} = h_j\,c_{cr,j} = 2h_j\bar{m}_{jj}\omega_j = 2h_j\sqrt{\bar{m}_{jj}\bar{k}_{jj}}.
```

## 9.4 Forces (pp. 152–154)

**Concentrated force $`F(t)`$ at $`\bar{x}`$.**
```math
\delta W = \delta v(\bar{x})\,F(t) = \delta\underline{q}^T\underline{\Phi}(\bar{x})\,F(t)\quad\Rightarrow\quad\underline{f}(t) = \underline{\Phi}(\bar{x})\,F(t),\qquad f_k = \varphi_k(\bar{x})F .
```
The modal force is the mode shape at the load point times the force. If $`\bar{x}`$ is a **node** of mode $`k`$, that mode is not excited: $`f_k \equiv 0`$, so $`q_k`$ has no forced response (it can only appear in the initial transient, if the initial conditions contain it, as in L03).

> **In class (p. 153):** example $`\bar{x} = L/2`$: $`\varphi_k(L/2) = \sin(k\pi/2)`$ is zero for **even** $`k`$, so $`\underline{f} = \{\varphi_1F, 0, \varphi_3F, 0, \dots\}^T`$: a force at mid-span excites only the odd (symmetric) modes.

**Distributed force $`p_0(x)e^{i\Omega t}`$ [N/m].**
```math
\delta W = \int_0^L\delta v(x)\,p_0(x)\,dx\,e^{i\Omega t} = \delta\underline{q}^T\int_0^L\underline{\Phi}(x)p_0(x)\,dx\,e^{i\Omega t}\quad\Rightarrow\quad\underline{f} = \left[\int_0^L\underline{\Phi}(x)p_0(x)\,dx\right]e^{i\Omega t}.
```

> **In class (p. 154):** for a **uniform** load $`p_0 = \text{const}`$, $`\underline{f} = p_0\int_0^L\underline{\Phi}\,dx = \{F_1, 0, F_3, 0, \dots\}^T`$: a symmetric load on a symmetric system excites only the **symmetric** modes ($`k = 1, 3, 5, \dots`$); an antisymmetric load only the antisymmetric ones.

With $`\int_0^L\sin(k\pi x/L)dx = \frac{L}{k\pi}(1 - \cos k\pi)`$: $`F_k = \frac{2p_0L}{k\pi}`$ for odd $`k`$, $`0`$ for even $`k`$.

**Result:**
```math
[\bar{m}]\ddot{\underline{q}} + [\bar{c}]\dot{\underline{q}} + [\bar{k}]\underline{q} = \underline{f}(t)\quad\Rightarrow\quad\bar{m}_{kk}\ddot{q}_k + \bar{c}_{kk}\dot{q}_k + \bar{k}_{kk}q_k = f_k(t),\ k = 1\dots n
```
solved with the 1-dof methods of L02, then $`v(x,t) = \underline{\Phi}^T(x)\underline{q}(t)`$.

**Moving loads** (mentioned in the lecture notes): a force travelling at speed $`V`$ (bridge, rail) sits at $`\bar{x} = Vt`$, so $`f_k = \varphi_k(Vt)F`$: a harmonic excitation of mode $`k`$ at frequency $`k\pi V/L`$.

## Extras for a top-grade answer

- **Modal approach vs FEM:** both reduce infinite dof to $`n`$. The modal approach uses the **exact global modes** as shape functions (they must be known: simple geometries); FEM uses **local polynomials** on small elements (any geometry, L10).
- **Why $`\omega_{n+1} \gg \Omega_{max}`$ and not $`\omega_n \gt \Omega_{max}`$:** the modes just above $`\Omega_{max}`$ still have dynamic amplification near the top of the band; the margin keeps them quasi-static.

## On your blackboard (L09)

- [ ] $`v = \underline{\Phi}^T\underline{q}`$, the Fourier-series justification, truncation criterion with the two reasons
- [ ] $`[\bar{m}] = \int\underline{\Phi}m\underline{\Phi}^Tdx`$; pinned–pinned $`mL/2`$
- [ ] Clapeyron → $`V = \frac12\int EI(v'')^2dx`$; $`[\bar{k}]`$; $`\bar{k}_{kk} \propto k^4`$
- [ ] Check that $`\omega_k`$ is recovered exactly
- [ ] $`\bar{c}_{jj} = 2h_j\sqrt{\bar{m}_{jj}\bar{k}_{jj}}`$
- [ ] Modal force: point load (mid-span → odd modes), uniform load → symmetric modes

## Likely oral questions (L09)

> **Model answers:** chapter **A09** at the end of the notes (`notes/A09_oral_answers_L09.md`), with a checklist of key points and a score sheet. Answer first, then compare.

1. **How do you apply the modal approach to a beam?**
2. **How many modes do you keep, and why are the others negligible?**
3. **Compute the modal mass and stiffness of a pinned–pinned beam.**
4. **How do you model damping in a continuous system?**
5. **Which modes does a mid-span force excite? A uniform load?**
6. **Why is this called discretisation? Relation with FEM?**

> **Exam:** "why does gravity disappear from $`V`$?" (heights linear in $`v`$, coordinates from static equilibrium); "why $`v''`$ in the stiffness and not $`v'`$?" (bending energy depends on curvature: $`\frac12M\,d\vartheta`$, $`d\vartheta = v''dx`$).
