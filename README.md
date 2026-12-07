# Dynamics of Mechanical Systems — Year Work 2026/2027

Year work and oral-exam preparation for *Dynamics of Mechanical Systems* (Proff. S. Bruni, G. Bucca).
The assignment is the dynamic analysis of a **high-voltage transmission line tower** with the course FE
software `dmb_fem2` (MATLAB).

## Repository layout

| Folder | Content |
| --- | --- |
| `model/` | FE model of the tower: `tower.inp` (dmb_fem2 input), `build_tower.py` (generates the .inp and a FE preview), `plot_mesh.py`, `tower_mesh.png`. **`model/README.md`**: every calculation behind the model (geometry, element length, damping), what has been done, and the step-by-step plan for points 1–7 |
| `scripts/` | MATLAB scripts for the tasks the GUI does not cover (constraint forces, 2-mode model, impulse response) — to do |
| `results/` | Plots for the printed copy required at the oral — to do |
| `notes/` | **Complete notes** (L01–L14 + final review): lecture notes + handwritten class notes merged, with all derivations, proofs and formulas; `DOMS_complete_notes.pdf` is the file to study from. **`notes/written_exam_analysis.md`**: what the written exam asks (21 past tests analysed) and which lectures and training sessions matter most. **`notes/E1_exam_problem1.md`**, **`notes/E2_exam_problem2.md`**: how to solve Problem 1 and Problem 2, with two worked past tests each. **`notes/A01_*.md`** … **`notes/A14_*.md`**: model answers to the oral questions of every lesson (L01–L14), with key-point checklists and a self-assessment score sheet |
| `exam_templates/` | **MATLAB templates for the written exam**, tested against the official solutions: Problem 1 (imposed spring end + contact forces; imposed hinge motion + reactions + preloads) and Problem 2 (any beam: det[H] scan, modes, modal FRF). See `exam_templates/README.md` |
| `study-guide/` | Oral-exam study guide (all 14 lessons): PDF exports and Markdown source, plus the tools used to typeset it |

## Task status

| Task | Status |
| --- | --- |
| 1. FE model valid in 0–16 Hz (safety factor 1.5) | `model/tower.inp` built; geometry checked against the assignment figure (legs straight up to the peaks). Loaded in dmb_fem2: mass and static check OK |
| 2. Natural frequencies and modes in 0–16 Hz | Done in dmb_fem2: 5 modes, identical to the Python preview (`model/README.md` section 7.1, output in `model/results/`) |
| 3. FRFs a)–e) | Done in dmb_fem2, all five checked against the Python model (max of c) = 0.0831 (m/s²)/N at 11.47 Hz) |
| 4. FRFs of constraint forces f), g) | To do (script on exported `_mkr.mat`) |
| 5. Modal model with 2 modes | To do |
| 6. Response to conductor failure (impulse) | To do |
| 7. Structural modification (−25 % FRF c, ≤ +5 % mass) | To do |

## Model summary (`model/tower.inp`)

- Origin on the tower axis at ground level; units m, kg, N.
- Maximum element length from the quasi-static criterion Ω_max = 2π·16·1.5 rad/s:
  red (IPE300) 6.47 m, green (IPE140) 4.39 m, blue 5.27 m.
- 41 nodes, 64 beam elements, 123 d.o.f. (117 free + 6 constrained), total mass ≈ 8466 kg. O1 and O2 clamped.
- Key nodes: **A = 21**, **D = 10**, **B = 26**, **C = 25**, **O1 = 1**, **O2 = 2**.
- Rayleigh damping fitted by least squares on h1, h2, h3:
  α = 4.370·10⁻² s⁻¹, β = 1.287·10⁻⁴ s.
- Natural frequencies (dmb_fem2, identical to the Python preview): 6.03, 11.47, 14.34, 15.39, 15.58 Hz
  → 5 modes below 16 Hz (mode 6 at 16.04 Hz is excluded).
- All the calculations, the check of the geometry against the figure, and the plan for points 1–7:
  [`model/README.md`](model/README.md).

Regenerate the model (needs Python with numpy, scipy, matplotlib):

```bash
cd model && python3 build_tower.py tower.inp && python3 plot_mesh.py tower
```

## Complete notes (`notes/`)

`notes/DOMS_complete_notes.pdf` (A4, 209 pages): one chapter per lesson, L01–L14; the written-exam toolkit (analysis of the past tests, E1 Problem 1, E2 Problem 2); a final review chapter (formula sheet, blackboard derivations, cross-chapter questions with answers, classic traps, exam strategy); model answers to the oral questions of every lesson (A01–A14). Each lesson chapter merges the
professor's lecture notes with the handwritten class notes (page numbers of the handwritten notes are given in
every heading and box), and adds the derivations, proofs and checks needed for a top-grade oral answer.

Conventions inside each chapter:

- **In class (p. N)** boxes: what was said or written in class, with the page of the handwritten notes.
- **Not in the handwritten notes** boxes: parts taken only from the lecture notes (L14 section 14.5, railway
  wheelset: the lesson is still in progress, the handwritten notes stop at p. 229).
- **Extras for a top-grade answer**, **On your blackboard** checklist, **Likely oral questions**, **Exam** box.

Sources: `notes/00_index.md` (how to use, notation, exam rules, page map) `notes/L01_*.md` … `notes/L14_*.md`, `notes/written_exam_analysis.md`, `notes/E1_*.md`, `notes/E2_*.md`, `notes/99_final_review.md` and `notes/A01_*.md` … `notes/A14_*.md`.
Formulas in these files use GitHub's math syntax (inline `` $`...`$ ``, display ```` ```math ```` blocks), so they
also display correctly when browsing the repository on GitHub. `notes/build/gfm_math.py to-gfm FILE` converts a file
written with plain `$...$` / `$$...$$`; the build converts back for pandoc. Matrices (`&`) only work in display
blocks: GitHub does not render them inside inline math.
Rebuild the PDF (needs pandoc, Node.js with Playwright; KaTeX is installed into `notes/build/.cache` on first run):

```bash
./notes/build/build.sh
```

## Study guide

- `study-guide/Oral_Exam_Guide_typeset.pdf` — typeset with KaTeX (best for reading/printing).
- `study-guide/Oral_Exam_Guide_doc_export.pdf` — export of the online doc (formulas as images/text).
- `study-guide/guide.md` — source text. Display formulas are ```` ```math ```` blocks (rendered by GitHub).
- `study-guide/tools/` — scripts used to convert the Markdown to PDF (pandoc + KaTeX + headless Chromium)
  and to render formulas as images. `header.html` points to a local KaTeX install; adjust the path before reuse.
