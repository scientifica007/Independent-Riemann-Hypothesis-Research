# Assurance levels and trust boundaries

The following are descriptive layers, not a universal standard or percentage of RH progress. LV-001 covers 1–6 only within its exact accepted scope.

| Layer | Question |
|---|---|
| 1 | Does the pinned IRHR source pass the strict formal build? |
| 2 | Are the exact intended roots audited and their axioms permitted? |
| 3 | Is the extracted proof dependency closure validated, with omissions and unresolved names recorded? |
| 4 | Can an operator reproduce the same results on local hardware? |
| 5 | Can the project build and audit run with network isolation and pinned cached dependency inputs? |
| 6 | Do specified output files compare byte-identically across environments? |
| 7 | Can the dependencies and Mathlib be built from source, without downloaded compiled dependency artifacts? |
| 8 | Can stored declarations be replayed into a fresh environment by the same kernel? |
| 9 | Can exact target statements and their complete proof dependencies be checked by a different implementation? |
| 10 | What evidence connects the kernel implementation to its formal type-theoretic specification? |
| 11 | Does independent mathematical review confirm fidelity, assumptions, novelty and absence of circularity? |

These are not strictly ordered prerequisites; layers 7, 8, 9 and 11 address different risks. Rebuilding Mathlib or Lean from source mitigates binary provenance risk but does not prove kernel soundness or eliminate compiler/bootstrap trust. Same-kernel replay is useful against environment tampering, but shares the kernel. Lean4Lean derives from the C++ implementation; correlated defects remain possible. An external checker provides implementation diversity, not absolute logical certainty. Exporter omissions, target substitution, unsupported constructs, permissive axiom policy and skipped declarations must be checked independently. Checking a proof of the wrong theorem is not proof of the target. Mathematical peer review remains essential.

Allowed axioms remain exactly the charter allowlist: propext, Classical.choice, Quot.sound (subsets allowed by the general gate). Never add sorryAx, Lean.trustCompiler or permit-all modes to obtain acceptance. A whole-module export may contain irrelevant axioms; use exact-root transitive export and fail closed on forbidden axioms, missing roots, missing values, or unexplained skipped declarations in the requested closure. Distinguish trusted primitives from axioms and verify scope explicitly. Small positive/negative controls precede large tests. Test failures may mean format, resource or tool bugs; they are not automatically mathematical refutations.

A full source rebuild is worthwhile once per materially important pinned environment (Lean binary/source version, Mathlib commit, dependency pins, relevant OS/compiler settings), reused after integrity verification. A change of tuple or credible concern can require repetition. Do not silently use cache artifacts. Full independent verification of the Lean kernel itself is a separate research program; prefer reviewed existing tools/metatheory and independent implementations. A potential RH proof requires a documented stronger assurance profile, exact statement review and external review, not a claim of absolute certainty.
