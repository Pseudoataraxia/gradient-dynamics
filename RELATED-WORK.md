# From a single trajectory to a uniform bound

Fix a potential family and a test family. Write $n(x,A)$ for the number of connected components of the set of times at which the solution $x$ meets $A$. Three assertions have different quantifiers.

1. Each pair $x,A$ gives a finite number.
2. For each fixed trajectory $x$ there is one bound for all members of the test family.
3. A single bound works across the potential parameters, all solution branches, all intervals and the entire test family.

This manuscript addresses the third question. None of the comparisons below claims priority.

## Earlier questions and recent proofs

* [Kurdyka (1998), Theorem 2 and p. 781](https://www.numdam.org/article/AIF_1998__48_3_769_0.pdf#page=14) distinguishes length from the finiteness of intersections in Conjecture (F). Taking a spatial target and mapping each time component continuously into space recovers the latter conclusion. [F. Sanz (1998), p. 1046](https://www.numdam.org/article/AIF_1998__48_4_1045_0.pdf#page=2) discusses Moussu’s strong gradient conjecture in the analytic setting.
* [Kurdyka, Mostowski and Parusiński (2000), p. 768](https://arxiv.org/pdf/math/9906212#page=6) attribute the subanalytic finiteness question independently to Moussu and Kurdyka. Their proof of Thom's gradient conjecture controls spherical length. The same discussion distinguishes analytic incidence, convergence of tangents, radial monotonicity and lifting under proper analytic maps.
* [Do, Jentzen and Kuckuck, Theorem 1.1 on spherical length](https://arxiv.org/pdf/2610.29211v2#page=3) treats Euclidean gradient trajectories of definable $C^1$ potentials with arbitrary centers, including unbounded trajectories. Metric extensions have their own hypotheses.
* [Ding, Theorems 1.1–1.2 and Corollary 1.3](https://arxiv.org/pdf/2612.21513#page=1) considers real analytic Riemannian gradient trajectories with a singleton omega-limit set. The germ result allows tests in the structure of restricted analytic functions and real powers. For the global conclusion on visit times the test needs the stated local definability along the trajectory and at the limit. Our Euclidean statement alone cannot handle a variable Riemannian metric.
* [Josz, p. 7](https://arxiv.org/pdf/2303.03534v1#page=7) discusses the nonsmooth question. The [project directed by Antonio Silveti-Falls](https://github.com/tonysf/nonsmooth-nonoscillation) treats locally Lipschitz definable potentials, Clarke trajectories and conservative fields in polynomially bounded o-minimal structures. [Corollary 5.4](https://github.com/tonysf/nonsmooth-nonoscillation/blob/8ce3e8f4bb77664fd532ed2e3227c8d28347f1b4/Nonoscillation.pdf) fixes the trajectory before choosing a bound over a definable family of tests. Its nonsmooth hypotheses are important in their own right.
* [Do, Jentzen and Kuckuck, Non-oscillation of gradient trajectories for definable potentials, v1.0.0, 20 December 2026](https://github.com/formalmaths/gradient-nonoscillation/releases/tag/v1.0.0) gives a proof and Lean formalization of the single-trajectory assertion for arbitrary o-minimal expansions. [Theorem 1.1](https://github.com/formalmaths/gradient-nonoscillation/blob/v1.0.0/lean/DefinableGradient/MainStatements.lean#L30-L38) fixes the test and trajectory before asserting finiteness. Corollary 1.2 treats local data. Theorem 1.3 has additional hypotheses for the ambient metric.

Time-dependent tests alone present no obstacle to the last Euclidean theorem. For negative gradient flow, put $G(s,x)=F(x)-s$. Then $(t,x(t))$ follows the negative gradient of $G$. A space-time test becomes a spatial test in one higher dimension. For the opposite gradient convention change the sign of the potential. Thus the issue is whether one can choose the bound **before** choosing the solution. We also ask for a common bounded definable function witnessing a variation inequality for every segment. These distinctions concern the quoted statements. Whether the other proofs can be adapted to obtain similar bounds is a separate question.

## Which direction results follow?

For a fixed center $a$, consider a coordinate $u$ of $(x-a)/\|x-a\|$, assigning zero at the center. Use all tests $u>c$ for $-1\le c\le1$. If $N$ bounds their component counts uniformly, a finite ordered sample has at most $2N$ changes of each threshold indicator. Integrating the count over $c$ bounds the sum of the absolute coordinate changes by $4N$. Taking the supremum over samples and summing over coordinates gives a finite spherical length bound. The center can itself be a parameter. For any other fixed finite value assigned at the center, the change is supported on the times when $x=a$, whose number of components is also bounded. Uniformity over arbitrary unbounded assignments is not claimed.

This recovers the Euclidean conclusion of the first Do–Jentzen–Kuckuck paper. For Clarke flow one first needs the reduction to tangential descent on a common smooth partition. A return to the same point forces the intervening motion to be constant by the energy identity. The bounded-variation argument then controls the spherical lengths on all the complementary intervals. These reductions need their own formal status entries.

The [original catalogue](https://github.com/Pseudoataraxia/gradient-dynamics/blob/v0.1.0/STATEMENTS.md) also changes the velocity rule, regularity of the norm and size of an external perturbation. Its direction results are separate questions. Here is a concrete separation for the [forcing condition](https://github.com/Pseudoataraxia/gradient-dynamics/blob/v0.1.0/GradientDynamics/S13.lean) with the [published definitions](https://github.com/Pseudoataraxia/gradient-dynamics/blob/v0.1.0/GradientDynamics/Directions.lean#L47-L62).

On $t>0$, put $F(x)=\|x\|^2/2$ and take
$$
x(t)=(e^{-t},e^{-3t}\sin t),\qquad
f(t)=x'(t)+x(t)=(0,e^{-3t}(\cos t-2\sin t)).
$$
The remaining integral of $\|f\|$ is at most $e^{-3t}$. The energy $E=F(x(t))$ is asymptotic to $e^{-2t}/2$, so the remaining integral is $o(E/(\log(1/E))^p)$ for every fixed $p>1$. The direction angle $\arctan(e^{-2t}\sin t)$ has absolutely integrable derivative. Yet the trajectory crosses the horizontal axis at each positive integer multiple of $\pi$. The forcing here is a time signal, allowed by that condition. The example makes no claim about a definable autonomous perturbation. It demonstrates why the forcing threshold for directions cannot simply be advertised as a nonoscillation threshold. This calculation is a paper argument only.
