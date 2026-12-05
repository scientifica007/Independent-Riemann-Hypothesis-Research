# Verification Assurance (VA)

Adopted by project owner on 2026-12-04. Separate from [FV mathematical verification](../research/register.md) and [LV reproducibility](../local-verification/README.md). No new mathematical axioms or claims. RH OPEN.

## Objective

Reduce identifiable trust assumptions at scientifically justified milestones without displacing mathematical discovery. LV-001 (FV-014-21, `99b412490600cb2eb9a7c70a2e1d61b48dce20a2`) is the immutable initial experiment baseline, already closed with its original scope. Its cached-input reproducibility and archive PASS do not certify Mathlib from source or kernel soundness.

## Roadmap

| ID | Scope | State |
|---|---|---|
| [VA-001](VA-001/compatibility-study.md) | Pinned tool and format feasibility | STATIC ASSESSMENT COMPLETE; runtime untested |
| [VA-002](VA-002/README.md) | Same-kernel replay in fresh environment, initial small controls | COMPLETE — PASS_PROVIDER_SHA256; same-kernel replay |
| VA-003 | Exact-root export and external checker; independent axiom/coverage gates | NEXT — preflight pending |
| VA-004 | Restore archived inputs into a separate workspace; test restore | PLANNED |
| VA-005 | Clean source-only rebuild of Mathlib/dependencies per stable toolchain tuple | DEFERRED |
| VA-006 | Source rebuild of Lean toolchain and provenance, not proof of soundness | DEFERRED |
| VA-007 | Multiple checker implementations for central verified results | MILESTONE TRIGGERED |
| VA-008 | Potential RH proof assurance protocol, independent statement and human review | MILESTONE TRIGGERED |

Use [trust boundaries](trust-boundaries.md), [LV milestone policy](lv-milestone-policy.md), [VA-001 pinned tool register](VA-001/tool-pins.json) and [VA-002 pilot plan](VA-001/next-pilot.md). Static feasibility is not runtime acceptance. Record exact executable hashes, source commits, locks, resource limits, logs, failures and actual scope before claiming PASS. Use separate new workspaces outside pinned IRHR; do not modify the original or install packages without an explicit operator action. No asynchronous work implied.

Indicative allocation across all work: 70% mathematical discovery, 15% integrated formalization/FV, 10% VA, 5% documentation and archives; adapt to scientific needs. Existing anti-compensation priorities govern research work, not a competing mandatory quota. No new LV is opened simply for starting VA.
