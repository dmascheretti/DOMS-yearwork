# Tower FE model: what has been done, how it was computed, and the plan

This folder holds the finite element model of the transmission line tower (year work 2026/2027).
This file explains **every number in the model**: geometry, mesh, damping. It also records **what has been
done so far** and gives a **step-by-step plan for the 7 points of the assignment**.

Contents:

1. [The assignment in short](#1-the-assignment-in-short)
2. [What has been done so far](#2-what-has-been-done-so-far)
3. [Geometry: how every coordinate was found](#3-geometry-how-every-coordinate-was-found)
4. [Mesh: maximum element length](#4-mesh-maximum-element-length)
5. [Nodes, elements, key nodes, mass](#5-nodes-elements-key-nodes-mass)
6. [The `.inp` file](#6-the-inp-file)
7. [Preview of the natural frequencies (Python)](#7-preview-of-the-natural-frequencies-python) and [dmb_fem2 results](#71-dmb_fem2-results-point-2-confirmed)
8. [Damping: Rayleigh coefficients α, β](#8-damping-rayleigh-coefficients-α-β)
9. [Files and how to regenerate them](#9-files-and-how-to-regenerate-them)
10. [Plan for points 1–7](#10-plan-for-points-17)
11. [Checklist for the oral exam](#11-checklist-for-the-oral-exam)

---

## 1. The assignment in short

A high-voltage line tower, symmetric about its vertical axis, is studied in its plane (2D beams: 3 dof per
node, $`x`$, $`y`$, $`\theta`$). The feet O1 and O2 are clamped. A and D are the tips of the cross-arms,
where the conductors hang; the insulators and conductors are not modelled. The tower is studied about its
static equilibrium position, so gravity does not enter the dynamic equations.

| Data | Symbol | Value |
| --- | --- | --- |
| Width at the base (O1–O2) | L1 | 14 m |
| Width at the top (between the two peaks) | L2 | 7.5 m |
| Distance between the insulators (D–A) | L3 | 24 m |
| Distance of A from the cross-arm post | L4 | 4 m |
| Heights | H1, H2, H3 | 6 m, 12 m, 3 m |
| Red beams (IPE300) | m, EA, EI | 42.0 kg/m, 1.11·10⁹ N, 1.72·10⁷ N m² |
| Green beams (IPE140) | m, EA, EI | 12.8 kg/m, 3.38·10⁸ N, 1.11·10⁶ N m² |
| Blue beams | m, EA, EI | 22.2 kg/m, 5.87·10⁸ N, 4.00·10⁶ N m² |
| Damping ratios of modes 1, 2, 3 | h1, h2, h3 | 0.003, 0.005, 0.006 |
| Conductor-failure pulse | Δt, Fmax | 0.3 s, 40 000 N |

Damping must be proportional, $`[C] = \alpha[M] + \beta[K]`$, with $`\alpha`$ and $`\beta`$ chosen from h1, h2, h3.

The seven points:

1. FE model valid in 0–16 Hz, safety coefficient 1.5.
2. Natural frequencies and mode shapes in 0–16 Hz.
3. Bode diagrams (linear scales, 0–16 Hz, step 0.01 Hz):
   a) vertical displacement of A / vertical force at A;
   b) vertical displacement of D / vertical force at A;
   c) vertical **acceleration** of A / vertical force at A;
   d) horizontal displacement of A / horizontal force at A;
   e) horizontal displacement of B / horizontal force at A.
4. Same kind of Bode diagrams for constraint forces:
   f) vertical reaction at O1 / vertical force at A;
   g) horizontal reaction at O2 / vertical force at A.
5. FRFs a), b), e) recomputed with a modal model of the **first two modes**, superimposed on those of point 3
   (different colours).
6. Response to a conductor failure: vertical force at A, half a sine period long (Δt = 0.3 s, peak 40 kN),
   then zero. Try several time-history lengths T = 1–6 s.
7. Change the structure so that the **maximum of FRF c)** drops by **at least 25 %**, with the total mass
   increasing by **at most 5 %**. Not allowed:
   - moving A;
   - changing the material (steel only);
   - new constraints, except at the height of O1/O2 and within ±5 m of them;
   - non-physical sections: use rectangular, circular, hollow circular, IPE, HE… only.

Bring printed to the oral: all the plots, the `.inp` file (and the modified one), all the `.m` scripts.

---

## 2. What has been done so far

| Step | What | Result |
| --- | --- | --- |
| 1 | Read the assignment, took all data (table above) | — |
| 2 | Rebuilt the geometry from the figure and the dimensions (section 3) | all key points in closed form |
| 3 | Checked the geometry by **measuring the assignment figure** (rendered at 400 dpi, red/blue pixels located row by row) | legs are straight lines from the base to the peaks (section 3.8) |
| 4 | Computed the maximum element length for each section (section 4) | red 6.47 m, green 4.39 m, blue 5.27 m |
| 5 | Wrote `build_tower.py`: it places the key points, splits every member into elements shorter than $`L_{max}`$, and writes `tower.inp` in the dmb_fem2 format (cards from the user manual) | 41 nodes, 64 beams |
| 6 | Same script: a small FE model in Python (same element matrices as lesson L10) to preview the frequencies **before** using dmb_fem2 | 5 modes below 16 Hz |
| 7 | Fitted the Rayleigh coefficients on the first three preview frequencies by least squares (section 8) | α = 4.370·10⁻² s⁻¹, β = 1.287·10⁻⁴ s |
| 8 | Plotted the mesh with node numbers (`plot_mesh.py` → `tower_mesh.png`) | used to choose nodes in the dmb_fem2 menus |
| 9 | Loaded `tower.inp` in dmb_fem2 (point 1): model summary, undeformed structure, static analysis under own weight | 41 nodes, 117 free dof, 64 beams, mass 8465.9563 kg (exact); static displacements within about 1 % of the Python model |
| 10 | dmb_fem2 natural frequencies and modes (point 2, section 7.1) | 6.025, 11.466, 14.341, 15.387, 15.577 Hz, identical to the preview; α, β unchanged |

| 11 | FRFs a)–e) in dmb_fem2 (point 3) | checked against the Python model (section 10, point 3) |
| 12 | Exported `tower_mkr.mat` (`whos`: M, K, R 123×123 and idb 41×3). Wrote the MATLAB scripts for points 4–6 (`scripts/`) and ran them in Octave on the same matrices rebuilt from the Python model | all checks pass; expected results in section 10 |
| 13 | Ran `point4.m` in MATLAB (point 4) | f), g) identical to the expected results |

**Not done yet:** run the scripts of points 5–6 in MATLAB and save the plots; point 7 (plan in section 10).
Point 4 is done (section 10, point 4).

**Correction made while writing this file.** The first draft had the legs reaching the top width
L2/2 = 3.75 m already at 36 m, plus a vertical **blue** 3 m member up to each peak (39 nodes, f1 = 6.16 Hz).
Measuring the figure showed that each leg is **one straight red line** from O1/O2 to the peak. L2 is the width
**between the peaks**, so the leg half-width at 36 m is 4.0 m, not 3.75 m. The script and `tower.inp` have been
corrected (section 3.8). All numbers below are for the corrected model.

---

## 3. Geometry: how every coordinate was found

**Reference frame:** origin on the tower axis at ground level, $`x`$ to the right (towards A), $`y`$ upwards.
Units m, kg, N, s. The tower is symmetric, so only the right half is derived; the left half has $`x \to -x`$.

### 3.1 Heights

Reading the figure from the ground up:

- red horizontals at $`y = H_2 = 12`$ (point C on the axis), $`2H_2 = 24`$ (point B) and $`3H_2 = 36`$ m;
- A and D at $`2H_2 + H_1 = 30`$ m (H1 = 6 m above B);
- peaks at $`3H_2 + H_3 = 39`$ m;
- the green horizontals of the bottom bay are at $`H_1 = 6`$ m;
- the green "diamonds" touch the legs at $`H_2 + H_1 = 18`$ m and $`2H_2 + H_1 = 30`$ m.

So the leg joints are at $`y = 0, 6, 12, 18, 24, 30, 36, 39`$ m.

### 3.2 Legs

Each leg is a straight line from the foot $`(L_1/2,\ 0) = (7,\ 0)`$ to the peak $`(L_2/2,\ 39) = (3.75,\ 39)`$:

```math
x_{leg}(y) = \frac{L_1}{2} - \left(\frac{L_1}{2} - \frac{L_2}{2}\right)\frac{y}{3H_2 + H_3} = 7 - \frac{3.25}{39}\,y = 7 - \frac{y}{12}\quad[\text{m}]
```

| y [m] | 0 | 6 | 12 | 18 | 24 | 30 | 36 | 39 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $`x_{leg}`$ [m] | 7.00 | 6.50 | 6.00 | 5.50 | 5.00 | 4.50 | 4.00 | 3.75 |

Length of one 6 m leg segment: $`\sqrt{6^2 + 0.5^2} = 6.021`$ m; last segment (36→39 m):
$`\sqrt{3^2 + 0.25^2} = 3.010`$ m.

