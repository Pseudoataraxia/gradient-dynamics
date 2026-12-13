module

public import GradientDynamics.Basic

@[expose] public section

open Set
open scoped RealInnerProductSpace
noncomputable section

namespace GradientDynamics.Planes

abbrev Poly := MvPolynomial (Fin 3) ℝ

def solution (p : Poly) (I : Set ℝ) (x : ℝ → E 3) : Prop :=
  Flow univ (fun z => MvPolynomial.eval z.ofLp p) I x

def height (x : ℝ → E 3) (a : E 3) (b : ℝ) (t : ℝ) : ℝ := ⟪a, x t⟫ - b

def isolated (I : Set ℝ) (h : ℝ → ℝ) (t : ℝ) : Prop :=
  t ∈ I ∧ h t = 0 ∧ ∃ δ : ℝ, 0 < δ ∧ ∀ s ∈ I, |s - t| < δ → h s = 0 → s = t

def attained (k r : ℕ) : Prop :=
  ∃ (p : Poly) (I : Set ℝ) (x : ℝ → E 3) (a : E 3) (b : ℝ) (t : Fin r → ℝ),
    p.totalDegree = k ∧ solution p I x ∧ a ≠ 0 ∧ Function.Injective t ∧
    ∀ i, t i ∈ I ∧ height x a b (t i) = 0 ∧ deriv (height x a b) (t i) ≠ 0

end GradientDynamics.Planes
