module

public import GradientDynamics.Counterexamples

@[expose] public section

noncomputable section
namespace GradientDynamics.S18
open GradientDynamics.Examples

/-- The fixed-norm transverse crossing phenomenon in dimension four with a
positive definite homogeneous quartic. Both secant and velocity directions converge. -/
def Statement : Prop :=
  ∀ δ : ℝ, 0 < δ → ∃ N f : E 4 → ℝ,
    normConditions N δ ∧ quartic f ∧ convexMinimum f ∧
    (∀ (c : ℝ) (x : E 4), f (c • x) = c ^ 4 * f x) ∧
    (∀ x, x ≠ 0 → 0 < f x) ∧ quarticCrossings N f

theorem statement : Statement := sorry

end GradientDynamics.S18
