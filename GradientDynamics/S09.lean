module

public import GradientDynamics.Directions

@[expose] public section

open Set Filter GradientDynamics.Directions
noncomputable section
namespace GradientDynamics.S09

/-- Every Clarke descent trajectory of a locally Lipschitz definable potential
has finite spherical length about each reference point, summed over the intervals
on which the trajectory avoids the point. Its hit set is an interval or empty.
At either end the direction converges whenever the point is eventually avoided. -/
def Statement : Prop :=
  ∀ (M : Tame) (n : ℕ) (U : Set (E n)) (F : E n → ℝ)
      (I : Set ℝ) (x : ℝ → E n),
    IsOpen U → M.set U → ScalarOn M U F → LocallyLipschitzOn U F →
    ClarkeFlow U F I x →
    ∀ a : E n,
      finiteLengthOn {t | t ∈ I ∧ x t ≠ a} (fun t => unitVec (x t - a)) ∧
      ({t | t ∈ I ∧ x t = a} : Set ℝ).OrdConnected ∧
      ∀ right : Bool, (∀ᶠ t in endFilter I right, x t ≠ a) →
        directionAt x a (endFilter I right)

theorem statement : Statement := sorry
end GradientDynamics.S09
