# How to use these notes

These are the **complete study notes** for *Dynamics of Mechanical Systems* (Proff. S. Bruni, G. Bucca). Each chapter merges three sources:

1. **The professor's lecture notes** (Lessons 1–14): the reference text, including all the derivations.
2. **The handwritten notes taken in class**: what the professor wrote on the blackboard, his examples, and the points he stressed. These are marked **In class** with the page of the handwritten notes, so you can go back to them.
3. **Extra explanations, proofs and oral questions** added for exam preparation: steps the lecture notes skip, links between chapters, typical follow-up questions.

Conventions used in the boxes:

> **In class (p. N):** something said or written in class (handwritten notes, page N).

> **Exam:** a point the professor flagged for the exam, or a typical oral question.

> **Not in the handwritten notes:** a part of the course the handwritten notes do not cover (missing lecture, or topic not yet reached), filled in from the lecture notes.

Notation follows the course: a column vector is underlined, $`\underline{x}`$; a matrix is in square brackets, $`[m]`$; $`\dot{x} = dx/dt`$; $`(\cdot)' = \partial/\partial x`$.

## Exam rules (handwritten notes p. 2)

1. Final grade: **written exam followed by an oral exam**.
2. If you fail the oral or reject the grade, you must take the written exam again.
3. An **in-course test in November** lets you take a simplified written exam in the two sessions after the fall semester. The test result is lost if the exam is postponed to a later session, or if you fail the oral or refuse the grade in the first session.
4. **Coursework**: the dynamics of a structure with the Finite Element Method. Bring a **printed copy** of the coursework report to the oral; you may be asked to discuss it.

> **In class (p. 94):** the topics from Lesson 5 onwards (distributed-parameter systems) are **not** part of the in-course test.

> **In class (p. 116):** **bending vibration of beams is the second problem of the written exam.**

## Map: handwritten notes → chapters

| Chapter | Handwritten pages | Lecture notes |
| --- | --- | --- |
| L01 Dynamics of lumped-parameter systems | 3–34 | Lesson 1 |
| L02 Solution of the equations of motion (1 and n dof) | 34–70 | Lesson 2 |
| L03 Mode superposition approach | 71–83 | Lesson 3 |
| L04 Identification of modal parameters | 84–94 | Lesson 4 |
| L05 Introduction to distributed-parameter systems | 94–105 | Lesson 5 |
| L06 Axial vibration of beams | 106–115 | Lesson 6 |
| L07 Bending vibration of beams | 115–135 | Lesson 7 |
| L08 Torsional vibration of beams | 136–144 | Lesson 8 |
| L09 Mode superposition for distributed-parameter systems | 144–154 | Lesson 9 |
| L10 Finite Element Method for beam systems | 154–176 | Lesson 10 (slides) |
| L11 Solid finite elements | 177–185 | Lesson 11 (slides) |
| L12 Dynamics of a rigid body in space | 186–199 | Lesson 12 |
| L13 Stability of systems subjected to force fields | 200–217 (200–208: Thursday lecture, recovered) | Lesson 13 |
| L14 Stability of ground vehicles | 217–229 (up to the stability of the car) | Lesson 14 |
| **Written exam: what is asked**: analysis of 21 past tests, which lectures matter | — | training lectures, past tests |
| **E1 Written exam, Problem 1**: lumped systems, imposed displacements, contact forces, preloads, two worked tests | — | training lectures Ex2–Ex9 |
| **E2 Written exam, Problem 2**: beams, boundary-condition rule, [H], numerical lab, modal FRF, two worked tests | — | training lectures Ex10–Ex14 |
| **Final review**: formula sheet, derivations, cross-chapter questions with answers, traps, exam strategy | — | all |
| **A01–A14 Model answers** to the oral questions of every lesson, with key-point checklists and score sheets | — | L01–L14 |

## The thread of the course

L01 builds $`[m]`$, $`[c]`$, $`[k]`$ with Lagrange's equations and linearisation. L02 solves the equations: free motion (eigenvalues, modes) and forced motion (FRF). L03 uses the modes to decouple the system; L04 does the reverse and extracts the modes from measurements. L05–L09 repeat L01–L03 for continuous beams: the eigenvalue problem becomes a boundary-value problem and the modes become functions. L10–L11 discretise the continuum back into $`[m]`$ and $`[k]`$ with finite elements. L12 extends the kinetic energy to a rigid body in 3D. L13–L14 return to the eigenvalues of the linearised system: a positive real part means instability. The **final review** chapter puts the whole course on a few pages for the last weeks before the exam.
