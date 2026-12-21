# Lean verification and its limits

**The manuscripts are open for expert review.** Three different objects matter here.

| Object | Evidence at v0.2.0 |
|---|---|
| The original [catalogue](STATEMENTS.md) | The root Lake project checks statements with 30 intentional proof placeholders. Its green build cannot certify a proof. |
| A longer proof developed after that catalogue | Local machine check by the project, summarized below. The [endpoint report](docs/lean-endpoints.tsv) gives exact Lean declaration names and the axioms reported for each. |
| The shorter elementary and structural manuscripts | The authors have changed arguments, including the endpoint comparison in §14. We make no claim of completed end-to-end formal verification of either new exposition. |

## Source supplement to v0.2.0

[Lean proof sources](https://github.com/Pseudoataraxia/gradient-dynamics/releases/download/lean-v0.2.0/gradient-dynamics-long-proof-0.2.0.zip) · [SHA-256](https://github.com/Pseudoataraxia/gradient-dynamics/releases/download/lean-v0.2.0/gradient-dynamics-long-proof-0.2.0.zip.sha256)

The source archive contains 3,664 Lean files. Its English and Chinese instructions explain how to prepare the pinned dependencies and run a serial build with Lean 4.36.0. Start with `src/PublishedCatalogue.lean`. The two results have new names and do not import the placeholder theorems.

* **S02**. `ShortProof.Catalogue.uniform` takes the first conclusion of `ShortProof.Ordinary.all_five`. The bound is chosen before the parameters, interval and solution.
* **S01**. `ShortProof.Catalogue.specialize` takes two zero-dimensional parameter spaces. `ShortProof.Catalogue.single` applies this specialization.

This additional module was checked on 21 December 2026 against the longer development. All three axiom reports list only the standard three axioms. These checks supplement the historical report below, which describes the S01 specialization in words.

A separate trial compiled the two shared definition files and the target statement from an extracted copy into an empty output directory, using the existing external libraries. Those three sources match this distribution byte for byte. This trial did not compile the proofs.

The earlier build used the original source comments. The distribution shortens internal references in comments in 197 earlier files. The per-file hashes and counts are in `comment-changes.json`. The changed files retain their line numbers and code. A full build of the distributed archive from newly prepared external libraries has not been verified. Without the build option, the archive script checks file hashes, imports and report metadata. It does not check proofs.

See the [detailed English note](verification/VERIFICATION.en.md), [中文核验说明](verification/VERIFICATION.zh.md), [primary declarations with source hashes](verification/roots.tsv) and [run summary](verification/summary.json). The statement files S01, S02 and both shared definition files at the revision cited in the note match the v0.1.0 release and this edition byte for byte.

## What the local check covered

The recorded run began at 08:02:49 UTC and ended at 11:07:40 UTC on 20 December 2026. It used Lean 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`, on Apple silicon.

* The project rebuilt 3,102 main sources and 14 auxiliary sources, including tests, from empty output directories. Together they contain 177,845 lines.
* **545 earlier project modules were reused as compiled objects.** The project compared the pinned source and object digests at the start and finish. The run also used two shared definitions modules and preinstalled libraries. It did not rebuild the entire dependency tree from source.
* There were 9,164 transitive axiom reports for 9,159 distinct declarations. The only axioms allowed and reported were proposition extensionality (`propext`), classical choice (`Classical.choice`) and the quotient axiom (`Quot.sound`). The reported endpoints have no dependency on `sorryAx`.
* The 25 main endpoints cover the transfer theorem, the ordinary gradient application, weak paths, prescribed errors and a definable potential. The file also lists seven extensions or compatibility checks. A single declaration can occur in several groups. These numbers have no one-to-one correspondence with the 30 catalogue entries.

For the uniform gradient question start with `ShortProof.Ordinary.all_five`, `ShortProof.Ordinary.descent_all` and `ShortProof.Ordinary.indicators`. The abstract transfer entry is `ShortProof.Mixed.Formula.uniform_transfer`. The [catalogue comparison](SCOPE.md) explains the mathematical correspondence.

## Reproducibility

The tab-separated file is an extract from the local check, with scope labels added. The source supplement is a separate download. The root project still builds only the catalogue. The archive includes the dependency revisions but omits the external libraries, compiled objects and private logs. For future comparison, these are the SHA-256 digests of the original local records.

| Record | SHA-256 |
|---|---|
| Rebuild | `cba4497709039dc42ba2e1710d9abecb70bb9b50207152813eb8b2bcf6e2e467` |
| Report recheck | `de49a89ddcafd47d97219b56c3a046a251042ca21cf231988283c8ff3fbf4682` |

A Lean kernel checks a particular formal proposition relative to definitions, imports and axioms. A change in a quantifier, a stronger premise or an inadequate definition can leave that proof valid while changing its mathematical meaning. Reviewers should check the uniformity over solutions and intervals, the regularity of the highest input, and which costs are infima. We also welcome scrutiny of the passage from local estimates to a common potential. See Lean's [guide to validating proofs](https://lean-lang.org/doc/reference/latest/ValidatingProofs/) and its [account of axioms](https://lean-lang.org/doc/reference/latest/Axioms/).
