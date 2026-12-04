# Findings and limitations

- Roots selected by IRHR module origin, not simply namespace or the explicit 355 names. Extractor traverses checked environment type/value constants, projections and inductive/constructor/recursor metadata and rule bodies.
- Python validator checks all-module and exact audited closures, missing roots, footer, unresolved names, relevant bodies and allowed axioms in audited scope. Outside-scope unresolved references are reported. Passed locally in 08D on the unchanged extracted graph.
- Obsolete comment refers to 140 roots; actual list is dynamically read from workflow (355). No source change made.
- Diagnostic checks _obj, _neutral, Multiset.product._rarg; absent from both queried maps; third has module index 1833. Six inspected definitions were unsafe=true, partial=false. Their selected missing references occur in types/values. 08D established that all 19 unresolved names and all their recorded incoming sources lie outside the audited closure.
- Diagnostic trust level 1025 is recorded, not proof of corruption or independent rechecking of imported declarations.
- Supplemental streaming check validates known record kinds and labels, not closure. Canonical structural fingerprint, broader unsafe/partial coverage and trust-level research remain possible extensions.
- No full Mathlib source rebuild, independent proof-kernel audit, mathematical novelty or RH proof established. Original evidence hashes are reported; raw original files not uploaded.

- 08D console diagnostic analysis: all 127 incoming edge occurrences originate from 54 distinct definitions named with suffix ._cstage2; 56 type and 71 value. The suffix supports a compiler-related interpretation but does not independently establish safety metadata for all 54 definitions. The original graph contains no unsafe/partial field.

- 08E independent iterative DFS confirms closure and direct-edge diagnostics using the same input graph; this is not independent extraction or a recheck of Lean's kernel. The fourteen outside-scope axiom-classified names are preserved in the supplemental report, without inferring safety or logical meaning from names alone.
- 09A exact-commit CI logs match local reports; raw byte and order-independent graph fingerprint comparison subsequently passed in 09BR1.

- 09BR1 compared the actual downloaded CI artifact members, not just job logs. All three raw SHA-256 fingerprints and normalized contents matched. Reproducibility is conditional on the pinned toolchain, dependencies and precompiled Mathlib cache; it does not establish independent soundness of the extractor or kernel.

- 10A preflight verified pinned tool binaries, all nine dependencies and all 96 project artifacts. Available RAM 7.5 GiB, swap free 4 GiB, disk free 153 GiB, dependency footprint 5.1 GiB. unshare --user --map-current-user --net failed with `write failed /proc/self/uid_map: Operation not permitted`. AppArmor user namespace restriction was enabled, but precise causal attribution is not established. This is an isolation-method limitation, not an offline build failure. Offline execution has not started. The uploaded isolation-status file was independently hashed by the documentation author and matches the reported original hash. No security settings changed. Test installed bwrap next; if unavailable, consider operator-controlled network disconnection or an explicitly authorized alternative without changing security policy.
