module

public import GradientDynamics.Hits

@[expose] public section

namespace GradientDynamics.S01

/-- Every Euclidean negative gradient trajectory of a definable C¹ potential on
an open set meets each definable space-time set in finitely many intervals
and isolated points. The trajectory itself need not be definable. -/
def Statement : Prop :=
  ∀ (M : Tame) (n : ℕ) (U : Set (E n)) (f : E n → ℝ),
    IsOpen U → M.set U → ScalarOn M U f → ContDiffOn ℝ 1 f U →
    ∀ (I : Set ℝ) (x : ℝ → E n), Flow U f I x → NonOscillating M I x

theorem statement : Statement := sorry

end GradientDynamics.S01
