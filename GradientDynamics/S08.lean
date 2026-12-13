module

public import GradientDynamics.Basic

@[expose] public section

open scoped RealInnerProductSpace

namespace GradientDynamics.S08

/-- The matrix of a constant inner product in Euclidean coordinates. -/
def Metric (A : E 3 →ₗ[ℝ] E 3) : Prop :=
  (∀ v w : E 3, ⟪A v, w⟫ = ⟪v, A w⟫) ∧
  ∀ v : E 3, v ≠ 0 → 0 < ⟪A v, v⟫

/-- Isolated times include tangencies and exclude intervals in the plane. -/
def IsolatedHit (I : Set ℝ) (x : ℝ → E 3) (a : E 3) (b t : ℝ) : Prop :=
  t ∈ I ∧ ⟪a, x t⟫ = b ∧
    ∃ ε : ℝ, 0 < ε ∧ ∀ s ∈ I, |s - t| < ε → ⟪a, x s⟫ = b → s = t

/-- In dimension three, a bound depending only on the polynomial degree
controls the number of isolated intersection times with any affine plane.
It is uniform over all real coefficients, constant inner products, initial
conditions and open solution intervals, including maximal intervals. -/
def Statement : Prop :=
  ∀ k : ℕ, 1 ≤ k → ∃ N : ℕ,
    ∀ p : MvPolynomial (Fin 3) ℝ, p.totalDegree ≤ k →
    ∀ A : E 3 →ₗ[ℝ] E 3, Metric A →
    ∀ (I : Set ℝ) (x : ℝ → E 3), IsOpen I → I.OrdConnected →
    (∀ t ∈ I, ∃ v : E 3, HasDerivAt x v t ∧
      A v = -grad (fun y : E 3 => MvPolynomial.eval y.ofLp p) (x t)) →
    ∀ a : E 3, a ≠ 0 → ∀ b : ℝ,
    ∃ times : Fin N → ℝ, ∀ t : ℝ, IsolatedHit I x a b t → ∃ i, times i = t

theorem statement : Statement := sorry

end GradientDynamics.S08
