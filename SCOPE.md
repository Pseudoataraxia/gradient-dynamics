# Reading the manuscripts against the 30 statements

The [v0.1.0 catalogue](STATEMENTS.md) is unchanged. Its 30 theorem declarations still contain deliberate placeholders. This page compares mathematical claims. None of the rows asserts that the corresponding placeholder was filled. See [what was checked in Lean](FORMALIZATION.md).

## The common bound

In §1.1 of either paper, fix the two families. The bound precedes the choice of the parameters, time interval and solution. In [S02](GradientDynamics/S02.lean), the interval is open and the solution is continuously differentiable there. Restrict the manuscript's claim to such intervals. A test that also depends on the potential parameter can put a copy of that parameter in the test parameter. Read it on the diagonal. Conversely, an independent test family simply ignores that parameter. A time component is an interval, possibly a singleton. Empty intervals pad a list of fewer than the specified number of intervals, as allowed by [the catalogue convention](GradientDynamics/Hits.lean).

For a test indicator, take one time in each of any $k$ distinct components in increasing order. Between successive times there must be a time outside the hit set. Inserting those times gives at least $2(k-1)$ changes. If a single function $U$ takes values in $[a,b]$ and its drop dominates the variation on every segment, then $2(k-1)\le b-a$. The argument uses only the segment between the first and last sample. Neither endpoint of the original time interval needs to belong to it.

## Scope by catalogue entry

| ID | Relationship to this release |
|---|---|
| S01 | Specialize the two families to a fixed potential and fixed space-time test. |
| S02 | The proposition is an explicit conjunct in the earlier checked proof. It is the principal Euclidean application in the papers. See §§1, 4 and 17 and the quantifiers above. |
| S03 | A tangential gradient on a chosen patch requires a separate reduction. No certification here. |
| S04 | The Clarke inclusion requires a nonsmooth reduction. See [related work](RELATED-WORK.md). |
| S05 | Everywhere differentiable potentials need not have continuous gradient. The two solution notions require extra arguments. |
| S06 | Polynomials are definable and smooth. Apply S01 on the given interval, including intervals ending in finite-time escape. |
| S07 | The local analytic question involves proving convergence from a cluster point and restricting to a definable neighborhood. Compare §17. |
| S08 | For a fixed degree, coefficients and planes are parameters. A constant positive definite form can be reduced to Euclidean coordinates by a linear change depending definably on the form. Each isolated hit is one component. This gives existence of a bound, without an explicit value. |
| S09 | Threshold integration gives a length estimate once one has suitable uniform incidence bounds. The Clarke reduction remains a separate step. |
| S10 | A nonquadratic norm changes the velocity rule. Separate direction question. |
| S11 | Norm regularity counterexample. Separate construction. |
| S12 | Secant and velocity directions for convex polynomials in other norms. Separate question. |
| S13 | Perturbed directions. The [forcing example](RELATED-WORK.md) distinguishes this from nonoscillation. |
| S14 | Sharpness of the forcing threshold requires a separate example. |
| S15 | Analytic escape example. Global definability is a separate hypothesis. |
| S16 | Gevrey example. No deduction from the uniform theorem. |
| S17 | Three-dimensional norm example. Separate construction. |
| S18 | Homogeneous four-dimensional norm example. Separate construction. |
| S19 | Variable metric example. No general reduction to a constant inner product. |
| S20 | Hessian metric example. Separate construction. |
| S21 | Mirror descent example. Separate construction. |
| S22 | Counting hit components does not bound order of contact. |
| S23 | Sharp counts and their attainment require extra arguments. |
| S24 | Explicit lower bounds require examples. |
| S25 | A Lipschitz metric with a multiplier requires its own hypotheses and reduction. Compare the analytic metric argument in §17. |
| S26 | The Hessian metric on a possibly unbounded domain needs a separate reduction. |
| S27 | Discontinuous potentials and the essential energy test require a separate equivalence. |
| S28 | A Filippov inclusion requires a separate reduction. |
| S29 | The discontinuous example requires a separate construction. |
| S30 | A time-dependent potential and an immersion metric require a separate reduction. |

The general theorem has additional content outside the catalogue, including bounded definable variation witnesses and a comparison of endpoint costs. The equality with the infimum over connecting motions uses the absolute continuity condition on the highest input. It does not assert attainment. A prescribed actual error gives an upper bound and need not be optimal.
