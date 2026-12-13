module

public import GradientDynamics.S03

@[expose] public section

open Set MeasureTheory
open GradientDynamics.S03
namespace GradientDynamics.S27

/-- A strict upward separation of the right essential limsup from the left
essential liminf. Tests on positive measure sets ignore isolated changes
of the value at the time itself. -/
def upward (I : Set ℝ) (e : ℝ → ℝ) (t : ℝ) : Prop :=
  t ∈ interior I ∧ ∃ q r : ℝ, q < r ∧ ∀ δ : ℝ, 0 < δ →
    0 < volume {s | s ∈ I ∧ t < s ∧ s < t + δ ∧ r < e s} ∧
    0 < volume {s | s ∈ I ∧ t - δ < s ∧ s < t ∧ e s < q}

/-- Drop continuity of the single-valued potential across the patches in S03.
Non-oscillation holds exactly when only finitely many interior times have
a strict upward separation in the one-sided essential limits of the energy. -/
def Statement : Prop :=
  ∀ (M : Tame) (n : ℕ) (D : Set (E n)) (f : E n → ℝ),
    M.set D → ScalarOn M D f →
    ∀ (k : ℕ) (P : Fin k → Patch M n f),
    (∀ y, y ∈ D ↔ ∃ i, y ∈ (P i).chart '' (P i).source) →
    ∀ (I : Set ℝ) (x : ℝ → E n),
    OpenInterval I → Set.MapsTo x I D → LocAC I x →
    (∀ᵐ t ∂(volume.restrict I), ∃ (v : E n) (i : Fin k),
      HasDerivAt x v t ∧ TangentialVelocity (P i) (x t) v) →
    (NonOscillating M I x ↔ {t | upward I (f ∘ x) t}.Finite)

theorem statement : Statement := sorry

end GradientDynamics.S27