### 3.3 Bottom bay (0–12 m)

In the figure, a red member goes from each foot to C = (0, 12) and is joined at mid-height by the green
horizontal. The **inner point** at $`y = 6`$ lies on the line O2 → C:

```math
x(y) = 7\left(1 - \frac{y}{12}\right)\ \Rightarrow\ x(6) = 3.5\ \text{m}\qquad \text{inner point} = (3.5,\ 6)
```

| Member | From → to | Length |
| --- | --- | --- |
| red, foot → inner point | (7, 0) → (3.5, 6) | $`\sqrt{3.5^2 + 6^2} = 6.946`$ m |
| red, inner point → C | (3.5, 6) → (0, 12) | 6.946 m |
| green horizontal | (6.5, 6) → (3.5, 6) | 3.000 m |
| red diagonal, leg at 12 m → inner point | (6, 12) → (3.5, 6) | $`\sqrt{2.5^2 + 6^2} = 6.500`$ m |

### 3.4 Diamonds and horizontals (12–36 m)

| Member | From → to | Length |
| --- | --- | --- |
| green, C → leg at 18 m | (0, 12) → (5.5, 18) | $`\sqrt{5.5^2 + 6^2} = 8.139`$ m |
| green, leg at 18 m → B | (5.5, 18) → (0, 24) | 8.139 m |
| green, B → leg at 30 m | (0, 24) → (4.5, 30) | $`\sqrt{4.5^2 + 6^2} = 7.500`$ m |
| green, leg at 30 m → top centre | (4.5, 30) → (0, 36) | 7.500 m |
| red horizontal at 12 m (half) | (0, 12) → (6, 12) | 6.000 m |
| red horizontal at 24 m (half) | (0, 24) → (5, 24) | 5.000 m |
| red horizontal at 36 m (half) | (0, 36) → (4, 36) | 4.000 m |

### 3.5 Cross-arm (blue)

- **A** $`= (L_3/2,\ 30) = (12,\ 30)`$; D = (−12, 30).
- **Lower chord:** horizontal at $`y = 30`$ from the leg (4.5, 30) to A.
- **Post:** vertical, at distance L4 = 4 m from A, i.e. at $`x = 12 - 4 = 8`$ m. Its foot is (8, 30).
- **Upper chord:** straight line from A (12, 30) to the leg joint at 36 m, (4, 36). Slope
  $`6/8 = 3/4`$. The **top of the post** is where this line crosses $`x = 8`$:

```math
y_{post} = 30 + \frac{3}{4}\,(12 - 8) = 33\ \text{m}\qquad \text{post top} = (8,\ 33)
```

- **Diagonal:** from the post top to the lower-chord/leg joint (4.5, 30). The figure shows this diagonal; the
  measurement in section 3.8 confirms it.

| Member | From → to | Length |
| --- | --- | --- |
| lower chord, inner part | (4.5, 30) → (8, 30) | 3.500 m |
| lower chord, outer part | (8, 30) → (12, 30) | 4.000 m |
| upper chord, outer part | (12, 30) → (8, 33) | $`\sqrt{4^2 + 3^2} = 5.000`$ m |
| upper chord, inner part | (8, 33) → (4, 36) | 5.000 m |
| post | (8, 30) → (8, 33) | 3.000 m |
| diagonal | (8, 33) → (4.5, 30) | $`\sqrt{3.5^2 + 3^2} = 4.610`$ m |

### 3.6 Peaks (earth-wire supports)

- red: last leg segment (4, 36) → (3.75, 39), 3.010 m (it is the continuation of the leg);
- blue: peak → top centre, (3.75, 39) → (0, 36), $`\sqrt{3.75^2 + 3^2} = 4.802`$ m.

### 3.7 Colour (section) of each member

| Colour / section | Members |
| --- | --- |
| Red (IPE300) | legs (base → peak), foot → inner point → C, leg(12 m) → inner point, the three horizontals at 12, 24, 36 m |
| Green (IPE140) | short horizontals at 6 m, the two diamonds (C–18 m–B and B–30 m–top) |
| Blue | cross-arms (chords, post, diagonal), peak → top centre |

From the data table: $`E = EA/A`$ with the IPE areas gives $`E \approx 2.06\cdot10^{11}`$ Pa, and
$`m/A \approx 7800`$ kg/m³. These two values reproduce all three sections, and the blue one is an **IPE200**
(A = 28.5 cm², I = 1943 cm⁴). The given EI is about the **strong axis** of the IPE.
Use the same E and ρ for any new section in point 7.

### 3.8 Check against the figure (and the correction)

To avoid guessing, page 1 of the assignment was rendered at 400 dpi. The red and blue lines were then located
pixel by pixel:

- the three red horizontals are 449.5 px apart → **37.48 px/m**, ground at row 2100;
- a straight line fitted to each leg between 12 m and 36 m gives $`x = \pm 7.0`$ m at the ground and
  $`x = \pm 3.75`$ m at 39 m. The red pixels between 36 m and 39 m lie on the same line (within 0.01 m).
  The red leg therefore runs straight up to the peak, and **L2 is the width between the peaks**;
- the blue upper chord passes through (4.32, 35.76), (5.75, 34.69), (7.17, 33.62), (8.59, 32.56),
  (10.01, 31.49), (11.44, 30.42): exactly the line $`x = 12 - \tfrac{4}{3}(y - 30)`$ from A to (4, 36);
- the blue post is at $`x = \pm 8.02`$ m (L4 = 4 m from A);
- the blue diagonal passes through (7.47, 32.56), (6.24, 31.49), (5.00, 30.42): the line from (8, 33) to (4.5, 30).

With the corrected geometry, all coordinates become round numbers ($`x_{leg} = 7 - y/12`$, post top at 33 m,
upper chord made of two 5 m pieces). This is a strong sign that it is the intended geometry.

---

## 4. Mesh: maximum element length

**Idea (lesson L10).** A beam element uses the *static* deflection shapes (cubic polynomials) as shape
functions. This is accurate only if the element behaves **quasi-statically**, i.e. if its own first natural
frequency is well above the highest frequency of interest. Take the element as a pinned–pinned beam (the lower,
conservative case: real ends are between pinned and clamped). Its first frequency is

```math
\omega_1^{el} = \left(\frac{\pi}{L}\right)^2\sqrt{\frac{EI}{m}}\ \ \ge\ \ \Omega_{max} = 1.5\cdot 2\pi\cdot 16 = 150.80\ \text{rad/s}\ \ (24\ \text{Hz})
```

```math
\Rightarrow\quad L_{max} = \sqrt{\frac{\pi^2}{\Omega_{max}}\sqrt{\frac{EI}{m}}}
```

| Section | $`EI/m`$ [m⁴/s²] | $`\sqrt{EI/m}`$ [m²/s] | $`\frac{\pi^2}{\Omega_{max}}\sqrt{EI/m}`$ [m²] | $`L_{max}`$ [m] |
| --- | --- | --- | --- | --- |
| Red (IPE300) | 4.095·10⁵ | 639.9 | 41.88 | **6.47** |
| Green (IPE140) | 8.672·10⁴ | 294.5 | 19.27 | **4.39** |
| Blue (IPE200) | 1.802·10⁵ | 424.5 | 27.78 | **5.27** |

Check: an element of length exactly $`L_{max}`$ has its first frequency at 24 Hz = 1.5 × 16 Hz for all three
sections.

