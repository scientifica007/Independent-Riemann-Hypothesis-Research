# Results through 10ER1

## Build and axioms

`LEAN_NUM_THREADS=2 lake --no-cache --wfail --no-ansi build` passed (359.87 s). 48 .olean (25,920,272 bytes) and 48 .ilean (563,315 bytes) matched source inventory. 96 fingerprints registered.

47 exact source commands `lake env lean -DwarningAsError=true IRHR/<module>.lean` passed. Original extracted CI Python validator passed. All 355 explicit declarations reported exactly propext, Classical.choice and Quot.sound; zero missing, duplicate, unexpected or forbidden reports, zero differences from build. Normalized TSV hashes identical. Explicit audit 390.50 s. Post-audit integrity passed.

## Graph extraction

`lake env lean -DwarningAsError=true scripts/DependencyAudit.lean` exited 0, 38.63 s, peak RSS 2,898,948 KiB. Streaming schema check 4.62 s; full stage 44 s.

| Metric | Value |
|---|---:|
| Roots | 795 |
| Kernel node records | 54,079 |
| Unresolved names | 19 |
| Reachable records | 54,098 |
| Edge occurrences | 2,046,743 |
| JSONL records | 2,101,637 |
| Graph bytes | 152,538,031 |
| Module-wide axiom nodes | 17 |

Graph SHA-256: `02dae289dec4205c38038fe8036ef6c0e194b2a6f46a3883ab0a5734347435ac`. Preserved graph matched original byte-for-byte. Schema, footer, post-integrity and both pipeline exits passed. All 19 unresolved names are classified absent. See [extraction summary](reports/extraction-summary.json).

The 17 axioms and 19 unresolved names are module-wide counts, NOT audited-proof-closure counts. Original closure validation is now complete (08D); CI comparison subsequently passed (09A/09B); offline reproduction and RH proof remain unestablished.

## Audited proof closure (08D)

Original `python3 scripts/check-dependency-audit.py` passed on the unchanged 08C graph, wall time 5.30 s, peak RSS 76,612 KiB; total stage 6 s. 355 audited roots, 53,918 reachable kernel declarations, zero missing roots or unresolved names in the audited closure; 355/355 per-declaration direct-edge entries. Axiom set exactly Classical.choice, Quot.sound, propext. All 19 unresolved names and the other 14 module-wide axiom nodes lie outside the audited closure. 161 resolved node records are outside it. Post-integrity and both exit codes passed; originals preserved locally.

Console diagnostic analysis: 127 incoming edge occurrences to the 19 unresolved names (56 type, 71 value), from 54 distinct definitions with names ending in ._cstage2; every recorded source outside the audited closure. This is graph-derived provenance, not a global unsafe/partial inspection. See [reconstructed closure report](reports/dependency-audit-summary.json). 08E subsequently confirmed these diagnostic results.

## Supplemental audit (08E) — PASS

Independent iterative DFS over the same preserved graph reproduced 53,918 reachable kernel declarations, zero unresolved references and zero missing definition/theorem/opaque bodies. Exact direct dependency comparison 355/355; exact unresolved incoming-edge diagnostic agreement. All 14 other module-wide axiom nodes are outside the audited closure. The 127 incoming edge occurrences from 54 ._cstage2 definitions were confirmed. DFS 5.98 s, peak RSS 193,388 KiB; total stage 7 s. Evidence and post-integrity checks passed.

Sorted raw JSONL record multiset SHA-256: `d3e53118e84d76b05833eb5e3038910e2ef279fae24e37c5dfb3535e633b151f`; audited closure names SHA-256: `bcc723710b0ed8c3df9b58b6bc0b61fa7a207fb5c65b39c53745553e8a52c244`; outside resolved names SHA-256: `d3c9541840febc1b803efadac451561b1f343d1af965813ff57af8f45430c012`. The graph multiset hash removes line-order dependence, not serialization differences or mathematical equivalence. Both algorithms use the same extracted graph.

