# Lean verification and its limits

**The manuscripts are open for expert review.** Three different objects matter here.

| Object | Evidence at v0.2.0 |
|---|---|
| The original [catalogue](STATEMENTS.md) | The root Lake project checks statements with 30 intentional proof placeholders. Its green build cannot certify a proof. |
| A longer proof developed after that catalogue | Local machine check by the project, summarized below. The [endpoint report](docs/lean-endpoints.tsv) gives exact Lean declaration names and the axioms reported for each. |
| The shorter elementary and structural manuscripts | The authors have changed arguments, including the endpoint comparison in §14. We make no claim of completed end-to-end formal verification of either new exposition. |

## Which public proposition occurs in the proof?

**S02, the common bound across solutions, is the first conjunct of the conclusion of `ShortProof.Ordinary.all_five`.** The longer development includes the proposition definition without the catalogue theorem stub. Its indicator potential is handled separately. S01 follows mathematically by taking zero-dimensional parameter spaces. We report no separate checked theorem under the name of the original S01 stub.

See the [detailed English note](verification/VERIFICATION.en.md), [中文核验说明](verification/VERIFICATION.zh.md), [primary declarations with source hashes](verification/roots.tsv) and [run summary](verification/summary.json). The statement files S01, S02 and both shared definition files at the revision cited in the note match the v0.1.0 release and this edition byte for byte.

## What the local check covered

The recorded run began at 08:02:49 UTC and ended at 11:07:40 UTC on 20 December 2026. It used Lean 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`, on Apple silicon.

* The project rebuilt 3,102 main sources and 14 auxiliary sources, including tests, from empty output directories. Together they contain 177,845 lines.
* **545 earlier project modules were reused as compiled objects.** The project compared the pinned source and object digests at the start and finish. The run also used two shared definitions modules and preinstalled libraries. It did not rebuild the entire dependency tree from source.
* There were 9,164 transitive axiom reports for 9,159 distinct declarations. The only axioms allowed and reported were proposition extensionality (`propext`), classical choice (`Classical.choice`) and the quotient axiom (`Quot.sound`). The reported endpoints have no dependency on `sorryAx`.
* The 25 main endpoints cover the transfer theorem, the ordinary gradient application, weak paths, prescribed errors and a definable potential. The file also lists seven extensions or compatibility checks. A single declaration can occur in several groups. These numbers have no one-to-one correspondence with the 30 catalogue entries.

For the uniform gradient question start with `ShortProof.Ordinary.all_five`, `ShortProof.Ordinary.descent_all` and `ShortProof.Ordinary.indicators`. The abstract transfer entry is `ShortProof.Mixed.Formula.uniform_transfer`. The [catalogue comparison](SCOPE.md) explains the mathematical correspondence. We have not established a public Lean bridge from these declarations to the historical theorem stubs.

## Reproducibility

The tab-separated file is an extract from the local check, with scope labels added. The full longer development, pinned dependencies and raw logs are not part of this paper release. Outside readers cannot reproduce that run from the root project. For future comparison, these are the SHA-256 digests of the original local records.

| Record | SHA-256 |
|---|---|
| Rebuild | `cba4497709039dc42ba2e1710d9abecb70bb9b50207152813eb8b2bcf6e2e467` |
| Report recheck | `de49a89ddcafd47d97219b56c3a046a251042ca21cf231988283c8ff3fbf4682` |

A Lean kernel checks a particular formal proposition relative to definitions, imports and axioms. A change in a quantifier, a stronger premise or an inadequate definition can leave that proof valid while changing its mathematical meaning. Reviewers should check the uniformity over solutions and intervals, the regularity of the highest input, and which costs are infima. We also welcome scrutiny of the passage from local estimates to a common potential. See Lean's [guide to validating proofs](https://lean-lang.org/doc/reference/latest/ValidatingProofs/) and its [account of axioms](https://lean-lang.org/doc/reference/latest/Axioms/).