**Forward check (professor's sheet "Computation of the maximum frequency of analysis for a FEM model").** The
sheet also works the other way round: from the **longest element actually used** for each beam type $`j`$,

```math
\Omega_{1min,j} = \left(\frac{\pi}{L_{max,j}}\right)^2\sqrt{\frac{EJ_j}{m_j}},\qquad f_{max} = \frac{\min_j \Omega_{1min,j}}{2\pi c}
```

| Section | Longest element [m] | $`f_1`$ of that element [Hz] | $`f_1/1.5`$ [Hz] |
| --- | --- | --- | --- |
| Red | 6.021 (leg segments) | 27.73 | 18.49 |
| Green | 4.070 (diagonals C → leg at 18 m → B) | 27.93 | 18.62 |
| Blue | 5.000 (top chords of the cross-arms, A → (8, 33) → (4, 36)) | 26.67 | **17.78** |

So this mesh is valid up to $`f_{max} = 17.8`$ Hz (the blue elements govern), above the 16 Hz required.
`build_tower.py` prints this value. Use the right words in the oral:

- **16 Hz** is the range required by the assignment, and the value the mesh was designed for;
- **17.8 Hz** is the validity of the mesh actually built (the elements are shorter than $`L_{max}`$);
- **24 Hz** $`= 1.5 \times 16`$ Hz is only the lowest first frequency allowed for a single element. The model is
  **not** valid up to 24 Hz.

The sheet writes $`EJ`$ (here $`EI`$) and calls the safety coefficient $`c`$, with $`1.5 \le c \le 3`$. The
assignment fixes $`c = 1.5`$, the least conservative value allowed. (The dmb_fem2 manual's own example uses
$`c = 2`$.)

The axial vibration of an element does not limit the length. Its first frequency is
$`\frac{\pi}{L}\sqrt{EA/m}`$, e.g. red with $`L = 6.47`$ m gives $`\approx 2500`$ rad/s, far above 150.8 rad/s.

**Subdivision.** Each member of length $`L`$ is split into $`n = \lceil L/L_{max}\rceil`$ equal elements
(right half; the left half is the same):

| Member | Section | L [m] | $`L_{max}`$ [m] | n | element [m] |
| --- | --- | --- | --- | --- | --- |
| leg segments (×6) | R | 6.021 | 6.47 | 1 | 6.021 |
| leg 36→39 m | R | 3.010 | 6.47 | 1 | 3.010 |
| foot → inner point | R | 6.946 | 6.47 | **2** | 3.473 |
| inner point → C | R | 6.946 | 6.47 | **2** | 3.473 |
| leg(12 m) → inner point | R | 6.500 | 6.47 | **2** | 3.250 |
| green horizontal 6 m | G | 3.000 | 4.39 | 1 | 3.000 |
| C → leg(18 m), leg(18 m) → B | G | 8.139 | 4.39 | **2** | 4.070 |
| B → leg(30 m), leg(30 m) → top | G | 7.500 | 4.39 | **2** | 3.750 |
| horizontals (half) at 12, 24, 36 m | R | 6.0 / 5.0 / 4.0 | 6.47 | 1 | — |
| cross-arm members | B | 3.0–5.0 | 5.27 | 1 | — |
| peak → top centre | B | 4.802 | 5.27 | 1 | 4.802 |

Note the red diagonal: 6.500 m is just above 6.47 m, so it is split in two. In the first draft it was
6.468 m and stayed one element.

The key points (joints) are always nodes. The extra nodes are the midpoints of the split members.

---

## 5. Nodes, elements, key nodes, mass

- **41 nodes, 64 beam elements, 123 dof** (41 × 3), of which **6 constrained** (O1, O2 clamped: x, y, θ) and
  **117 free**.
- Node numbering (see `tower_mesh.png`): first the clamped feet, then the key points, then the midpoints.

| Point | Node | Coordinates [m] | Used for |
| --- | --- | --- | --- |
| O1 | **1** | (−7, 0) | clamp; reaction f) (vertical) |
| O2 | **2** | (7, 0) | clamp; reaction g) (horizontal) |
| D | **10** | (−12, 30) | output b) |
| A | **21** | (12, 30) | force in a)–g); outputs a), c), d) |
| C | **25** | (0, 12) | — |
| B | **26** | (0, 24) | output e) |
| top centre | 27 | (0, 36) | — |

dof directions in dmb_fem2: **1 = x (horizontal), 2 = y (vertical), 3 = θ**.

**Mass** (sum of m·L over all members):

| Section | Total length [m] | Mass [kg] |
| --- | --- | --- |
| Red | 149.06 | 6260.3 |
| Green | 68.56 | 877.5 |
| Blue | 59.82 | 1328.1 |
| **Total** | 277.44 | **8466.0** |

For point 7: maximum allowed mass $`1.05 \times 8466 = 8889`$ kg, i.e. **at most +423 kg**.

---

## 6. The `.inp` file

`tower.inp` follows the dmb_fem2 user manual (one card per block, `!` lines are comments). Annotated excerpt
(the column headings are added here, they are not in the file):

```text
*NODES                    node  bc_x bc_y bc_θ    x [m]    y [m]       (bc: 1 = constrained, 0 = free)
   1   1 1 1      -7.0000     0.0000
   ...
*ENDNODES
*BEAMS                    beam  node1 node2   m [kg/m]   EA [N]   EI [N m²]
   1     1    3     42.0  1.110e+09  1.720e+07
   ...
*ENDBEAMS
*DAMPING                  α [1/s]   β [s]
4.369881e-02 1.287261e-04
```

No `*MASSES` or `*SPRINGS` cards: insulators and conductors are not modelled.

---

## 7. Preview of the natural frequencies (Python)

`build_tower.py` also builds the FE model by hand, with the same theory as lesson L10. dmb_fem2 should give
(almost) the same numbers, so this is a check for later (confirmed in section 7.1).

- element stiffness matrix in local axes: axial $`\frac{EA}{L}`$ times the 2×2 matrix [1, −1; −1, 1], and bending
  $`\frac{EI}{L^3}[12,\ 6L,\ 4L^2 \dots]`$ (Euler–Bernoulli);
- consistent mass matrix: axial $`\frac{mL}{6}[2,\ 1]`$, bending $`\frac{mL}{420}[156,\ 22L,\ 4L^2 \dots]`$;
- rotation to global axes with $`[\Lambda]`$ (cosines of the element direction), then assembly;
- the dofs of O1 and O2 are removed (partition FF), then the generalised eigenproblem
  $`[K_{FF}]\underline{\phi} = \omega^2[M_{FF}]\underline{\phi}`$ is solved.

Preview results (corrected model):

| Mode | f [Hz] | Shape (from the components at A, D, B) |
| --- | --- | --- |
| 1 | 6.025 | antisymmetric: lateral sway; A and D move horizontally together, $`A_y = -D_y`$ (rocking of the cross-arms) |
| 2 | 11.466 | symmetric: A and D move **down together** ($`A_y = D_y`$), B moves vertically (vertical mode of the cross-arms) |
| 3 | 14.341 | antisymmetric: large opposite vertical motion of A and D, B moves horizontally |
| 4 | 15.387 | antisymmetric, very small motion of A, D, B (local mode of internal members) |
| 5 | 15.577 | symmetric, very small motion of A, D, B (local mode) |
| 6 | 16.042 | just above 16 Hz → **outside** the range of point 2 |

**5 modes in 0–16 Hz.** Mode 6 is very close to 16 Hz. If dmb_fem2 puts it slightly below, include it.

**Which mode will dominate FRF c).** Near a resonance, with mass-normalised modes ($`\underline{\phi}_i^T[M]\underline{\phi}_i = 1`$):

```math
H_{AA}(\Omega) \approx \frac{\phi_{A,i}^2}{\omega_i^2 - \Omega^2 + 2\,\mathrm{i}\,h_i\,\omega_i\,\Omega}
\quad\Rightarrow\quad
\left\lvert \Omega^2 H_{AA}\right\rvert_{\Omega=\omega_i} \approx \frac{\phi_{A,i}^2}{2h_i}
```

The peak of the **accelerance** does not depend on the stiffness, only on how much A moves in the mass-normalised
mode and on the damping. Preview: mode 1 $`\approx 0.009`$, mode 2 $`\approx 0.083`$, mode 3 $`\approx 0.023`$
(m/s²)/N. So **mode 2 (≈ 11.5 Hz) is expected to give the maximum of FRF c)**. This is the mode to attack in
point 7; confirm it in dmb_fem2.

### 7.1 dmb_fem2 results (point 2): confirmed

**Frequency domain analysis → Natural frequencies and modes.** The full output (modes 1–6, all nodes) is in
`results/dmb_fem2_modes_1-6.txt`.

| Mode | dmb_fem2 f [Hz] | Preview f [Hz] | Type | Shape (unit-length mode, A = 21, D = 10, B = 26) |
| --- | --- | --- | --- | --- |
| 1 | 6.0252 | 6.025 | antisymmetric, global | **first sway**: the whole tower leans sideways; the horizontal motion grows with height (B 0.134, peaks 0.269). The cross-arm rocks: A and D move vertically in opposite directions (±0.0998). B does not move vertically. |
| 2 | 11.4660 | 11.466 | symmetric, global | **vertical mode of the cross-arms**: A and D move vertically together (0.343, the largest motion of the mode), B too (0.176). The legs at 30 m open and close (±0.225). B does not move horizontally. |
| 3 | 14.3410 | 14.341 | antisymmetric, global + local | **second sway**: the lower part (up to 24 m) moves sideways **opposite** to the peaks (−0.075 vs +0.080); A and D ±0.146. Strongly coupled with the bending of the green diagonals of the middle diamond (nodes 32, 39: 0.58). |
| 4 | 15.3875 | 15.387 | antisymmetric, **local** | the green diagonals 25–5 and 25–16 bend (mid-nodes 31, 38: 0.61); A and D move only 0.010 |
| 5 | 15.5767 | 15.577 | symmetric, **local** | all four green diagonals of the middle diamond bend (nodes 31, 32, 38, 39: about 0.50); A and D move only 0.013 |
| 6 | 16.0424 | 16.042 | symmetric, local | **above 16 Hz → excluded** |

**5 modes in 0–16 Hz**, as expected.

**Mode-shape figures (dmb_fem2).** Dashed: undeformed structure. Solid: mode shape, with an arbitrary scale
chosen by dmb_fem2 from the largest displacement. The curved lines inside the elements are the beam shape functions
(the real bending of each element between its nodes). In modes 4–6 the largest motion is in the green diagonals,
so the rest of the tower looks undeformed.

