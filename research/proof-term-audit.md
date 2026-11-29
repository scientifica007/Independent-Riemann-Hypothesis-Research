# Mechanical dependency audit protocol — submitted 2026-11-29

The curated dependency map is not a complete term dependency graph. This tool reads the imported, kernel-checked Lean environment after a successful pinned build, rather than scanning tactic scripts. It is not part of the mathematical library or a new mathematical assumption.

Roots: every declaration whose originating module is IRHR or IRHR.*, including generated/private declarations identifiable by module origin. The separate Python validator requires all names in the authoritative formal-verification workflow to appear among these roots. The graph follows all reachable declarations, including imported Lean and Mathlib constants, and labels edges by occurrence in the declaration's type, stored value (including theorem proofs and opaque bodies), or recursor rule. It also records structure names from projection expressions and explicit inductive/constructor/recursor metadata. Structural edges may form legitimate cycles; this is not a claim of circular mathematical reasoning. Quotient primitives are recorded with their types; kernel reduction behavior is not an ordinary theorem proof term. The graph records distinct declaration references, not every repeated subexpression, universe instantiation or an AST dump.

The APIs were checked against Lean 4.19.0's [CollectAxioms](https://github.com/leanprover/lean4/blob/v4.19.0/src/Lean/Util/CollectAxioms.lean), [FoldConsts](https://github.com/leanprover/lean4/blob/v4.19.0/src/Lean/Util/FoldConsts.lean), [ForEachExpr](https://github.com/leanprover/lean4/blob/v4.19.0/src/Lean/Util/ForEachExpr.lean), [Declaration](https://github.com/leanprover/lean4/blob/v4.19.0/src/Lean/Declaration.lean) and [Environment](https://github.com/leanprover/lean4/blob/v4.19.0/src/Lean/Environment.lean). Imported kernel declarations are fetched with the checked environment. The validator checks a completion footer, expected roots, edge endpoints, reachability, presence of stored bodies and the axiom allowlist over the extracted closure. It creates per-audited-declaration summaries. An occurrence of the RiemannHypothesis definition in a type or proof is not a proof of RH or evidence of circularity; semantic statement and assumption review remains necessary.

## Run locally with the pinned environment

From a clean checkout of the exact commit, after installing elan:
```sh
lake exe cache get
lake build
lake env lean -DwarningAsError=true IRHR/EndpointCorrection.lean
lake env lean -DwarningAsError=true scripts/DependencyAudit.lean
python3 scripts/check-dependency-audit.py
```
The existing Lean verification workflow separately performs the complete explicit axiom audit on all modules. Reproduce its full sequence for acceptance, not only the endpoint check.

Outputs: .lake/irhr-dependency-graph.jsonl and .lake/irhr-dependency-summary.json. The separate GitHub Actions workflow uploads both on successful validation. Verify commit, raw log, completeness footer, artifact, and summary before claiming extraction. No extraction output or local build is asserted at submission time. Local environment in the submitting session had no Lean/Lake/Elan and no direct github.com DNS resolution. The remote workflow is not a local build.

Artifact packaging refinement: explicitly enable hidden-file inclusion for the two named .lake outputs only, since upload-artifactArtifact packaging note: upload-artifact v4 may exclude hidden files by default; the workflow explicitly enables hidden-file inclusion for the named .lake outputs.

## First extraction incident — 2026-11-29
Initial extraction run [46236424894](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46236424894), job 141263352800, exact commit 9b8d6be1aa32e81ba325c9597d8129a50ee77744: the strict project build completed and all eleven new endpoint declarations printed only allowed axioms, but the extractor stopped on a missing kernel declaration named _obj. The error is in the independent audit tool, not in the mathematical proof build. Its source and edge type are not yet established. Do not whitelist or discard it. The diagnostic refinement preserves every missing reference and all incoming edges, distinguishes elaborator-only from absent names, traverses all accessible nodes, and fails validation if any unresolved references remain. Upload the graph/diagnostic even on failure. Full extraction is not accepted before this issue is understood.


## Cancellation analysis and linear-time validation — 2026-11-29

The cancelled run [46237196070](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46237196070) did not time out while extracting the graph. The raw log records traversal completion at 07:21:12Z: 215 project roots and 53,206 reachable records (53,203 kernel declarations plus three unresolved names). The job was cancelled at 07:56:18Z while the same shell step was still running. Inspection of the old Python validator identified the avoidable cost: it recomputed a full graph closure separately for each of the 140 audited declarations. That is not required to validate the extracted graph.

