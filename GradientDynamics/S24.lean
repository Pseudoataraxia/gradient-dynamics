module

public import GradientDynamics.Planes

@[expose] public section

namespace GradientDynamics.S24
open GradientDynamics.Planes

/-- In dimension three, one cubic gradient trajectory admits at least eight
transverse crossings of one plane. A quartic example admits at least seventeen. -/
def Statement : Prop := attained 3 8 ∧ attained 4 17

theorem statement : Statement := sorry

end GradientDynamics.S24
