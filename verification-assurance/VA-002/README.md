# VA-002 — Same-kernel replay pilot

**Status: COMPLETE_PASS_PROVIDER_SHA256 — 2026-12-05.** See [final report](final-report.md) and [public closure summary](closure-summary.json). The remainder of this page preserves the historical stage 01–03 snapshot; statements of pending work below describe that earlier checkpoint.

Immutable baseline: LV-001 / FV-014-21 / `99b412490600cb2eb9a7c70a2e1d61b48dce20a2`. Lean 4.19.0 (6caaee842e94), Lake 5.0.0-6caaee8. LV-001 remains closed; LV-002 not allocated.

## Operator-reported execution evidence

| Stage | Local start (UTC+01:00) | Result | Verification / logging exit |
|---|---|---|---|
| 01 read-only preflight | 2026-12-05 04:05:34 | PASS | 0 / 0 |
| 02 pinned source acquisition | 2026-12-05 04:09:37 | PASS | 0 / 0 |
| 03 source review correspondence | 2026-12-05 04:19:53 | PASS | 0 / 0 |

01: clean detached IRHR before/after, Lean and Lake fingerprints match LV-001, manifest fingerprint and 96 compiled artifacts (48 .olean, 48 .ilean) pass, final comparison JSON fingerprint matches. Three evidence files verified. Ubuntu 26.04.1 x86_64, i7-1265U, 12 logical CPUs, 9.8 GiB available RAM, 4 GiB swap, 112276815872 bytes available storage. GCC/G++ 15.2.0, Git 2.53.0, Elan 4.1.2, Python 3.14.4, Bubblewrap 0.11.1. clang, cargo, rustc, rustup absent or not on PATH; informational.

02: HTTPS acquisition of leanprover/lean4checker at commit `e11f65c651edd58d68ba260015d2bfde5102cd7f`, tree `2153faeae5e2e0fd2a8bc04bde47f0c81174dc20`. Clean detached checkout, git fsck --full --strict and 21 tracked-file hashes pass. A duplicate invocation was refused because a prior PASS existed; subsequent read-only recheck verified all six evidence files, original result, tree/path inventories, 21 hashes and original log. This is not an acquisition failure or a second acquisition.

03: reverified prior evidence, pinned reference, tool binary hashes, checker identity, 21 SHA-256 file checks, 21 direct Git blob comparisons and 15 reviewed upstream blob identities; final cleanliness and four evidence files pass. Source checkout remained unbuilt. No local installation, Lake invocation, compilation or replay in these stages.

## Static source findings

Review confined to the pinned 2025-05-01 upstream revision. [Main.lean](https://github.com/leanprover/lean4checker/blob/e11f65c651edd58d68ba260015d2bfde5102cd7f/Main.lean) reads module data and replays local constants against imports, or with --fresh replays imported environment constants into mkEmptyEnvironment. CLI selects by module prefix, and --fresh requires exactly one selected module. Explicit verbose target confirmation and exit checks are needed. [Replay.lean](https://github.com/leanprover/lean4checker/blob/e11f65c651edd58d68ba260015d2bfde5102cd7f/Lean4Checker/Replay.lean) orders dependencies, invokes addDeclCore, reconstructs inductives and compares postponed constructors/recursors. Unsafe and partial constants are skipped; axioms are replayed, not checked against IRHR's allowlist. Coverage and independent axiom gates remain required; same kernel, not external verification or proof of kernel soundness.

Pinned lakefile.toml defaults include Lean4CheckerTests; manifest has zero external packages. Build only lean4checker in a fresh copy, with pinned binaries, no lake update, no network, no negative fixtures on the accepted proof search path. Upstream test.sh identifies AddFalse (stored ill-typed theorem), AddFalseConstructor, ReplaceAxiom, ReduceBool and UseFalseConstructor (--fresh) rejection controls. Use isolated copies, verify actual serialization and exact diagnostic, not merely nonzero exit; do not execute upstream test.sh blindly (it builds all defaults and removes a temporary file). AddFalse provides a candidate true negative replay control; not yet executed.

## Reported evidence fingerprints (SHA-256)

| File | Hash |
|---|---|
| 01 preflight.sh | b61fe5239f5f62a22357b02aa0e31d645bdd73a6f9fde0ce205cb3291d982013 |
| 02 acquire.sh | 0c1b4b3c08655a1aa76428085dd435e213fbb6cdd0283c0455704b23faa54d3a |
| 02 verification.log | 68ce9e32b7b014af3125b99d1e32feb8e4eaea26c64dff7532e7b3d8ecd82e5c |
| 02 result.tsv | 7b33ae812f7a83b6d5bc3fd48cbba230216e808e5ad4921afc5573ac6751bb32 |
| 02 source-tree.txt | c5553c52bf3003c2bd7d265d54dc78fee6b4d464e677928fc7597cf63616737c |
| 02 source-paths.nul | f0634e45107b251a87224ea9868fcb994d478faa82f61fba1d13fe43eb078c3b |
| 02 source-files.sha256 | ea8a65a11190ed9eea9390c692f87b1e2dd9649c0157a08d09ac4febc3212aeb |
| 02 SHA256SUMS | abb027e81160db927efe178262ec40d97567de1edcfd97b86ef392ebf2bfdf87 |
| 03 source-review.sh | c7f57bd410dbe117fab445511c779545223f725360d2a3b47b69adec22c86c3e |
| 03 SHA256SUMS | 5790602fc32f82010b8d07db651be481fe2180181a6aa8f3efdb010231767739 |

Summary reconstructed from operator console logs; raw evidence remains local, not independently downloaded. Source inspection is targeted, not a comprehensive security audit. No new mathematical results, no RH proof claim, no new axioms in IRHR. Next: stage 04 isolated executable-only build, then positive and negative controls before IRHR replay. Full source rebuild of Mathlib/Lean deferred.
