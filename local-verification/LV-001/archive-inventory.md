# LV-001 — Archive inventory

**12A–12D COMPLETE — PASS (provider SHA-256 verification).** Operator-reported execution: 2026-12-04 10:11:54–10:19:02 UTC+01:00. Reference FV-014-21, `99b412490600cb2eb9a7c70a2e1d61b48dce20a2`. Documentation snapshot `2d16ee02873f3bff9b9676d7f64b689397f0bc4c`.

| Archive | Compressed bytes |
|---|---:|
| LV-001-Scientific-Evidence.tar.gz | 50983264 |
| LV-001-Reference-Repository.tar.gz | 1655717028 |
| LV-001-Offline-Workspace.tar.gz | 1654373945 |
| LV-001-Lean-Toolchain.tar.gz | 477294146 |
| Total | 3838368383 |

All four gzip tests and GNU tar source comparisons passed; evidence membership checked (offline workspace intentionally separate, final comparison report and packaging script included). Fourteen available stage manifests passed, as did both sets of 96 project artifact checks before and after packaging. Both pinned checkouts remained clean. Seven entries in the final local SHA256SUMS passed. [Registered manifest](archive-SHA256SUMS) reconstructed from the supplied console output, not rehashed from raw archives by the documentation author. The uploaded manifest was downloaded and independently rehashed; its content matches the registered lines. Shared manifest SHA-256: `e60c5f96eeff2c5a270502d882bbad2838c82168ddd999facf564fea4896e2b9`.

Local archive directory basename: `LV-001-12A-20261204-101154-jGmkdN`. Nine cp -n portability warnings, no packaging failure. Common credential-bearing Git config checks passed; not an exhaustive secret scan. Keep the archive private; it includes Git metadata and local paths. Host OS and system packages are not included. External upload and checksum verification passed on 2026-12-04. Preserve all local originals. Google Drive returned SHA-256 content checksums matching all seven entries of the local manifest; all four archive sizes match. The small manifest itself was downloaded and hashed independently. No full redownload or cloud archive decompression/restore was performed. This is provider-content-checksum verification, not independent direct byte comparison of downloaded archives.

## External archive closure

Private Google Drive folder path: `Independent Riemann Hypothesis Research / Local Verification / LV-001 / LV-001-12A-20261204-101154-jGmkdN`. The direct folder URL is intentionally not published in this repository. All observed uploaded files were marked not shared by the provider. Four archive files total 3,838,368,383 bytes. Four accompanying files and packaging-records/ present. Ten scripts: eight match known supplied script SHA-256 values, one duplicate matches 10E, and 09BR1's provider fingerprint is recorded without an independently available baseline. The supplementary scripts are not entries in the seven-file local archive manifest. [External verification record](reports/archive-verification.json). No permissions changed; no deletion performed. Full OS/system package image and actual future restoration test are outside scope.
