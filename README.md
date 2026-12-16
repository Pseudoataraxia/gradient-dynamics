# Gradient Dynamics in Tame Geometry

**Directional convergence, non-oscillation, and their boundaries**

[Release v0.1.0](https://github.com/Pseudoataraxia/gradient-dynamics/releases/tag/v0.1.0) · [30 statements](STATEMENTS.md) · [Announcement (PDF)](docs/announcement.pdf) · [Build and verification](VERIFICATION.md)

> **Statements only.** The manuscripts are still being organized and revised. This edition contains no proofs. Each Lean statement uses one intentional `sorry`. The results below are proposed mathematical statements under review.

This project grew out of the author's study of steepest descent trajectories in machine learning and deep learning. As a training trajectory approaches a limit or escapes to infinity, its direction may settle. Can the trajectory still cross the same decision boundary infinitely often? If each trajectory crosses only finitely many times, can one bound the number of crossings simultaneously for every initialization and every choice of parameters in a given family?

## Beyond the catalogue

How long can two training runs look alike before their predictions diverge? Asking when a trajectory stops crossing a boundary led us to ask what determines the time of its last crossing, and what we could learn from the part of the trajectory already observed.

We are developing two position papers. These working notes trace how the questions have changed.

- **[From crossings to prediction](docs/PROGRAMME.md)** follows the mathematics from individual trajectories to families of solutions, asymptotic scales and the limits of partial observation.
- **[Who changes the question?](docs/RESEARCH-PRACTICE.md)** describes how a researcher and AI systems can revise a programme together, and sketches a possible public site for collaborative investigation.

Both notes are exploratory. The [30 proposed statements](STATEMENTS.md) and the scope of [v0.1.0](CHANGELOG.md) remain unchanged.

## Euclidean descent and a uniform bound

Fix an o-minimal expansion of the real field, an open definable set $U\subseteq\mathbb R^n$, and a definable $C^1$ potential $F:U\to\mathbb R$. Consider any solution of

$$
\dot x(t)=-\nabla F(x(t)),\qquad t\in I.
$$

For each definable space-time test $S\subseteq\mathbb R^{1+n}$, consider the times at which it holds.

$$
E_S(x)=\{t\in I:(t,x(t))\in S\}.
$$

**[S01](GradientDynamics/S01.lean)** proposes that this set is a finite union of intervals and isolated points. The trajectory itself need not be definable. The spatial case includes [Kurdyka’s Conjecture (F), p. 781](https://www.numdam.org/article/AIF_1998__48_3_769_0.pdf#page=14).

**[S02](GradientDynamics/S02.lean)** asks for a common bound. Fix the dimension and two jointly definable families, one of potentials and one of tests. The proposed bound on the number of connected components then holds simultaneously over all parameter values, initial conditions, solutions and open time intervals. This includes unbounded trajectories and finite-time escape.

## Other equations in this release

The Euclidean equation is the starting point. The solution concept matters when a potential changes regularity or the geometry varies.

**Variable metrics.** [S25](GradientDynamics/S25.lean) and [S26](GradientDynamics/S26.lean) propose non-oscillation for two classes of definable metrics in

$$
G(x)\dot x=-a(t,x)\nabla F(x).
$$

S25 treats a bounded open domain, a uniformly elliptic Lipschitz metric and a positive continuous definable multiplier. S26 takes $a=1$ and $G=\nabla^2\psi$ for a definable $C^2$ mirror potential on a convex open domain, with uniform upper and lower bounds on the Hessian. Compare [S19–S21](STATEMENTS.md#counterexamples). [S30](GradientDynamics/S30.lean) allows a time-dependent potential and a metric induced by an immersion.

**Nonsmooth and discontinuous data.** [S03](GradientDynamics/S03.lean) uses the tangential gradient on a patch containing the current point. For locally Lipschitz potentials, [S04](GradientDynamics/S04.lean) studies the inclusion

$$
-\dot x(t)\in\partial^{C}F(x(t))\qquad\text{for almost every }t.
$$

[S05](GradientDynamics/S05.lean) allows a discontinuous gradient. [S27](GradientDynamics/S27.lean) allows the potential itself to jump across patches and gives a criterion in terms of one-sided energy limits. [S28 and S29](STATEMENTS.md#metrics-and-discontinuities) compare Filippov descent for continuous and lower semicontinuous potentials.

**Fixed norms and forcing.** For a fixed strictly convex norm $N$, the velocity in [S10–S12](STATEMENTS.md#directions) minimizes $dF_x(v)+N(v)^2/2$ over velocities $v$. [S13 and S14](STATEMENTS.md#directions) examine $\dot x=-\nabla F(x)+f(t)$ near a critical point. These entries concern directional limits. A limiting direction alone does not exclude repeated crossings.

## Explore the collection

| Statements | Question |
| --- | --- |
| [01–08 · Non-oscillation](STATEMENTS.md#non-oscillation) | How far do these statements extend to nonsmooth potentials? Which familiar cases follow? |
| [09–14 · Directions](STATEMENTS.md#directions) | When does a change of norm or a small forcing term preserve directional convergence? |
| [15–21 · Counterexamples](STATEMENTS.md#counterexamples) | Can both position and velocity directions settle while a trajectory crosses one plane infinitely often? |
| [22–24 · Plane contacts](STATEMENTS.md#plane-contacts) | How do local order of contact and the total number of intersections differ? |
| [25–30 · Metrics and discontinuities](STATEMENTS.md#metrics-and-discontinuities) | When do spatially varying metrics, jumps or a discontinuous velocity field preserve non-oscillation? |

For a direct comparison, read [S10](GradientDynamics/S10.lean) with [S11](GradientDynamics/S11.lean) on the regularity of the norm, or [S12](GradientDynamics/S12.lean) with [S17](GradientDynamics/S17.lean) on directional limits and repeated crossings.

### Relation to Do, Jentzen, and Kuckuck (DJK)

Thang Do, Arnulf Jentzen, and Benno Kuckuck prove finite spherical length for Euclidean gradient trajectories of definable $C^1$ potentials in [*On the gradient conjecture at infinity: Finite spherical length for gradient trajectories of definable potentials*](https://arxiv.org/abs/2610.29211). Their paper also treats ambient metrics under additional hypotheses.

[S09](GradientDynamics/S09.lean) proposes a finite spherical length result for locally Lipschitz definable potentials and Clarke subgradient trajectories. S10–S12 study directional convergence under fixed norms. The examples in this collection vary the hypotheses and do not contradict DJK’s theorems.

## What the Lean files contain

This release includes definitions and theorem statements in Lean 4. Every public theorem statement ends with a single intentional `sorry` in place of its proof, regardless of the status of the corresponding private formalization. No manuscript or proof code is included. A successful build checks that Lean accepts the formulation with that placeholder. It does not establish the proposition.

Formalization is ongoing. The scale of the project reflects in part the amount of prerequisite mathematics that must be developed in Lean. Work on the main proofs and the supporting libraries is proceeding in parallel.

## AI contributions and author review

**GPT 6.3 Astra, GPT 6 Pro, GPT 6.2 Astra, and GPT 6 Astra** were the primary AI models used in this research and contributed extensively to the mathematical arguments in the candidate proofs. **Claude Fable 5.2, Claude Opus 5.5, Claude Fable 5.1, and Gemini 4 Neon** were used for supporting work. **Claude Fable 5, Claude Opus 4.6, and GPT 5.5 Pro** provided limited help in organizing the initial ideas at the very beginning of the project.

The author has studied these questions for an extended period. The arguments now span several areas of mathematics, and the author does not yet fully understand every part of the candidate proofs. The author is still working through the arguments and has yet to independently verify them in full.

## Review and collaboration

The author welcomes independent examination of these statements, collaboration on the mathematics and the Lean formalization, and help with arXiv endorsement where appropriate. To contact the project, [open a GitHub issue](https://github.com/Pseudoataraxia/gradient-dynamics/issues/new) with the statement identifier and version. Please keep unpublished manuscripts out of public issues.

## Versions and timestamps

The [signed manifest](commitments/v0.1.0/MANIFEST.tsv) links these statements to SHA-256 digests of 20 private manuscript snapshots. [Verification instructions](VERIFICATION.md) cover the signature, the RFC 3161 timestamp and the OpenTimestamps receipt. These records concern particular versions of documents. They do not establish correctness or scholarly priority.

[Release history](CHANGELOG.md) tracks additions and corrections.
