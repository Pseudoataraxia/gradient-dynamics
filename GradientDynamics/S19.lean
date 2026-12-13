module

public import GradientDynamics.Counterexamples

@[expose] public section

open Filter Set
open scoped Topology ContDiff

noncomputable section
namespace GradientDynamics.S19
open GradientDynamics.Examples

abbrev Op := E 3 →L[ℝ] E 3

def potential (x : E 3) : ℝ := x 0 ^ 4 / 4 + (x 1 ^ 2 + x 2 ^ 2) / 2

def holderOn (U : Set (E 3)) (A : E 3 → Op) (α : ℝ) : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ x ∈ U, ∀ y ∈ U,
    ‖A x - A y‖ ≤ C * Real.rpow ‖x - y‖ α

def regularity (U : Set (E 3)) (A : E 3 → Op) (α δ : ℝ) : Prop :=
  (∀ (M : Tame) (v : E 3) (i : Fin 3), ScalarOn M U (fun x => A x v i)) ∧
  (∀ x ∈ U, positive (A x) ∧ ‖A x - ContinuousLinearMap.id ℝ (E 3)‖ ≤ δ) ∧
  (∀ x ∈ U, x ≠ 0 → AnalyticAt ℝ A x) ∧
  DifferentiableOn ℝ A U ∧ A 0 = ContinuousLinearMap.id ℝ (E 3) ∧
  HasFDerivAt A (0 : E 3 →L[ℝ] Op) 0 ∧
  holderOn U A α ∧ (∀ β : ℝ, α < β → ¬ holderOn U A β)

def velocity (M : E 3 → Op) (x : E 3) : E 3 := M x (-grad potential x)

def trajectory (U : Set (E 3)) (M : E 3 → Op) (a : E 3) (X : ℝ → E 3) : Prop :=
  MapsTo X (Ici 0) U ∧ forward (velocity M) a X

/-- With one fixed strictly convex quartic, a differentiable semialgebraic
metric and its inverse can have optimal Hölder exponent 1 − 1/m and lie
arbitrarily close to the identity. The velocity field is C¹. Secants converge
but the trajectories cross each of two coordinate planes infinitely often. -/
def Statement : Prop :=
  StrictConvexOn ℝ univ potential ∧
  ∀ (m : ℕ), 3 ≤ m → ∀ δ : ℝ, 0 < δ →
    ∃ (U : Set (E 3)) (G M : E 3 → Op),
      IsOpen U ∧ Convex ℝ U ∧ Bornology.IsBounded U ∧ (0 : E 3) ∈ U ∧
      regularity U G (1 - (m : ℝ)⁻¹) δ ∧ regularity U M (1 - (m : ℝ)⁻¹) δ ∧
      (∀ x ∈ U, ∀ v, G x (M x v) = v ∧ M x (G x v) = v) ∧
      ContDiffOn ℝ 1 (velocity M) U ∧
      ∀ a ∈ U, 0 < a 0 → (a 1 ≠ 0 ∨ a 2 ≠ 0) →
        ∃ X : ℝ → E 3, uniqueForward (trajectory U M a) X ∧
          Tendsto X atTop (𝓝 0) ∧
          Tendsto (fun t => unitVector (X t)) atTop
            (𝓝 (EuclideanSpace.basisFun (Fin 3) ℝ 0)) ∧
          crosses (fun t => X t 1) ∧ crosses (fun t => X t 2)

theorem statement : Statement := sorry

end GradientDynamics.S19
