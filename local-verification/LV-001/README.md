# LV-001 — FV-014-21

**IN PROGRESS — 09 PASS.** Pinned [research commit](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/commit/99b412490600cb2eb9a7c70a2e1d61b48dce20a2). Documentation is added to a later main revision; local detached reference remains unchanged.

- [Reference](reference.json)
- [Environment](environment.md)
- [Execution history](execution-history.md)
- [Results](verification-results.md)
- [Methodological findings](methodological-findings.md)
- [External evidence fingerprints](evidence-manifest.sha256)
- Reconstructed summaries: [build](reports/build-summary.json), [axioms](reports/axiom-audit-summary.json), [graph extraction](reports/extraction-summary.json), [closure validation](reports/dependency-audit-summary.json), [supplemental audit](reports/supplemental-summary.json), [CI log comparison](reports/ci-log-comparison.json), [CI artifact comparison](reports/comparison-summary.json).

48 modules built, 96 compiled artifacts checked, 47 strict source checks, 355 audited declarations with identical normalized axiom reports. Graph: 795 roots, 54,079 kernel node records, 19 unresolved names, 2,046,743 edges. Closure validation passed: 53,918 reachable kernel declarations, zero unresolved names and exactly the three allowed axiom nodes in the audited scope. All 19 unresolved names remain outside that scope. 08E independently recalculated the closure from the same graph and matched all 355 direct-dependency entries. 09A CI log comparison passed at the same commit; 09BR1 verified matching raw SHA-256 for the graph and both complete reports, with exact normalized comparisons; offline reproduction and final archival remain pending; no RH proof claimed.

Compact summaries are reconstructed from operator console logs. The 09B comparison summary is reproduced from the complete printed JSON with the reported original SHA-256 verified by the documentation author before publication; other reconstructed summaries are not byte-identical copies. Original logs, graph, binaries and early setup evidence remain local; hashes are reported, not remotely rehashed. No Drive archival is claimed.
