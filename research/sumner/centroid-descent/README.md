# Oriented trees in tournaments of twice the size minus two

**Proposed proof for independent review. The Lean formalization is incomplete.**

[Read the paper](sumner.pdf) · [LaTeX source](sumner.tex) · [Supporting Lean modules](lean) · [Left to Solve target](https://lefttosolve.com/p/SumnerUniversalTournamentConjecture.sumner_conjecture)

The draft argues by induction for every n ≥ 2 without a finite computation. Sections 2–4 use marked roots and descent to exclude a mixed centroid. Sections 5–6 bound the largest branches of a source centroid. Sections 7–9 return to the mixed vertices next to that centroid and count arcs between the two neighbourhoods of a maximum outdegree site. Both orientations are covered by reversal.

This is AI-assisted research produced using Codex (GPT-6). Corrections are welcome. Section 2 builds on rafajero’s R24312 research notes, and the arborescence argument uses Dross and Havet. References are given in the paper. The spanning tree extension in Interface.lean adapts the R4 work of Stefano299.

## What Lean checks

The modules cover the tree cuts and centroid, planting and quotas for groups of branches, the arborescence theorem, an abstract descent, finite-set counts and numerical implications. Interface.lean gives a conditional reduction to a first omission at a centroid with the exact upstream conclusion. The hypothesis excluding that omission is still needed. The marked-root theorem, the construction of the placements in the case analysis, and their assembly into an unconditional theorem remain to be formalized. These files are research material and do not constitute a proof submission.

## Reproduction

Run pdflatex three times on sumner.tex. For Lean 4.33.1, use a built [formal-conjectures checkout](https://github.com/google-deepmind/formal-conjectures/tree/9097e2f90e66d2f6244209cb1c07f7120d17ec53). From that checkout run `lake env python3 /path/to/replay.py`. Each module was checked during development. The runner below provides a clean combined rebuild for independent verification.
