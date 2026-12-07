# A09 — Model answers: oral questions of L09

*Questions: L09, "Likely oral questions" and the follow-ups in its Exam box · Theory: L09 §9.1–9.4*

Use them as in A01: answer first, then compare, tick the key points, score 0–2 per question, and add up at the end.

## A09.1 How do you apply the modal approach to a beam?

**What to say.** Goal: the response of a beam to forces distributed along it, or applied inside the span. Steps:

1. Find the natural frequencies $`\omega_k`$ and mode shapes $`\varphi_k(x)`$ (L07).
2. Expand the displacement on the modes, with time-dependent **modal coordinates**:
```math
v(x,t) = \sum_{k=1}^{\infty}\varphi_k(x)\,q_k(t) \simeq \underline{\Phi}^T(x)\,\underline{q}(t)\quad(n\ \text{terms}).
```

3. Compute $`T`$, $`V`$, $`D`$ and $`\delta W`$ as functions of $`\underline{q}`$ and apply Lagrange:
```math
T = \frac12\dot{\underline{q}}^T\left[\int_0^L\underline{\Phi}\,m\,\underline{\Phi}^Tdx\right]\dot{\underline{q}},\qquad V = \frac12\underline{q}^T\left[\int_0^L\underline{\Phi}''\,EI\,\underline{\Phi}''^Tdx\right]\underline{q},
```
```math
\underline{f} = \int_0^L\underline{\Phi}\,p\,dx + \underline{\Phi}(\bar{x})F .
```

4. Orthogonality makes $`[\bar{m}]`$, $`[\bar{k}]`$ diagonal; damping is added as diagonal modal damping. Result: $`n`$ decoupled 1-dof equations $`\bar{m}_{kk}\ddot{q}_k + \bar{c}_{kk}\dot{q}_k + \bar{k}_{kk}q_k = f_k(t)`$, solved with L02.
5. Go back: $`v(x,t) = \underline{\Phi}^T(x)\underline{q}(t)`$.

**Why the expansion is legitimate:** for the pinned–pinned beam, extending $`v`$ as an odd $`2L`$-periodic function, the expansion is a Fourier sine series with time-varying coefficients $`q_k(t)`$; for other boundary conditions, the expansion theorem guarantees the same. Any shape compatible with the constraints can be represented.

**Key points.**

- [ ] Modes from L07; expansion $`v = \sum\varphi_kq_k`$
- [ ] Justification (Fourier sine series / expansion theorem)
- [ ] Energies and virtual work in $`\underline{q}`$, Lagrange, the integrals for $`[\bar{m}]`$, $`[\bar{k}]`$, $`\underline{f}`$
- [ ] Decoupled 1-dof equations, back to $`v(x,t)`$

## A09.2 How many modes do you keep, and why are the others negligible?

**What to say.** Keep the first $`n`$ modes such that
```math
\omega_{n+1} \gg \Omega_{max},
```
with $`\Omega_{max}`$ the highest frequency in the forces. The neglected modes contribute little for **two reasons**:

1. **Large modal stiffness:** for bending $`\bar{k}_{kk} = EI(k\pi/L)^4L/2 \propto k^4`$, so their static displacement $`f_k/\bar{k}_{kk}`$ is small.
2. **Quasi-static range:** they are excited well **below** their resonance, so the dynamic amplification is about 1: $`1/(-\Omega^2\bar{m}_{kk} + i\Omega\bar{c}_{kk} + \bar{k}_{kk}) \simeq 1/\bar{k}_{kk}`$ for $`\Omega \ll \omega_k`$. No resonant peak.

The FRF in $`[0, \Omega_{max}]`$ is made of the peaks of the first $`n`$ modes plus a small, flat tail from the higher ones. The margin ($`\gg`$, not just $`\omega_n \gt \Omega_{max}`$) keeps the first neglected mode out of its amplification region near the top of the band. Result: $`n`$ dof instead of infinitely many. Also, modes with zero modal force (load at a node, symmetry) can be dropped.

**Key points.**

- [ ] Criterion $`\omega_{n+1} \gg \Omega_{max}`$
- [ ] Reason 1: $`\bar{k}_{kk} \propto k^4`$, small static contribution
- [ ] Reason 2: quasi-static, amplification about 1
- [ ] FRF sketch; why a margin; drop modes not excited

## A09.3 Compute the modal mass and stiffness of a pinned–pinned beam

