module

public import GradientDynamics.Hits

@[expose] public section

open Filter
open scoped Topology

namespace GradientDynamics.S07

/-- An endpoint of an open interval, approached from inside the interval. -/
def AtEnd (I : Set ℝ) (l : Filter ℝ) : Prop :=
  I ∈ l ∧ (l = atTop ∨ l = atBot ∨
    (∃ T : ℝ, l = 𝓝[<] T ∧ I ⊆ Set.Iio T) ∨
    (∃ T : ℝ, l = 𝓝[>] T ∧ I ⊆ Set.Ioi T))

/-- If a gradient trajectory of a real analytic potential has a finite cluster
point inside the domain at either time endpoint, it converges to that point.
Every space-time test definable in an o-minimal expansion containing restricted
analytic functions has eventually constant membership at that endpoint. -/
def Statement : Prop :=
  ∀ (M : Tame), HasRestrictedAnalytic M →
    ∀ (n : ℕ) (U : Set (E n)) (f : E n → ℝ),
    IsOpen U → AnalyticOnNhd ℝ f U →
    ∀ (I : Set ℝ) (x : ℝ → E n), Flow U f I x →
    ∀ (l : Filter ℝ), AtEnd I l → ∀ a ∈ U, ClusterPt a (Filter.map x l) →
    Tendsto x l (𝓝 a) ∧
    ∀ S : Set (E (n + 1)), M.set S →
      (∀ᶠ t in l, pair t (x t) ∈ S) ∨ (∀ᶠ t in l, pair t (x t) ∉ S)

theorem statement : Statement := sorry

end GradientDynamics.S07
