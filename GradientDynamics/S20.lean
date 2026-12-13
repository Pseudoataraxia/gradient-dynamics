module

public import GradientDynamics.Counterexamples

@[expose] public section

open Filter Set
open scoped Topology

noncomputable section
namespace GradientDynamics.S20
open GradientDynamics.Examples

abbrev Space (n : ℕ) := E (n + 2)
abbrev Op (n : ℕ) := Space n →L[ℝ] Space n
variable {n : ℕ}

structure Data (n : ℕ) where
  a : ℝ
  b : ℝ
  c : Fin (n + 1) → ℝ
  a_pos : 0 < a
  b_lower : -a < b
  b_neg : b < 0
  c_pos : ∀ j, 0 < c j

def probability (v : ℝ) : ℝ := 1 / (1 + Real.exp v)

def potential (P : Data n) (x : Space n) : ℝ :=
  let p := probability (x 0)
  P.a * p + P.b * p ^ 2 + p ^ 2 * ∑ j, P.c j * probability (x j.succ)

def region (P : Data n) : Set (Space n) :=
  let A := |P.b| + ∑ j, P.c j
  let B := Real.sqrt (∑ j, (P.c j) ^ 2) / 4
  {x | probability (x 0) < min (1 / 4) (min (P.a / (8 * A)) (P.a / (8 * B)))}

def nearIdentity (A : Space n → Op n) (δ : ℝ) : Prop :=
  AnalyticOnNhd ℝ A univ ∧ (∀ x, positive (A x)) ∧
  ∃ c : ℝ, c < min δ (1 / 2) ∧
    ∀ x, ‖A x - ContinuousLinearMap.id ℝ (Space n)‖ ≤ c

def oscillates (X : ℝ → Space n) (v w : Space n) : Prop :=
  Tendsto (fun t => X t 0) atTop atTop ∧
  ∃ s t : ℕ → ℝ, Tendsto s atTop atTop ∧ Tendsto t atTop atTop ∧
    Tendsto (fun k => unitVector (X (s k))) atTop (𝓝 v) ∧
    Tendsto (fun k => unitVector (X (t k))) atTop (𝓝 w) ∧
    Tendsto (fun k => probability (X (s k) 1)) atTop (𝓝 1) ∧
    Tendsto (fun k => probability (X (t k) 1)) atTop (𝓝 0)

def euclideanLimit (X : ℝ → Space n) : Prop :=
  Tendsto (fun t => X t 0) atTop atTop ∧
  Tendsto (fun t => unitVector (X t)) atTop
    (𝓝 (EuclideanSpace.basisFun (Fin (n + 2)) ℝ 0)) ∧
  ∀ j : Fin (n + 1), ∃ c : ℝ, Tendsto (fun t => X t j.succ) atTop (𝓝 c)

/-- In every dimension at least two, an analytic Hessian and its inverse can
both be uniformly close to the identity while the inverse-Hessian descent
has two distinct limiting directions along subsequences. Euclidean descent
for the same loss and initial data has a limiting direction. -/
def Statement : Prop :=
  ∀ (n : ℕ) (P : Data n) (δ : ℝ), 0 < δ →
    (region P).Nonempty ∧ IsOpen (region P) ∧
    ∃ (ψ : Space n → ℝ) (M : Space n → Op n) (v w : Space n),
      AnalyticOnNhd ℝ ψ univ ∧ nearIdentity (hess ψ) δ ∧ nearIdentity M δ ∧
      (∀ x u, hess ψ x (M x u) = u ∧ M x (hess ψ x u) = u) ∧
      v ≠ w ∧ ∀ a ∈ region P,
        (∃ X, uniqueForward (forward (fun x => M x (-grad (potential P) x)) a) X ∧
          oscillates X v w) ∧
        (∃ Y, uniqueForward (forward (fun x => -grad (potential P) x) a) Y ∧
          euclideanLimit Y)

theorem statement : Statement := sorry

end GradientDynamics.S20
