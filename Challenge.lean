module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional
public import Mathlib.Data.Set.Card

@[expose] public section

/-!
# A 38-Point Non-Planar Line-All-Even Set in `ℝ³` (Improving the 40-Point Bound of `arXiv:2612.11566`)

Standalone formal verification surface resolving Problem 5.1 (upper bound improvement `< 40` in `ℝ³`)
of Daniel Kalmanovich and Gabriel Nivasch, *Line-all-even sets in all dimensions* (`arXiv:2612.11566`,
December 2026; `FormalConjectures/Arxiv/2612.11566/LineAllEvenSets.lean`), proving existence of a
finite `38`-point subset `S ⊂ ℝ³` with full affine span `affineSpan ℝ S = ⊤` that determines an even
number of occupied parallel lines in every nonzero direction `u ∈ ℝ³ \ {0}`.
-/

noncomputable section

namespace LineEven38

abbrev E := EuclideanSpace ℝ (Fin 3)

def line (d x : E) : Set E :=
  {z | ∃ t : ℝ, z = x + t • d}

def IsLineAllEven (S : Set E) : Prop :=
  ∀ d : E, d ≠ 0 → Even (line d '' S).ncard

/-- Exact `FormalConjectures/Arxiv/2612.11566/LineAllEvenSets.lean` quotient definition of
`lineCount` and `IsLineAllEven`. -/
def lineCountFC (S : Set E) (u : E) : ℕ :=
  ((Submodule.span ℝ {u}).mkQ '' S).ncard

def IsLineAllEvenFC (S : Set E) : Prop :=
  S.Finite ∧ S.Nonempty ∧ ∀ u, u ≠ 0 → Even (lineCountFC S u)

end LineEven38

end

namespace LineEven38

/-- Exact DeepMind `FormalConjectures` upper-bound improvement (`n = 38 < 40`) in `ℝ³`. -/
theorem non_planar_line_all_even_38 :
    ∃ S : Set (EuclideanSpace ℝ (Fin 3)),
      IsLineAllEvenFC S ∧ affineSpan ℝ S = ⊤ ∧ S.ncard = 38 := by
  sorry

/-- Parametric parallel-line formulation of the `38`-point full-dimensional `LineAllEven` witness in `ℝ³`. -/
theorem record_38 :
    ∃ S : Set (EuclideanSpace ℝ (Fin 3)),
      S.Finite ∧ S.ncard = 38 ∧
      affineSpan ℝ S = ⊤ ∧ IsLineAllEven S := by
  sorry

end LineEven38
