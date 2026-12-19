# TBRWCriticalScaling

Lean 4 + Mathlib formalization of the two proved critical height-exponent forms of
Question 1.5 in Blanc-Renaudie–Cazaux–Conchon-Kerjan–Lions–Singh,
*A phase transition for the biased tree-builder random walk*,
Electron. J. Probab. **31** (2026), article 23, DOI `10.1214/25-EJP1460`.

## Proved results

- `EJP.P25_EJP1460.question_1_5_tree_height_proved : Question_1_5_tree_height`
  — the critical tree height has exponent `1/2` almost surely.
- `EJP.P25_EJP1460.question_1_5_walker_depth_proved : Question_1_5_walker_depth`
  — the critical walker depth has exponent `1/2` in probability.

The two sharp `√n` companion statements (`Question_1_5_tree_height_sqrt` and
`Question_1_5_walker_depth_sqrt`) are stated in `Conjectures.lean` and remain open.

Both headline theorems use only the standard Lean axioms
`[propext, Classical.choice, Quot.sound]` and are `sorry`-free.

## Layout

- `TBRWCriticalScaling.lean` — root library module; imports the readable entry point.
- `TBRWCriticalScaling/Smoke.lean` — computable sanity checks and smoke executable.
- `EJP/P25_EJP1460/` — the TBRW proof development. The readable entry point is
  `Question1_5.lean`; the survival/height material is split into thematic modules
  (`TBRWSurvivalBounds`, `TBRWTypeGrowth`, `TBRWRootUrnEnvelopes`, `TBRWTreeHeight`,
  `TBRWWalkerDepthUpper`) with no redundant aggregator.
- `EJP/Lib/Probability/` — the minimal reusable probability-library modules required by
  this project: `PMF.lean`, `PathPMF.lean`, `Concentration.lean`, `CountableMarkov.lean`,
  and `Fourier.lean`. They contain no paper-specific definitions or imports.

## Build and smoke checks

Prerequisites: [`elan`](https://github.com/leanprover/elan) (provides `lake`; the
toolchain is pinned in `lean-toolchain`), `make`, and network access the first time to
fetch Mathlib.

```bash
lake exe cache get   # once, after a fresh clone
make build           # lake build
make smoke           # run the computable smoke executable
make check           # build + smoke
make clean
```

The smoke executable checks small-tree `walkerDepth`/`treeHeight` values, urn colour
growth, critical-bias evaluations, concrete TBRW/urn transition definitions, and prints
the axiom sets of both headline theorems.

## Main intermediate theorems

- `EJP.P25_EJP1460.tbrwTrajectory_ae_heightLogRatio_upper` — almost-sure upper half of
  the tree-height exponent.
- `EJP.Lib.Probability.Fourier.bpTotalSum_product_charFun_integral_bound` — uniform
  product characteristic-function decay in `TBRWProductFourier.lean`.
- `EJP.P25_EJP1460.urnSeenSide_lt_tail_le` — exponential side-seen tail bound.
- `EJP.P25_EJP1460.depth_side_union_le_concrete` — fixed-time union bound.
- `EJP.P25_EJP1460.tbrwTrajectory_tendsto_measureReal_depthLogRatio_upper` — upper half
  of the walker-depth exponent.
- `EJP.P25_EJP1460.tbrwTrajectory_tendsto_measureReal_depthLogRatio_lower` — lower half
  of the walker-depth exponent.

## Licence

Apache License 2.0 (`LICENSE`).
