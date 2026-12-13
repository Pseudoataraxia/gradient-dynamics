module

public import GradientDynamics.Hits

@[expose] public section

open Set MeasureTheory
open scoped RealInnerProductSpace
namespace GradientDynamics.S30

/-- A definable immersion induces a metric by pulling back the Euclidean
inner product. Even for a time-dependent potential, space-time tests of a
solution have finitely many components. The immersion need not be injective. -/
def Statement : Prop :=
  ∀ (M : Tame) (n m : ℕ) (U : Set (E n)) (Q : E n → E m)
      (F : E (n+1) → ℝ),
    IsOpen U → M.set U → ContDiffOn ℝ 1 Q U →
    (∀ i : Fin m, ScalarOn M U (fun y => Q y i)) →
    (∀ y ∈ U, Function.Injective (fderiv ℝ Q y)) →
    let D := {z : E (n+1) | ∃ (t : ℝ) (y : E n), y ∈ U ∧ z = pair t y}
    ScalarOn M D F → ContDiffOn ℝ 1 F D →
    ∀ (I : Set ℝ) (x : ℝ → E n), OpenInterval I → MapsTo x I U → LocAC I x →
    (∀ᵐ t ∂(volume.restrict I), ∃ v, HasDerivAt x v t ∧
      ∀ w : E n, ⟪fderiv ℝ Q (x t) v, fderiv ℝ Q (x t) w⟫ =
        -(fderiv ℝ (fun y : E n => F (pair t y)) (x t) w)) →
    NonOscillating M I x

theorem statement : Statement := sorry

end GradientDynamics.S30
