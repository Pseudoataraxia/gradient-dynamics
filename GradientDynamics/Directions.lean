module

public import GradientDynamics.Basic

@[expose] public section

/-! Definitions for spherical length, directions and perturbations. -/
open Set Filter MeasureTheory
open scoped Topology RealInnerProductSpace ContDiff
noncomputable section
namespace GradientDynamics.Directions

variable {n : ℕ}

/-- Approach an endpoint from inside the interval, allowing infinite endpoints. -/
def endFilter (I : Set ℝ) (right : Bool) : Filter ℝ :=
  Filter.map (fun t : {s : ℝ // s ∈ interior I} => (t : ℝ))
    (if right then atTop else atBot)

/-- Euclidean normalization. We use it for directions only away from zero. -/
def unitVec (v : E n) : E n := ‖v‖⁻¹ • v

def directionAt (x : ℝ → E n) (a : E n) (l : Filter ℝ) : Prop :=
  ∃ u : E n, ‖u‖ = 1 ∧
    Tendsto (fun t => unitVec (x t - a)) l (𝓝 u)

/-- Bound all finite sums of chords on ordered subintervals of D with disjoint
interiors. This sums the lengths on the components without charging for gaps. -/
def finiteLengthOn (D : Set ℝ) (x : ℝ → E n) : Prop :=
  ∃ C : ℝ, 0 ≤ C ∧ ∀ (k : ℕ) (a b : ℕ → ℝ),
    (∀ i < k, a i ≤ b i ∧ Icc (a i) (b i) ⊆ D) →
    (∀ i : ℕ, i + 1 < k → b i ≤ a (i + 1)) →
    (∑ i ∈ Finset.range k, ‖x (b i) - x (a i)‖) ≤ C

/-- Local Hölder continuity of the derivative on the punctured space.
At exponent one this is local Lipschitz continuity. -/
def regularNorm (N : E n → ℝ) (α : ℝ) : Prop :=
  (∀ v : E n, v ≠ 0 → DifferentiableAt ℝ N v) ∧
  ∀ v : E n, v ≠ 0 → ∃ r C : ℝ, 0 < r ∧ r < ‖v‖ ∧ 0 ≤ C ∧
    ∀ y ∈ Metric.ball v r, ∀ z ∈ Metric.ball v r,
      ‖fderiv ℝ N y - fderiv ℝ N z‖ ≤ C * Real.rpow ‖y - z‖ α

/-- The ordered real field is the smallest such structure. -/
def semialgebraicScalar (f : E n → ℝ) : Prop :=
  ∀ M : Tame, ScalarOn M univ f

/-- Definability in the real field with restricted analytic functions and exp. -/
def ranexpScalar (f : E n → ℝ) : Prop :=
  ∀ M : Tame, HasRestrictedAnalytic M → HasExp M → ScalarOn M univ f

/-- A perturbed trajectory with locally integrable forcing. Time runs toward
the right endpoint of I, which may be finite or infinite. -/
def forcedFlow (U : Set (E n)) (F : E n → ℝ) (I : Set ℝ)
    (x f : ℝ → E n) : Prop :=
  I.OrdConnected ∧ IsOpen I ∧ I.Nonempty ∧ MapsTo x I U ∧ LocAC I x ∧
  (∀ a b : ℝ, a ≤ b → Icc a b ⊆ I → IntegrableOn f (Icc a b)) ∧
  (∀ᵐ t ∂volume.restrict I, HasDerivAt x (-grad F (x t) + f t) t)

/-- Absolute forcing budget after t. Integrability is required explicitly
so that a divergent tail cannot qualify via the totalized integral. -/
def tailBound (I : Set ℝ) (f : ℝ → E n) (t B : ℝ) : Prop :=
  IntegrableOn f (I ∩ Ici t) ∧ (∫ s in I ∩ Ici t, ‖f s‖) ≤ B

/-- The reference potential value is zero. -/
def energyScale (p E₀ : ℝ) : ℝ :=
  if E₀ = 0 then 0 else |E₀| / Real.rpow (Real.log (1 / |E₀|)) p

end GradientDynamics.Directions
