module

public import GradientDynamics.Basic

@[expose] public section

/-! Definitions for the counterexamples. All derivatives, lengths and angles used
to describe initial data and asymptotics are in the ambient Euclidean coordinates. -/

open Filter Set
open scoped Topology ContDiff

noncomputable section
namespace GradientDynamics.Examples

variable {n : ℕ}

def unitVector (v : E n) : E n := ‖v‖⁻¹ • v

def hess (f : E n → ℝ) (x : E n) : E n →L[ℝ] E n :=
  fderiv ℝ (grad f) x

def positive (B : E n →L[ℝ] E n) : Prop :=
  (∀ u v, inner ℝ (B u) v = inner ℝ u (B v)) ∧
  ∀ v, v ≠ 0 → 0 < inner ℝ (B v) v

def comparable (f g : E n → ℝ) (a b : ℝ) : Prop :=
  ∀ x v : E n,
    a * inner ℝ (hess g x v) v ≤ inner ℝ (hess f x v) v ∧
    inner ℝ (hess f x v) v ≤ b * inner ℝ (hess g x v) v

/-- Only times t ≥ 0 are prescribed. -/
def forward (V : E n → E n) (a : E n) (X : ℝ → E n) : Prop :=
  X 0 = a ∧ ∀ t : ℝ, 0 ≤ t → HasDerivWithinAt X (V (X t)) (Ici 0) t

/-- Values at negative times are immaterial for uniqueness. -/
def uniqueForward (P : (ℝ → E n) → Prop) (X : ℝ → E n) : Prop :=
  P X ∧ ∀ Y, P Y → EqOn X Y (Ici 0)

/-- There are arbitrarily late simple zeros. -/
def crosses (f : ℝ → ℝ) : Prop :=
  ∀ T : ℝ, ∃ t : ℝ, 0 < t ∧ T < t ∧ f t = 0 ∧ deriv f t ≠ 0

def quartic (f : E n → ℝ) : Prop :=
  ∃ p : MvPolynomial (Fin n) ℝ, p.totalDegree = 4 ∧
    ∀ x : E n, f x = MvPolynomial.eval (fun i => x i) p

def convexMinimum (f : E n → ℝ) : Prop :=
  StrictConvexOn ℝ univ f ∧ (∀ x, x ≠ 0 → f 0 < f x) ∧
  ∀ B : ℝ, ∃ R : ℝ, ∀ x, R ≤ ‖x‖ → B ≤ f x

def oneNullDirection (B : E n →L[ℝ] E n) : Prop :=
  ∃ u : E n, u ≠ 0 ∧ ∀ v : E n, B v = 0 ↔ ∃ c : ℝ, v = c • u

/-- Definability in every o-minimal expansion includes the pure real field. -/
def normConditions (N : E n → ℝ) (δ : ℝ) : Prop :=
  StrictNorm N ∧ (∀ M : Tame, ScalarOn M univ N) ∧
  (∀ v, v ≠ 0 → AnalyticAt ℝ N v) ∧
  ∀ v, |N v - ‖v‖| ≤ δ * ‖v‖

def normForward (N f : E n → ℝ) (a : E n) (X : ℝ → E n) : Prop :=
  X 0 = a ∧ ContinuousWithinAt X (Ici 0) 0 ∧ Descent N univ f (Ioi 0) X

/-- One common coordinate hyperplane, for an open set of initial data.
The limiting velocity direction has a single degenerate direction for the Hessian
of half the squared norm, despite positive definiteness along the trajectories. -/
def quarticCrossings (N f : E n → ℝ) : Prop :=
  ∃ (U : Set (E n)) (i : Fin n), IsOpen U ∧ U.Nonempty ∧
    ∀ a ∈ U, ∃ X : ℝ → E n, uniqueForward (normForward N f a) X ∧
      Tendsto X atTop (𝓝 0) ∧ crosses (fun t => X t i) ∧
      (∀ t : ℝ, 0 ≤ t →
        positive (hess f (X t)) ∧
        positive (hess (fun v => N v ^ 2 / 2) (derivWithin X (Ici 0) t))) ∧
      ∃ w : E n, ‖w‖ = 1 ∧
        Tendsto (fun t => unitVector (X t)) atTop (𝓝 w) ∧
        Tendsto (fun t => unitVector (deriv X t)) atTop (𝓝 (-w)) ∧
        oneNullDirection (hess (fun v => N v ^ 2 / 2) (-w))

/-- Gaussian decay in every derivative, including order zero. -/
def gaussianBounds (f g : E 2 → ℝ) (δ c : ℝ) (C : ℕ → ℝ) : Prop :=
  ∀ (k : ℕ) (x : E 2),
    ‖iteratedFDeriv ℝ k (f - g) x‖ ≤ C k * δ * Real.exp (-c * ‖x‖ ^ 2)

end GradientDynamics.Examples
