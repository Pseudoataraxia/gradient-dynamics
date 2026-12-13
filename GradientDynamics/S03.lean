module

public import GradientDynamics.Hits

@[expose] public section

open MeasureTheory
open scoped RealInnerProductSpace

namespace GradientDynamics.S03

/-- A definable embedded C¹ chart on which the potential is C¹.
The chart dimension may be zero. -/
structure Patch (M : Tame) (n : ℕ) (f : E n → ℝ) where
  d : ℕ
  source : Set (E d)
  chart : E d → E n
  inverse : E n → E d
  source_open : IsOpen source
  source_definable : M.set source
  chart_definable : ∀ i : Fin n, ScalarOn M source (fun u => (chart u).ofLp i)
  chart_smooth : ContDiffOn ℝ 1 chart source
  immersion : ∀ u ∈ source, Function.Injective (fderiv ℝ chart u)
  left_inverse : ∀ u ∈ source, inverse (chart u) = u
  inverse_continuous : ContinuousOn inverse (chart '' source)
  potential_smooth : ContDiffOn ℝ 1 (f ∘ chart) source

/-- The velocity is tangent and its negative represents the differential
of the restricted potential in the induced Euclidean metric. -/
def TangentialVelocity {M : Tame} {n : ℕ} {f : E n → ℝ}
    (P : Patch M n f) (y v : E n) : Prop :=
  ∃ u ∈ P.source, P.chart u = y ∧
    (∃ w : E P.d, fderiv ℝ P.chart u w = v) ∧
    ∀ h : E P.d, fderiv ℝ (f ∘ P.chart) u h = ⟪-v, fderiv ℝ P.chart u h⟫

/-- On a definable set covered by finitely many definable C¹ patches, let a
continuous definable potential be C¹ on each patch. Every locally absolutely
continuous trajectory following a negative tangential gradient almost everywhere
is non-oscillating. At a meeting of patches, any incident patch may be used. -/
def Statement : Prop :=
  ∀ (M : Tame) (n : ℕ) (D : Set (E n)) (f : E n → ℝ),
    M.set D → ScalarOn M D f → ContinuousOn f D →
    ∀ (k : ℕ) (P : Fin k → Patch M n f),
    (∀ y, y ∈ D ↔ ∃ i, y ∈ (P i).chart '' (P i).source) →
    ∀ (I : Set ℝ) (x : ℝ → E n),
    I.OrdConnected → ContinuousOn x I → Set.MapsTo x I D → LocAC I x →
    (∀ᵐ t ∂(volume.restrict (interior I)),
      ∃ (v : E n) (i : Fin k), HasDerivAt x v t ∧ TangentialVelocity (P i) (x t) v) →
    NonOscillating M I x

theorem statement : Statement := sorry

end GradientDynamics.S03
