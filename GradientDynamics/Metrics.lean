module

public import GradientDynamics.Hits

@[expose] public section

noncomputable section
open Set MeasureTheory
open scoped RealInnerProductSpace
namespace GradientDynamics.Metrics

abbrev MatrixField (n : ℕ) := E n → E n →L[ℝ] E n

variable {n : ℕ}

/-- A definable symmetric matrix field with uniform two-sided bounds
relative to the fixed Euclidean inner product. -/
def elliptic (M : Tame) (U : Set (E n)) (G : MatrixField n) : Prop :=
  (∀ (v : E n) (i : Fin n), ScalarOn M U (fun y => G y v i)) ∧
  ∃ c C : ℝ, 0 < c ∧ c ≤ C ∧ ∀ y ∈ U,
    (∀ v w, ⟪G y v, w⟫ = ⟪v, G y w⟫) ∧
    ∀ v, c * ‖v‖ ^ 2 ≤ ⟪G y v, v⟫ ∧ ⟪G y v, v⟫ ≤ C * ‖v‖ ^ 2

def solution (U : Set (E n)) (F : E n → ℝ) (G : MatrixField n)
    (a : ℝ → E n → ℝ) (I : Set ℝ) (x : ℝ → E n) : Prop :=
  OpenInterval I ∧ MapsTo x I U ∧ LocAC I x ∧
  ∀ᵐ t ∂(volume.restrict I), ∃ v, HasDerivAt x v t ∧ G (x t) v = -(a t (x t)) • grad F (x t)

end GradientDynamics.Metrics
