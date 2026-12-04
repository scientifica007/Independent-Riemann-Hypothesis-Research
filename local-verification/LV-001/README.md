# LV-001 — FV-014-21

**VERIFICATION PASS — stages 01–11 complete; external archival pending.** Pinned [research commit](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/commit/99b412490600cb2eb9a7c70a2e1d61b48dce20a2). Documentation is added to a later main revision; local detached reference remains unchanged.

- [Final scientific verification report](final-report.md)
- [Three-environment comparison](reports/three-environment-comparison.json)
- [Reference](reference.json)
- [Environment](environment.md)
- [Execution history](execution-history.md)
- [Results](verification-results.md)
- [Methodological findings](methodological-findings.md)
- [External evidence fingerprints](evidence-manifest.sha256)
- Reconstructed summaries: [build](reports/build-summary.json), [axioms](reports/axiom-audit-summary.json), [graph extraction](reports/extraction-summary.json), [closure validation](reports/dependency-audit-summary.json), [supplemental audit](reports/supplemental-summary.json), [CI log comparison](reports/ci-log-comparison.json), [CI artifact comparison](reports/comparison-summary.json).

48 modules built, 96 compiled artifacts checked, 47 strict source checks, 355 audited declarations with identical normalized axiom reports. Graph: 795 roots, 54,079 kernel node records, 19 unresolved names, 2,046,743 edges. Closure validation passed: 53,918 reachable kernel declarations, zero unresolved names and exactly the three allowed axiom nodes in the audited scope. All 19 unresolved names remain outside that scope. 08E independently recalculated the closure from the same graph and matched all 355 direct-dependency entries. 09A CI log comparison passed at the same commit; 09BR1 verified matching raw SHA-256 for the graph and both complete reports, with exact normalized comparisons; 10C/10CR1, 10D1, 10D2 and 10ER1 passed. All 96 local/offline compilation artifacts and raw axiom reports matched bytewise; all three graph/report outputs matched across the three environments. Final external archival remains pending; no RH proof claimed.

Compact summaries are reconstructed from operator console logs. The 09B, 10CR1, 10D1, 10D2 and 10ER1 summaries are reconstructed from complete printed JSON with reported original SHA-256 matches; earlier compact summaries are not asserted to be byte-identical. Original logs, graph, binaries and early setup evidence remain local; hashes are reported, not remotely rehashed. No Drive archival is claimed.

## Archival status (12A)

Four complete local archives created, gzip-tested and compared against their sources (3,838,368,383 compressed bytes in total). [Archive inventory](archive-inventory.md) and [reported SHA-256 manifest](archive-SHA256SUMS) record the operator-supplied evidence. External upload and verification remain pending; raw archives are not stored in GitHub.
