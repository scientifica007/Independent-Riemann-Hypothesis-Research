# Milestone-driven LV decision policy

Owner-approved 2026-12-04. Use the scientific change relative to the last accepted LV, not declaration counts. Every new LV pins an immutable FV-accepted commit, defines claims to audit and an explicit profile. LV-001 remains the first reference. VA experiments on LV-001 do not create LV-002. Do not declare a milestone accepted until the exact formal gate passes; a suspected fault may instead trigger a clearly labeled targeted diagnostic.

| Level | Significance | Default |
|---|---|---|
| M0 | Formatting, build repair or organization | FV as appropriate |
| M1 | Supporting technical lemmas | FV |
| M2 | Completed partial study or computational infrastructure | FV and archival |
| M3 | Central result, demonstrated mechanism or actual obstacle removed | New LV |
| M4 | Material unconditional advance toward RH | Extended LV + VA |
| M5 | Substantive new reduction with a demonstrably more tractable independent obligation | Extended LV + mathematical review |
| M6 | Potential complete proof of exact Mathlib RH target | Maximum assurance and external review |

M5 is not inherently stronger than M4; distinguish reductions from actual unconditional exclusion. These are significance classes, not a linear progress scale.

| Trigger | Test | Action |
|---|---|---|
| T01 | Central unconditional mathematical result | Open LV |
| T02 | Formally verified removal of a previously documented obstacle | Open LV |
| T03 | New independent mechanism with demonstrated proof utility | Open LV after accepted evidence |
| T04 | Material zero-free advance against strongest relevant pre-cutoff baseline, not merely reproducing a known theorem | Extended LV |
| T05 | Nontrivial removal of a hypothesis | Evaluate LV |
| T06 | Completion of a consequential integrated proof chain | Open LV |
| T07 | Material change to logical architecture or trusted audit scope | Technical LV |
| T08 | Lean/Mathlib/checker change affecting trust or reproducibility | Evaluate targeted technical LV |
| T09 | Credible suspected inconsistency, integrity or audit defect | Immediate targeted diagnostic, preserve evidence |
| T10 | Candidate full RH proof | Maximum assurance after strict FV acceptance; external review |

Optional decision rubric (not a mathematical measure): importance 30, obstacle removal 25, independence from unproved assumptions 20, structural impact 15, stable exact FV verification 10. Score each dimension by a written 0–100% justification times its weight. 0–39 FV, 40–59 archive checkpoint, 60–74 consider LV, 75–89 LV, 90–100 extended LV. Unverified claims cannot gain acceptance via points; mandatory triggers override score. This is a provisional heuristic approved for decision support only, not a quota or an empirically calibrated scale. Record uncertainty; do not assign artificial scores if evidence is insufficient.

## Profiles

- Targeted technical LV: integrity of changed or suspect inputs; exact scope, preserve failure, no claim of full reproduction.
- Standard LV: clean IRHR build, exact axiom gate, dependency audit and supplemental comparison, same-commit CI evidence, local integrity, archive. Reuse previously verified inputs only if pins and fingerprints match. Offline replay and direct byte checks when material or needed to claim that scope.
- Extended LV: standard profile plus network isolation, direct artifact comparisons, exact-root fresh replay/export/checker coverage as available, statement fidelity, independent mathematical evaluation. Use source-built dependency environment when appropriate; record if unavailable.
- Potential proof LV: verify exact RH target, noncircularity, all hypotheses, full pinned source rebuild, Lean provenance, multiple checker implementations with explicit axiom gates, second-machine reproduction, external expert review and preservation. Any blocker is openly recorded. No pass inferred from theorem count or CI alone.

## Current decision

LV-001 is closed at FV-014-21. No LV-002 allocated by this policy adoption. A detector or more efficient rational arithmetic/table certification alone does not necessarily exclude a new zero or remove the central anti-compensation gap. Review the latest accepted mathematical checkpoint before scoring. If an unconditional bound excluding zeros for Re(s)>=3/4 and sufficiently large |Im(s)| is obtained, compare to the strongest relevant pre-cutoff results and audit all quantifiers, assumptions and bounded-height obligations; this is a candidate major milestone (T04). Do not claim such a bound has been obtained.

For every proposed new LV record: candidate FV/commit, exact theorem statements, comparison with prior baseline, new bridge or eliminated hypothesis, accepted CI/axiom evidence, mathematical and technical risks, selected profile, decision and justification. No invented percentage of RH progress; no silent movement of detached references.
