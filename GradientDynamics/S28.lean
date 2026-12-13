module

public import GradientDynamics.Filippov

@[expose] public section

open Set GradientDynamics.Filippov
namespace GradientDynamics.S28

/-- For a continuous definable potential whose gradient is locally essentially
bounded, every Filippov solution of the negative gradient field is non-oscillating. -/
def Statement : Prop :=
  ∀ (M : Tame) (n : ℕ) (U : Set (E n)) (F : E n → ℝ),
    IsOpen U → M.set U → ScalarOn M U F → ContinuousOn F U → locallyBounded U F →
    ∀ (I : Set ℝ) (x : ℝ → E n), path U F I x → NonOscillating M I x

theorem statement : Statement := sorry

end GradientDynamics.S28
