# Study 004 — Quantitative nonvanishing certificates
Date: 2026-11-28. Status: FORMAL-VERIFIED at b4387593b2a4fb952cd1abb3f2595498e242bd2a. Elementary estimates; no novelty claim.

## Problem
Study 003 established the exact target equivalence at 699c040c15fc0cade88086bf114a9c6b877b960a, run 46185175400. We now investigate a constructive sufficient mechanism for nonvanishing rather than another equivalent reformulation. The variables z, a, m are complex numbers. Interpret z as ζ(s), a as an explicit approximant, and m as an independently constructed approximate inverse (mollifier).

## IRHR-004A: Residual
If |1-zm|<1 then z≠0: z=0 gives residual exactly 1. More quantitatively, by the triangle inequality, 1=|(1-zm)+zm| ≤ |1-zm|+|z||m|. Hence |z||m|≥1-|1-zm|.

## IRHR-004B: Transfer of a finite approximation
Since 1-zm=(1-am)+(a-z)m, the triangle inequality gives
|1-zm|≤|1-am|+|a-z||m|.
Thus |z||m|≥1-|1-am|-|a-z||m|.
If an independently justified error bound e≥|a-ζ(s)| satisfies
    |1-am|+e|m|<1,
then ζ(s)≠0. This is a pointwise sufficient certificate, not an RH proof. A finite grid cannot establish it throughout the unbounded half-strip without further rigorous estimates and coverage.

## IRHR-004C: Sharp boundary and conditioning
If z=0 and am=1 then |1-am|+|a-z||m|=1 exactly. The non-strict bound ≤1 cannot suffice: choose z=0,a=m=1. More generally, a good inverse of an approximant is not enough if its norm amplifies the approximation error. Even arbitrarily small absolute errors can be fatal: take a=ε>0, m=1/ε, z=0. The error is ε while the weighted error is 1. The general exact-inverse equality and concrete boundary counterexample are formalized; the ε illustration is a paper-level specialization.

## Arithmetic research direction (OPEN)
For Re(s)>1 the absolutely convergent Dirichlet series ζ(s)=Σ n^(-s) and the classical inverse series Σ μ(n)n^(-s) yield cancellation by Dirichlet convolution. This reasoning cannot simply be transferred into the half-strip; absolute convergence of the original ζ series fails there. Do not assume convergence of the inverse series or a uniform residual estimate, which could conceal the original difficulty.
Next batch: formalize the finite Dirichlet convolution cancellation with a truncated Möbius inverse, isolate the uncancelled boundary terms, then examine a rigorous ζ approximation valid in the half-strip (e.g. Euler summation) and assess the residual/error budget. The choice of mollifier must be independent of ζ(s)≠0. No claims that the strict inequality is achievable across the full half-strip.

## Verification
IRHR/NonvanishingCertificate.lean: seven declarations, strict build and axiom audit passed at https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46185510559. Only elementary norm properties and previously pinned mathematical environment used; no post-cutoff proof or derivatives consulted.