| | |
| --- | --- |
| ![Mode 1, 6.03 Hz](results/point2_mode1_6.03Hz.png) | ![Mode 2, 11.47 Hz](results/point2_mode2_11.47Hz.png) |
| Mode 1, 6.025 Hz: first sway | Mode 2, 11.466 Hz: vertical mode of the cross-arms |
| ![Mode 3, 14.34 Hz](results/point2_mode3_14.34Hz.png) | ![Mode 4, 15.39 Hz](results/point2_mode4_15.39Hz.png) |
| Mode 3, 14.341 Hz: second sway + diagonals | Mode 4, 15.387 Hz: local, antisymmetric |
| ![Mode 5, 15.58 Hz](results/point2_mode5_15.58Hz.png) | ![Mode 6, 16.04 Hz](results/point2_mode6_16.04Hz_excluded.png) |
| Mode 5, 15.577 Hz: local, symmetric | Mode 6, 16.042 Hz: local, **outside 0–16 Hz** |

Checks:

- **Same model as the preview.** The frequencies agree within $`5\cdot10^{-6}`$ Hz and every nodal value within
  $`5\cdot10^{-8}`$ (the rounding of the printed digits). Some modes come out with the opposite overall sign, which
  does not matter: a mode shape is defined up to a constant.
- **Symmetry.** In symmetric modes the mirror nodes (3 and 14, 10 and 21, …) have opposite $`x`$ and equal
  $`y`$; in antisymmetric modes equal $`x`$ and opposite $`y`$. The axis nodes 25, 26, 27 have $`x \approx 0`$
  (symmetric modes) or $`y \approx 0`$ (antisymmetric modes): values like $`10^{-15}`$ are numerical zeros.
- **α, β unchanged.** Refitting with the dmb_fem2 values of f1, f2, f3 gives again
  $`\alpha = 4.370\cdot10^{-2}`$ s⁻¹, $`\beta = 1.287\cdot10^{-4}`$ s, so the `*DAMPING` line stays as it is.

**How dmb_fem2 scales the modes (important for point 5).** Each mode has **unit length**: the squares of its
117 free-dof values add up to 1. The modes are **not** mass-normalised, so the modal masses are not 1:

| Mode | 1 | 2 | 3 | 4 | 5 | 6 |
| --- | --- | --- | --- | --- | --- | --- |
| $`m_i = \underline{\phi}_i^T[M_{FF}]\underline{\phi}_i`$ [kg] | 184.2 | 142.5 | 78.4 | 40.6 | 40.3 | 38.8 |

In MATLAB always compute $`m_i`$, $`c_i`$, $`k_i`$ from the modes you actually use, whatever their scaling; then
the modal formulas of point 5 are correct. With these modes the peak of FRF c) is
$`\left\lvert \Omega^2 H_{AA}\right\rvert \approx \phi_{A,i}^2/(2h_i m_i)`$, giving the same values as above:
mode 1 0.0090, mode 2 **0.0834**, mode 3 0.0225, mode 4 0.0002, mode 5 0.0003 (m/s²)/N.

**Modes 4 and 5 will be almost invisible in the FRFs of point 3.** A moves very little in them, so their peaks
are about 300 times lower than the peak of mode 2. On linear Bode axes they are only small spikes or are not
visible at all. This is normal, not an error.

**Why there are local modes at 15–16 Hz (oral).** The green diagonals of the 12–24 m diamond are the longest
green members: $`L = \sqrt{5.5^2 + 6^2} = 8.14`$ m, each split into 2 elements of 4.07 m. One diagonal alone,
as a beam with $`m = 12.8`$ kg/m and $`EI = 1.11\cdot10^6`$ N m²:

```math
f_{pinned} = \frac{1}{2\pi}\left(\frac{\pi}{L}\right)^2\sqrt{\frac{EI}{m}} = 6.98\ \text{Hz},\qquad
f_{clamped} = \frac{1}{2\pi}\left(\frac{4.730}{L}\right)^2\sqrt{\frac{EI}{m}} = 15.83\ \text{Hz}
```

The diagonals are welded to the much stiffer red legs, so their ends are almost clamped, and their own bending
mode falls at about 15–16 Hz. There are four such diagonals, which gives four local modes: one coupled into
mode 3, then modes 4, 5 and 6. The mesh represents them well: with 2 elements, the clamped–clamped first
frequency of a diagonal is only about 1.6 % too high.

---

## 8. Damping: Rayleigh coefficients α, β

With $`[C] = \alpha[M] + \beta[K]`$ the modal damping matrix is diagonal, and for each mode

```math
h_i = \frac{\alpha}{2\omega_i} + \frac{\beta\,\omega_i}{2}
```

Three conditions (h1, h2, h3) and two unknowns: least squares (lesson L10). In matrix form
$`[A]\underline{X} = \underline{b}`$, with $`\underline{X} = (\alpha,\ \beta)^T`$ and $`\underline{b} = (h_1,\ h_2,\ h_3)^T`$:

```math
[A] = \begin{bmatrix} \frac{1}{2\omega_1} & \frac{\omega_1}{2} \\ \frac{1}{2\omega_2} & \frac{\omega_2}{2} \\ \frac{1}{2\omega_3} & \frac{\omega_3}{2} \end{bmatrix},\qquad
\underline{X} = \left([A]^T[A]\right)^{-1}[A]^T\underline{b}
```

Numbers (preview frequencies $`\omega_i = 2\pi f_i`$ = 37.857, 72.043, 90.107 rad/s):

```math
[A] = \begin{bmatrix} 0.013207 & 18.929 \\ 0.006940 & 36.021 \\ 0.005549 & 45.053 \end{bmatrix}
\quad\Rightarrow\quad \alpha = 4.370\cdot10^{-2}\ \text{s}^{-1},\qquad \beta = 1.287\cdot10^{-4}\ \text{s}
```

Check: the fitted law gives $`h_1 = 0.00301`$, $`h_2 = 0.00494`$, $`h_3 = 0.00604`$ (targets 0.003, 0.005, 0.006).
The other modes get $`h_4 = 0.00645`$, $`h_5 = 0.00652`$.

Useful remarks for the oral:

- the $`\alpha`$ (mass) term dominates at low frequency, the $`\beta`$ (stiffness) term at high frequency;
- minimum damping at $`\omega^* = \sqrt{\alpha/\beta} = 18.4`$ rad/s (2.9 Hz), $`h_{min} = \sqrt{\alpha\beta} = 0.0024`$;
- above 2.9 Hz, $`h`$ grows almost linearly with $`\omega`$. Raising a natural frequency therefore also raises its
  damping (useful in point 7).

**Checked in dmb_fem2:** α, β depend on the frequencies. The dmb_fem2 values of f1, f2, f3 are the same as the
preview (section 7.1), so α, β and the `*DAMPING` line do not change.

---

## 9. Files and how to regenerate them

| File | Content |
| --- | --- |
| `build_tower.py` | data, geometry, mesh, preview FE, Rayleigh fit; writes the `.inp` and the node/beam arrays |
| `tower.inp` | dmb_fem2 input file (to print for the oral) |
| `plot_mesh.py` | plots the mesh with node numbers |
| `tower_mesh.png` | the mesh plot (red/green/blue like the figure; A, B, C, D, O1, O2 marked) |
| `results/point1_model_summary.png` | dmb_fem2 screenshot of point 1: model summary (nodes, dof, elements, mass) |
| `results/point1_undeformed_structure.png` | dmb_fem2 screenshot of point 1: undeformed structure with node numbers |
| `results/dmb_fem2_modes_1-6.txt` | dmb_fem2 output of point 2: frequencies and nodal values of modes 1–6 |
| `results/point2_mode*.png` | dmb_fem2 screenshots of point 2: mode shapes 1–6 (mode 6 is above 16 Hz, kept for comparison) |
| `results/point3_FRF_*.png` | dmb_fem2 screenshots of point 3: FRFs a)–e) |
| `results/point4_FRF_f.png`, `point4_FRF_g.png` | MATLAB plots of point 4 (`scripts/point4.m`): FRFs f), g) of the reactions |
| `scripts/tower_load.m` | loads `tower_mkr.mat` (exported by dmb_fem2) and builds the partitions; used by the point scripts |
| `scripts/point4.m`, `point5.m`, `point6.m` | MATLAB scripts of points 4, 5, 6 (section 10); they save their figures in `results/` |
| `scripts/bode_lin.m`, `save_fig.m` | helpers: Bode diagram in linear scales, save a figure as PNG + PDF |
| `tower_nodes.npy`, `tower_beams.npy` | node coordinates and connectivity, used by `plot_mesh.py` (generated by `build_tower.py`, not committed) |

```bash
cd model && python3 build_tower.py tower.inp && python3 plot_mesh.py tower
```

Needs Python 3 with numpy, scipy, matplotlib. The script prints the node/beam count, the mass, $`L_{max}`$, the
key node numbers, the first frequencies, α, β and the damping check.

---

## 10. Plan for points 1–7

Suggested folders: MATLAB scripts in `scripts/`, plots in `results/` (PNG + PDF, linear axes, units on every
axis). Load the exported matrices **once** and reuse them in all scripts.

### Point 1: FE model (almost done)