## CI log comparison (09A) — PASS

Read-only inspection of [Lean run 47193522284](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/47193522284) and [dependency audit run 47193522414](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/47193522414) confirmed completed/success, exact pinned head SHA. Lean job log: 710 reports, 355 distinct expected names each appearing twice (build and explicit gate); all have exactly the permitted three axioms. The original explicit gate reports 355 expected names without missing/duplicate/unexpected reports. Dependency extract/validate jobs succeeded. All 14 non-note printed summary fields agree with local reported results (including edge-kind counts, exact unresolved names and axiom set). Raw CI ZIP contents and fingerprints were compared subsequently in 09BR1. CI artifacts listed as available; see [comparison report](reports/ci-log-comparison.json).

## CI artifact comparison (09BR1) — PASS

Operator downloaded both artifacts of run 47193522414, verified ZIP SHA-256 against GitHub metadata, extracted only expected files to a fresh evidence directory, and checked every previous evidence fingerprint. All three extracted cloud files have the same sizes and SHA-256 fingerprints as the local originals:

| File | Bytes | Shared SHA-256 |
|---|---:|---|
| irhr-dependency-graph.jsonl | 152538031 | `02dae289dec4205c38038fe8036ef6c0e194b2a6f46a3883ab0a5734347435ac` |
| irhr-dependency-summary.json | 216869 | `c6e703ea8f9361d25da338b4347d12146c00422ba9bcb2ec139c36514b8b67e2` |
| irhr-dependency-diagnostic.json | 37151 | `5bdb9f36714b6651d60d60d429b0065516bdbf3b1f60cc380d598d4df65e0447` |

Total 152,792,051 bytes. Sorted raw record multiset SHA-256 also identical: `d3e53118e84d76b05833eb5e3038910e2ef279fae24e37c5dfb3535e633b151f`. Full normalized summary and diagnostic comparisons passed; 355/355 direct-dependency entries and 19/19 unresolved provenance entries matched; zero differences. All 2,101,637 graph records (2,046,743 edge occurrences) are covered by the graph hash comparison. Matching hashes give strong evidence of byte identity; no independent proof-kernel audit, full Mathlib rebuild or RH proof is claimed.

Retry 09BR1 ran 2026-12-04 02:08:20–02:08:22 UTC+01:00; Python comparison wall time 1.04 s, max RSS 206,604 KiB; both verification and logging exits zero; all eight recorded evidence files passed SHA-256 verification. Initial procedural failure retained. The full printed [comparison summary](reports/comparison-summary.json) was reconstructed with the original reported SHA-256 `d0188acef4f15d660bb12251a893203ca8595f204bac8bd41d2e07ab6cf4202f`. Raw archives remain local. Stage 09 complete; 10 offline reproduction pending.

## Offline clean build (10C/10CR1) — PASS

Clean IRHR build under Bubblewrap 0.11.1, isolated network and PID namespaces, cleared environment, read-only pinned toolchain, separate writable workspace; no host home or /run mounted. Successful build 292.99 s (10C), followed by a procedural parser failure. Retry 10CR1 (29 s) reused the unchanged artifacts and verified the preserved log. All 48 modules, 355 build axiom reports, 48 .olean and 48 .ilean files registered. All 96 project artifact hashes match the original local build. Artifact manifest SHA-256 `39657351d7d477be230551eadfb61922e609e3fcbd084bc0cb1d3dcd6454750b`, normalized axiom TSV SHA-256 `cfabfc09f377657e816439c5adf900b1ba36c4621dc741946fd25d04ad9b8995`, identical to earlier records. No dependency changes recorded; original preserved. [Build summary](reports/offline-build-summary.json) reconstructed from full printed JSON, with SHA-256 matching the local original. Offline explicit audit and graph extraction remain pending; precompiled dependencies reused, no RH proof claimed.

## Offline explicit axiom audit (10D1) — PASS