**At the blackboard.** $`\varphi_k = \sin(k\pi x/L)`$, $`\varphi_k'' = -(k\pi/L)^2\sin(k\pi x/L)`$, and $`\int_0^L\sin(j\pi x/L)\sin(k\pi x/L)dx = (L/2)\delta_{jk}`$:
```math
\bar{m}_{jk} = m\int_0^L\sin\frac{j\pi x}{L}\sin\frac{k\pi x}{L}dx = \frac{mL}{2}\delta_{jk},
```
```math
\bar{k}_{jk} = EI\left(\frac{j\pi}{L}\right)^2\left(\frac{k\pi}{L}\right)^2\int_0^L\sin\frac{j\pi x}{L}\sin\frac{k\pi x}{L}dx = EI\left(\frac{k\pi}{L}\right)^4\frac{L}{2}\delta_{jk}.
```
Check:
```math
\omega_k = \sqrt{\frac{\bar{k}_{kk}}{\bar{m}_{kk}}} = \left(\frac{k\pi}{L}\right)^2\sqrt{\frac{EI}{m}} :
```
the **exact** frequencies of L07. **Comment:** the modal mass is half the total mass (it depends on the normalisation $`B_k = 1`$; the frequency does not). Both matrices are diagonal by orthogonality of the sines (for other BCs, the orthogonality theorem). $`\bar{k}_{kk} \propto k^4`$.

**Key points.**

- [ ] Integral formulas for $`\bar{m}_{jk}`$ and $`\bar{k}_{jk}`$ (with $`\varphi''`$)
- [ ] Orthogonality of the sines, $`mL/2`$ and $`EI(k\pi/L)^4L/2`$
- [ ] Check of the exact $`\omega_k`$
- [ ] Dependence on normalisation; $`k^4`$ growth

## A09.4 How do you model damping in a continuous system?

**What to say.** The real dissipation (material hysteresis, joints, air) is too complex to model physically, and the elastic constitutive law has none (L05). So we use an **equivalent viscous damping**, **diagonal** in modal coordinates, with each modal damping ratio taken from **experiments** (L04, half-power or residual minimisation):
```math
D = \frac12\dot{\underline{q}}^T[\bar{c}]\dot{\underline{q}},\qquad \bar{c}_{jj} = 2h_j\bar{m}_{jj}\omega_j = 2h_j\sqrt{\bar{m}_{jj}\bar{k}_{jj}}.
```
Diagonal by assumption (like proportional damping in L03): it keeps the equations decoupled, and the coupling terms are negligible for light damping. If no measurement is available, use typical values ($`h \approx 0.01`$–$`0.05`$) or Rayleigh damping $`\alpha[\bar{m}] + \beta[\bar{k}]`$ (as in FEM, L10). Concentrated dampers (e.g. a dashpot at $`\bar{x}`$) would instead give $`D = \frac12c\,\dot{v}(\bar{x})^2`$, a full $`[\bar{c}] = c\,\underline{\Phi}(\bar{x})\underline{\Phi}^T(\bar{x})`$, not diagonal.

**Key points.**

- [ ] Real dissipation unknown; elastic law has none
- [ ] Equivalent viscous, diagonal modal damping
- [ ] $`\bar{c}_{jj} = 2h_j\bar{m}_{jj}\omega_j`$ with $`h_j`$ from experiments
- [ ] Alternatives: typical values, Rayleigh; concentrated damper gives coupling

## A09.5 Which modes does a mid-span force excite? A uniform load?

**At the blackboard.** Concentrated force $`F`$ at $`\bar{x}`$: $`\delta W = \delta v(\bar{x})F = \delta\underline{q}^T\underline{\Phi}(\bar{x})F`$, so $`f_k = \varphi_k(\bar{x})F`$. At mid-span $`\varphi_k(L/2) = \sin(k\pi/2) = 0`$ for even $`k`$:
```math
\underline{f} = \{F, 0, -F, 0, F, \dots\}^T :
```
only the **odd** (symmetric) modes are excited; the even modes have a node at mid-span. Uniform load $`p_0`$: $`f_k = p_0\int_0^L\sin(k\pi x/L)dx = \frac{p_0L}{k\pi}(1 - \cos k\pi)`$, i.e.
```math
f_k = \frac{2p_0L}{k\pi}\ (k\ \text{odd}),\qquad f_k = 0\ (k\ \text{even}).
```
**Rule:** a symmetric load on a symmetric system excites only the symmetric modes; an antisymmetric load only the antisymmetric ones. It is the continuous version of the node argument of L03: the modal force is the work of the load on the mode shape. A mode not excited has no forced response (it could only appear through the initial conditions).

**Key points.**