1. Open `tower.inp` in dmb_fem2. Use the **Graphic** menu to show the undeformed structure with node numbers and
   compare it with `tower_mesh.png` (A = 21, D = 10, B = 26, O1 = 1, O2 = 2).
2. Run a **Static analysis** (own weight). The deformed shape must be smooth and small; a huge or crazy
   deformation means a missing connection (mechanism).
3. For the oral, be ready to explain: frame and data (section 1), geometry (section 3), $`L_{max}`$ criterion
   with the safety factor (section 4), number of elements (section 5).

### Point 2: natural frequencies and modes (done, section 7.1)

1. ✅ **Frequency domain analysis → Natural frequencies and modes.** dmb_fem2 computes all the modes and shows
   them one at a time: mode 1, 2, 3, … until the first one above 16 Hz (mode 6, 16.04 Hz). 5 modes kept.
2. ✅ Saved a figure of each mode shape (frequency in the title): `results/point2_mode*.png`.
3. ✅ Compared with the preview: identical (section 7.1).
4. ✅ f1, f2, f3 unchanged, so α, β and `*DAMPING` stay as they are.
5. Oral: explain why only the modes up to 16 Hz are kept. dmb_fem2 computes all 117 modes, and its manual says
   that the user must reject those outside the range the model was built for. Here that range is the 0–16 Hz
   required by the assignment (the elements actually used would allow up to 17.8 Hz, section 4; 24 Hz is
   **not** the validity of the mesh). Then describe each mode: first sway, vertical mode of the cross-arms,
   second sway, local modes of the green diagonals.

### Point 3: FRFs a)–e) (done)

**Option 1, dmb_fem2 GUI:** **Frequency domain analysis → Frequency response**, 0–16 Hz, step 0.01 Hz.

| FRF | Force: node, dir, amplitude | Output: node, dir, type |
| --- | --- | --- |
| a) | 21, 2, 1 | 21, 2, displacement |
| b) | 21, 2, 1 | 10, 2, displacement |
| c) | 21, 2, 1 | 21, 2, **acceleration** |
| d) | 21, 1, 1 | 21, 1, displacement |
| e) | 21, 1, 1 | 26, 1, displacement |

**Option 2, MATLAB (recommended, because points 4, 5 and 7 need the same loop):**
**Export → Structural matrices** → `tower_mkr.mat`. `whos` gives M, K, R (123×123) and idb (41×3): R is the
damping matrix, which the manual calls [C]. Free dofs
come first, so with 117 free dofs:

```math
\underline{X}_F(\Omega) = \left(-\Omega^2[M_{FF}] + \mathrm{i}\Omega[C_{FF}] + [K_{FF}]\right)^{-1}\underline{F}_F,\qquad
\text{acceleration} = -\Omega^2\,\underline{X}_F
```

```matlab
load tower_mkr.mat                      % M, K, R, idb  (checked with whos)
C   = R;                                % R is the damping matrix (the manual calls it [C])
nF  = size(M,1) - 6;                    % 117 free dofs (numbered first)
iF  = 1:nF;  iC = nF+1:size(M,1);
Mff = M(iF,iF); Cff = C(iF,iF); Kff = K(iF,iF);
Mcf = M(iC,iF); Ccf = C(iC,iF); Kcf = K(iC,iF);
f = 0:0.01:16;  W = 2*pi*f;
Fy = zeros(nF,1); Fy(idb(21,2)) = 1;    % unit vertical force at A
Fx = zeros(nF,1); Fx(idb(21,1)) = 1;    % unit horizontal force at A
for k = 1:numel(W)
    D  = -W(k)^2*Mff + 1i*W(k)*Cff + Kff;
    X  = D \ Fy;   Xh = D \ Fx;
    Ha(k) = X(idb(21,2));  Hb(k) = X(idb(10,2));  Hc(k) = -W(k)^2*X(idb(21,2));
    Hd(k) = Xh(idb(21,1)); He(k) = Xh(idb(26,1));
    Rc = (-W(k)^2*Mcf + 1i*W(k)*Ccf + Kcf) * X;     % reactions (point 4); called Rc, so a matrix R is not overwritten
    Hf(k) = Rc(idb(1,2) - nF);  Hg(k) = Rc(idb(2,1) - nF);
end
% Bode in linear scales: subplot(2,1,1) plot(f,abs(H)); subplot(2,1,2) plot(f,angle(H)*180/pi)
```

Check that one or two FRFs match the dmb_fem2 GUI plots. Things to explain:

- a) is a driving-point FRF: an antiresonance between each pair of resonances, and the phase always lagging
  (0° to −180°);
- c) $`= -\Omega^2 \times`$ a): it starts from 0 at Ω = 0 and its peaks at high frequency are amplified;
- in b) a mode contributes with the sign of $`\phi_D\phi_A`$. Symmetric modes have $`\phi_D = \phi_A`$,
  antisymmetric ones $`\phi_D = -\phi_A`$. Modes 1 and 2 have opposite-sign contributions, so there is no
  antiresonance between them in b), only a minimum;
- e): B is on the symmetry axis, so it does not move horizontally in symmetric modes. Only the antisymmetric modes
  (1, 3, …) appear in e).

#### Results of point 3

**a) done (dmb_fem2).** dmb_fem2 shows the output as "Node 21, displ. comp. 2, d.o.f. 56": dof 56 is the
number of the vertical dof of A among the free dofs, i.e. `idb(21,2) = 56` in MATLAB.

![FRF a): vertical displacement of A / vertical force at A](results/point3_FRF_a.png)

Check against the Python model (same matrices, same α, β, same frequency grid):

| Feature | Python | dmb_fem2 plot |
| --- | --- | --- |
| Static value (0 Hz) | 3.44·10⁻⁷ m/N | ≈ 0.03·10⁻⁵ |
| Peak, mode 1 | 6.14·10⁻⁶ m/N at 6.02 Hz | ≈ 0.6·10⁻⁵ at 6.0 Hz |
| Peak, mode 2 | **1.60·10⁻⁵ m/N** at 11.46 Hz | ≈ 1.6·10⁻⁵ at 11.5 Hz |
| Peak, mode 3 | 2.78·10⁻⁶ m/N at 14.34 Hz | ≈ 0.28·10⁻⁵ at 14.3 Hz |
| Antiresonances (dips) | 6.31, 13.41, 15.84 Hz | at about 6.3, 13.4 and just before 16 Hz |
| Phase at 16 Hz | −45° | ≈ −50° |

What to say about it:

- **0 Hz:** the static compliance of A for a vertical force, 0.34 µm/N.
- **Three peaks, one per global mode.** Mode 2 is the tallest because A moves most in that mode
  ($`\phi_A = 0.343`$ against 0.100 and 0.146). The local modes 4 and 5 do not show in the amplitude; they only
  make small wiggles in the phase at 15.4–15.6 Hz. Each of them comes with an antiresonance very close to it,
  and the two almost cancel, because A hardly moves in those modes.
- **Driving-point FRF** (force and displacement on the same dof). After every resonance there is an antiresonance
  (6.31, 13.41, 15.84 Hz). The phase drops to −180° at each resonance and goes back up towards 0° at each
  antiresonance, so it always stays between 0° and −180°.
- **The mode-1 peak is very narrow.** It has the lowest damping (h1 = 0.003), so its half-power bandwidth is
  $`2h_1 f_1 = 0.036`$ Hz, only about 4 points with a 0.01 Hz step. The sampled peak (6.14·10⁻⁶) is therefore a
  little lower than the true maximum (about 6.26·10⁻⁶ from the modal estimate). This is normal with the
  frequency step required by the assignment.

**b) done (dmb_fem2).** Output "Node 10, displ. comp. 2, d.o.f. 23": `idb(10,2) = 23`.

![FRF b): vertical displacement of D / vertical force at A](results/point3_FRF_b.png)

| Feature | Python | dmb_fem2 plot |
| --- | --- | --- |
| Peaks | 6.08·10⁻⁶ at 6.03 Hz, **1.60·10⁻⁵ at 11.47 Hz**, 2.83·10⁻⁶ at 14.33 Hz | ≈ 0.6, 1.6, 0.28 (·10⁻⁵) |
| Antiresonances (deep dips) | 4.77 Hz, 14.99 Hz | phase jumps by +180° at about 4.8 Hz; dip at about 15 Hz |
| Shallow minima (no dip to zero) | 7.54 Hz (2.4·10⁻⁷), 13.34 Hz (7.8·10⁻⁷) | flat, non-zero curve between the peaks |
| Phase | +171° at 5.9 Hz, 13° at 6.1 Hz, −158° at 11.6 Hz, 39° at 14.5 Hz | same |

What to say about it:

- **Same peaks as a)**, because the resonance frequencies belong to the structure, not to the input or output
  point. The peak heights are almost the same as in a), because in the three global modes $`\lvert\phi_D\rvert = \lvert\phi_A\rvert`$
  (the tower is symmetric).