47/47 original strict source commands and original CI validator succeeded under Bubblewrap (network namespace net:[4026533931], host net:[4026531833], loopback only). 355 expected distinct reports, no missing/unexpected/duplicate names or forbidden axioms. Raw report SHA-256 `2a9ac0da092bd9bfde15feeda01ba8767b37391e0436c3c2c56a4363300566c5` and normalized TSV SHA-256 `cfabfc09f377657e816439c5adf900b1ba36c4621dc741946fd25d04ad9b8995` match stage 07; raw cmp passed. All 96 project artifacts, original repository and dependency inputs preserved. Audit 369.627 s; whole stage 431 s. Both verification and logging exits zero; all ten evidence files verified. [Offline axiom audit summary](reports/offline-axiom-audit-summary.json) reconstructed from full printed JSON with independently verified SHA-256 matching local original. 10D2 and 10E pending.

## Offline dependency graph audit (10D2) — PASS

Original diagnostic, extractor and validator ran under Bubblewrap, loopback-only distinct network namespace; all exits zero. 355 audited roots, 795 project roots, 54,098 reachable records, 53,918 audited kernel declarations, 2,046,743 edge occurrences, zero unresolved inside closure and 19 outside. Exactly the three allowed axioms. All three generated artifact hashes and sizes match 09B reference records:

| File | Bytes | SHA-256 |
|---|---:|---|
| irhr-dependency-graph.jsonl | 152538031 | `02dae289dec4205c38038fe8036ef6c0e194b2a6f46a3883ab0a5734347435ac` |
| irhr-dependency-summary.json | 216869 | `c6e703ea8f9361d25da338b4347d12146c00422ba9bcb2ec139c36514b8b67e2` |
| irhr-dependency-diagnostic.json | 37151 | `5bdb9f36714b6651d60d60d429b0065516bdbf3b1f60cc380d598d4df65e0447` |

All 96 project artifacts and dependency inputs preserved under registered index exception. Diagnostic/extraction/validation 1.925/33.269/5.522 s; total stage 105 s. All ten evidence files verified. [Offline dependency audit summary](reports/offline-dependency-audit-summary.json) reconstructed from complete printed JSON with matching SHA-256. Direct three-environment comparison (10E), final report and archival remain pending.

## Final direct comparison (10ER1) — PASS

Five preserved copies of each graph/report artifact matched by SHA-256 and direct byte comparison. Both CI ZIP hashes/sizes and all three decompressed members matched. 96/96 local/offline project artifacts, raw explicit axiom report and four normalized axiom tables matched directly. 2,101,637 graph records and sorted multiset hash matched. Qualified name set 355/355, no missing/unexpected entries; 19 diagnostic entries and 127 incoming edges confirmed. Final dependency, source, artifact and prior evidence integrity gates passed. Both exits zero; all three new evidence hashes verified; 34 s total. Initial qualified-name wrapper failure retained. [Exact reconstructed final JSON](reports/three-environment-comparison.json), SHA-256 `8f335d16b347fe318e645c52908ae8a71f698b0d0207b874fe7b500ce55244bd`. Stage 10 PASS; stage 11 report completed; stage 12 pending.

## Archival closure (12A–12D) — PASS

Four archives created and compared to local sources; 14 stage manifests and seven local final checksums passed. All four archive names and exact sizes match Google Drive; provider SHA-256 checksums match all seven manifest entries. The 649-byte uploaded manifest was downloaded and independently rehashed to `e60c5f96eeff2c5a270502d882bbad2838c82168ddd999facf564fea4896e2b9`. Ten supplemental script files present; eight match known reference hashes, one is a byte-hash duplicate of 10E, and one fingerprint recorded without an independent baseline. No full archive redownload or restoration test performed. [Archival verification record](reports/archive-verification.json). Stage 12 complete within this scope. LV-001 COMPLETE PASS, RH proof NOT ESTABLISHED.
