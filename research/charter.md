# Research charter — IRHR v0.2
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


## Understandability and discovery provenance (v0.2 — adopted 2026-11-28)

The project owner approved the following additional objective: seek a correct, formally checkable and human-understandable proof, with a traceable account of the scientific route leading to it. Git is a durable research instrument, not merely a container for the final proof. This objective applies equally to partial results, rejected approaches and an unsuccessful search; a solution is not presupposed.

Distinguish three levels of understanding: logical (why a theorem is true), methodological (how the argument was constructed), and exploratory (why a route was selected, modified or abandoned). Preserve explicit mathematical rationales, evidence and decisions; do not imply that commit history is a complete record of the discovery process or of hidden reasoning.

Maintain the following complementary records alongside the authoritative register and studies:
- [Decision log](decision-log.md): research choices, alternatives, rationale, evidence, and conditions for reconsideration.
- [Dependency graph](dependency-graph.md): logical obligations and important theorem dependencies; distinguish direct checked dependencies, module imports, conceptual relations, and proposed edges.
- [Failed approaches](failed-approaches.md): mathematical obstructions, insufficient conditions, inconclusive experiments and pointers to CI incidents; never equate tactic failure with mathematical falsity.
- [Insights](insights.md): mathematical observations worth preserving, with scope, provenance, status, and limitations.
- [Proof narrative](proof-narrative.md): cumulative human-readable explanation, including prerequisites, conceptual transitions, remaining gaps and links to exact formal statements.

For each consequential study batch, update the relevant records in the same atomic commit as the code and study whenever feasible. Record at least the question, motivation, mathematical assumptions, alternatives, actual result, verification status and next unresolved obstacle. If a record is unaffected, no fabricated entry is required. Revisit statuses after CI; accepted evidence must refer to the exact verified commit and run. Retrospective entries must be labeled as reconstructions, not claimed contemporaneous records. Use stable IDs and durable links, preserve superseded decisions and mark revisions rather than erasing them. Document negative results honestly, distinguish arithmetic experiments from universal proofs, and track all imported facts with the existing independence policy.

If the work eventually warrants dissemination, aim for four complementary outputs: a conventional mathematical paper, a reproducible Lean proof, a documented history of discovery, and a pedagogical exposition. Build the narrative and dependency map incrementally, not after a purported solution. At synthesis time, distinguish essential proof steps from exploratory branches and independently review every remaining hypothesis and imported theorem. No claim of a proof, novelty or complete traceability may be inferred merely from these documents or from a large number of accepted declarations.

The authoritative verification gate and independence rules above remain unchanged. Documentation must not delay substantive mathematical work or become a substitute for it. Coordinate with parallel conversations: read current main, preserve other changes, and use the exact parent SHA when updating the branch.
