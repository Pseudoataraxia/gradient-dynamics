module

public import GradientDynamics.Hits

@[expose] public section

namespace GradientDynamics.S04

/-- Every locally absolutely continuous solution of the negative Clarke
subgradient inclusion for a definable locally Lipschitz potential on an
open set is non-oscillating. The inclusion holds almost everywhere. -/
def Statement : Prop :=
  ∀ (M : Tame) (n : ℕ) (U : Set (E n)) (f : E n → ℝ),
    IsOpen U → M.set U → ScalarOn M U f → LocallyLipschitzOn U f →
    ∀ (I : Set ℝ) (x : ℝ → E n), ClarkeFlow U f I x → NonOscillating M I x

theorem statement : Statement := sorry

end GradientDynamics.S04
