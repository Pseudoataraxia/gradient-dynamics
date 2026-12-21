# Which files were timestamped?

On 13 December 2026, [v0.1.0](https://github.com/Pseudoataraxia/gradient-dynamics/releases/tag/v0.1.0) made 30 proposed statements public in Lean with their proofs omitted. We also published a [signed manifest](https://raw.githubusercontent.com/Pseudoataraxia/gradient-dynamics/v0.1.0/commitments/v0.1.0/MANIFEST.tsv) recording SHA-256 digests of 20 private manuscript snapshots and their association with those statements. The manifest was public. The manuscripts themselves were private.

The RFC 3161 response for the complete manifest records **2026-12-13 05:28:25 UTC**. The SHA-256 digest of that manifest is

```
403e11c20c36e103ac617c422aed0dd93faec3caf4f991d719d8c97b24ff4ed6
```

The separate OpenTimestamps receipt had pending calendar attestations at publication. We make no claim here of independent Bitcoin confirmation. See the original [verification instructions](https://github.com/Pseudoataraxia/gradient-dynamics/blob/v0.1.0/VERIFICATION.md).

| Snapshot | What the archived file contains | SHA-256 of the archived file |
|---|---|---|
| M01 | An early trajectory-by-trajectory argument associated with S01, S03, S04, S05 and S07 | `061d009198c1a06fd0d133fdc545d9b44cec17cfd2291b8228fbbf09a80df6ea` |
| M02 | An early uniform-family argument associated with S02, referring to M01 and further notes | `b9eede6158312e470b6c6a5ed9db41e58a456ee93d82c0827516d04cdc089458` |

On 21 December 2026 UTC we compared all 20 archived files locally with the public manifest. All 20 digests matched. The manifest signature and RFC 3161 response also verified locally. A reader needs the original bytes to repeat the comparison for a private file. The digest of a file that cites another document does not cover the contents of the cited document.

## The first snapshot and the individual-trajectory question

In M01, equation (1.1) and Theorem 1 ask about one trajectory at a time. The archived text identifies its argument as a candidate proof without external peer review or formal verification at that date. Its Euclidean claim covers the conclusion of [Do, Jentzen and Kuckuck, Theorem 1.1](https://github.com/formalmaths/gradient-nonoscillation/releases/tag/v1.0.0). For their positive gradient convention, negate the potential. For a spatial set $A$, use the space-time target $\mathbb R\times A$. Conversely, a clock coordinate converts time-dependent tests to spatial tests as explained in [related work](RELATED-WORK.md).

The public [S01 statement](https://github.com/Pseudoataraxia/gradient-dynamics/blob/v0.1.0/GradientDynamics/S01.lean) uses open time intervals. Any included endpoints add at most two singletons. The December 13 catalogue and the commitment to M01 predate the December 20 GitHub release of the Do–Jentzen–Kuckuck paper and Lean development. That release made a proof public before the present manuscripts appeared. These dates alone do not tell us who obtained a correct proof first.

## The new edition

The present manuscripts, their translations and the Lean developments are later works. Their arguments, scope and organization have changed. The December 13 timestamp cannot be applied to them. It establishes neither the completeness or correctness of an earlier argument nor authorship or priority. In particular, the date of a statement, the date of a private draft and the date a complete proof becomes available to readers are distinct.

The [original release](https://github.com/Pseudoataraxia/gradient-dynamics/releases/tag/v0.1.0) remains available. The separate [v0.2.0 checksum list](SHA256SUMS) covers the new public papers, sources, review material and the old manifest itself. Run `shasum -a 256 -c SHA256SUMS` in a checkout of the v0.2.0 tag. The release record on GitHub gives the publication time of this edition. The new checksums identify files and have no independent timestamp certificate.
