module

public import GradientDynamics.Hits

@[expose] public section

open MeasureTheory

namespace GradientDynamics.S05

/-- For an everywhere differentiable definable potential on an open set,
non-oscillation holds both for locally absolutely continuous solutions of
the gradient equation almost everywhere and for pointwise differentiable
solutions. No continuity of the gradient is required. -/
def Statement : Prop :=
  ∀ (M : Tame) (n : ℕ) (U : Set (E n)) (f : E n → ℝ),
    IsOpen U → M.set U → ScalarOn M U f → (∀ y ∈ U, DifferentiableAt ℝ f y) →
    ∀ (I : Set ℝ) (x : ℝ → E n),
    I.OrdConnected → ContinuousOn x I → Set.MapsTo x I U →
    ((LocAC I x ∧ ∀ᵐ t ∂(volume.restrict (interior I)), HasDerivAt x (-grad f (x t)) t) ∨
      (∀ t ∈ interior I, HasDerivAt x (-grad f (x t)) t)) →
    NonOscillating M I x

theorem statement : Statement := sorry

end GradientDynamics.S05
