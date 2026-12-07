# Written exam: what is asked, and which lectures matter

Analysis of **21 past written tests** (November 2022 – September 2026, 18 of them with Problem 2) and of the
**17 training lectures** (exercise sessions). The source PDFs are course material and are not in this repository.

## 1. What the written exam looks like

Every test has exactly the same structure. Only the system changes.

- **Problem 1: a lumped-parameter system** with 2–3 dof in the vertical plane (rigid bars, disks, carts,
  springs with preload, dampers). The November in-course tests are Problem 1 alone.
- **Problem 2: bending vibration of a beam** (Euler–Bernoulli), almost always two spans.
- **Paper + MATLAB.** The equations of motion, the boundary conditions and the matrix [H] go on paper. Everything
  else is computed with a MATLAB script and delivered as the script plus `.fig` files.
- **Partial version.** Some sessions had a "P1P2" (complete) test and a "Partial_2" (Problem 2 only) test, for
  students who passed the November in-course test (course rule, `00_index.md`).

### Problem 1: the same 5 points every time

| Point | Request | How often |
| --- | --- | --- |
| 1 | Equations of motion **linearised** around the given static equilibrium (on paper) | 21 / 21 |
| 2 | Natural frequencies and mode shapes of the undamped system | 21 / 21 |
| 3 | FRF 0–10 Hz (step 0.01 Hz) of a displacement of a point, plus the force in a spring–damper pair or a second displacement | 21 / 21 |
| 4 | FRF of a **constraint or contact force** | 21 / 21 |
| 5 | A **static** question (see below) | 20 / 21 |

The input of points 3 and 4:

| Input | Tests |
| --- | --- |
| **Imposed constraint displacement** $`y_0 e^{i\Omega t}`$ (at a hinge, a cart, or the end of a spring–damper) | 9 |
| Force (horizontal, vertical or inclined) | 8 |
| Torque | 4 |

The output of point 4:

| Constraint force | Tests |
| --- | --- |
| **Normal and tangential contact force of a disk rolling without sliding** | 10 |
| Reaction of a cart | 5 |
| Reaction of a hinge (horizontal and/or vertical) | 4 |
| Force and moment of a slider | 2 |

Point 5:

| Static question | Tests |
| --- | --- |
| **Spring preloads** for a new equilibrium (new mass, new angle, or another preload kept fixed) | 13 |
| **Loss of contact / unilateral constraint**: maximum amplitude of the input before the contact force changes sign | 6 |
| Static constraint forces; feasibility of a given preload | 2 |

A disk **rolling without sliding** (on a bar, an inclined plane, a circular guide or another disk) appears in
about 12 of the 21 systems.

### Problem 2: the same 3 points every time

| Point | Request | How often |
| --- | --- | --- |
| 1 | **Boundary conditions** and the square matrix **[H]** of the homogeneous system (on paper) | 18 / 18 |
| 2 | Natural frequencies in 0–100/200/300 Hz (zeros of det[H]) and mode shapes | 18 / 18 |
| 3 | Bode diagram (log scale) of an FRF by **mode superposition**, $`h = 0.01`$–$`0.02`$ for all modes, unit force at L/2 or at the centre, co-located or not | 18 / 18 |

What the beams contain (18 figures):

| Feature | Tests | Consequence |
| --- | --- | --- |
| **Two spans** (L + L) | 16 | two domains, **[H] is 8×8**, continuity conditions in the middle |
| **Translational spring** to the ground (at an end or in the middle) | 15 | shear condition $`EI\,w''' = \pm k\,w`$ |
| Clamped end | 12 | $`w = 0`$, $`w' = 0`$ |
| **Rigid body M, J** at an end (or in the middle) | 7 | shear and moment conditions with $`-\omega^2 M w`$ and $`-\omega^2 J w'`$ |
| Intermediate pin support | 6 | $`w = 0`$ on both sides, continuity of $`w'`$ and $`w''`$ |
| **Internal hinge** (often on a spring) | 4 | moment $`= 0`$ on both sides, rotation free |
| Massless lever, sliding sleeve, rotational spring $`k_t`$ | 1 each | special conditions |

## 2. Which lectures to know, in order of priority

### Priority 1: needed in every exam

| Lecture | Why | Exam points |
| --- | --- | --- |
| **L01** Lumped systems | kinematics of points and rolling disks, $`T`$, $`V`$ (springs **with preload** + gravity), $`D`$, $`\delta W`$, Lagrange, **linearisation**, matrix form with Jacobians | P1.1 (on paper), P1.5 (statics: preloads come from $`\partial V/\partial q = 0`$) |
| **L02** Solution of the equations | eigenproblem of $`[M]^{-1}[K]`$, FRF $`(-\Omega^2[M] + i\Omega[C] + [K])^{-1}`$, outputs through the kinematic relations | P1.2, P1.3, P1.4 |
| **L07** Bending vibration | general solution $`A\cos\gamma x + B\sin\gamma x + C\cosh\gamma x + D\sinh\gamma x`$, $`\gamma^4 = \omega^2 m/EI`$, boundary conditions, **multi-domain** beams, [H], det = 0, mode shapes | P2.1, P2.2 |
| **L09** Mode superposition for beams | modal mass (beam + lumped M, J), modal force $`\varphi_k(x_F)`$, modal FRF with $`h_k`$ | P2.3 |
| **L05** Distributed-parameter systems | the beam equation and the **sign conventions** for shear and moment: you need them to write spring and mass conditions with the right sign | P2.1 |

