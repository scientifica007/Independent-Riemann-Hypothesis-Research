# VA-002 — Final scientific and technical report
Date: 2026-12-05. Status: COMPLETE_PASS_PROVIDER_SHA256.
Baseline: FV-014-21 / 99b412490600cb2eb9a7c70a2e1d61b48dce20a2 (LV-001). RH OPEN.

## Evidence provenance
This public closure report is reconstructed from the operator-supplied handover record, not a fresh execution or independent download of the large archives. The earlier [stage 01–03 record](README.md) is retained. The original local final report and closure JSON are separate historical artifacts; this is not a byte-identical copy. Private archive locations, personal paths and negative fixture payloads are excluded.

## Scope and stages
| Stage | Task | Result |
|---|---|---|
| 01 | Readiness | PASS |
| 02 | Pinned source acquisition | PASS |
| 03 | Source review | PASS |
| 04 | Isolated build | PASS |
| 05 | Positive control | PASS |
| 06 | Invalid source rejection | PASS |
| 07 | Invalid compiled proof rejection | FAIL (retained) |
| 07R1 | Corrected negative control | PASS |
| 08 | Foundations module-local replay | PASS |
| 09 | Foundations fresh replay | PASS |
| 10 | Full aggregate fresh replay | PASS |
| 11 | Evidence consolidation and report | PASS |
| 12A | Local archive | PASS |
| 12B | External upload | PASS |
| 12C | External provider checksum verification | PASS_PROVIDER_SHA256 |
| 12D | Closure | COMPLETE |

07 failed because the log parser expected an absent info: prefix; no demonstrated kernel fault. 07R1 confirmed rejection of an ill-typed stored declaration in both ordinary and fresh modes using an isolated upstream control. Failed evidence was preserved.

## Pinned checker and execution
leanprover/lean4checker v4.19.0, commit e11f65c651edd58d68ba260015d2bfde5102cd7f, tree 2153faeae5e2e0fd2a8bc04bde47f0c81174dc20. Built offline from pinned source. Executable 154840392 bytes, SHA-256 4265f596843b1f2e9cce8bcd0a3d2015f1f6dbe4ef578b40fc6489317e2eabf9. Lean 4.19.0 (6caaee842e94); no dependency upgrade.
VA002FullReplay explicitly imported all 48 IRHR modules with no new mathematical declarations. Command: `lean4checker --fresh --verbose VA002FullReplay`. Reported completion 2026-12-05 05:13:45 UTC. Input snapshot read-only during isolated execution, hashes verified before and after. 48 project .olean, 48 .ilean, 6646 dependency .olean (6311 Mathlib); 6742 files, 4411686875 bytes.
| Operation | Seconds | Peak RSS (KiB) |
|---|---:|---:|
| Checker build | 3.75 | 574296 |
| Invalid source rejection | 0.10 | 268668 |
| Invalid compiled proof ordinary | 0.14 | 383940 |
| Invalid compiled proof fresh | 46.99 | 445736 |
| Foundations module-local | 5.01 | 2601072 |
| Foundations fresh | 1623.36 | 3117036 |
| Aggregate compilation | 2.67 | 2860832 |
| Aggregate fresh | 1440.57 | 3165408 |

Descriptive measurements, not controlled benchmarks.

## SHA-256 reference fingerprints
| Artifact | SHA-256 |
|---|---|
| Input inventory | 32efd0bfce9fd1f74360d807238a0c62b8bb2fdefd80ab75554f50170d407c49 |
| Copied-input manifest | fe4090b44ab93c82fed50acdf76849b3a2eefbf733f71107a3277d80b1869a73 |
| Aggregate source | 23ebbf87b5d7b1ca8d26d4a8c2e0813f264b00ec30738254d3cd1fe7fc6902d1 |
| Aggregate compiled module | c4b7aa131ebc0480dac1e50b4c54f3440265b579603f2eb556d32c4017f44b2a |
| Evidence archive | deb7eec18aaa4640d745470a697cce3df8a87a10395936584c58aa792f1fc5ab |
| Replay-input archive | c544fd4779863c32386c0c091db5cbfa2a676314373f3e1067ad1806bb0bc961 |
| Uploaded SHA256SUMS | 45915e31430c3bce1d77ecf7532daf9ecb83a283ce597948a9507fd8bb41904c |
| Original local closure JSON (reported) | e3571c4542be75a98e982f34b79449636babbbf5fb1b5c058b54d6202d7a1893 |

## Archive
Local evidence archive: 274 files, 89 directories, 49327657 compressed bytes. Replay-input archive: 6742 files, 1004 directories, 1437926212 compressed bytes. Local gzip, member metadata and content hashes checked; sources rechecked. External archive: 12 files totaling 1489138793 bytes, provider SHA-256 for all 12 matched, including all 11 manifest entries. SHA256SUMS independently downloaded and rehashed (947 bytes, 11 lines). Large archives not independently redownloaded; no full restoration or second-machine test. Provider checksum assurance is not restore assurance.

## Limits and next decision
Same original Lean kernel, not independent implementation. Unsafe/partial declarations may be skipped; axioms are accepted by replay, not subject to an independent allowlist gate. No new exact proof-closure audit of the 355 LV roots. Difference of two dependency files (6648 LV vs 6646 VA) remains unresolved; no inference of missing proof dependencies or equivalence of inventory scopes. No full source rebuild, kernel soundness proof, external checker run, restore test or mathematical progress claimed. Applies only to pinned baseline, not later main. LV-001 remains closed; no LV-002. VA-003 next: pinned exporter and Nanoda, small exact-root controls, independent coverage/axiom checks, no Rust installation or upgrade without approval.
