# Methodology

1. Fix FV reference, detached HEAD and toolchain. Check source cleanliness, configuration and dependency pins before and after execution. Never silently move the reference to main.
2. Record machine environment, acquisition failures and remedies. Use pinned dependencies and explicitly identify precompiled Mathlib cache; do not conflate it with rebuilding Mathlib.
3. Build with strict Lake settings. Inventory and fingerprint compiled project modules.
4. Extract strict source-level commands and original axiom validator from the pinned workflow. Reprocess each module with warningAsError=true; require exact expected names, no duplicates, no unexpected axioms, and agreement with build reports.
5. Review original graph extractor and validator, run diagnostic, preserve graph before validation. Distinguish module-wide graph and the exact audited proof closure. Never silently discard unresolved names.
6. Compare local results with CI at the same commit. Test offline reproduction separately; record failures and limitations.
7. Retain logs, exit codes and SHA-256 hashes outside the checkout. Publish compact results and evidence inventory; preserve raw logs and large graphs separately. Do not publish credentials, network identifiers or absolute personal paths.

PASS refers only to stated stage criteria. PENDING means not established. Extraction success is not closure validation. Trust remains in Lean, imported artifacts and extractor correctness; checksums establish byte identity, not mathematical validity or provenance on their own.

No source edits, dependency updates, deletion of evidence or weakening of TLS within LV. Remote documentation additions require authorization and must leave the local reference unchanged.
