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

Artifact packaging refinement: explicitly enable hidden-file inclusion for the two named .lake outputs only, since upload-artifact v4 can exclude dot-directory contents by default. This does not modify the extractor, mathematical statements, or acceptance gate.

## First extraction incident — 2026-11-29
Initial extraction run [46236424894](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46236424894), job 141263352800, exact commit 9b8d6be1aa32e81ba325c9597d8129a50ee77744: the strict project build completed and all eleven new endpoint declarations printed only allowed axioms, but the extractor stopped on a missing kernel declaration named _obj. The error is in the independent audit tool, not in the mathematical proof build. Its source and edge type are not yet established. Do not whitelist or discard it. The diagnostic refinement preserves every missing reference and all incoming edges, distinguishes elaborator-only from absent names, traverses all accessible nodes, and fails validation if any unresolved references remain. Upload the graph/diagnostic even on failure. Full extraction is not accepted before this issue is understood.
