module

public import GradientDynamics.Hits

@[expose] public section

open Set MeasureTheory
namespace GradientDynamics.Filippov

variable {n : ℕ}

/-- Values of the negative gradient at exceptional null sets are immaterial. -/
def permitted (U : Set (E n)) (F : E n → ℝ) (x v : E n) : Prop :=
  ∀ r : ℝ, 0 < r → ∀ Z : Set (E n), volume Z = 0 →
    v ∈ closure (convexHull ℝ ((fun y => -grad F y) '' ((U ∩ Metric.ball x r) \ Z)))

def locallyBounded (U : Set (E n)) (F : E n → ℝ) : Prop :=
  ∀ x ∈ U, ∃ r C : ℝ, 0 < r ∧
    ∀ᵐ y ∂(volume.restrict (U ∩ Metric.ball x r)), ‖grad F y‖ ≤ C

def path (U : Set (E n)) (F : E n → ℝ) (I : Set ℝ) (x : ℝ → E n) : Prop :=
  OpenInterval I ∧ MapsTo x I U ∧ LocAC I x ∧
    ∀ᵐ t ∂(volume.restrict I), ∃ v, HasDerivAt x v t ∧ permitted U F (x t) v

end GradientDynamics.Filippov
