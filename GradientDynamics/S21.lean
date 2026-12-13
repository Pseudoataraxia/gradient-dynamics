module

public import GradientDynamics.Counterexamples

@[expose] public section

open Filter Set
open scoped Topology ContDiff

noncomputable section
namespace GradientDynamics.S21
open GradientDynamics.Examples

def realSpectrum (V : E 3 → E 3) : Prop :=
  ∀ x : E 3, x ≠ 0 →
    ∃ (b : Module.Basis (Fin 3) ℝ (E 3)) (eigenvalues : Fin 3 → ℝ),
      ∀ i, fderiv ℝ V x (b i) = eigenvalues i • b i

def transverse (x : E 3) : E 2 := WithLp.toLp 2 (fun i : Fin 2 => x i.succ)

def trajectory (V : E 3 → E 3) (a : E 3) (X : ℝ → E 3) : Prop :=
  forward V a X ∧ ∀ t : ℝ, 0 ≤ t → X t ≠ 0

/-- Mirror descent for two coercive strictly convex quartics with uniformly
comparable Hessians. The velocity derivative is diagonalizable over the reals
at every nonzero point. An open set of trajectories converges to the common
minimum and crosses one fixed plane transversely infinitely often. -/
def Statement : Prop :=
  ∃ (ψ f : E 3 → ℝ) (V : E 3 → E 3) (c C : ℝ),
    quartic ψ ∧ quartic f ∧ convexMinimum ψ ∧ convexMinimum f ∧
    oneNullDirection (hess ψ 0) ∧ (∀ u, hess ψ 0 u = 0 ↔ hess f 0 u = 0) ∧
    0 < c ∧ 0 < C ∧ comparable f ψ c C ∧
    (∀ x, x ≠ 0 → positive (hess ψ x) ∧ positive (hess f x) ∧
      hess ψ x (V x) = -grad f x) ∧
    ContDiffOn ℝ 1 V {x | x ≠ 0} ∧ realSpectrum V ∧
    ∃ U : Set (E 3), IsOpen U ∧ U.Nonempty ∧
      ∀ a ∈ U, ∃ X, uniqueForward (trajectory V a) X ∧
        Tendsto X atTop (𝓝 0) ∧ crosses (fun t => X t 2) ∧
        Tendsto (fun t => unitVector (X t)) atTop
          (𝓝 (EuclideanSpace.basisFun (Fin 3) ℝ 0)) ∧
        (∀ t : ℝ, 0 ≤ t → transverse (X t) ≠ 0) ∧
        ¬ ∃ v : E 2, Tendsto (fun t => unitVector (transverse (X t))) atTop (𝓝 v)

theorem statement : Statement := sorry

end GradientDynamics.S21
