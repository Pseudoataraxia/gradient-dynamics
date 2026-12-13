module

public import GradientDynamics.Metrics

@[expose] public section

open Set GradientDynamics.Metrics
namespace GradientDynamics.S26

/-- On a possibly unbounded convex open domain, the Hessian of a definable
C² mirror potential may serve as the metric under uniform two-sided bounds.
No Lipschitz bound on this Hessian is imposed. -/
def Statement : Prop :=
  ∀ (M : Tame) (n : ℕ) (U : Set (E n)) (F ψ : E n → ℝ),
    IsOpen U → M.set U → Convex ℝ U →
    ScalarOn M U F → ContDiffOn ℝ 1 F U →
    ScalarOn M U ψ → ContDiffOn ℝ 2 ψ U →
    let G := fun y => fderiv ℝ (grad ψ) y
    elliptic M U G →
    ∀ (I : Set ℝ) (x : ℝ → E n),
    solution U F G (fun _ _ => 1) I x → NonOscillating M I x

theorem statement : Statement := sorry

end GradientDynamics.S26
