# Verification record for the earlier long proof

**Scope.** A local rebuild of the earlier Lean development finished on 20 December 2026. It covers the family estimate for directed pairs, its ordinary gradient, weak motion and prescribed error consequences, and the definability of the endpoint potential. The table below lists the 25 primary entries used to trace these results. They include two constructions of input data. They do not correspond one-to-one to the statements in the original public catalogue. There is no claim here that the entire catalogue has been proved.

## The ordinary gradient result and the public catalogue

For the statement files this note uses revision `50472bd256176b8fb6675b81cccb9771a618931e` of GradientDynamics. The definitions of `Basic` and `Hits` specify the o-minimal structure, coordinates, classical negative gradient flow on a nonempty open real interval, and covers by at most a given number of order-connected sets. Empty intervals and singletons are allowed.

* **S02 is an explicit conjunct.** The frozen module `Target.lean` has exactly the source of `GradientDynamics/S02.lean` at that revision with the unproved theorem line removed. It keeps `PotentialFamily` and `Statement`. In `RelNoiseWeakFrontierCore.lean`, the first conjunct of `WeakRawRelNoiseMultiChartAllFourFrontier.GradAllFiveConclusions` is `GradientDynamics.S02.Statement`. Projecting `ShortProof.Ordinary.all_five.1` gives that proposition. The proof does not use the placeholder in the catalogue. For fixed jointly definable families, the component bound precedes the potential parameter, the test parameter, the interval and the solution. The potential need only be continuously differentiable in space. The test parameter may carry a copy of the potential parameter.
* **S01 follows by specialization.** Fix a potential and a test. Take both parameter spaces to have dimension zero, use the unique parameter, and pull the domain, graph and test back along the coordinate identifications. The family assumptions reduce to the given open domain, definability and spatial regularity. The S02 conclusion supplies the finite interval cover required by S01 for that test. This deduction is given here in words. The list below contains no separate Lean proof named `GradientDynamics.S01.statement`.
* The common potential for the indicators is in `ShortProof.Ordinary.indicators`. It is selected before the solution. The trajectory-dependent bounded potential in the five-part statement alone would not give that order of quantifiers. The ordinary catalogue uses open intervals. A version counting included endpoints additionally needs the endpoint argument in the paper. For the count alone one can add at most two singletons.

## What was checked