- **Cross FRF** (force at A, displacement at D). Each mode contributes with the sign of $`\phi_D\phi_A`$: positive
  for the symmetric modes ($`\phi_D = \phi_A`$), negative for the antisymmetric ones ($`\phi_D = -\phi_A`$).
  Between two modes whose contributions have **opposite signs** (1 and 2, 2 and 3) they add up instead of
  cancelling, so the curve has only a shallow minimum (7.5 Hz, 13.3 Hz), not an antiresonance.
- **Antiresonance at 4.77 Hz, before the first peak.** At low frequency the antisymmetric modes (pushing D up) and
  the symmetric ones (pushing D down) almost cancel. That is why the static value is so small (3.7·10⁻⁸ m/N,
  about 9 times smaller than in a)), and at 4.77 Hz they cancel exactly.
- **Phase:** it goes up by 180° at each antiresonance and down by 180° at each resonance. The vertical line at
  about 13.2 Hz is not physical: −180° and +180° are the same angle, and MATLAB just wraps the phase into
  [−180°, 180°].

**c) done (dmb_fem2).** Output "Node 21, acc. comp. 2, d.o.f. 56": the acceleration option of the same dof as a).

![FRF c): vertical acceleration of A / vertical force at A](results/point3_FRF_c.png)

| Feature | Python | dmb_fem2 plot |
| --- | --- | --- |
| Peak, mode 1 | 0.0088 (m/s²)/N at 6.02 Hz | ≈ 0.009 |
| Peak, mode 2 (**maximum of FRF c)**) | **0.0831 (m/s²)/N at 11.47 Hz** | ≈ 0.083 |
| Peak, mode 3 | 0.0226 (m/s²)/N at 14.34 Hz | ≈ 0.022 |
| Phase | 180° at low frequency; 19° at 6.1 Hz, 24° at 11.6 Hz, 28° at 14.5 Hz | same |

**Target of point 7:** the maximum must drop by at least 25 %, from 0.0831 to **0.0623 (m/s²)/N or less**.

What to say about it:

- **c) is a) multiplied by $`-\Omega^2`$**: $`\ddot{x} = -\Omega^2 x`$ for a harmonic motion. Check: $`1.60\cdot10^{-5}\cdot(2\pi\cdot11.47)^2 = 0.083`$.
- **The amplitude starts from 0 at 0 Hz** (a static force gives no acceleration) and the high-frequency peaks are
  amplified. In a) mode 3 was about half the height of mode 1; in c) it is 2.6 times higher.
- **The phase is the phase of a) plus 180°** (the minus sign), so it stays between 0° and +180° instead of between
  0° and −180°. The vertical line at exactly 0 Hz is not physical: there the acceleration is exactly 0, its phase
  is undefined, and MATLAB plots 0°.
- **Mode 2 gives the maximum**, as predicted from $`\phi_A^2/(2h_i m_i)`$ in section 7.1. Point 7 must therefore
  reduce the response of mode 2 at A.

**d) done (dmb_fem2).** Horizontal unit force at A (node 21, direction 1). Output "Node 21, displ. comp. 1,
d.o.f. 55": `idb(21,1) = 55`.

![FRF d): horizontal displacement of A / horizontal force at A](results/point3_FRF_d.png)

| Feature | Python | dmb_fem2 plot |
| --- | --- | --- |
| Peak, mode 1 (**maximum**) | 2.32·10⁻⁵ m/N at 6.03 Hz | ≈ 2.3·10⁻⁵ |
| Peak, mode 2 | 7.20·10⁻⁶ m/N at 11.47 Hz | ≈ 0.72·10⁻⁵ |
| Antiresonances | 8.14 Hz; 14.23 and 15.45 Hz (next to modes 3–5) | phase back to 0° at about 8.1 Hz; small phase wiggles at 14.3 and 15.5 Hz |
| Phase | −8° at 5.9 Hz, −166° at 6.1 Hz, −3° at 9 Hz, −157° at 11.6 Hz | same |

- **Mode 1 is now the tallest peak**: a horizontal force at A drives the sway mode, where A moves horizontally a lot
  ($`\phi_{A,x} = 0.196`$).
- **Mode 2 is still visible**: in the vertical mode of the cross-arms A also moves horizontally
  ($`\phi_{A,x} = 0.230`$), but mode 2 has a higher frequency, so a smaller peak.
- **Mode 3 almost disappears** ($`\phi_{A,x} = 0.024`$ only): just a small wiggle in the phase.
- **Driving-point FRF again** (force and displacement on the same dof), like a): antiresonance between the
  resonances (8.14 Hz) and phase always between 0° and −180°.

**e) done (dmb_fem2).** Same horizontal force at A. Output "Node 26, displ. comp. 1, d.o.f. 70": `idb(26,1) = 70`.

![FRF e): horizontal displacement of B / horizontal force at A](results/point3_FRF_e.png)

| Feature | Python | dmb_fem2 plot |
| --- | --- | --- |
| Peak, mode 1 (the only visible one) | 1.59·10⁻⁵ m/N at 6.03 Hz | ≈ 1.6·10⁻⁵ |
| Mode 3 | tiny bump at 14.34 Hz | tiny bump at about 14.3 Hz |
| Antiresonances | 13.17 Hz, 15.75 Hz | phase goes up at about 13.2 Hz and at the end |
| Phase | −166° at 6.1 Hz, −179° at 9 Hz, −34° at 14.2 Hz, −36° at 16 Hz | same |

- **No trace of mode 2 (or mode 5), not even in the phase.** B is on the symmetry axis, so in a symmetric mode it
  cannot move horizontally: $`\phi_{B,x} = 0`$ exactly (dmb_fem2 prints values like 10⁻¹⁴). A mode that does not
  move the output point does not appear in the FRF.
- **Only the antisymmetric modes contribute** (1, 3, 4). Mode 1 dominates; mode 3 is tiny because both
  $`\phi_{A,x}`$ (0.024) and $`\phi_{B,x}`$ (0.074) are small.
- **Cross FRF**, like b): the phase is not confined to 0°…−180° in the same way, and the antiresonances are not
  between every pair of resonances.

**Point 3 complete.**

### How to run the scripts of points 4–6

The scripts are in `scripts/`:

| Script | What it does |
| --- | --- |
| `tower_load.m` | loads `tower_mkr.mat`, sets C = R, builds the partitions FF and CF, the key nodes and the unit forces at A |
| `bode_lin.m`, `save_fig.m` | Bode diagram in linear scales; save a figure as PNG and PDF |
| `point4.m` | point 4: FRFs f), g) of the reactions, static check |
| `point5.m` | point 5: 2-mode model of a), b), e) on top of the full FE model |
| `point6.m` | point 6: response to the conductor failure with the DFT, T = 1, 2, 4, 6 s |

1. Copy the `.m` files into the folder that contains `tower_mkr.mat` (the folder of `tower.inp`).
2. In MATLAB, go to that folder and type `point4`, then `point5`, then `point6`.
3. Each script prints its checks in the Command Window and saves its figures (PNG + PDF) in `results/`.

The scripts were tested in Octave on the same matrices rebuilt from the Python model (same frequencies as dmb_fem2
to $`5\cdot10^{-6}`$ Hz). The numbers below are what MATLAB should print.

### Point 4: FRFs of the constraint forces f), g)

Script: `scripts/point4.m`.

dmb_fem2 does not give reactions, so use the exported matrices (lesson L10, partition FF/FC/CF/CC). With
$`\underline{x}_C = \underline{0}`$, the second row of the partitioned equations gives the reactions:

```math
\underline{R}(\Omega) = \left(-\Omega^2[M_{CF}] + \mathrm{i}\Omega[C_{CF}] + [K_{CF}]\right)\underline{X}_F(\Omega)
```

- f): component `idb(1,2)` (O1, vertical); g): component `idb(2,1)` (O2, horizontal). Subtract nF, because the
  constrained dofs are numbered after the free ones (done in `point4.m`).
- **Check at Ω → 0 (statics):** for a unit vertical force at A, the vertical reactions must sum to −1 and the
  horizontal ones to 0:
  $`R_{O1,y} + R_{O2,y} = -1`$, $`R_{O1,x} + R_{O2,x} = 0`$.
- At Ω ≠ 0 the reactions also carry the inertia forces. Their peaks are at the resonances, and their
  magnitude can exceed the applied force (dynamic amplification).

Expected results:

| | 0 Hz | Peak, mode 1 | Peak, mode 2 | Peak, mode 3 |
| --- | --- | --- | --- | --- |
| f) $`R_{O1,y}/F_{A,y}`$ | +0.366 N/N | **176.8 N/N** at 6.03 Hz | 41.5 N/N at 11.46 Hz | 29.1 N/N at 14.34 Hz |
| g) $`R_{O2,x}/F_{A,y}`$ | −0.201 N/N | 39.7 N/N at 6.03 Hz | 27.7 N/N at 11.46 Hz | 29.5 N/N at 14.34 Hz |

Static check printed by the script: sum of the vertical reactions −1.000000, sum of the horizontal ones
about $`10^{-14}`$ (zero).

What to say about it:

- **0 Hz, by hand.** Moments about O2 for an upward unit force at A ($`x = 12`$ m, O2 at $`x = 7`$ m):
  $`1 \cdot 5 = 14\,R_{O1,y}`$ if the clamp moments are neglected, so $`R_{O1,y} \approx 0.357`$. The FE value
  0.366 is close: the clamps carry only small moments. $`R_{O2,y} = -1 - 0.366 = -1.366`$.
- **f) is dominated by mode 1** (sway). In the sway the inertia forces of the whole tower make an overturning
  moment, which the feet take as opposite vertical forces at O1 and O2. At resonance the response is amplified
  by about $`1/(2h_1) \approx 167`$, so 1 N at A at 6 Hz gives about 177 N at O1: the reactions can be much
  larger than the applied force.
- **g) shows all three global modes** with similar heights. The horizontal reaction balances the horizontal
  inertia forces, and A moves horizontally in all three modes.
- The vertical lines in the phase are the wrap from −180° to +180° (same angle), as in point 3.

#### Results of point 4

**f) done (MATLAB, `point4.m`).**

![FRF f): vertical reaction at O1 / vertical force at A](results/point4_FRF_f.png)

| Feature | Expected (Python model) | MATLAB plot |
| --- | --- | --- |
| Peaks | 176.8 N/N at 6.03 Hz, 41.5 at 11.46 Hz, 29.1 at 14.34 Hz | ≈ 177, 41, 29 at 6.0, 11.5, 14.3 Hz |
| Antiresonance | 12.60 Hz (0.18 N/N) | amplitude almost 0 and phase up by 180° at about 12.6 Hz |
| Shallow minimum (no antiresonance) | 8.8 Hz (2.5 N/N) | flat curve between modes 1 and 2 |
| Phase | 0° up to mode 1, −180° after it | same; vertical line at 8.8 Hz = wrap |

- **0–6 Hz, phase 0°:** the reaction at O1 is in phase with the force (static value +0.366 N/N).
- **No antiresonance between modes 1 and 2**, as in the cross FRF b): the phase does not come back up. Between
  modes 2 and 3 there is one (12.6 Hz).
- The small wiggle at 15.3–15.7 Hz comes from the local modes 4 and 5.

**g) done (MATLAB, `point4.m`).**

![FRF g): horizontal reaction at O2 / vertical force at A](results/point4_FRF_g.png)

| Feature | Expected (Python model) | MATLAB plot |
| --- | --- | --- |
| Peaks | 39.7 N/N at 6.03 Hz, 27.7 at 11.46 Hz, 29.5 at 14.34 Hz | ≈ 40, 28, 29.5 at 6.0, 11.5, 14.3 Hz |
| Antiresonances | **4.42 Hz** (0.003 N/N), 12.50 Hz (0.15 N/N) | phase jumps up at about 4.4 Hz and at about 12.5 Hz |
| Shallow minimum | 7.99 Hz (1.2 N/N) | flat curve between modes 1 and 2 |
| Phase | −180° at low frequency | same; vertical line at 8 Hz = wrap |

- **0–4.4 Hz, phase −180°:** the static value is negative (−0.201 N/N). The upward force at A makes the frame
  spread, so the ground pushes O2 inwards (−x) and O1 outwards (+0.201): the two cancel (horizontal static
  check).
- **Antiresonance at 4.42 Hz, before the first peak:** the negative static part and the growing positive
  contribution of mode 1 cancel. In f) they have the same sign, so f) has no antiresonance there.
- **Modes 2 and 3 are as high as mode 1**, unlike in f).

**Point 4 complete.**

### Point 5: modal model with 2 modes

Script: `scripts/point5.m`.

```math
[\Phi_2] = [\underline{\phi}_1\ \ \underline{\phi}_2],\quad m_i = \underline{\phi}_i^T[M_{FF}]\underline{\phi}_i,\quad c_i = \underline{\phi}_i^T[C_{FF}]\underline{\phi}_i,\quad k_i = \underline{\phi}_i^T[K_{FF}]\underline{\phi}_i
```

```math
H_{jk}^{(2)}(\Omega) = \sum_{i=1}^{2}\frac{\phi_{j,i}\,\phi_{k,i}}{-\Omega^2 m_i + \mathrm{i}\Omega c_i + k_i}
```

The script computes the modes with `eig(Kff, Mff)`, takes the first two, and plots a), b), e) of the full FE
model and of the 2-mode model on the same axes, in two colours. It prints the first six frequencies (6.0252,
11.466, 14.341, 15.387, 15.577, 16.042 Hz) and the modal damping ratios (0.00301, 0.00494): the same as the
Rayleigh fit.

Expected results:

| FRF | 0 Hz: full model | 0 Hz: 2 modes | Antiresonance: full → 2 modes | Mode 3 (14.3 Hz) |
| --- | --- | --- | --- | --- |
| a) | 3.45·10⁻⁷ m/N | 1.96·10⁻⁷ (**57 %**) | 6.31 → 6.49 Hz | missing |
| b) | 3.73·10⁻⁸ m/N | 1.21·10⁻⁷ (**324 %**) | 4.77 → 5.44 Hz | missing |
| e) | 1.04·10⁻⁷ m/N | 0.99·10⁻⁷ (95 %) | — | missing (tiny anyway) |

What to say about it:

- **The peaks of modes 1 and 2 are the same**: near a resonance that mode dominates the response.
- **Mode 3 is missing** in a) and b), so above about 13 Hz the curves separate.
- **The static values are wrong.** The neglected modes respond quasi-statically, and their contribution
  ("residual flexibility") is missing at every frequency. In a) the 2 modes give only 57 % of the static
  flexibility of A. In b) the full static value is small because many modes cancel; with only 2 modes the
  cancellation does not happen, and the value is 3 times too large. This is the truncation criterion of L03
  and L09: the modal model is good only if the neglected modes are far above the frequency range **and** their
  static contribution is small.
- **The antiresonances move**, because an antiresonance comes from the balance of all the modes, including
  the neglected ones (L03).
- **e) is a 1-mode model:** mode 2 is symmetric, so B does not move horizontally in it. Mode 1 alone already
  gives 95 % of the static value and the whole peak.

### Point 6: response to the conductor failure

Force at A, vertical:

```math
f(t) = F_{max}\,\sin\!\left(\frac{\pi t}{\Delta t}\right)\ \ \text{for}\ 0 \le t \le \Delta t,\qquad f(t) = 0\ \ \text{for}\ \Delta t \lt t \lt T
```

Script: `scripts/point6.m`.

Method: the DFT, as in the slides "Periodic excitation – Fourier series and Fourier transform" (slides 7–10).
dmb_fem2 has no time-domain analysis, so this is a MATLAB script that uses the exported matrices.

1. sample $`f(t)`$ at $`t_j = j\,dt`$, $`j = 0 \dots N-1`$, with $`T = N\,dt`$ (e.g. $`dt`$ = 0.005 s);
2. $`\bar F_k = \sum_j f_j\,e^{-\mathrm{i}2\pi kj/N}`$, i.e. `F = fft(f)`; harmonic $`k`$ is at $`\Omega_k = 2\pi k/T`$;
3. $`\bar X_k = G(\mathrm{i}\Omega_k)\,\bar F_k`$ for $`k = 0 \dots N_F`$, with $`N_F = \lfloor N/2 - 1\rfloor`$ and
   $`\bar X_{N-k} = \overline{\bar X_k}`$ (complex conjugate). $`G`$ is FRF a) (FRF c) for the acceleration),
   computed **at** $`\Omega_k`$, not read from the 0.01 Hz grid of point 3. Use it only up to 16 Hz and set
   $`\bar X_k = 0`$ above: the model is not valid above its $`f_{max}`$ (section 4);
4. $`x_j = \frac{1}{N}\sum_k \bar X_k\,e^{\mathrm{i}2\pi kj/N}`$, i.e. `x = real(ifft(X))`. The script fills in
   $`\bar X_{N-k}`$ with the conjugates explicitly, as on the slide (in MATLAB, `ifft(X, 'symmetric')` does the
   same); the fft/ifft scalings are those of the slides;
5. plot $`f(t)`$ and the vertical displacement and acceleration of A for T = 1, 2, 4, 6 s. The script also runs
   T = 40 s and draws it dashed in every panel as the reference (true transient from rest).

Expected results (printed by `point6.m`; $`dt`$ = 0.005 s, cut at 16 Hz):

| T [s] | max displacement of A [mm] | $`x_A(0)`$ [mm] | max acceleration of A [m/s²] | largest error vs the reference |
| --- | --- | --- | --- | --- |
| 1 | 14.50 at 0.090 s | −3.96 | 11.90 | 26 % |
| 2 | 13.46 at 0.140 s | −1.56 | 7.76 | 13 % |
| 4 | 14.28 at 0.145 s | −0.75 | 6.78 | 6 % |
| 6 | 14.62 at 0.150 s | −0.43 | 6.56 | 3 % |
| 40 (reference) | **15.12** at 0.150 s | −0.03 | 6.19 | — |

The same reference comes out of modal superposition in the time domain with the static correction (see the
last item below): 15.08 mm at 0.148 s.

