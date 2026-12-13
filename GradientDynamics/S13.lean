module

public import GradientDynamics.Directions

@[expose] public section

open Set Filter GradientDynamics.Directions
open scoped Topology ContDiff
noncomputable section
namespace GradientDynamics.S13

/-- In dimensions two and three, suppose a perturbed definable C¹ gradient
trajectory converges to a critical point at the origin. If the remaining
absolute forcing integral is bounded by a constant times the absolute energy
gap divided by the p-th power of its logarithmic inverse, with p > 1, then
the trajectory is eventually zero or its secant direction converges. -/
def Statement : Prop :=
  ∀ (M : Tame) (n : ℕ) (p : ℝ) (U : Set (E n)) (F : E n → ℝ)
      (I : Set ℝ) (x f : ℝ → E n),
    HasExp M → (n = 2 ∨ n = 3) → 1 < p →
    IsOpen U → (0 : E n) ∈ U → M.set U → ScalarOn M U F →
    ContDiffOn ℝ 1 F U → F 0 = 0 → grad F 0 = 0 →
    forcedFlow U F I x f →
    let l := endFilter I true
    Tendsto x l (𝓝 0) →
    (∃ C : ℝ, 0 < C ∧ ∀ᶠ t in l,
      tailBound I f t (C * energyScale p (F (x t)))) →
    (∀ᶠ t in l, x t = 0) ∨ directionAt x 0 l

theorem statement : Statement := sorry
end GradientDynamics.S13
