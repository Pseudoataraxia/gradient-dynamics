module

public import Mathlib

@[expose] public section

/-! Shared definitions for the statement catalogue. Coordinates in a space-time
point are ordered (time, space). All definability allows real parameters. -/

noncomputable section
open Set Filter MeasureTheory
open scoped Topology RealInnerProductSpace

namespace GradientDynamics

abbrev E (n : ℕ) := EuclideanSpace ℝ (Fin n)

def pair {n : ℕ} (t : ℝ) (x : E n) : E (n+1) :=
  WithLp.toLp 2 (Fin.cons t x.ofLp)

def join {m n : ℕ} (x : E m) (y : E n) : E (m+n) :=
  WithLp.toLp 2 (Fin.append x.ofLp y.ofLp)

/-- An o-minimal expansion of the real field, in the language of definable
sets in each arity. Coordinate pullbacks allow repetition, permutations and
dummy variables. Together with projection and Boolean operations these
implement first-order quantification. Real coefficients allow parameters. -/
structure Tame where
  set : {n : ℕ} → Set (E n) → Prop
  polynomial : ∀ {n : ℕ} (p : MvPolynomial (Fin n) ℝ),
    set {x : E n | 0 ≤ MvPolynomial.eval x.ofLp p}
  inter : ∀ {n : ℕ} {A B : Set (E n)}, set A → set B → set (A ∩ B)
  compl : ∀ {n : ℕ} {A : Set (E n)}, set A → set Aᶜ
  pull : ∀ {m n : ℕ} (σ : Fin n → Fin m) {A : Set (E n)}, set A →
    set {x : E m | (WithLp.toLp 2 (fun i => x.ofLp (σ i)) : E n) ∈ A}
  project : ∀ {n : ℕ} {A : Set (E (n+1))}, set A →
    set {x : E n | ∃ t : ℝ, pair t x ∈ A}
  minimal : ∀ {A : Set (E 1)}, set A →
    ∃ (k : ℕ) (J : Fin k → Set ℝ), (∀ i, (J i).OrdConnected) ∧
      ∀ x : E 1, x ∈ A ↔ ∃ i, x.ofLp 0 ∈ J i

def ScalarOn (M : Tame) {n : ℕ} (U : Set (E n)) (f : E n → ℝ) : Prop :=
  M.set {z : E (n+1) | ∃ y ∈ U, z = pair (f y) y}

def HasRestrictedAnalytic (M : Tame) : Prop :=
  ∀ (n : ℕ) (f : E n → ℝ),
    AnalyticOnNhd ℝ f {x | ∀ i, |x.ofLp i| ≤ 1} →
    ScalarOn M {x | ∀ i, |x.ofLp i| ≤ 1} f

def HasExp (M : Tame) : Prop :=
  ScalarOn M univ (fun x : E 1 => Real.exp (x.ofLp 0))

def grad {n : ℕ} (f : E n → ℝ) (x : E n) : E n := gradient f x

def OpenInterval (I : Set ℝ) : Prop := I.Nonempty ∧ IsOpen I ∧ I.OrdConnected

def Flow {n : ℕ} (U : Set (E n)) (f : E n → ℝ) (I : Set ℝ) (x : ℝ → E n) : Prop :=
  OpenInterval I ∧ MapsTo x I U ∧ ContDiffOn ℝ 1 x I ∧
  ∀ t ∈ I, HasDerivAt x (-grad f (x t)) t

/-- Absolute continuity on each compact subinterval. -/
def LocAC {n : ℕ} (I : Set ℝ) (x : ℝ → E n) : Prop :=
  ∀ a b : ℝ, a ≤ b → Icc a b ⊆ I → AbsolutelyContinuousOnInterval x a b

def Clarke {n : ℕ} (U : Set (E n)) (f : E n → ℝ) (y : E n) : Set (E n) :=
  closure (convexHull ℝ {v | ∃ z : ℕ → E n,
    (∀ i, z i ∈ U ∧ DifferentiableAt ℝ f (z i)) ∧
    Tendsto z atTop (𝓝 y) ∧ Tendsto (fun i => grad f (z i)) atTop (𝓝 v)})

def ClarkeFlow {n : ℕ} (U : Set (E n)) (f : E n → ℝ)
    (I : Set ℝ) (x : ℝ → E n) : Prop :=
  OpenInterval I ∧ MapsTo x I U ∧ LocAC I x ∧
  ∀ᵐ t ∂(volume.restrict I), ∃ v ∈ Clarke U f (x t), HasDerivAt x (-v) t

/-- A symmetric norm with a strictly convex unit ball. -/
def StrictNorm {n : ℕ} (N : E n → ℝ) : Prop :=
  (∀ x, 0 ≤ N x) ∧ (∀ x, N x = 0 ↔ x = 0) ∧
  (∀ (a : ℝ) x, N (a • x) = |a| * N x) ∧
  (∀ x y, N (x + y) ≤ N x + N y) ∧
  ∀ x y, N x = 1 → N y = 1 → x ≠ y → N ((2 : ℝ)⁻¹ • (x + y)) < 1

/-- The velocity minimizes the sum of the linearized potential and half
the squared norm. The norm is fixed throughout the trajectory. -/
def Descent {n : ℕ} (N : E n → ℝ) (U : Set (E n)) (f : E n → ℝ)
    (I : Set ℝ) (x : ℝ → E n) : Prop :=
  OpenInterval I ∧ MapsTo x I U ∧ ContDiffOn ℝ 1 x I ∧
  ∀ t ∈ I, ∃ v, HasDerivAt x v t ∧ ∀ w : E n,
    ⟪grad f (x t), v⟫ + N v ^ 2 / 2 ≤ ⟪grad f (x t), w⟫ + N w ^ 2 / 2

end GradientDynamics
