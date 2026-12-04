# LV-001 — Final scientific verification report

**Result:** PASS — technical verification completed 4 December 2026, 09:58:59 UTC+01:00.  
**Reference:** FV-014-21, commit `99b412490600cb2eb9a7c70a2e1d61b48dce20a2` (detached local HEAD).  
**Scope:** independent local reproduction of pinned IRHR formal verification, not a proof of the Riemann hypothesis. Stage 12 external archival subsequently passed by provider SHA-256 verification; see section 8.

## 1. Objective and evidence provenance

Reproduce the exact reference's formal build, explicit axiom audit and dependency graph on operator-controlled hardware, compare with same-commit CI, then repeat in a network-isolated local workspace. The operator executed the commands; the documentation author analyzed supplied logs, inspected pinned CI logs and metadata read-only, and reconstructed selected JSON reports. The author did not personally execute Lean on the operator's machine. The original raw evidence remains local; the [evidence manifest](evidence-manifest.sha256) records its reported fingerprints. Early setup stages are summarized from the handoff rather than independently re-read original logs.

## 2. Fixed inputs and environment

Ubuntu 26.04.1 amd64 on HP EliteBook 840 G9, Lean 4.19.0 (6caaee842e94), Lake 5.0.0-6caaee8, Elan 4.1.2, Python 3.14.4. The nine dependency revisions and tool/configuration fingerprints were verified as specified in [reference.json](reference.json) and [environment.md](environment.md). Mathlib pinned to c44e0c8ee63ca166450922a373c7409c5d26b00b. The precompiled dependency cache was used, not rebuilt from source. No source changes, dependency update or TLS/security policy weakening was reported. Original source checkout and artifacts were preserved.

The isolated workspace was created separately, with no prior IRHR build outputs. 54,300 regular dependency files, 3,213 directories, one contained symlink and 5,265,201,788 file bytes were inventoried. 54,291 regular files had identical SHA-256; the nine Git index files differed bytewise but had equal staged entries and tracked flags. No corresponding hardlinks to the original. This explicit exception is administrative, not a blanket byte-identity claim. 6,648 dependency .olean files, including 6,311 Mathlib .olean files. The earlier count of 6,312 Mathlib oleans at setup remains a counting-scope discrepancy.

## 3. Procedure

- Strict clean project build with Lake, two Lean threads, no extra cache acquisition, warnings as errors; 48 modules and 96 project artifacts.
- Reexecute 47 original strict source checks and the pinned CI axiom validator; exact expected names and allowed axioms.
- Review and execute original diagnostic, graph extractor and validator. Preserve raw JSONL, inspect schema/footer, compute audited closure; separate supplemental DFS over the same extracted graph.
- Compare with CI runs [Lean 47193522284](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/47193522284) and [dependency audit 47193522414](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/47193522414), at the exact reference; verify two downloaded ZIP fingerprints and members.
- Repeat clean build, explicit audit and graph extraction inside Bubblewrap 0.11.1 with distinct network namespace, loopback only, restricted mounts, ordinary user identity, cleared environment. The initial unprivileged unshare probe was blocked; no security restriction was disabled.
- Compare preserved files directly, verify hashes and post-execution integrity, record all failed attempts and corrective steps.

## 4. Results

| Metric | CI | Local connected | Local isolated |
|---|---:|---:|---:|
| Strict formal build | PASS | PASS | PASS |
| Explicit axiom gate | PASS | PASS | PASS |
| Audited declarations | 355 | 355 | 355 |
| Allowed axioms | 3 | 3 | 3 |
| Project graph roots | 795 | 795 | 795 |
| Reachable graph records (nodes and unresolved names) | 54098 | 54098 | 54098 |
| Audited kernel closure | 53918 | 53918 | 53918 |
| Edge occurrences | 2046743 | 2046743 | 2046743 |
| Unresolved inside audited closure | 0 | 0 | 0 |
| Unresolved outside audited closure | 19 | 19 | 19 |
| Raw graph/summary/diagnostic identity | PASS | PASS | PASS |
| Project artifact byte comparison | Not tested | Reference | 96/96 |
| Raw explicit axiom report byte comparison | Not tested | Reference | PASS |

All 355 explicitly audited names have exactly Classical.choice, Quot.sound and propext in the reported axiom profile. The graph contains 54,079 resolved node records and 19 unresolved names; the 17 module-wide axiom nodes include 14 outside the audited closure. The 19 unresolved names have 127 recorded incoming edge occurrences (56 type, 71 value) from 54 distinct definitions ending in ._cstage2, all outside the audited closure. The six inspected examples were unsafe definitions; this is not a blanket safety classification of all compiler-generated definitions. Supplemental DFS confirmed closure, no missing bodies in the required scope, direct-edge profiles and diagnostic provenance. It uses the same extracted graph and does not independently certify extractor completeness.

