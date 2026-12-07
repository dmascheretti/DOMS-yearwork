# MATLAB templates for the written exam

Scripts for the two problems of the DOMS written exam, written from scratch and tested against the official
solutions of past tests. They run in MATLAB and in Octave. The method behind each line is explained in
[`notes/E1_exam_problem1.md`](../notes/E1_exam_problem1.md) and [`notes/E2_exam_problem2.md`](../notes/E2_exam_problem2.md).

> Before the exam, check which files you are allowed to use. If you cannot bring your own files, practise typing
> the template from memory: the structure is always the same, only the sections marked `EDIT` change.

## Files

| File | What it is |
| --- | --- |
| `P1_example_jan2026.m` | Problem 1, test of 12 Jan 2026. Disk rolling on a circular guide, input = **end of a spring–damper** (simplified approach), **contact forces** N and T, **loss of contact** |
| `P1_example_nov2025.m` | Problem 1, test of 10 Nov 2025. Input = **imposed hinge motion** (general approach, partitioned matrices), **hinge reactions**, **new preloads** for a new mass |
| `P2_example_jan2026.m` | Problem 2, test of 12 Jan 2026. Two spans, end springs, intermediate pin |
| `P2_example_jan2023.m` | Problem 2, test of 31 Jan 2023. Clamp, rigid body (M, J) between the spans, free end |
| `H_jan2026.m`, `H_jan2023.m` | the H matrices of the two beams, one row per boundary condition |
| `beam_roots.m` | scans det(H) and refines its zeros: the natural frequencies |
| `beam_mode.m` | mode coefficients: the non-trivial solution of H X = 0 |
| `beam_shape.m` | w, w′, w″ of a mode at any abscissa (any number of domains) |
| `numjac.m`, `numhess.m` | numerical derivatives, used only to check the matrices written by hand |
| `plot_frf.m` | modulus and phase of an FRF |

## Which file to start from

| The text asks for… | Start from |
| --- | --- |
| Imposed displacement at the end of a spring–damper | `P1_example_jan2026.m` |
| Imposed displacement of a hinge, cart or slider; reaction of that constraint | `P1_example_nov2025.m` |
| Force or torque as input | either P1 file; replace the force line with `Q = Lf' * F0`, where `Lf` is the Jacobian of the displacement of the application point along the force (or of the rotation, for a torque) |
| Contact force of a rolling disk, loss of contact | `P1_example_jan2026.m` (point 4 and 5 blocks) |
| New preloads for a new mass or angle | `P1_example_nov2025.m` (point 5 block) |
| Any beam | `P2_example_jan2026.m` + a new `H_xxx.m` written from your paper solution |
| Beam with a rigid body (M, J) | `P2_example_jan2023.m` |

## Tested results

| Script | Quantity | Template | Reference |
| --- | --- | --- | --- |
| `P1_example_jan2026.m` | natural frequencies | 1.2942, 3.8708 Hz | official solution: same |
| | static normal force, y0,max | 1954.3 N, 0.02009 m | official solution: same |
| `P1_example_nov2025.m` | natural frequencies | 2.9319, 5.2167 Hz | official solution: same |
| | preloads for m3 = 8 kg | 0.044905 m, 0.013080 m | official solution: same |
| | hinge force H: partition vs. dynamic equilibrium | equal (relative difference 2e-16) | — |
| `P2_example_jan2026.m` | natural frequencies 0–200 Hz | 57.164, 78.698, 176.223 Hz | finite elements (120 elements): same |
| | FRF peak | 7.558e-6 m/N at 57.1 Hz | finite elements: same (max difference 1e-5) |
| `P2_example_jan2023.m` | natural frequencies 0–100 Hz | 11.126, 57.637, 79.894 Hz | finite elements: same |
| | FRF peak | 1.216e-5 m/N at 11.12 Hz | finite elements: same (max difference 4e-5) |

Each script also checks itself:

- **Problem 1:** the hand-written Jacobians and [K] are compared with numerical derivatives of the nonlinear
  kinematics. The static equilibrium is also checked (∂V/∂q = 0 with the given preloads).
- **Problem 2:** the natural frequencies from det(H) = 0 are compared with $`\sqrt{k_i/m_i}`$ from the modal
  integrals. A missing lumped element in the modal mass or stiffness shows up here.

## Run

```
>> P1_example_jan2026
```
Set `save_figs = true` and your `code` (SNxxxx) to save the `.fig` files with the names the exam asks for.
`make_plots = false` skips the figures.
