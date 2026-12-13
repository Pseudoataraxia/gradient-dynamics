# Statement catalogue · v0.1.0

[Overview](README.md) · [How to check the files](VERIFICATION.md) · [Snapshot manifest](commitments/v0.1.0/MANIFEST.tsv)

The links below open the Lean propositions. Each file first defines `Statement : Prop`, then declares one theorem with a proof placeholder. The entries include corollaries and comparisons. The number of files is not a count of independent discoveries.

## Non-oscillation

Fix an o-minimal expansion of the ordered real field and allow real parameters. A test can depend on both time and position. Its **hit set** consists of the times in the solution interval at which the test holds. A single contact counts as one component, and so does an uninterrupted interval of contact. See [definability and solutions](GradientDynamics/Basic.lean) and [interval counting](GradientDynamics/Hits.lean).

| ID | Proposed statement | Relation |
| --- | --- | --- |
| [S01](GradientDynamics/S01.lean) | Every negative Euclidean gradient solution for a definable $C^1$ potential on an open definable set has finitely many hit components for every definable test. | Basic statement |
| [S02](GradientDynamics/S02.lean) | For jointly definable families of domains, potentials and tests, one bound works for all parameters, initial points and solutions. Only the spatial fibers of the potentials must be $C^1$. | Uniform strengthening of S01 |
| [S03](GradientDynamics/S03.lean) | On a definable set covered by finitely many embedded definable $C^1$ patches, suppose a continuous definable potential is $C^1$ on each patch. A locally absolutely continuous path is non-oscillating if its velocity almost everywhere equals the negative tangential gradient of the potential on a patch containing the current point. | Tangential gradients |
| [S04](GradientDynamics/S04.lean) | For a definable locally Lipschitz potential on an open definable set, every locally absolutely continuous solution of the negative Clarke subgradient inclusion is non-oscillating. | Nonsmooth case |
| [S05](GradientDynamics/S05.lean) | For an everywhere differentiable definable potential, the conclusion holds both for pointwise solutions and for locally absolutely continuous solutions satisfying the equation almost everywhere. | No gradient continuity assumed |
| [S06](GradientDynamics/S06.lean) | A polynomial potential in any finite dimension satisfies the full trajectory conclusion, including finite-time escape. | Corollary of S01 |
| [S07](GradientDynamics/S07.lean) | At an endpoint with a finite cluster point in the domain of a real analytic potential, the trajectory converges to that point. Membership in every space-time test definable in a structure containing restricted analytic functions eventually stabilizes. | Local consequence of S01 |
| [S08](GradientDynamics/S08.lean) | In three dimensions a degree bound alone controls the number of isolated plane hits, uniformly over polynomial coefficients, constant positive definite inner products and solutions. | Specialization of S02 |

S02 fixes the two families before choosing the bound. It concerns one time variable along one solution. No definability of the entire flow map is assumed. Separate proof strategies have been developed for the polynomial and local analytic settings.

## Directions

