module

public import GradientDynamics.Counterexamples

@[expose] public section

noncomputable section
namespace GradientDynamics.S17
open GradientDynamics.Examples

/-- In dimension three, a strictly convex quartic and a fixed strictly convex
semialgebraic norm, analytic away from zero and arbitrarily close in value to the
Euclidean norm, admit infinitely many transverse crossings of a fixed plane
despite convergence of both secant and velocity directions. -/
def Statement : Prop :=
  ∀ δ : ℝ, 0 < δ → ∃ N f : E 3 → ℝ,
    normConditions N δ ∧ quartic f ∧ convexMinimum f ∧
    (∀ x, x ≠ 0 → positive (hess f x)) ∧
    oneNullDirection (hess f 0) ∧ quarticCrossings N f

theorem statement : Statement := sorry

end GradientDynamics.S17