### Priority 2: needed to understand, rarely asked directly

| Lecture | Why |
| --- | --- |
| **L03** Mode superposition (lumped) | the same idea as L09 in a simpler setting; modal mass and normalisation |
| **L06** Axial vibration | the same method as L07 with a 2×2 [H] per domain: a quick warm-up |

### Priority 3: not in the written exam (oral only)

L04 (identification), L08 (torsion), L10–L11 (finite elements: they are the **coursework**), L12 (rigid body in
3D), L13–L14 (stability).

### Not in the lecture notes: taught in the exercise sessions

These are asked in **every** Problem 1, but the lectures (and so chapters L01–L14) barely cover them:

1. **Imposed constraint displacement** as input: the moving end of a spring–damper gives a force
   $`(k + i\Omega c)\,y_0`$ on the free coordinates (simplified approach), or the constraint coordinate is kept as
   an extra coordinate and the matrices are partitioned (general approach).
2. **Constraint and contact forces in the frequency domain**: dynamic equilibrium (D'Alembert) of the body that
   carries the constraint, using the FRF of the free coordinates.
3. **Loss of contact**: total normal force = static + dynamic; with unit input the maximum amplitude is
   $`y_{0,max} = N_{static}/\max\lvert N_{dyn}/y_0\rvert`$.
4. **Static preloads**: static equilibrium of the system, written with the given geometry.
5. **MATLAB workflow**: Problem 1 script (Jacobians → [M], [C], [K] → `eig` → FRF loop → outputs) and Problem 2
   script (a function `H(gammaL)` + the course script that scans det[H], finds the modes and builds the FRF).

## 3. Training lectures: what each one trains

File names are those of the course archive (`Training_lectures`).

| File | Content | Trains |
| --- | --- | --- |
| Ex1 | Topics, rigid bodies, kinetic energy (König), springs | L01 basics |
| Ex2 | 1-dof bar: equation of motion, linearised equation | P1.1 |
| Ex3-4a | N-dof systems (C-shaped body, disk, wrapped string) | P1.1–2 |
| Ex4b | **Imposed constraint motion**, reaction force at the constraint | P1.3–4 |
| Ex5a | Imposed displacement at the end of a spring–damper (**simplified approach**) | P1.3 |
| Ex5b | Exercise sessions 6–7: matrices with Jacobians, the **MATLAB script explained line by line** (`eig`, FRF loop, plots), constraint force by dynamic equilibrium | P1.1–4 |
| Ex5_alternative_approach | Session 8: constraint displacement as an **extra coordinate** (general approach, partitioned matrices) | P1.3–4 |
| Ex6 | Exam-type exercise (disk rolling on a bar, loss of contact) | all of P1 |
| Ex7 | Exam-type exercise (disk on a circular guide, preloads) | all of P1 |
| Ex8 | Exam-type exercise (L-shaped body, time history) | all of P1 |
| Ex9 | Preparation for the in-course test (superposition approach for the stiffness) | all of P1 |
| Ex_additional | Past test (disk on a circular guide, contact forces) | all of P1 |
| Ex10 | EX.13: flexural vibration of beams, general solution, boundary conditions | P2.1 |
| Ex11 | EX.14: **multiple domains** (beam on three supports) | P2.1 |
| Ex12 | EX.15: **numerical lab**: det[H] scan in MATLAB | P2.2 |
| Ex13 | EX.16: cantilever with an end rigid body M, J; FRF | P2.1–3 |
| Ex14 | EX.17: two domains with a spring k and a rotational spring $`k_t`$, $`h = 0.02`$ | P2.1–3 |

## 4. How to practise

1. **Problem 2 first.** It is fully mechanical: same procedure every time, and the beams repeat a small set of
   features (springs, M–J bodies, internal hinges, two spans). Make a **boundary-condition table** (clamped,
   pinned, free, spring, rotational spring, M–J body, internal hinge, intermediate support, sliding sleeve) and
   write [H] for 4–5 past beams by hand.
2. **Problem 1: drill the 5 points** on the exam-type training exercises (Ex6, Ex7, Ex8, Ex_additional), then on
   past tests from the oldest to the newest. Points 4 and 5 make the difference: practise contact forces and
   loss of contact on the rolling-disk systems (12 of 21).
3. **Use the MATLAB templates** in `exam_templates/` (one per problem, tested against the official solutions) and
   reuse them: in the exam there is no time to start from an empty script. The method behind every line is in the
   chapters **E1** (Problem 1) and **E2** (Problem 2).
4. Last week: full tests under time, the most recent ones (2025–2026).
