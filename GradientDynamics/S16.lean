module

public import GradientDynamics.Counterexamples

@[expose] public section

open Filter Set
open scoped Topology ContDiff

noncomputable section
namespace GradientDynamics.S16
open GradientDynamics.Examples

def reference (m : ℕ) (x : E 2) : ℝ :=
  x 0 ^ (2 * m) / ((2 * m : ℕ) : ℝ) + x 1 ^ 2 / 2

/-- The local Roumieu Gevrey class, with estimates on every compact set. -/
def gevrey (σ : ℝ) (f : E 2 → ℝ) : Prop :=
  ContDiff ℝ ∞ f ∧ ∀ K : Set (E 2), IsCompact K →
    ∃ A B : ℝ, 0 < A ∧ 0 < B ∧
      ∀ (k : ℕ) (x : E 2), x ∈ K →
        ‖iteratedFDeriv ℝ k f x‖ ≤ A * B ^ k * Real.rpow (k.factorial : ℝ) σ

def conditions (σ δ c : ℝ) (C : ℕ → ℝ) (m : ℕ) (f : E 2 → ℝ) : Prop :=
  gevrey σ f ∧ StrictConvexOn ℝ univ f ∧
  (∀ x, grad f x = 0 ↔ x = 0) ∧
  (∀ x : E 2, x 0 ≠ 0 → AnalyticAt ℝ f x) ∧
  (∀ (x : E 2) (k : ℕ), x 0 = 0 →
    iteratedFDeriv ℝ k f x = iteratedFDeriv ℝ k (reference m) x) ∧
  comparable f (reference m) (1 - δ) (1 + δ) ∧
  gaussianBounds f (reference m) δ c C ∧
  (∀ (M : Tame) (U : Set (E 2)), IsOpen U → 0 ∈ U → ¬ ScalarOn M U f)

def crossingFrom (f : E 2 → ℝ) (a : E 2) : Prop :=
  ∃ X : ℝ → E 2, uniqueForward (forward (fun x => -grad f x) a) X ∧
    Tendsto X atTop (𝓝 0) ∧ crosses (fun t => X t 1)

/-- At any Gevrey order above one, a strictly convex potential shares all jets
along a line with a polynomial. Every starting point off that line yields infinitely
many transverse crossings of the other axis. For a quadratic comparison potential
the assertion is only existential in the initial point. -/
def Statement : Prop :=
  ∀ σ : ℝ, 1 < σ → ∃ (m : ℕ) (c : ℝ) (C : ℕ → ℝ), 1 < m ∧ 0 < c ∧
    ∀ δ : ℝ, 0 < δ → δ < 1 →
      (∃ f : E 2 → ℝ, conditions σ δ c C m f ∧
        ∀ a : E 2, a 0 ≠ 0 → crossingFrom f a) ∧
      (∃ g : E 2 → ℝ, conditions σ δ c C 1 g ∧
        ∃ a : E 2, a 0 ≠ 0 ∧ crossingFrom g a)

theorem statement : Statement := sorry

end GradientDynamics.S16
