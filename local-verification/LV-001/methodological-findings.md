# Findings and limitations

- Roots selected by IRHR module origin, not simply namespace or the explicit 355 names. Extractor traverses checked environment type/value constants, projections and inductive/constructor/recursor metadata and rule bodies.
- Python validator checks all-module and exact audited closures, missing roots, footer, unresolved names, relevant bodies and allowed axioms in audited scope. Outside-scope unresolved references are reported. Passed locally in 08D on the unchanged extracted graph.
- Obsolete comment refers to 140 roots; actual list is dynamically read from workflow (355). No source change made.
- Diagnostic checks _obj, _neutral, Multiset.product._rarg; absent from both queried maps; third has module index 1833. Six inspected definitions were unsafe=true, partial=false. Their selected missing references occur in types/values. 08D established that all 19 unresolved names and all their recorded incoming sources lie outside the audited closure.
- Diagnostic trust level 1025 is recorded, not proof of corruption or independent rechecking of imported declarations.
- Supplemental streaming check validates known record kinds and labels, not closure. Canonical structural fingerprint, broader unsafe/partial coverage and trust-level research remain possible extensions.
- No full Mathlib source rebuild, independent proof-kernel audit, mathematical novelty or RH proof established. Original evidence hashes are reported; raw original files not uploaded.

- 08D console diagnostic analysis: all 127 incoming edge occurrences originate from 54 distinct definitions named with suffix ._cstage2; 56 type and 71 value. The suffix supports a compiler-related interpretation but does not independently establish safety metadata for all 54 definitions. The original graph contains no unsafe/partial field.
