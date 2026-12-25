# A 38-Point Non-Planar Line-All-Even Set in $\mathbb{R}^3$ (Improving the 40-Point Bound of `arXiv:2612.11566`)

[![ORCID 0009-0001-8385-9704](https://img.shields.io/badge/ORCID-0009--0001--8385--9704-a6ce39)](https://orcid.org/0009-0001-8385-9704)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)

Unconditional **Lean 4.37.1 + Mathlib v4.37.1** (`0 sorry`, `0 native_decide`) formalization improving the `40`-point non-planar upper bound in $\mathbb{R}^3$ of Daniel Kalmanovich and Gabriel Nivasch (`arXiv:2612.11566`, December 2026, Problem 5.1; `FormalConjectures/Arxiv/2612.11566/LineAllEvenSets.lean`) to **`38` points**.

## Advertised Theorems (`Challenge.lean` / `Solution.lean`)

1. **`LineEven38.non_planar_line_all_even_38`** — Proves `∃ S : Set (EuclideanSpace ℝ (Fin 3)), IsLineAllEvenFC S ∧ affineSpan ℝ S = ⊤ ∧ S.ncard = 38` matching the quotient definition `((Submodule.span ℝ {u}).mkQ '' S).ncard`.
2. **`LineEven38.record_38`** — Proves `∃ S : Set (EuclideanSpace ℝ (Fin 3)), S.Finite ∧ S.ncard = 38 ∧ affineSpan ℝ S = ⊤ ∧ IsLineAllEven S`.

## Building and Verifying

```bash
python3 scripts/check-lean-sources.py
lake exe cache get
lake build
ruby scripts/validate-formalization.rb
./scripts/verify-comparator.sh
```
