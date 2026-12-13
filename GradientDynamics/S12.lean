module

public import GradientDynamics.Directions

@[expose] public section

open Set Filter GradientDynamics.Directions
open scoped Topology
noncomputable section
namespace GradientDynamics.S12

/-- Velocity oriented toward the endpoint under consideration. -/
def toward {n : ℕ} (x : ℝ → E n) (right : Bool) (t : ℝ) : E n :=
  if right then deriv x t else -deriv x t

/-- For a convex polynomial potential, any fixed definable symmetric strictly
convex norm suffices for convergence of secant and velocity directions, with
no smoothness assumption on the norm. Oriented toward the chosen endpoint,
the limiting velocity direction is opposite to the secant direction at a
finite limit and agrees with it at infinity. -/
def Statement : Prop :=
  ∀ (M : Tame) (n : ℕ) (N : E n → ℝ) (p : MvPolynomial (Fin n) ℝ)
      (I : Set ℝ) (x : ℝ → E n),
    let F : E n → ℝ := fun y => MvPolynomial.eval y.ofLp p
    HasExp M → StrictNorm N → ScalarOn M univ N → ConvexOn ℝ univ F →
    Descent N univ F I x → (∃ s ∈ I, ∃ t ∈ I, x s ≠ x t) →
    ∀ right : Bool,
      let l := endFilter I right
      ∃ u : E n, ‖u‖ = 1 ∧
        Tendsto (fun t => unitVec (toward x right t)) l (𝓝 u) ∧
        ((∃ b : E n, Tendsto x l (𝓝 b) ∧
          Tendsto (fun t => unitVec (x t - b)) l (𝓝 (-u))) ∨
         (Tendsto (fun t => ‖x t‖) l atTop ∧
          ∀ b : E n, Tendsto (fun t => unitVec (x t - b)) l (𝓝 u)))

theorem statement : Statement := sorry
end GradientDynamics.S12
