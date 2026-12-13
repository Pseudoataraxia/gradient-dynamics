module

public import GradientDynamics.Planes

@[expose] public section

namespace GradientDynamics.S22
open GradientDynamics.Planes

/-- At an isolated plane contact of a polynomial gradient trajectory in
dimension three, a derivative of positive order at most (k−1)(2k−3)+2
of the signed height is nonzero. This bounds local multiplicity. -/
def Statement : Prop :=
  ∀ (k : ℕ), 2 ≤ k → ∀ (p : Poly), p.totalDegree ≤ k →
    ∀ (I : Set ℝ) (x : ℝ → E 3), solution p I x →
    ∀ a : E 3, a ≠ 0 → ∀ b t : ℝ, isolated I (height x a b) t →
    ∃ j : ℕ, 1 ≤ j ∧ j ≤ (k - 1) * (2 * k - 3) + 2 ∧
      iteratedDeriv j (height x a b) t ≠ 0

theorem statement : Statement := sorry

end GradientDynamics.S22
