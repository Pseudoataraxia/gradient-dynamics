module

public import GradientDynamics.Planes

@[expose] public section

namespace GradientDynamics.S23
open GradientDynamics.Planes

/-- A quadratic potential in dimension three gives at most three isolated
plane hits over a trajectory. Three transverse crossings are attainable. -/
def Statement : Prop :=
  (∀ p : Poly, p.totalDegree ≤ 2 →
    ∀ (I : Set ℝ) (x : ℝ → E 3), solution p I x →
    ∀ a : E 3, a ≠ 0 → ∀ b : ℝ, ∃ times : Fin 3 → ℝ,
    ∀ t, isolated I (height x a b) t → ∃ i, times i = t) ∧
  attained 2 3

theorem statement : Statement := sorry

end GradientDynamics.S23
