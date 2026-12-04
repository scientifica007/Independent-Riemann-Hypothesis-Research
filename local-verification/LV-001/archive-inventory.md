# LV-001 — Archive inventory

**12A PASS; external upload and verification pending.** Operator-reported execution: 2026-12-04 10:11:54–10:19:02 UTC+01:00. Reference FV-014-21, `99b412490600cb2eb9a7c70a2e1d61b48dce20a2`. Documentation snapshot `2d16ee02873f3bff9b9676d7f64b689397f0bc4c`.

| Archive | Compressed bytes |
|---|---:|
| LV-001-Scientific-Evidence.tar.gz | 50983264 |
| LV-001-Reference-Repository.tar.gz | 1655717028 |
| LV-001-Offline-Workspace.tar.gz | 1654373945 |
| LV-001-Lean-Toolchain.tar.gz | 477294146 |
| Total | 3838368383 |

All four gzip tests and GNU tar source comparisons passed; evidence membership checked (offline workspace intentionally separate, final comparison report and packaging script included). Fourteen available stage manifests passed, as did both sets of 96 project artifact checks before and after packaging. Both pinned checkouts remained clean. Seven entries in the final local SHA256SUMS passed. [Registered manifest](archive-SHA256SUMS) reconstructed from the supplied console output, not rehashed from raw archives by the documentation author. The original local manifest itself has not yet been independently compared with this reconstruction; reconstructed manifest SHA-256 computed from the reported lines: `e60c5f96eeff2c5a270502d882bbad2838c82168ddd999facf564fea4896e2b9`.

Local archive directory basename: `LV-001-12A-20261204-101154-jGmkdN`. Nine cp -n portability warnings, no packaging failure. Common credential-bearing Git config checks passed; not an exhaustive secret scan. Keep the archive private; it includes Git metadata and local paths. Host OS and system packages are not included. No external upload has been performed or verified. Preserve all local originals. External closure requires matching sizes and hashes from uploaded bytes (prefer download and local SHA-256 if remote SHA-256 unavailable); metadata alone is not sufficient to claim direct byte verification.
