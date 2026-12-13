module

public import GradientDynamics.Hits

@[expose] public section

namespace GradientDynamics.S06

/-- Every real polynomial potential in any finite dimension has non-oscillating
Euclidean negative gradient trajectories on their full intervals of existence,
including trajectories escaping to infinity in finite time. -/
def Statement : Prop :=
  ∀ (M : Tame) (n : ℕ) (p : MvPolynomial (Fin n) ℝ) (I : Set ℝ) (x : ℝ → E n),
    Flow Set.univ (fun y : E n => MvPolynomial.eval y.ofLp p) I x →
    NonOscillating M I x

theorem statement : Statement := sorry

end GradientDynamics.S06
