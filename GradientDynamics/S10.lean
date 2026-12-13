module

public import GradientDynamics.Directions

@[expose] public section

open Set Filter GradientDynamics.Directions
open scoped Topology ContDiff
noncomputable section
namespace GradientDynamics.S10

/-- For a definable C¹ potential and a fixed definable symmetric strictly convex
norm that is locally C¹,¹ off zero, each end of a steepest descent trajectory
has a finite limit or escapes to infinity. Every nonconstant tail has a limiting
secant direction, based at the limit in the finite case and at any fixed point
in the escaping case. -/
def Statement : Prop :=
  ∀ (M : Tame) (n : ℕ) (U : Set (E n)) (F N : E n → ℝ)
      (I : Set ℝ) (x : ℝ → E n),
    IsOpen U → M.set U → ScalarOn M U F → ContDiffOn ℝ 1 F U →
    StrictNorm N → ScalarOn M univ N → regularNorm N 1 →
    Descent N U F I x →
    ∀ right : Bool,
      let l := endFilter I right
      (∃ a : E n, Tendsto x l (𝓝 a) ∧
        ((∀ᶠ t in l, x t = a) ∨ directionAt x a l)) ∨
      (Tendsto (fun t => ‖x t‖) l atTop ∧ ∀ a : E n, directionAt x a l)

theorem statement : Statement := sorry
end GradientDynamics.S10