The static deflection under 40 kN is $`40\,000 \times 3.445\cdot10^{-7}`$ = 13.8 mm, so the pulse amplifies it
only by about 1.09: the peak comes during the pulse and mostly follows the force.

**The spurious 6 Hz oscillation for short T (see the plot).** With T = 1 s the force is a train of pulses, one
per second, and its harmonics are at 1, 2, 3, … Hz. The 6 Hz harmonic is only 0.025 Hz from $`f_1`$ = 6.025 Hz,
inside the resonance peak, so the tower oscillates at 6 Hz with ±4 mm for the whole period. This is the steady
response to the pulse train, not to a single failure. 6 Hz is a harmonic for every T used (6 = 6T/T), but the
amplitude of a harmonic falls as $`1/T`$ (slide 8: the Fourier coefficients are $`\bar F_k/N`$):

| T [s] | harmonic at 6 Hz | its force amplitude $`2\lvert\bar F_k\rvert/N`$ | its displacement amplitude at A |
| --- | --- | --- | --- |
| 1 | k = 6 | 1036 N | 4.13 mm |
| 2 | k = 12 | 518 N | 2.07 mm |
| 4 | k = 24 | 259 N | 1.03 mm |
| 6 | k = 36 | 173 N | 0.69 mm |

**Acceleration: less reliable than the displacement.** The acceleration multiplies each harmonic by
$`\Omega^2`$, so it depends much more on the highest frequencies. Changing the cut from 16 Hz to 24 Hz (outside
the validity of the model, only as a test) changes the maximum displacement by less than 1 % (15.1 → 15.0 mm)
but the maximum acceleration by 26 % (6.2 → 7.8 m/s²). The kinks of the half-sine at t = 0 and t = 0.3 s excite
modes above 16 Hz, which this model does not represent well. Report the acceleration with this remark.

Numbers to discuss:

- impulse $`\int f\,dt = 2F_{max}\Delta t/\pi = 7639`$ N s. The spectrum of the half-sine is
  $`\lvert F(\Omega)\rvert = F_{max}\,\frac{\pi}{\Delta t}\,\frac{\lvert 1 + e^{-\mathrm{i}\Omega\Delta t}\rvert}{\lvert(\pi/\Delta t)^2 - \Omega^2\rvert}`$,
  with zeros at $`f = (2k+1)/(2\Delta t)`$ = 5, 8.33, **11.67**, 15 Hz;
- relative to $`F(0)`$, the pulse spectrum is 0.068 at f1 = 6.0 Hz and only 0.004 at f2 = 11.5 Hz (f2 is next
  to the zero at 11.67 Hz). So **mode 1 is excited much more than mode 2**;
- only 0.02 % of the pulse energy is above 16 Hz, so cutting the response at 16 Hz (the range the model was
  built for) changes the result by only about 1 % of the peak. Say it in the report;
- **why T matters:** the inverse DFT repeats the samples with period T (slide 7), so the DFT treats the force
  as **periodic with period T**. The result is the response to a train of pulses, one every T seconds. Mode 1
  decays with $`\tau_1 = 1/(h_1\omega_1) \approx 8.8`$ s, so after T = 1 s only 11 % of its vibration has
  decayed, and after T = 6 s only about 49 %. The tail of the previous pulse is still there at t = 0
  (wrap-around): the structure starts from rest, so $`x_A(0)`$ should be 0, and the table above shows how far
  from 0 it is. The frequency resolution $`\Delta f = 1/T`$ (1 Hz for T = 1 s, 0.17 Hz for T = 6 s) is also
  much coarser than the resonance width $`2h_1 f_1 \approx 0.036`$ Hz. The error is smaller than these
  numbers suggest because the pulse excites mode 1 only weakly (0.068, see above);
- **reference curve:** the same DFT with a long T (20 s or more, i.e. zeros after the pulse) converges to the
  true transient. Or modal superposition in the time domain: for each mode below 16 Hz solve
  $`m_i\ddot q_i + c_i\dot q_i + k_i q_i = \underline{\phi}_i^T\underline{f}(t)`$ (`lsim` or `ode45`), and add
  the **static correction** of the neglected modes:

```math
x_A(t) = \sum_{i=1}^{5}\phi_{A,i}\,q_i(t) + \left(g_{AA} - \sum_{i=1}^{5}\frac{\phi_{A,i}^2}{k_i}\right)f(t),\qquad g_{AA} = \left([K_{FF}]^{-1}\right)_{AA}
```

  Without the correction the result is wrong: the 5 modes below 16 Hz give only 67 % of the static flexibility
  of A (the higher modes respond quasi-statically, as in the truncation of L03 and L09), and the peak comes out
  10.5 mm instead of 15.1 mm.

### Point 7: structural modification

Target: $`\max \lvert c)\rvert \le 0.75 \times`$ original, mass $`\le 8889`$ kg (+423 kg).

1. **Baseline:** maximum of |FRF c)| in 0–16 Hz and the frequency where it occurs (expected:
   mode 2, about 11.5 Hz).
2. **What to change.** From section 7, the peak is about $`\phi_{A,2}^2/(2h_2)`$. It goes down if:
   - A moves less in mode 2 relative to the mode's modal mass (make the cross-arm stiffer, so that the mode
     involves more of the tower);
   - $`h_2`$ goes up: with Rayleigh damping this happens when $`f_2`$ goes up (section 8).
   A member helps most when it stores a lot of strain energy in mode 2. With mass-normalised modes:
   $`\Delta(\omega_i^2) \approx \underline{\phi}_i^T\left([\Delta K] - \omega_i^2[\Delta M]\right)\underline{\phi}_i`$.
   Stiffen where $`\underline{\phi}_2`$ deforms the members most, and add little mass where it moves most (at A).
3. **Candidates to test, one at a time** (keep a table: change, Δmass, f of the peak, max |c)|, reduction %):
   - bigger IPE for the blue members (59.82 m in total: 50.22 m of cross-arms + 9.60 m of peak → centre
     members). For example IPE200 → IPE220: $`\rho A`$ = 26.05 kg/m, EA = 6.88·10⁸ N, EI = 5.71·10⁶ N m²,
     **about +230 kg** if all blue members change. IPE240 on all of them (about +496 kg) is over budget, but
     it can be used on some members only;
   - an extra bracing member in the cross-arm (e.g. post foot (8, 30) → leg (4, 36)), or a deeper cross-arm
     truss with the same A;
   - bigger sections in the upper part of the legs (24–36 m), where the cross-arms are attached;
   - extra ground supports, only at $`y = 0`$ and within ±5 m of O1/O2 (i.e. $`2 \le \lvert x\rvert \le 12`$ m),
     with a new member to the tower.
   For new sections use $`E = 2.06\cdot10^{11}`$ Pa, $`\rho = 7800`$ kg/m³, $`m = \rho A`$, and I about the
   strong axis. Re-mesh with the same $`L_{max}`$ rule (a new section has a new $`L_{max}`$).
4. **Damping of the modified tower:** keep the same α, β (it is the same structure and material), and state
   this choice. Re-fitting α, β on the new frequencies would hide the effect of the change.
5. **Do not just push the mode above 16 Hz.** The requirement is on the maximum in 0–16 Hz. If mode 2 of the
   modified tower moves close to 16 Hz, show that its peak really dropped and did not just leave the window:
   compute the $`f_{max}`$ of the modified mesh with the forward check of section 4 (about 17–18 Hz with the
   same $`L_{max}`$) and plot FRF c) up to that value, not beyond. To look higher, re-mesh for a higher
   target: for example 24 Hz with $`c = 1.5`$ gives $`L_{max}`$ = 5.28 m (red), 3.58 m (green), 4.30 m (blue).
6. Write `tower_mod.inp` (e.g. add an option to `build_tower.py`). Plot FRF c) original vs modified on the same
   axes. Report the new mass, the % mass increase and the % reduction of the peak. Check every forbidden
   change (A not moved, steel, constraints only where allowed, real sections).

---

## 11. Checklist for the oral exam

| # | Item | Status |
| --- | --- | --- |
| 1 | FE model (`tower.inp`), geometry and mesh explained | done: checked against the figure, loaded in dmb_fem2, static check OK |
| 2 | Natural frequencies and modes < 16 Hz (mode-shape plots) | done in dmb_fem2 (5 modes, section 7.1), figures in `results/` |
| 3 | FRFs a)–e), Bode in linear scales | done: a)–e) checked against the Python model (`results/point3_FRF_*.png`) |
| 4 | FRFs f), g) of the constraint forces (`.m` script) | done in MATLAB (`scripts/point4.m`), plots in `results/point4_FRF_*.png`, checked against the Python model |
| 5 | 2-mode model, a), b), e) overlaid on point 3 (`.m` script) | script ready and tested (`scripts/point5.m`): run it in MATLAB |
| 6 | Time response to the conductor failure for several T (`.m` script) | script ready and tested (`scripts/point6.m`): run it in MATLAB |
| 7 | Modified structure (`tower_mod.inp`), FRF c) before/after, mass check (`.m` script) | to do |
| — | Printed copy: all plots, `tower.inp`, `tower_mod.inp`, all `.m` scripts | to do |
