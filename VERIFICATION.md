# Verification guide · v0.1.0

[Catalogue](STATEMENTS.md) · [Shared definitions](GradientDynamics/Basic.lean) · [Signed snapshot manifest](commitments/v0.1.0/MANIFEST.tsv)

## 1. Rebuild the statements

Install [Elan](https://github.com/leanprover/elan), Git and Python 3.9 or later. Download the [tagged source archive](https://github.com/Pseudoataraxia/gradient-dynamics/releases/download/v0.1.0/gradient-dynamics-0.1.0.tar.gz), unpack it, and open a terminal in the directory containing the Lake configuration. The checkout pins Lean **4.36.0** and [Mathlib](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842) at **fc4f59e577feb1a4956671bc04ac18aaaf8cd842**. The first build needs network access and space for the Mathlib cache.

```sh
lake exe cache get
lake build
python3 scripts/check.py --lean
```

To build just the family bound and its prerequisites, use `lake build GradientDynamics.S02`. The [root module](GradientDynamics.lean) imports the entire collection.

Each of the 30 public theorem declarations intentionally produces a `sorry` warning. The audit checks the catalogue, manifest coverage and links, then asks Lean to print the axioms of each proposition and its corresponding declaration. The proposition definitions may use standard Lean axioms. The theorem stubs must additionally depend on `sorryAx`. See [Lean’s explanation of placeholders](https://lean-lang.org/doc/reference/latest/Axioms/). This checks the form of the release. Mathematical validity and agreement with the intended informal meaning require separate review.

## 2. Read the hypotheses

The [basic definitions](GradientDynamics/Basic.lean) describe an o-minimal expansion by its sets in each arity. The closure properties include polynomial inequalities with real coefficients, intersection, complement, coordinate pullback and projection. Every one-dimensional definable set is a finite union of intervals, allowing singletons. `ScalarOn` tests the graph on the specified domain. A space-time point has time first.

Classical solutions in `Flow` are taken on nonempty open intervals. `ClarkeFlow` uses local absolute continuity and the negative Clarke inclusion almost everywhere. The fixed-norm and forward examples specify their domains in the individual files. For a uniform statement, read the order of the family parameters and the bound in [S02](GradientDynamics/S02.lean).

## 3. Check the timestamp and signature

The [manifest](commitments/v0.1.0/MANIFEST.tsv) commits to the exact bytes of 20 private manuscript snapshots using SHA-256. One document can cover several statements, and one statement can draw on more than one document. Each digest is recorded separately. The signature and both timestamp mechanisms cover the same complete manifest, including the mapping of identifiers.

Run with OpenSSL 3 or newer and a trusted root certificate bundle, for example on Debian or Ubuntu:

```sh
sh scripts/verify-manifest.sh /etc/ssl/certs/ca-certificates.crt
openssl ts -reply -in commitments/v0.1.0/MANIFEST.tsv.tsr -text
```

The first command verifies an Ed25519 signature against the project public key, then the RFC 3161 response against the manifest and the supplied trust store. The response records **2026-12-13 05:28:25 UTC**. The release key is a project key published here. It has no independent certification of the author’s legal identity.

## 4. Inspect the OpenTimestamps receipt

The receipt was issued with pending calendar attestations. A calendar receipt alone does not demonstrate Bitcoin confirmation. Use the [OpenTimestamps client](https://github.com/opentimestamps/opentimestamps-client) on a copy, since upgrading can change the file.

```sh
work=$(mktemp -d)
cp commitments/v0.1.0/MANIFEST.tsv commitments/v0.1.0/MANIFEST.tsv.ots "$work/"
cd "$work"
ots info MANIFEST.tsv.ots
ots upgrade MANIFEST.tsv.ots
ots verify MANIFEST.tsv.ots
```

Independent Bitcoin verification requires the client’s verification backend and a synchronized Bitcoin node. Upgrading depends on calendar availability and confirmation.

## 5. Compare a later disclosure

If an original snapshot is released, hash that file in binary form with `openssl dgst -sha256 FILE` and compare the result with the corresponding row. Even a line-ending change gives a different digest. A revised paper can therefore have a different digest from the original snapshot. The timestamp concerns the committed bytes. It does not certify mathematical correctness, authorship or priority.