The old artifact was recovered from artifact ID 15301931920. It contains a 146,879,356-byte JSONL graph (1,972,772 edge occurrences), compressed to an 11.35 MB ZIP. The optimized validator interns names to integer IDs, stores adjacency compactly, performs one module-wide coverage traversal and one traversal from the exact audited roots, and preserves unresolved-reference provenance. It does not compute 140 repeated transitive closures. A local diagnostic run against the recovered artifact using the full 140-root allowlist completed in 15.61 seconds and approximately 149 MB RSS. All 140 roots were present; 53,181 kernel declarations were reachable; no unresolved name was reachable from the audited proof roots; and the only axiom nodes in that closure were the three allowed axioms. This validates the recovered graph locally, not a local Lean rebuild.

The three unresolved module-wide references are `_obj`, `_neutral`, and `Multiset.product._rarg`. Their incoming edges originate in generated declarations including `IRHR.counterexamplePolynomial._cstage2`, `IRHR.eulerDomain._cstage2`, and `IRHR.rectangle._cstage2`. The new validator checks whether any such reference is reachable from the 140 audited proof roots. It reports module-wide references separately and does not silently whitelist or delete them. A reference outside the audited proof closure is not a dependency of those audited proofs; the whole-module unresolved-reference diagnostic remains visible.

