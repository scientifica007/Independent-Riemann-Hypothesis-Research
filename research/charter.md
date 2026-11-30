# Research charter — IRHR v0.4
Initial adoption: 2026-11-28; v0.3 and v0.4 adopted: 2026-11-29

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

## Proof-guided exploration and elimination of research paths (v0.3 — adopted 2026-11-29)

The project owner approved an explicit exploratory research strategy: probe a candidate path, evaluate its capacity to reach the target early, and redirect effort as soon as sufficient evidence of its limitations is available. The aim remains an independent proof of RH; mapping viable, limited and obstructed mechanisms is a useful secondary output even if RH remains unsolved. This is a proposed methodological label, not a claim of historical novelty.

- Define a path by its actual mechanism, assumptions, intended bridge to RH, and a concrete discriminating test. Seek both a constructive proof and counterexamples or structural bounds in parallel; do not accumulate auxiliary lemmas merely because they can be formalized.
- Prefer early tests capable of falsifying the intended universal claim, detecting circularity, measuring improvement over a baseline, or proving an obstruction for a whole specified class. Numerical exploration may prioritize tests but cannot establish universal impossibility.
- Distinguish a false proposition, a proved limitation of a specified mechanism, an unresolved proof search, a technical CI failure, and a pragmatic decision to suspend effort. Lack of progress is not proof of impossibility. A counterexample rejects only the quantified claim it refutes; a dominance theorem rejects only the claimed advantage under its hypotheses.
- Stop or redirect a path in its present form when a sufficiently scoped obstruction is established and formally accepted under the existing gate. Preserve local results and salvageable mechanisms. A paper proof awaiting CI is a candidate obstruction, not formal acceptance. Suspend a path pragmatically if evidence or cost no longer warrants pursuit; label it unresolved, with rationale and explicit reopening conditions. Reopen on a new hypothesis, genuinely independent estimate or other material evidence.
- Several independent paths may remain open; select the next test based on evidential leverage, mathematical promise, cost and alternatives. Never advance a dependent proof through a pending formal milestone. Separate proof verification from path-level management. Do not impose arbitrary quotas, mandatory branch counts, or numerical progress percentages.
- Maintain [the research path register](research-paths.md) with stable IDs, parent relationships, scope, intended bridge, supporting and opposing evidence, verification references, disposition, next test and reopening conditions. Reconcile it with the study files, decision log, failed approaches and authoritative verification register in each relevant batch. Preserve history and concurrent changes; use exact parent SHA for atomic commits.
- Periodically synthesize results into an atlas of mechanisms and obstructions, alongside the mathematical, formal, historical and pedagogical outputs of v0.2. Assess scientific novelty only after a separate prior-art review. The independent-research cutoff, exact RH target, dependency pins, strict build, axiom gate and no-placeholder rules of v0.1–0.2 remain unchanged. No asynchronous work or guaranteed success is implied.

## Creative synthesis and innovation of proof mechanisms (v0.4 — adopted 2026-11-29)

The project owner considers that a solution may require a genuinely new proof mechanism, either invented or obtained by creative composition of established mathematical techniques. This is a research hypothesis and strategic orientation, not a theorem that existing methods cannot solve RH, not a novelty claim, and not a presupposition of success. The independent RH objective and all earlier charter provisions remain in force.

Extend the v0.3 exploration/elimination cycle with a constructive synthesis cycle. Study what existing mechanisms can accomplish, what information they lose, and what capabilities are missing. A rejected global route may still contain valid local tools with substantial reuse value.

- Explore five nonexclusive modes: direct application of established tools, transfer to an unfamiliar context, nontrivial composition of known tools, invention of new mathematical objects or proof mechanisms, and reformulation of the underlying framework. Give explicit room to the last three without excluding simpler successful arguments.
- Work backward from a precise unresolved obligation: identify the kind of estimate, invariant, representation, structural constraint or bridge that would discharge it. State whether the proposed bridge is sufficient, necessary or equivalent. An equivalent restatement, circular use of the desired conclusion, or an unknown quantity hidden in a definition is not a mechanism.
- Maintain an inventory of proved capabilities and their exact hypotheses, outputs, limits and reusable formal references. Treat limitations as design constraints. Seek complementary capabilities across analytic, arithmetic, algebraic, geometric, spectral and other permitted mathematical approaches; avoid arbitrary mixtures without a concrete mathematical interface.
- For a proposed composition identify the inputs and outputs of each component, the compatibility of domains and hypotheses, the new information or capability expected, the precise missing bridge, and an early discriminating test. Compare with the strongest relevant established baseline, not just the immediately preceding attempt. Prove that a genuine gain occurs when claimed; a smaller error radius alone need not give a stronger certificate.
- Preserve a free discovery space for conjectures, analogies, experiments, new definitions and exploratory constructions, labeled as such. Move consequential claims to the proof space with exact statements, counterexample search, conventional argument, Lean formalization and existing acceptance gate. Formal verification must not restrict which ideas may be explored, but no speculative idea becomes an accepted dependency. The formal-first protocol remains unchanged.
- Do not optimize for theorem count, complexity, novelty for its own sake or a predetermined number of attempts. Select the most informative next mathematical test. Abandon, suspend or revise unsuccessful compositions under v0.3 while retaining useful components; reopen only on substantive evidence.
- Maintain [proof capabilities](proof-capabilities.md), [missing tools](missing-tools.md), and [creative synthesis register](proof-synthesis.md) as complementary lightweight records linked to the path register and verification register. Update only affected entries during substantive mathematical work; no separate administrative study or redundant documentation is required. Retain dated revisions and exact commit/CI evidence. These conceptual maps do not replace a mechanically extracted proof dependency graph.
- Apply the existing literature cutoff and independence rules to all imported techniques, even those borrowed from other disciplines. Assess historical originality only through a separate prior-art review consistent with that policy. Neither novelty nor a proof of RH is established by combining tools, formalizing auxiliary results, or naming this methodology.


## Operational priority — structural separation (owner approved 2026-11-30)
See D-030 in the decision log. Keep the v0.4 charter and all prior obligations. The primary research question is which independent structure controls exact complex cancellation, with a concrete bridge to zero-freeness at every sufficiently large height in each fixed right-half substrip and an explicit bounded-height obligation. Computational improvements are supporting tools, not proxies for target progress. No fixed quotas, no mandatory numerical progress measure, and no need to restrict discovery to disk certificates. Record scope, evidence, obstructions, and explicit reopening conditions. The proposed 70/20/10 is indicative resource priority only.