## 5. Direct reproducibility evidence

| Artifact | Bytes | SHA-256 |
|---|---:|---|
| irhr-dependency-graph.jsonl | 152538031 | `02dae289dec4205c38038fe8036ef6c0e194b2a6f46a3883ab0a5734347435ac` |
| irhr-dependency-summary.json | 216869 | `c6e703ea8f9361d25da338b4347d12146c00422ba9bcb2ec139c36514b8b67e2` |
| irhr-dependency-diagnostic.json | 37151 | `5bdb9f36714b6651d60d60d429b0065516bdbf3b1f60cc380d598d4df65e0447` |

Five preserved copies of each artifact matched directly and by hash. Unique output total: 152,792,051 bytes; 2,101,637 JSONL records. The sorted multiset hash `d3e53118e84d76b05833eb5e3038910e2ef279fae24e37c5dfb3535e633b151f` additionally checks order-independent raw record identity, not semantic equivalence under arbitrary serialization. Both original CI ZIPs and their three decompressed members were rechecked. Local project .olean/.ilean manifests match SHA-256 `39657351d7d477be230551eadfb61922e609e3fcbd084bc0cb1d3dcd6454750b`; all 96 files compared directly. Raw explicit axiom report SHA-256 `2a9ac0da092bd9bfde15feeda01ba8767b37391e0436c3c2c56a4363300566c5`; four normalized axiom tables share SHA-256 `cfabfc09f377657e816439c5adf900b1ba36c4621dc741946fd25d04ad9b8995`.

Final [comparison JSON](reports/three-environment-comparison.json) reconstructed from the complete printed summary, independently hashed against reported local SHA-256 `8f335d16b347fe318e645c52908ae8a71f698b0d0207b874fe7b500ce55244bd`. Both verification and logging exits zero. All three new evidence files passed checksum verification.

## 6. Performance and deviations

| Operation | Connected local (s) | Isolated local (s) |
|---|---:|---:|
| Clean build | 359.87 | 292.99 |
| Explicit audit | 390.50 | 369.627 |
| Graph extraction | 38.63 | 33.269 |
| Closure validation | 5.30 | 5.522 |

The timings are descriptive, not a controlled performance benchmark. The outer Bubblewrap build RSS is not a valid measure of the Lean descendants. Inner extraction peak RSS 2,981,900 KiB. See [execution history](execution-history.md) and [methodological findings](methodological-findings.md) for network acquisition retries, 09B incorrect saved-log marker, 10A unshare restriction, 10B index exception, 10C log-prefix parser failure and 10E unqualified-name comparison failure. All were retained; corrective retries passed. No proof failure inferred from wrapper failures.

## 7. Conclusion and limitations

PASS_WITH_PINNED_PRECOMPILED_DEPENDENCIES is justified for the specified reference. Bit-for-bit identity is established for the specific outputs tested, not for every build product or the entire toolchain. The two local runs share hardware, toolchain and cached dependency inputs; the three execution environments are not three independent proof kernels. Lean kernel, imported artifacts, extractor correctness and the operator-reported evidence remain part of the trust boundary. Trust level 1025 was recorded by the diagnostic, not treated as an independent kernel soundness certification. Full Mathlib source rebuild, independent binary authentication, independent kernel soundness audit and independent mathematical peer review were not performed. This does not establish the Riemann hypothesis or any later project's revision.

## 8. Archival and next steps

Stage 11 completes this report. Stage 12 must preserve raw evidence, manifests, failed attempts, original CI ZIPs and enough pinned source/toolchain provenance to locate and reproduce the experiment. Verify the external archive after copying; keep original local evidence and do not delete it. Stage 12A created and locally tested four archives totaling 3,838,368,383 bytes. On 4 December 2026, 12B–12C verified their presence and exact sizes in private Google Drive and matched provider SHA-256 content checksums for all seven manifest entries. The uploaded manifest itself was downloaded and independently rehashed. 12D registers closure. Full archive redownload, independent hashing of downloaded large archives and restoration on another machine were not performed. See [archive inventory](archive-inventory.md) and [verification record](reports/archive-verification.json). For future milestones, allocate a fresh LV identifier and immutable reference; do not reinterpret this PASS as applying to an advanced main branch. Reuse tested wrappers where possible, preserve all failures, and keep mathematical evaluation separate from reproduction.
