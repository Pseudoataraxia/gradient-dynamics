module

public import GradientDynamics.Basic

@[expose] public section

namespace GradientDynamics

/-- A union of at most `N` real intervals. Empty intervals and singletons are allowed. -/
def AtMostIntervals (N : ℕ) (A : Set ℝ) : Prop :=
  ∃ C : Fin N → Set ℝ, (∀ i, (C i).OrdConnected) ∧
    ∀ t : ℝ, t ∈ A ↔ ∃ i, t ∈ C i

/-- Each definable space-time test has finitely many connected time components. -/
def NonOscillating (M : Tame) {n : ℕ} (I : Set ℝ) (x : ℝ → E n) : Prop :=
  ∀ S : Set (E (n + 1)), M.set S →
    ∃ N : ℕ, AtMostIntervals N {t | t ∈ I ∧ pair t (x t) ∈ S}

end GradientDynamics
