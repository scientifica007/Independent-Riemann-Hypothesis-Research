# Next pilot — VA-002 (planned, not executed)

## 1. Read-only readiness

On operator-controlled Ubuntu, verify detached reference and clean tracked worktree, Lean/Lake fingerprints from LV-001, preserved IRHR.olean and 96-artifact manifest, final LV comparison record, available storage and memory; inventory git, cc, c++, make, cmake, cargo and rustc, without installing or altering anything. Keep the original checkout and archive unchanged. The absence of Rust does not block the same-kernel pilot.

## 2. Isolated acquisition/build (separate authorized execution)

Create a fresh directory outside IRHR and LV-001. Acquire only lean4checker at the exact tag/commit listed in tool-pins.json, verify source commit and lean-toolchain, confirm clean state and inspect build configuration before execution. Use pinned Lean/Lake binary rather than default global toolchain. Do not run lake update. Build only lean4checker executable in the new tool checkout, record all commands, time, RSS and SHA-256. Do not modify current project files. Network acquisition separate from execution, no weakening TLS. Use a copy of the archived project and dependencies, not original checkout; verify the 96 artifact hashes before and after. Bubblewrap offline environment as established by LV-001, with separately bound tool binaries. No use of sudo without separate authorization.

## 3. Controls and replay

Create a tiny independent Lean fixture containing a true theorem and explicitly record its axiom report. Require successful replay, including --fresh. Use a deliberately invalid source fixture outside IRHR to require Lean rejection, and separately design an invalid serialized declaration control to test replay rejection (invalid source alone is not a test of checker behavior). No untrusted axiom/sorry/admit in accepted IRHR; negative fixtures are isolated and never imported. Only proceed to IRHR module replay if controls and log checks pass. Start with IRHR.Foundations module-local, then --fresh, monitor memory/time and preserve all results. Exact module-local vs full dependency coverage recorded. If resource or bignum incompatibility occurs, retain failure and diagnose before increasing limits. Full IRHR replay follows only with justified scope.

## 4. VA-003 follow-on

Build exact pinned exporter; first export and verify a small controlled theorem with Nanoda, then one exact IRHR root (IRHR.target_iff_mathlib is an equivalence, not RH proof). Pin Rust compiler and Cargo.lock; cargo build --locked in a separate checkout and archive source/dependency provenance. Review exporter and parser on actual NDJSON, require exact theorem type and proof body, all dependencies and no forbidden axioms. Set unpermitted_axiom_hard_error=true, unsafe_permit_all_axioms=false, only the three permitted axiom names, one worker initially; record explicit Nat/String extension choices and their rationale. Require exit and verified declaration counts, no skipped roots, and rejection of invalid proof/forbidden-axiom export controls. Avoid --export-unsafe. Then extend to 355 exact roots using immutable LV-001 expected list with IRHR. qualification. Validate exported types/dependency coverage independently; graph identity alone does not suffice. Do not loosen axiom gate or skip unexplained declarations. Lean4Lean is a distinct implementation with correlated risks; assess separately.

## Acceptance

Each stage has its own PASS/FAIL/BLOCKED status. No actual runtime PASS yet. Neither replay nor successful external check constitutes a proof of kernel soundness, a solution to RH, or mathematical novelty. Full Mathlib source rebuild deferred. Preserve local logs and document remote only with approval.