- [ ] $`f_k = \varphi_k(\bar{x})F`$ from the virtual work
- [ ] Mid-span → odd modes only (even modes have a node there)
- [ ] Uniform load → $`2p_0L/(k\pi)`$ for odd $`k`$, zero for even
- [ ] Symmetry rule; link with nodes (L03)

## A09.6 Why is this called discretisation? Relation with FEM

**What to say.** A continuous system has infinitely many dof (a function $`v(x,t)`$) and a PDE. Truncating the modal expansion to $`n`$ terms replaces it with $`n`$ coordinates $`q_k(t)`$ and $`n`$ ODEs: an **equivalent lumped-parameter system** with mass, damping and stiffness matrices. That is discretisation. Lagrange is the tool, as for lumped systems.

**FEM** does the same, with a different choice of the assumed shapes:

| | Modal approach | FEM |
| --- | --- | --- |
| shape functions | exact **global** modes, over the whole structure | **local** polynomials, on small elements |
| coordinates | modal $`q_k`$ (not physical) | nodal displacements and rotations (physical) |
| matrices | diagonal, few dof | banded, many dof |
| geometry | simple: the modes must be known analytically | any geometry |
| frequencies | first $`n`$ exact | approximate, converge as the mesh is refined |

In practice they are combined: FEM gives the modes of a complex structure, then the modal approach reduces it to a few modes (L10).

**Key points.**

- [ ] Infinite dof → $`n`$ coordinates and ODEs: equivalent lumped system
- [ ] FEM: same Lagrange approach, local polynomials, physical nodal coordinates
- [ ] Modal: exact global modes, simple geometries only
- [ ] Combined use

## A09.7 Follow-up: why does gravity disappear from V?

**Answer.** The gravitational potential energy is $`V_g = \int_0^Lm\,g\,v\,dx`$ (with $`v`$ upward, or with a minus sign downward): **linear** in $`v`$, hence linear in $`\underline{q}`$. Its derivative $`\partial V_g/\partial\underline{q}`$ is a **constant** vector: a static load. If $`v`$ is measured from the **static equilibrium** position, this constant is balanced by the static elastic preload (the elastic forces of the static deflection), exactly as for a mass on a spring in L01. The equation of motion for the vibration around equilibrium does not contain $`g`$. (It would matter if gravity changed the stiffness, e.g. through an axial preload in a vertical beam, or for a pendulum, where the height is not linear in the coordinate.)

**Key points.**

- [ ] $`V_g`$ linear in $`v`$ → constant generalised force
- [ ] Balanced by the static preload if $`v`$ is measured from static equilibrium
- [ ] Same argument as L01; exception when height is not linear in the coordinate

## A09.8 Follow-up: why v'' in the stiffness and not v'?

**Answer.** The bending elastic energy depends on the **curvature**, not on the slope. A rigid rotation of the beam (constant $`v'`$) stores no energy; only a change of rotation along the axis deforms the fibres. From the strain: $`\varepsilon_x = -y\,v''`$, so by Clapeyron
```math
V = \frac12\int_{Vol}\sigma_x\varepsilon_x\,dVol = \frac12\int_0^L\int_AEy^2(v'')^2\,dA\,dx = \frac12\int_0^LEI\,(v'')^2dx,
```
or equivalently $`dV = \frac12M\,d\vartheta`$ with $`M = EIv''`$ and $`d\vartheta = v''dx`$. Hence $`[\bar{k}] = \int\underline{\Phi}''EI\underline{\Phi}''^Tdx`$. (For axial and torsional vibration the energy is $`\frac12\int EA(u')^2dx`$ and $`\frac12\int GI_P(\vartheta')^2dx`$: there the strain is the first derivative.)

**Key points.**

- [ ] Energy depends on curvature; rigid rotation stores no energy
- [ ] $`\varepsilon_x = -y\,v''`$ and Clapeyron → $`\frac12\int EI(v'')^2dx`$
- [ ] Equivalent $`\frac12M\,d\vartheta`$; contrast with axial/torsion (first derivative)

## Score sheet (L09)

| Question | Score (0–2) |
| --- | --- |
| A09.1 Modal approach for a beam | |
| A09.2 How many modes | |
| A09.3 Modal mass and stiffness | |
| A09.4 Damping | |
| A09.5 Modes excited by a load | |
| A09.6 Discretisation and FEM | |
| A09.7 Gravity | |
| A09.8 v'' in the stiffness | |
| **Total** | **/ 16** |

**Level:** 14–16, ready for a top answer on L09; 10–13, solid, revise the points you missed; below 10, study L09 §9.2–9.4 again (the truncation argument is marked "!exam" in class, and the modal forces are point 6 of Problem 2 in the written exam).
