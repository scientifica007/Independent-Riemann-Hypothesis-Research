# Environment

Operator-reported setup: HP EliteBook 840 G9, i7-1265U (10 physical cores, 12 logical CPUs), 16 GB RAM (Linux reports ~14 GiB), 4 GiB swap, 512 GB NVMe; Ubuntu 26.04.1 LTS amd64, kernel 7.0.0-44 at setup. Python 3.14.4, Elan 4.1.2, Lean 4.19.0, Lake 5.0.0-6caaee8. LEAN_NUM_THREADS=2 is a conservative setting, not a global resource cap. Available disk ~153 GiB at 08C.

Nine dependency revisions matched before/after audits. Mathlib cache: 6641/6641 files downloaded as reported at 04R6; smoke test passed. Olean counts 6312 at setup and 6311 at preflight (counting scope discrepancy unresolved). Root Mathlib.olean fingerprint unchanged through 08C. Full Mathlib source rebuild and independent binary authentication not performed.

Evidence directory relative to operator home: Mathematical-Research/IRHR-Local-Verification/LV-001/. No private network details published.
