module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional
public import Mathlib.Data.Set.Card

@[expose] public section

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
