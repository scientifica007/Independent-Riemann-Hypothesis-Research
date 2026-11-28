# Study 007 — Unit-cell error bound
Date: 2026-11-28. Status: FORMAL-VERIFIED at 6bf0e2f28bf21244499ed2be0e47ce25dc9912c4.

## Dependencies and scope
Study 006's five bridge declarations accepted at 6f596c1e8767b212c8879fc98c3eda159d5f0b98, run 46188128111. The complete Euler estimate remains OPEN in Lean. Use only pre-cutoff pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b: IntervalIntegral/Basic.lean, IntervalIntegral/FundThmCalculus.lean, Pow/Deriv.lean, Pow/Real.lean, Integrals.lean. No modern claimed proof consulted.

## IRHR-007A — General quadrature lemma
For real a≤b with b-a=1, complex-valued differentiable f on [a,b] and continuous derivative g=f', the fundamental theorem of calculus gives f(b)-f(x)=∫_x^b g(t)dt. Its norm is at most ∫_x^b |g(t)|dt≤∫_a^b |g(t)|dt. Integrate over x∈[a,b], using b-a=1 and the norm-integral inequality, to get
|f(b)-∫_a^b f(x)dx|≤∫_a^b |g(t)|dt.
This is a classical general quadrature bound; no new theorem claim.

## IRHR-007B — Actual zeta cell
For σ=Re(s)>0 and 0<a≤b=a+1, take f(x)=x^{-s}. Then f'(x)=-s x^{-s-1} and |f'(x)|=|s|x^{-σ-1}. By the preceding bound and exact real power integral,
|b^{-s}-∫_a^b x^{-s}dx|≤(|s|/σ)(a^{-σ}-b^{-σ}).
The exact difference of powers is important: its sum over adjacent cells telescopes without an extra multiplicative constant. Four Lean declarations accepted: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46189370216.

## Remaining obligations
1. Prove the one-step correctedApprox increment equals the unit-cell error, with n≥1.
2. Instantiate the accepted telescoping lemma on positive indices to obtain the finite error bound and Cauchy convergence.
3. Establish locally uniform convergence on Re(s)>0 away from 1 and identify the limit with riemannZeta via holomorphicity and the identity theorem.
4. Instantiate the finite-to-limit lemma to obtain the full Euler estimate.
5. Only then study actual nonvanishing certificates and their limitations. No global RH estimate established.