The Lean 4.19.0 [Environment.lean](https://github.com/leanprover/lean4/blob/v4.19.0/src/Lean/Environment.lean) documents that `const2ModIdx` also stores code-generator auxiliary names that are not in the kernel constant map and are invisible to the kernel and elaborator. This is a relevant distinction when interpreting module-origin metadata, but it does not by itself establish the nature of these three references. `InspectDependencyNames.lean` records the actual declaration safety and expression context before any exclusion is considered.

The workflow now separates build, provenance inspection, extraction, and graph validation into distinct steps/jobs. The extraction job has a 120-minute ceiling; validation has a 30-minute ceiling. The graph is uploaded by the extraction job and downloaded by the independent validation job. The validator's success condition is exact: all 140 expected roots present; complete reachable closure from those roots; no unresolved reference in that audited closure; all stored bodies present; and no axiom outside the charter allowlist. Module-wide unresolved references outside the audited closure remain recorded in a separate diagnostic artifact.

## Current reproduction commands

```sh
lake build
lake env lean -DwarningAsError=true scripts/InspectDependencyNames.lean
lake env lean -DwarningAsError=true scripts/DependencyAudit.lean
python3 scripts/check-dependency-audit.py
```

The local session still has no Lean/Lake/Elan installation, so a local Lean rebuild has not been claimed. The Python validator was exercised locally on the recovered graph with all 140 expected roots; the full audited closure passed. A fresh pinned remote Lean build and graph validation subsequently succeeded in run 46242071545.


## Targeted provenance inspection correction — 2026-11-29

The first provenance inspector implementation traversed every constant in the imported environment and attempted to render complete raw expressions for the matching declarations. On run [46241201019](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46241201019), the strict project build completed successfully at 08:12:39Z, but the inspector process was killed with exit code 137 at 08:14:14Z. No Lean type error was reported. This is an over-broad diagnostic implementation/resource failure, not a mathematical or project-build failure.

The inspector is narrowed to the six exact source declarations identified by the recovered graph. It now performs direct kernel-map lookups, reports declaration kind/safety/partial status and counts of constants in type/value, and prints only the three target names when present. It does not traverse the entire imported environment or render full expression bodies. The extraction and validation stages remain separate; no unresolved name is whitelisted. The previous local full-140 graph audit remains based on the recovered artifact and is not replaced by this failed provenance-inspection attempt.


## Targeted-inspector compile correction and workflow isolation — 2026-11-29

The targeted inspector compiled until formatting the optional module index: Lean 4.19.0 has no `Repr (Option ModuleIdx)` instance. This is a diagnostic formatting error only. The code now prints the numeric index via `ModuleIdx.toNat` (or `none`). The inspector is explicitly non-blocking and capped at ten minutes; it cannot prevent graph extraction or validation. The extraction and validation jobs remain the authoritative audit path.

Both workflows now use path filters. The mathematical Lean gate runs for changes to mathematical Lean sources and environment pins; the dependency audit additionally runs for changes to its extractor, inspector, validator and workflow. Documentation-only changes no longer launch full Lean builds.


## Recovered-artifact full 140-root result — 2026-11-29

The optimized validator was run locally against the recovered graph with the complete 140-name allowlist copied from the repository's strict gate. It returned `AUDITED PROOF DEPENDENCY GRAPH VALIDATED`: 140/140 roots; 53,181 reachable kernel declarations; zero unresolved names in the audited closure; and exactly the three permitted axiom nodes. The three module-wide unresolved names remain outside this closure and are retained in the diagnostic. This local run validates the extracted graph file; it is not a local Lean compilation. The local container has no `lean`, `lake`, or `elan`, and cannot resolve `github.com`.

The broad provenance probe was resource-killed (exit 137) after the strict build succeeded. The narrowed probe then hit a Lean 4.19.0 formatting error because `Option ModuleIdx` has no `Repr` instance. It now prints `ModuleIdx.toNat`; it is non-blocking and limited to ten minutes. The graph extraction and Python validation do not depend on the probe's success. Fresh remote reproduction completed successfully in [run 46242071545](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46242071545), commit `e049860ed7bf4b09c4a19160ae096a9b236a925c`, extract job `141280904947`, validate job `141281968842`. Artifact IDs: graph `15302318078`; validation summary and diagnostics `15302736162`. The summary binds to the exact run commit and reports 140/140 roots, 53,181 reachable kernel declarations, zero unresolved references in the audited closure, and exactly the permitted axiom nodes.


## Final audited-closure result — remote reproduction PASS

The fresh run [46242071545](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46242071545) completed both jobs successfully. The extraction job rebuilt the pinned Lean project, ran the targeted six-source inspector, and extracted the graph. The independent validation job downloaded the graph artifact and validated the exact 140-root proof closure. The JSON summary's commit field is exactly `e049860ed7bf4b09c4a19160ae096a9b236a925c`.

The 140-root closure contains 53,181 reachable kernel declarations and zero unresolved names. Its axiom nodes are exactly `propext`, `Classical.choice`, and `Quot.sound`. The wider module graph still records three unresolved references, but the inspector establishes that their incoming sources are six `unsafe`, non-partial generated `_cstage2` definitions, and the validator establishes that none is reachable from any audited proof root. No reference was deleted or whitelisted.

The separate mathematical gate passed at [run 46241710284](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46241710284), with 140 declarations and 280 reports. The later commits changed audit tooling/workflow scope and documentation only; the mathematical files and allowlist remained unchanged. The local container still cannot perform a Lean rebuild because Lean/Lake/Elan are absent and GitHub DNS resolution is unavailable. Local Python validation of the recovered graph passed; the authoritative fresh Lean build and graph validation are the remote CI run above.


### Independent repeat — PASS

A second complete remote extraction and validation after the workflow path-filter change succeeded at [run 46242214221](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46242214221), commit `3be93f11b8d21bbb6f6baa20cf0fa03bfdf3aa1e). Extract job `141281339066` and validate job `141282415477` both succeeded, including the targeted provenance inspector. Artifact IDs: graph `15302477765`; validation summary/diagnostic `15302626810`. The summary binds to commit `3be93f11b8d21bbb6f6baa20cf0fa03bfdf3aa1e` and independently reproduces the same counts: 140 audited roots, 53,181 reachable kernel declarations, zero unresolved names in the audited closure, 1,972,772 edge occurrences, and exactly the three permitted axioms. The three module-wide unresolved names remain separately reported and outside the audited closure.


### FV-011-15 — FORMAL-VERIFIED (2026-11-29)
Exact commit e80d81d05e572ae9744618688f732b2183808639; [strict run 46298203719](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46298203719), job 141456906853. Independently parsed raw logs against exact workflow: 300 genuine reports, 150 distinct names, twice each (build and explicit audit), no missing, extra or disallowed reports. Strict build and final explicit 150-name gate passed. Five statements and dependencies reviewed; finite-center diagnostic only. [Dependency audit 46298203629](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46298203629), extract 141456906675, validate 141458309537: 150 audited roots, 228 project roots, 53,201 reachable kernel declarations, 1,974,933 global edge occurrences, zero unresolved within audited closure, only the three allowed logical axioms. Three unresolved references remain outside closure. Artifacts 15325425897 (graph, 11,367,362 bytes) and 15324708862 (validation, 5,838 bytes). Lean 4.19.0 and Mathlib pin unchanged. Local Lean reproduction deferred. RH OPEN; 150 accepted.

FV-011-15 archive: owner saved both ZIP files in https://drive.google.com/drive/folders/12zCyL8B0mAgjx812obTdxfzUIGIvjPwj ; Drive listing confirms both exact names and byte sizes. Local SHA-256 of retrieved GitHub ZIPs matches published artifact digests: graph e76043d40100d0a76605261f9e48816e38e077aaec3b40a4d51d434807f54a12; validation 9d71232b4bbfd7502e9652e058315053b25e07c586e12fe013032d55da5b07e3. Drive copy hashes not independently checked. FV-011-16 extraction skipped after build failed, no new closure acceptance.


## FV-011-18 — FORMAL-VERIFIED (2026-11-29)
Exact commit 930d787c2ed069e1c5207a7bd6fa430ad9be88ef; [strict run 46302773847](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46302773847), job 141471214311. Independently parsed raw logs against exact workflow: 316 reports, 158 distinct names twice each, no missing, extra or disallowed names, strict build and explicit audit PASS. [Dependency run 46302773922](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46302773922), extract 141471214708, validate 141472690785 both PASS. 158 audited roots, 244 project roots, 53,217 audited reachable kernel declarations, 1,977,917 global edge occurrences, zero unresolved in audited closure; only propext, Classical.choice, Quot.sound. Three previously identified non-kernel references outside closure retained. Both artifacts downloaded and local SHA256 matched GitHub: graph 15327016560 (11,384,313 bytes; 9691ec3025386189f3f6dd396bc05cd904739a241132c6731e0d6410c0bd09fe), validation 15326666811 (6,139 bytes; 9d881ef7a25f1da62cbbfe0bf513d968d1579299e91b6c2831140b1940bc1242). Independent Python traversal from the 158 summary roots reproduced closure, edge count, zero missing and three axioms. Local Lean rebuild deferred. RH OPEN; 158 accepted.


## FV-011-20 — FORMAL-VERIFIED (2026-11-29)
Exact commit 78a5973277a540a59a61ce035df910103f5100a2; [strict run 46304699342](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46304699342), job 141477263291. Parsed raw logs against exact workflow: 332 reports, 166 distinct names twice each, no missing, extra or disallowed names. Strict build and explicit gate PASS. [Dependency run 46304699343](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46304699343), extract 141477263223 and validate 141478994255 PASS. 166 audited roots, 262 project roots, 53,240 audited reachable kernel declarations, 1,980,886 module-wide edge occurrences, zero unresolved in audited closure; only propext, Classical.choice, Quot.sound. Three previously identified non-kernel references outside closure retained. Both artifacts downloaded and SHA256 matched GitHub: graph 15327935212 (11,402,953 bytes; 98b91594892fbd22a0ec51f99a6683cc08898da205ba83902b393161d9776497), validation 15327717309 (6,445 bytes; dcf50b6f3ef7f42f39864f6c4541689009977faefa5d177f652ca9d52add69e5). Independent local Python traversal from the 166 summary roots reproduced counts, zero missing and three axioms. Local Lean rebuild deferred. Re-executed Part J numerical interval witness at 45 digits and reproduced all three published ratios. RH OPEN; 166 accepted.


## FV-011-21 — FORMAL-VERIFIED (2026-11-29)
Exact commit e93d797aa3477a87f7948bbf69792b179d3b364f; strict run 46305917867, job 141481089886: independently parsed exact workflow and raw logs, 352 reports, 176 distinct expected names twice each, no missing, extra, disallowed names; strict and explicit gates PASS. Dependency run 46305917859, extract 141481089897, validate 141482989495 PASS. 176 audited roots, 281 project roots, 53,259 audited kernel declarations, 1,983,758 global edge occurrences, zero unresolved in audited closure, only Classical.choice, Quot.sound, propext. Three known non-kernel references outside audited closure retained. Both ZIPs actually downloaded; local sha256sum matched metadata: graph 15327966323 (11,420,607 bytes; aa4685736dbe001d5fde15f63227fe5c989f2b6afa9448c74e44f4cfd5fc47bf), validation 15328056246 (6,759 bytes; b58fd69e5a5064741b313351089fced739a66ae8a750f89a2f757030b8a40519). Independent local Python JSONL adjacency traversal from 176 summary roots reproduced 53,259 nodes, 1,983,758 global edge occurrences, zero unresolved, three axioms. Re-executed Part K mpmath.iv 45-digit witness; reproduced scores 0.66831933249..., 4.10901146733..., W/R=0.16264722982.... Local Lean rebuild still unavailable. 176 accepted, RH OPEN.
FV-011-20 owner archive https://drive.google.com/drive/folders/19HcFnA_gE3-bn4PTN2SeiBH6LReqqri1 verified listing: both expected ZIP names and sizes (11,402,953 and 6,445); Drive-copy hashes not independently checked.
