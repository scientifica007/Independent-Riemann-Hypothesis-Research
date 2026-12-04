# Execution history

Times UTC+01:00. Early setup is summarized from the handoff; later results come from operator console output. Original early setup logs not supplied for this snapshot.

| Stage | Result | Evidence / description |
|---|---|---|
| 01 | PASS | Hardware and OS inventory |
| 02A | PASS | Base tools |
| 02B | PASS | Elan |
| 02C | PASS | Lean/Lake smoke checks |
| 03 | PASS | Clone and Git integrity |
| 04 | PASS after retries | Pinned dependencies and cache; 04R6 completed 2026-12-03 23:42:38 |
| 05 | PASS | Pinned detached reference |
| 06A | PASS | 2026-12-03 23:58:23 preflight |
| 06B | PASS | 2026-12-04 00:06:40–00:12:40 strict build |
| 06C | PASS | 00:21:33 artifact registration |
| 07 | PASS | 00:26:41–00:33:12 explicit axiom audit |
| 08A | PASS | 00:46:18 original audit source review |
| 08B | PASS | 01:01:30–01:01:33 diagnostic |
| 08C | PASS | 01:10:10–01:10:54 graph extraction, preservation, schema/footer checks |
| 08D | PASS | 01:25:48–01:25:54 original closure validator, preserved outputs, supplemental consistency checks |
| 08E | PASS | 01:34:10–01:34:17 independent DFS, exact direct-edge and diagnostic agreement, fingerprints |
| 09A | PASS | Same-commit CI run/job metadata and logs compared read-only |
| 09B initial | FAIL — procedural | 2026-12-04 02:02:48; all preflight hashes passed; incorrect grep searched for a terminal-only stage marker outside the saved 08E log; comparison not executed |
| 09BR1 | PASS | 2026-12-04 02:08:20–02:08:22; corrected log marker, unchanged criteria; all three extracted CI files match local SHA-256, normalized comparisons pass |
| 10A | PREFLIGHT COMPLETE — isolation unavailable via unshare | 2026-12-04 08:36:03–08:36:05 UTC+01:00; pinned reference, tools, 9 dependencies, 96 project artifacts and prior evidence passed; unprivileged network namespace probe rejected at uid_map |
| 10AR1 | PASS — isolation capability | 2026-12-04 08:40:11 UTC+01:00; Bubblewrap 0.11.1 created a distinct network namespace with loopback only; UID/GID and host namespace unchanged; evidence hashes verified |
| 10B initial | FAIL — copy audit | 2026-12-04 08:44:01–08:44:21 UTC+01:00; pinned sources and 9/9 dependency revisions passed; full copy audit stopped at `Cli/.git/index` hash mismatch |
| 10BR1 | PASS_WITH_EXPLICIT_GIT_INDEX_EXCEPTION | 2026-12-04 08:50:10–08:50:42; 54,300 regular files; all 9 index entries/flags match logically despite different raw hashes; all 54,291 other regular files match SHA-256; no prior project artifacts; original preserved |
| 10C | BUILD PASS; WRAPPER FAIL | 2026-12-04 08:57:50–09:03:41 UTC+01:00; strict isolated clean build succeeded (292.99 s, 48 modules); input/output integrity checks passed; post-build axiom parser incorrectly required report to start at column 1 |
| 10CR1 | PASS | 2026-12-04 09:13:57–09:14:26 UTC+01:00; preserved build logs verified; 355/355 axiom profiles and 96/96 project artifact hashes identical; no rebuild |
| 10D1 | PASS | 2026-12-04 09:23:41–09:30:52 UTC+01:00; 47/47 strict source checks, 355/355 axiom profiles, original CI validator passed inside isolated namespace; raw report and normalized TSV match 07 bytewise; all inputs preserved |
| 10D2 | PASS | 2026-12-04 09:37:14–09:38:59 UTC+01:00; original diagnostic, extractor and validator succeeded under Bubblewrap; all three output SHA-256 fingerprints equal local/CI references; 355 roots, closure 53,918, zero unresolved inside |
| 10E initial | BYTE COMPARISONS PASS; WRAPPER FAIL | 2026-12-04 09:51:10–09:51:12 UTC+01:00; all 15 graph/report copies, CI ZIP members, 96 compilation artifacts, raw axiom report and four normalized tables matched; sorted graph multiset matched; root-name comparison failed because reference names were unqualified and graph keys qualified |
| 10ER1 | PASS | 2026-12-04 09:58:25–09:58:59; exact qualified names 355/355; all byte comparisons and final integrity checks passed; both exits zero |
| 10 overall | PASS | Offline reproducibility with pinned precompiled dependencies |
| 11 | COMPLETE | [Final scientific report](final-report.md) and exact reconstructed comparison JSON; external archive remains pending |
| 12A | PASS | 2026-12-04 10:11:54–10:19:02 UTC+01:00; four local gzip/tar archives created and compared against sources; 14 prior stage manifests and seven final file checksums passed |
| 12B | PASS | 2026-12-04; four uploaded archives, exact sizes, four supporting files and packaging-records present |
| 12C | PASS — provider SHA-256 | All seven manifest entries match Google Drive content-checksum metadata; downloaded SHA256SUMS independently rehashed; 10 supplemental scripts inventoried; full archive redownload not performed |
| 12D | COMPLETE | Final archival report and register updated; LV-001 closed within stated scope |

Earlier dependency acquisition failed with HTTP/1.1 curl 56, HTTP/2 curl 92 and clone exit 128. Targeted shallow fetch and a change of network connection enabled acquisition. No TLS weakening or substituted revision reported.

The initial 09B attempt exited 1 before ZIP extraction or comparison. The saved 08E log contains the stage PASS marker, whereas the overall PASS marker was printed outside the tee pipeline. This is a wrapper error, not a mathematical or artifact mismatch. The failed log remains preserved; retry created a new evidence directory and verified the failed log fingerprint. No comparison criteria were changed.

10B copied 5.1 GiB of dependencies in 16.20 s. The index mismatch may reflect filesystem-dependent cache metadata; this interpretation remains unconfirmed. No completed copy audit or offline build is claimed. The failed attempt is retained; its log hash was subsequently registered in 10BR1. The retry checked clean worktrees and logical index equivalence without rewriting indexes or recopying dependencies.