**Background for S09.** Thang Do, Arnulf Jentzen, and Benno Kuckuck (DJK), [*On the gradient conjecture at infinity: Finite spherical length for gradient trajectories of definable potentials*](https://arxiv.org/abs/2610.29211), Theorem 1.1, treat definable $C^1$ potentials. S09 proposes an extension to the locally Lipschitz setting with the negative Clarke inclusion. The finite-length question is distinct from the non-oscillation question in S04.

For a fixed norm $N$, the descent velocity minimizes the linearized potential plus half the squared norm. Directions are measured in Euclidean coordinates. See [directions, length and forcing](GradientDynamics/Directions.lean).

| ID | Proposed statement | Relation |
| --- | --- | --- |
| [S09](GradientDynamics/S09.lean) | For the Clarke solutions in S04, the spherical projection about any fixed point has finite total length, summed over the intervals avoiding the point. The times at that point form an interval or the empty set. | Extension of the spherical-length question |
| [S10](GradientDynamics/S10.lean) | With a fixed definable symmetric strictly convex norm locally $C^{1,1}$ off zero and a definable $C^1$ potential, each end has a finite limit or escapes to infinity. Every nonconstant tail has a limiting secant direction. | Norm regularity |
| [S11](GradientDynamics/S11.lean) | For each $0<α<1$, a five-dimensional semialgebraic strictly convex norm locally $C^{1,α}$ off zero admits a smooth definable potential with a finite-length orbit approaching zero whose directions accumulate on an entire circle. | Counterexample below S10 |
| [S12](GradientDynamics/S12.lean) | For convex polynomial potentials and definable symmetric strictly convex norms in a structure containing exp, secant and velocity directions converge at both ends of nonconstant solutions. The norm need not be smooth. | Convex polynomial case |
| [S13](GradientDynamics/S13.lean) | In dimensions two and three, for the perturbed gradient solutions specified below, exponent $p>1$ gives a limiting direction or eventual rest. | Sufficient forcing bound |
| [S14](GradientDynamics/S14.lean) | For $0<p≤1$, a continuous definable state-dependent perturbation can force unbounded winding toward the origin even under a little-o bound at the same scale. | Threshold example for S13 |

In S13 the expansion contains exp, the potential is definable and $C^1$, and the solution approaches the critical point $0$ with $F(0)=0$. For $x'=-∇F(x)+f(t)$ set $E(t)=|F(x(t))|$. The hypothesis bounds the remaining integral of $‖f‖$ by a constant times $E(t)/[\log(1/E(t))]^p$ near the terminal time, with scale zero at zero energy.

## Counterexamples

These examples change specific hypotheses. [Shared predicates](GradientDynamics/Counterexamples.lean) specify forward solutions, transverse crossings, Hessians and regularity. In particular, proximity of norm **values** to Euclidean values does not impose curvature control.

| ID | Proposed example | Feature varied |
| --- | --- | --- |
| [S15](GradientDynamics/S15.lean) | A strictly convex real analytic potential on the plane has globally Lipschitz gradient. Every initial point escapes in the same direction while crossing the same line transversely infinitely often. | Loss of global definability |
| [S16](GradientDynamics/S16.lean) | At every Gevrey order above one, a strictly convex potential agrees to all orders with a polynomial along a line. All starts off that line converge to the origin and cross the other axis infinitely often. A quadratic comparison is also possible for a selected start. | Local regularity and Taylor data |
| [S17](GradientDynamics/S17.lean) | For a strictly convex quartic in dimension three, a fixed semialgebraic strictly convex norm analytic off zero allows infinitely many plane crossings on an open set of initial points, despite both directional limits. | Fixed norm |
| [S18](GradientDynamics/S18.lean) | The same separation occurs in dimension four with a positive definite homogeneous quartic. | Homogeneity |
| [S19](GradientDynamics/S19.lean) | A fixed strictly convex quartic in dimension three admits a differentiable semialgebraic metric arbitrarily close to Euclidean, with optimal Hölder exponent $1-1/m$ for any integer $m≥3$. Secants converge while two coordinate planes are crossed infinitely often. | Variable metric |
| [S20](GradientDynamics/S20.lean) | In every dimension at least two an analytic Hessian and its inverse can both be uniformly close to the identity. Inverse-Hessian descent has two distinct subsequential directions at infinity, while Euclidean descent for the same loss and starts has a limiting direction. | Behavior at infinity |
| [S21](GradientDynamics/S21.lean) | In dimension three, mirror descent for two coercive strictly convex quartics with comparable Hessians exhibits infinitely many plane crossings even with a real diagonalizable velocity derivative off zero. | Mirror descent |

## Plane contacts

For a three-dimensional polynomial potential of total degree at most $k$, fix an affine plane. A simple crossing is a zero of signed height with nonzero derivative. An isolated tangency counts as one hit in S08 and S23. See [plane contact definitions](GradientDynamics/Planes.lean).

| ID | Proposed statement | Type of count |
| --- | --- | --- |
| [S22](GradientDynamics/S22.lean) | For $k≥2$, every isolated contact has order at most $(k-1)(2k-3)+2$. | Local multiplicity |
| [S23](GradientDynamics/S23.lean) | For degree at most two, there are at most three isolated plane hits, and three simple crossings are attainable. | Sharp global bound |
| [S24](GradientDynamics/S24.lean) | One cubic example has at least eight simple crossings of one plane. A quartic example has at least seventeen. | Lower bounds only |

## Metrics and discontinuities

These proposed results use the original time variable. A positive definite metric changes the direction of motion, while a positive scalar multiplier alone changes the speed. See [metric equations](GradientDynamics/Metrics.lean) and [Filippov regularization](GradientDynamics/Filippov.lean).

| ID | Proposed statement | Key restriction |
| --- | --- | --- |
| [S25](GradientDynamics/S25.lean) | On a bounded open definable domain, a definable Lipschitz metric with uniform upper and lower bounds preserves non-oscillation for a definable $C^1$ potential. A continuous positive definable speed multiplier may depend on time and position. | Compare S19, where Lipschitz regularity fails. |
| [S26](GradientDynamics/S26.lean) | A uniformly elliptic Hessian metric from a definable $C^2$ potential on a convex open domain preserves non-oscillation, even on unbounded domains. | S20 drops global definability of the metric. In S21 the Hessians share a null direction at the origin. |
| [S27](GradientDynamics/S27.lean) | Allow a finite single-valued potential to be discontinuous between the patches of S03. Non-oscillation is equivalent to having only finitely many interior times of strict upward separation as defined below. | The path follows a negative tangential gradient almost everywhere. |
| [S28](GradientDynamics/S28.lean) | For continuous definable potentials with locally essentially bounded gradient, every Filippov solution of the negative gradient field is non-oscillating. | The field can be discontinuous. |
| [S29](GradientDynamics/S29.lean) | A lower semicontinuous semialgebraic potential in the plane can have a unique minimum and an oscillating Filippov trajectory of finite length converging to it. | The potential itself is discontinuous. |
| [S30](GradientDynamics/S30.lean) | For a definable $C^1$ immersion $Q$ on an open domain, the induced metric and a jointly definable $C^1$ potential depending on time and position yield non-oscillation. | $DQ$ is injective at every point. The map $Q$ may have self-intersections. |

**S27 in detail.** Write $e(t)=F(x(t))$. The exceptional times are those at which

$$
\operatorname*{ess\,limsup}_{s\downarrow t} e(s)
>
\operatorname*{ess\,liminf}_{s\uparrow t} e(s).
$$

The right side of time is used for the upper limit and the left side for the lower limit. Values on null sets do not affect the test. A nonincreasing energy has no such exceptions. S27 concerns tangential velocities. A Filippov velocity uses the closed convex hull of nearby field values outside arbitrary null sets, which defines a different solution concept.
