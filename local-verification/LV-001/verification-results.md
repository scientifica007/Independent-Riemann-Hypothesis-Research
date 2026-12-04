# Results through 08E and CI log comparison 09A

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

The 17 axioms and 19 unresolved names are module-wide counts, NOT audited-proof-closure counts. Original closure validation is now complete (08D); CI comparison, offline reproduction and RH proof remain unestablished.

## Audited proof closure (08D)

Original `python3 scripts/check-dependency-audit.py` passed on the unchanged 08C graph, wall time 5.30 s, peak RSS 76,612 KiB; total stage 6 s. 355 audited roots, 53,918 reachable kernel declarations, zero missing roots or unresolved names in the audited closure; 355/355 per-declaration direct-edge entries. Axiom set exactly Classical.choice, Quot.sound, propext. All 19 unresolved names and the other 14 module-wide axiom nodes lie outside the audited closure. 161 resolved node records are outside it. Post-integrity and both exit codes passed; originals preserved locally.

Console diagnostic analysis: 127 incoming edge occurrences to the 19 unresolved names (56 type, 71 value), from 54 distinct definitions with names ending in ._cstage2; every recorded source outside the audited closure. This is graph-derived provenance, not a global unsafe/partial inspection. See [reconstructed closure report](reports/dependency-audit-summary.json). 08E subsequently confirmed these diagnostic results.

## Supplemental audit (08E) — PASS

Independent iterative DFS over the same preserved graph reproduced 53,918 reachable kernel declarations, zero unresolved references and zero missing definition/theorem/opaque bodies. Exact direct dependency comparison 355/355; exact unresolved incoming-edge diagnostic agreement. All 14 other module-wide axiom nodes are outside the audited closure. The 127 incoming edge occurrences from 54 ._cstage2 definitions were confirmed. DFS 5.98 s, peak RSS 193,388 KiB; total stage 7 s. Evidence and post-integrity checks passed.

Sorted raw JSONL record multiset SHA-256: `d3e53118e84d76b05833eb5e3038910e2ef279fae24e37c5dfb3535e633b151f`; audited closure names SHA-256: `bcc723710b0ed8c3df9b58b6bc0b61fa7a207fb5c65b39c53745553e8a52c244`; outside resolved names SHA-256: `d3c9541840febc1b803efadac451561b1f343d1af965813ff57af8f45430c012`. The graph multiset hash removes line-order dependence, not serialization differences or mathematical equivalence. Both algorithms use the same extracted graph.

## CI log comparison (09A) — PASS

Read-only inspection of [Lean run 47193522284](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/47193522284) and [dependency audit run 47193522414](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/47193522414) confirmed completed/success, exact pinned head SHA. Lean job log: 710 reports, 355 distinct expected names each appearing twice (build and explicit gate); all have exactly the permitted three axioms. The original explicit gate reports 355 expected names without missing/duplicate/unexpected reports. Dependency extract/validate jobs succeeded. All 14 non-note printed summary fields agree with local reported results (including edge-kind counts, exact unresolved names and axiom set). Raw CI ZIP contents and fingerprints have not been compared; 09B pending. CI artifacts listed as available; see [comparison report](reports/ci-log-comparison.json).
