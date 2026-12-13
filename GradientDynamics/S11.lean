module

public import GradientDynamics.Directions

@[expose] public section

open Set Filter GradientDynamics.Directions
open scoped Topology ContDiff
noncomputable section
namespace GradientDynamics.S11

/-- The unit circle in the first two coordinates. -/
def circle : Set (E 5) :=
  {v | ‖v‖ = 1 ∧ ∀ i : Fin 5, 2 ≤ i.val → v.ofLp i = 0}

/-- For every exponent strictly between zero and one, a five-dimensional
semialgebraic symmetric strictly convex norm, locally C¹,α off zero and
arbitrarily close to Euclidean, admits a smooth definable potential with a
finite-length trajectory converging to zero whose secant directions accumulate
on an entire circle. -/
def Statement : Prop :=
  ∀ α ε : ℝ, 0 < α → α < 1 → 0 < ε →
    ∃ (N F : E 5 → ℝ) (x : ℝ → E 5),
      StrictNorm N ∧ semialgebraicScalar N ∧ regularNorm N α ∧
      (∀ v : E 5, (1 - ε) * ‖v‖ ≤ N v ∧ N v ≤ (1 + ε) * ‖v‖) ∧
      ranexpScalar F ∧ ContDiff ℝ ∞ F ∧ F 0 = 0 ∧
      Descent N univ F (Ioi 0) x ∧
      (∀ t : ℝ, 0 < t → x t ≠ 0) ∧ finiteLengthOn (Ioi 0) x ∧
      Tendsto x atTop (𝓝 0) ∧
      {v : E 5 | ClusterPt v (Filter.map (fun t => unitVec (x t)) atTop)} = circle

theorem statement : Statement := sorry
end GradientDynamics.S11
