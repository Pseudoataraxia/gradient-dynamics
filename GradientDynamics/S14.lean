module

public import GradientDynamics.Directions

@[expose] public section

open Set Filter GradientDynamics.Directions
open scoped Topology ContDiff RealInnerProductSpace
noncomputable section
namespace GradientDynamics.S14

/-- The state stays off zero and its unit direction admits a continuous
angular lift tending to infinity in a fixed two-dimensional plane. -/
def winds {n : ℕ} (x : ℝ → E n) : Prop :=
  ∃ (u v : E n) (θ : ℝ → ℝ),
    ‖u‖ = 1 ∧ ‖v‖ = 1 ∧ inner ℝ u v = 0 ∧
    ContinuousOn θ (Ioi 0) ∧ Tendsto θ atTop atTop ∧
    ∀ t : ℝ, 0 < t → x t ≠ 0 ∧
      unitVec (x t) = Real.cos (θ t) • u + Real.sin (θ t) • v

/-- For every 0 < p ≤ 1 in dimensions two and three, a perturbed gradient
trajectory can converge to the origin while turning infinitely often, even
when the absolute forcing tail is little-o of the energy scale. The potential
and continuous state forcing are definable with restricted analytic functions
and exp. The forcing as a function of time is evaluated along the solution. -/
def Statement : Prop :=
  ∀ (n : ℕ) (p : ℝ), (n = 2 ∨ n = 3) → 0 < p → p ≤ 1 →
    ∃ (F : E n → ℝ) (g : E n → E n) (x : ℝ → E n),
      ranexpScalar F ∧ ContDiff ℝ 1 F ∧ F 0 = 0 ∧ grad F 0 = 0 ∧
      Continuous g ∧ g 0 = 0 ∧
      (∀ i : Fin n, ranexpScalar (fun y => (g y).ofLp i)) ∧
      forcedFlow univ F (Ioi 0) x (g ∘ x) ∧
      Tendsto x atTop (𝓝 0) ∧ winds x ∧
      ∀ ε : ℝ, 0 < ε → ∀ᶠ t in atTop,
        tailBound (Ioi 0) (g ∘ x) t (ε * energyScale p (F (x t)))

theorem statement : Statement := sorry
end GradientDynamics.S14
