# Research charter — IRHR v0.1
Date: 2026-11-28

## Objective and independence
Attempt an independent proof of the classical Riemann hypothesis. No success is presupposed. Do not consult the Alpöge–Claude proof, its source, explanatory reconstructions, or intermediate results derived from it. Mathematical literature must predate 2026-11-20; use pre-announcement mathematical libraries. Earlier conversation discussed news of the claim and verification, not its proof; this is procedural independence, not a guarantee about model training or information exposure. Record sources and any inadvertent exposure; quarantine contaminated routes.

## Formal-first protocol
1. State the exact mathematical question, hypotheses and dependencies. The target is Mathlib's RiemannHypothesis, not a weakened replacement.
2. Separate established literature, conjecture, heuristic, numerical observation and proved result. Search for counterexamples early.
3. For every consequential definition, lemma, theorem, equivalence or counterexample, supply Lean code in the same study batch, before using it as a verified dependency. A gap is explicitly labeled OPEN; never introduce it as an axiom, sorry or admit.
4. Require a successful clean build at the exact commit, warnings as errors, and review of #print axioms. Only standard Lean logical axioms (propext, Classical.choice, Quot.sound) are permitted for accepted results. Imported theorems require provenance review. A successful build is necessary, not sufficient: audit statement fidelity and dependency circularity. A proof conditional on RH cannot prove RH.
5. Record CI run URL, commit SHA, outcome and axiom review in the register. Distinguish failed computation/infrastructure from rejected proof. Do not advance a dependent proof through an unverified milestone. No claims of novelty before prior-art review.
6. Keep natural-language arguments and formal statements aligned; publish failed approaches and negative results. Numerical evidence is never a universal proof.
7. Initial dependency: Lean 4.19.0 and Mathlib v4.19.0, both pre-cutoff. Record resolved dependency revisions in the Lake manifest when obtained. Do not silently upgrade.

## Status labels
OPEN; DRAFT; PAPER-PROVED (argument supplied, not formally checked); CI-PASS (exact build); FORMAL-VERIFIED (CI plus statement and axiom audit); REJECTED. A theorem may be mathematically elementary and still have pending formal status.

## Research autonomy
The assistant may choose and abandon analytical, arithmetic, spectral or structural approaches. The repository is the durable record. No asynchronous research is implied.
