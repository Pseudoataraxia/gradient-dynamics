module

public import GradientDynamics.Counterexamples

@[expose] public section

open Filter Set
open scoped Topology

noncomputable section
namespace GradientDynamics.S15
open GradientDynamics.Examples

def reference (x : E 2) : ℝ :=
  Real.sqrt (1 + x 0 ^ 2) - x 0 + x 1 ^ 2 / 2

/-- A strictly convex real analytic potential on the plane with globally Lipschitz
gradient and unattained infimum zero. Every initial point gives escape in the same
direction with infinitely many transverse crossings of the same line. -/
def Statement : Prop :=
  ∃ (c : ℝ) (C : ℕ → ℝ), 0 < c ∧ ∀ δ : ℝ, 0 < δ → δ < 1 →
    ∃ f : E 2 → ℝ,
      AnalyticOnNhd ℝ f univ ∧ StrictConvexOn ℝ univ f ∧
      (∃ K : ℝ, ∀ x y, ‖grad f x - grad f y‖ ≤ K * ‖x - y‖) ∧
      (∀ x, 0 < f x) ∧ (∀ ε : ℝ, 0 < ε → ∃ x, f x < ε) ∧
      comparable f reference (1 - δ) (1 + δ) ∧
      gaussianBounds f reference δ c C ∧
      (∀ M : Tame, ¬ ScalarOn M univ f) ∧
      ∀ a : E 2, ∃ X : ℝ → E 2,
        uniqueForward (forward (fun x => -grad f x) a) X ∧
        Tendsto (fun t => X t 0) atTop atTop ∧
        Tendsto (fun t => X t 1) atTop (𝓝 0) ∧
        crosses (fun t => X t 1)

theorem statement : Statement := sorry

end GradientDynamics.S15