The run used Lean 4.36.0 on Apple silicon. The recorded compiler revision is `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`. The local Mathlib checkout and the catalogue dependency manifest identify revision `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The two project libraries started with empty output directories. The 14 cutoff files were built first and used by the 3,102 main files. Together they contain 177,845 lines, including checks, regressions and extensions. The run reused the compiled toolchain, Mathlib, two foundation modules and 545 earlier project modules. The latter 545 sources total 462,829 lines. The source and object digests of those modules were checked before and after the run.

There were 9,164 transitive axiom reports for 9,159 distinct declarations. Only `propext`, `Classical.choice` and `Quot.sound` were permitted. The 25 entries below and seven auxiliary or compatibility entries were included in that audit. For the 25 primary entries, the import closure covers 3,258 project modules plus the two foundations, excluding the toolchain and general libraries. Tracing types and proof bodies found 16,181 distinct module and declaration pairs in the project modules. These counts use different units and must not be added.

**Limits of reproduction.** This is an author-side build record. The checksums cover these notes and tables. The records by themselves cannot reproduce a Lean build. Reproduction requires the matching source tree, dependency revisions, build order and toolchain. Rebuilding with precompiled dependencies leaves the provenance of those objects as a separate question. The local audit does not certify the mathematical correspondence of every definition or the arguments in the revised papers. In particular, changes in sampling and interval subdivision require their own review. The revised proofs and their separate verification runs are outside this record.

## Reading the entries

Source locations refer to the frozen long version. Each row describes the role of one declaration. The Lean signature, including its hypotheses, determines its exact scope. The cofinal statements retain the stated nonnegativity, matching, residual and test hypotheses. The minimum statement takes the two estimates as inputs. For a complete group membership list, exact names, file digests and per-entry axioms see [roots.tsv](roots.tsv). The numerical record is in [summary.json](summary.json).

| No. | Kind | Lean declaration | Module and line | Role |
|---:|---|---|---|---|
| 1 | theorem | `ShortProof.Mixed.Formula.uniform_transfer` | `UniformTransfer.lean:39` | Joint pair and motion estimates, realization with strict slack and the next input level, eventually in the order for every admissible cost. |
| 2 | theorem | `ShortProof.Mixed.Formula.joint_minimum` | `UniformEndpoint.lean:25` | Given both estimates with common data, one optimal admissible endpoint matching works for every family of motions with those endpoints. |
| 3 | theorem | `ShortProof.Mixed.Formula.Course.closed_price` | `ClosedLabels.lean:32` | Identify the expense on a closed segment with the variation of input labels plus the partition cost. |
| 4 | theorem | `ShortProof.Mixed.Formula.Course.closed_variation` | `ClosedLabels.lean:26` | Recover output variation on the closed segment for a usable cost. |
| 5 | theorem | `ShortProof.Mixed.Formula.Course.previous_value` | `CourseStatement.lean:28` | Dropping the highest input level preserves the visible record at every time. |
| 6 | theorem | `ShortProof.Mixed.Formula.cofinal_pairs` | `RecordMotion.lean:38` | Vanishing weighted pair output under comparable endpoints, vanishing unmatched mass and cofinal link and list tests. |
| 7 | theorem | `ShortProof.Mixed.Formula.cofinal_samples` | `OriginalSamples.lean:25` | Vanishing weighted sample sums for the specified observations and windows under the path and link tests. |
| 8 | theorem | `ShortProof.Mixed.Formula.cofinal_variations` | `OriginalSamples.lean:38` | Vanishing weighted total output variation under the corresponding path and link tests. |
| 9 | theorem | `ShortProof.Ordinary.all_five` | `OrdinaryFive.lean:14` | Five conclusions including S02, spatial intersections, a uniformly bounded trajectory potential and two sampled estimates. |
| 10 | theorem | `ShortProof.Ordinary.descent_all` | `OrdinaryComplete.lean:17` | A single definable endpoint potential with descent for usable costs on the prescribed family of classical flows. |
| 11 | theorem | `ShortProof.Ordinary.indicators` | `OrdinaryComplete.lean:29` | One bounded definable potential for the entire family of hit indicators, chosen before the flow. |
| 12 | theorem | `ShortProof.Mixed.Formula.visible_all` | `VisibleAll.lean:26` | Visible observations, full family data, neighboring orders and the estimates for the selected requests. |
| 13 | theorem | `ShortProof.Mixed.on_domains` | `ScopeFull.lean:22` | Construct the choices on the stated domains while preserving direct table prices and input order. |
| 14 | theorem | `ShortProof.Mixed.with_observations` | `JointFull.lean:23` | Joint preselection at successive orders for the extra observations and signal tests. |
| 15 | def | `ShortProof.Mixed.Source.original_weak` | `InitialWeak.lean:25` | Build the weak orbit from the specified continuity, null-image, velocity, readout and residual tests. |
| 16 | theorem | `ShortProof.Mixed.Ground.Rows.original_data` | `GradedEntry.lean:32` | Preserve input data, ordering and the two lists under the original coordinate encoding. |
| 17 | def | `ShortProof.Mixed.Source.original_segment` | `InitialSegment.lean:23` | Construct a covered orbit from the prescribed differentiable arc cover, readouts and actual residual tests. |
| 18 | theorem | `ShortProof.Mixed.original_signals` | `PhysicalSignals.lean:25` | Original signals with usable tests, a definable potential, individual and weighted estimates. |
| 19 | theorem | `ShortProof.Mixed.Selection.Report.budget_integral` | `ReportIntegral.lean:25` | Identify the report budget under the stated measurability of the work and error. |
| 20 | theorem | `ShortProof.Mixed.Selection.graph_transfer` | `ReportTransfer.lean:21` | Individual recovery and variation at finite cost, and a weighted estimate for families of reports. |
| 21 | theorem | `ShortProof.Mixed.Selection.graph_convergence` | `ReportLimits.lean:21` | At sufficiently high fixed order the link, partition, work and error tests yield convergence of amounts and sampled sums. |
| 22 | theorem | `ShortProof.Mixed.Selection.cofinal_raw` | `RawCofinal.lean:39` | Weighted amounts vanish under the actual-error tests on cofinal input prefixes. |
| 23 | theorem | `ShortProof.Mixed.Selection.cofinal_raw_samples` | `RawNetSamples.lean:29` | The corresponding conclusion for arbitrary admissible samples. |
| 24 | theorem | `ShortProof.Mixed.Selection.cofinal_reports` | `RawReportCofinal.lean:31` | Both amount and sample convergence for cofinal report data. |
| 25 | theorem | `ShortProof.Mixed.Formula.Choice.global_reading` | `WholeReading.lean:27` | Everywhere definability of the chosen potential in the given structure and coordinates. |
