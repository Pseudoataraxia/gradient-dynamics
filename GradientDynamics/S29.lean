module

public import GradientDynamics.Filippov
public import GradientDynamics.Directions

@[expose] public section

open Set Filter MeasureTheory GradientDynamics.Filippov GradientDynamics.Directions
open scoped Topology
namespace GradientDynamics.S29

/-- Lower semicontinuity alone allows a semialgebraic planar potential
with a unique minimum and an oscillating finite-length Filippov trajectory.
The classical gradient equation holds almost everywhere along the path. -/
def Statement : Prop :=
  ∃ (F : E 2 → ℝ) (x : ℝ → E 2),
    semialgebraicScalar F ∧ LowerSemicontinuous F ∧ ¬ Continuous F ∧
    locallyBounded univ F ∧ F 0 = 0 ∧ (∀ y, y ≠ 0 → 0 < F y) ∧
    path univ F (Ioi 0) x ∧ finiteLengthOn (Ioi 0) x ∧
    Tendsto x atTop (𝓝 0) ∧
    (∀ᵐ t ∂(volume.restrict (Ioi (0 : ℝ))),
      DifferentiableAt ℝ F (x t) ∧ HasDerivAt x (-grad F (x t)) t) ∧
    (∀ M : Tame, ¬ NonOscillating M (Ioi 0) x)

theorem statement : Statement := sorry

end GradientDynamics.S29
