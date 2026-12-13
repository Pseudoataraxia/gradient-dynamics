module

public import GradientDynamics.Hits

@[expose] public section

namespace GradientDynamics.S02

/-- Joint definability of the family of open domains and the graphs on them.
Only the spatial variables are required to have C¹ regularity. -/
def PotentialFamily (M : Tame) {p n : ℕ} (A : Set (E p))
    (U : E p → Set (E n)) (f : E p → E n → ℝ) : Prop :=
  M.set A ∧
  M.set {z : E (p + n) | ∃ a ∈ A, ∃ y ∈ U a, z = join a y} ∧
  M.set {z : E (p + (n + 1)) | ∃ a ∈ A, ∃ y ∈ U a, z = join a (pair (f a y) y)} ∧
  ∀ a ∈ A, IsOpen (U a) ∧ ContDiffOn ℝ 1 (f a) (U a)

/-- For a fixed definable family of C¹ potentials and a fixed definable family
of space-time tests, a single bound on the number of time components works
for all parameters, initial conditions, trajectories and solution intervals.
The test parameter may include a copy of the potential parameter. -/
def Statement : Prop :=
  ∀ (M : Tame) (n p q : ℕ) (A : Set (E p))
    (U : E p → Set (E n)) (f : E p → E n → ℝ) (S : Set (E (q + (n + 1)))),
    PotentialFamily M A U f → M.set S →
    ∃ N : ℕ, ∀ a ∈ A, ∀ (b : E q) (I : Set ℝ) (x : ℝ → E n),
      Flow (U a) (f a) I x →
      AtMostIntervals N {t | t ∈ I ∧ join b (pair t (x t)) ∈ S}

theorem statement : Statement := sorry

end GradientDynamics.S02
