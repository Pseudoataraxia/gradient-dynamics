module

public import GradientDynamics.Metrics

@[expose] public section

open Set GradientDynamics.Metrics
namespace GradientDynamics.S25

/-- A uniformly elliptic, definable Lipschitz metric on a bounded open set
preserves non-oscillation. A positive continuous definable multiplier may
depend jointly on time and position. Tests use the original time. -/
def Statement : Prop :=
  ∀ (M : Tame) (n : ℕ) (U : Set (E n)) (F : E n → ℝ) (G : MatrixField n),
    IsOpen U → M.set U → Bornology.IsBounded U →
    ScalarOn M U F → ContDiffOn ℝ 1 F U →
    elliptic M U G → (∃ K, LipschitzOnWith K G U) →
    ∀ (D : Set (E (n+1))) (a : E (n+1) → ℝ),
    IsOpen D → M.set D → ScalarOn M D a → ContinuousOn a D → (∀ z ∈ D, 0 < a z) →
    ∀ (I : Set ℝ) (x : ℝ → E n), (∀ t ∈ I, pair t (x t) ∈ D) →
    solution U F G (fun t y => a (pair t y)) I x → NonOscillating M I x

theorem statement : Statement := sorry

end GradientDynamics.S25
