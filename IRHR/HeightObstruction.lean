import IRHR.FourthEndpoint

set_option warningAsError true

open scoped BigOperators Interval Topology
open Filter Set MeasureTheory

namespace IRHR

/-- An elementary magnitude envelope; it does not use any nonvanishing premise. -/
theorem finite_dirichlet_norm_le_integral (N : ℕ) (s : ℂ)
    (hs : 0 < s.re) (hσ : s.re < 1) (hN : 0 < N) :
    ‖finiteZeta N (dirichletWeight s)‖ ≤ (N : ℝ) ^ (1 - s.re) / (1 - s.re) := by
  have hd : 0 < 1 - s.re := by linarith
  induction N with
  | zero => omega
  | succ N ih =>
    by_cases hzero : N = 0
    · subst N
      have h : (1 : ℝ) ≤ 1 / (1 - s.re) := (le_div_iff₀ hd).2 (by linarith)
      simpa [finiteZeta, dirichletWeight] using h
    · have hp : 0 < N := Nat.pos_of_ne_zero hzero
      have hn : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hp
      have hab : (N : ℝ) ≤ ((N + 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : N ≤ N + 1)
      have hc : ContinuousOn (fun x : ℝ => x ^ (-s.re))
          (Icc (N : ℝ) ((N + 1 : ℕ) : ℝ)) := by
        intro x hx
        exact (Real.continuousAt_rpow_const x (-s.re)
          (Or.inl (hn.trans_le hx.1).ne')).continuousWithinAt
      have hconst : IntervalIntegrable
          (fun _ : ℝ => ((N + 1 : ℕ) : ℝ) ^ (-s.re))
          volume (N : ℝ) ((N + 1 : ℕ) : ℝ) :=
        continuous_const.intervalIntegrable _ _
      have hmono := intervalIntegral.integral_mono_on hab hconst
        (hc.intervalIntegrable_of_Icc hab) (fun x hx =>
          Real.rpow_le_rpow_of_nonpos (hn.trans_le hx.1) hx.2 (by linarith))
      have hlen : ((N + 1 : ℕ) : ℝ) - (N : ℝ) = 1 := by push_cast; ring
      rw [intervalIntegral.integral_const, hlen, one_smul] at hmono
      have hz : (0 : ℝ) ∉ uIcc (N : ℝ) ((N + 1 : ℕ) : ℝ) := by
        rw [uIcc_of_le hab]
        intro hh
        exact (not_le_of_gt hn) hh.1
      have hi := integral_rpow (a := (N : ℝ)) (b := ((N + 1 : ℕ) : ℝ))
        (r := -s.re) (Or.inr ⟨by linarith, hz⟩)
      rw [show -s.re + 1 = 1 - s.re by ring] at hi
      rw [hi, sub_div] at hmono
      have ht := norm_add_le (finiteZeta N (dirichletWeight s)) (dirichletWeight s (N + 1))
      rw [dirichlet_weight_norm (by omega : 0 < N + 1)] at ht
      rw [finite_zeta_succ]
      linarith only [hmono, ht, ih hp]

noncomputable def meanEndpointUpper (N : ℕ) (s : ℂ) : ℝ :=
  (N : ℝ) ^ (1 - s.re) / (1 - s.re) +
    (N : ℝ) ^ (1 - s.re) / ‖s - 1‖ +
    (1 / 2 : ℝ) * (N : ℝ) ^ (-s.re) +
    (1 / 12 : ℝ) * (‖s‖ * (N : ℝ) ^ (-s.re - 1))

theorem mean_endpoint_norm_upper {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (hσ : s.re < 1) :
    ‖meanEndpoint N s‖ ≤ meanEndpointUpper N s := by
  have hn : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
  have hsum := finite_dirichlet_norm_le_integral N s hs hσ hN
  have hc : ‖eulerCorrection N s‖ = (N : ℝ) ^ (1 - s.re) / ‖s - 1‖ := by
    change ‖((N : ℝ) : ℂ) ^ (1 - s) / (s - 1)‖ =
      (N : ℝ) ^ (1 - s.re) / ‖s - 1‖
    rw [norm_div, Complex.norm_cpow_eq_rpow_re_of_pos hn]
    simp [Complex.sub_re]
  have ha := norm_add_le (finiteZeta N (dirichletWeight s)) (eulerCorrection N s)
  change ‖correctedApprox N s‖ ≤ ‖finiteZeta N (dirichletWeight s)‖ +
    ‖eulerCorrection N s‖ at ha
  rw [hc] at ha
  have ht := norm_sub_le (correctedApprox N s) ((1 / 2 : ℝ) • dirichletWeight s N)
  change ‖endpointApprox N s‖ ≤ ‖correctedApprox N s‖ +
    ‖(1 / 2 : ℝ) • dirichletWeight s N‖ at ht
  have hhalf : ‖(1 / 2 : ℝ)‖ = 1 / 2 := by norm_num [Real.norm_eq_abs]
  rw [norm_smul, hhalf, dirichlet_weight_norm hN] at ht
  have hv := norm_sub_le (endpointApprox N s) ((1 / 12 : ℝ) • endpointDerivative N s)
  change ‖meanEndpoint N s‖ ≤ ‖endpointApprox N s‖ +
    ‖(1 / 12 : ℝ) • endpointDerivative N s‖ at hv
  have h12 : ‖(1 / 12 : ℝ)‖ = 1 / 12 := by norm_num [Real.norm_eq_abs]
  have hd : ‖endpointDerivative N s‖ = ‖s‖ * (N : ℝ) ^ (-s.re - 1) := by
    unfold endpointDerivative
    exact zeta_power_derivative_norm hn
  rw [norm_smul, h12, hd] at hv
  unfold meanEndpointUpper
  linarith only [hsum, ha, ht, hv]

theorem hybrid_endpoint_fails_of_upper {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (hσ : s.re < 1)
    (hr : meanEndpointUpper N s ≤ meanEndpointBudget N s)
    (hw : meanEndpointUpper N s ≤ fourthEndpointBudget N s) :
    ‖meanEndpoint N s‖ ≤ min (meanEndpointBudget N s) (fourthEndpointBudget N s) := by
  exact (mean_endpoint_norm_upper hN hs hσ).trans (le_min hr hw)

/-- Scalar comparison for the normalized height obstruction. The analytic
normalization connecting these premises to the zeta-specific budgets is a
separate obligation. -/
theorem scaled_height_obstruction {n q d a r w : ℝ}
    (hn : 1 ≤ n) (hq : 16 ≤ q) (hd : d ≤ q / 16)
    (ha : a ≤ n * d + 3 / 2 + (q + 1) / 12)
    (hr : n * q ^ 3 / 144 ≤ r) (hw : n * q ^ 4 / 1536 ≤ w) :
    a ≤ min r w := by
  have hn0 : 0 ≤ n := by linarith
  have hq0 : 0 ≤ q := by linarith
  have hnd := mul_le_mul_of_nonneg_left hd hn0
  have hrest : (3 / 2 : ℝ) + (q + 1) / 12 ≤ 3 * q / 16 := by linarith
  have hm := mul_le_mul_of_nonneg_right hn (show 0 ≤ 3 * q / 16 by positivity)
  have ha' : a ≤ n * q / 4 := by linarith only [ha, hnd, hrest, hm]
  have hq2 : (256 : ℝ) ≤ q ^ 2 := by
    have hh := mul_le_mul hq hq (by norm_num : (0 : ℝ) ≤ 16) hq0
    nlinarith only [hh]
  have hq3 : (4096 : ℝ) ≤ q ^ 3 := by
    have hh := mul_le_mul hq2 hq (by norm_num : (0 : ℝ) ≤ 16) (sq_nonneg q)
    nlinarith only [hh]
  have hqr := mul_le_mul_of_nonneg_right (show (36 : ℝ) ≤ q ^ 2 by linarith)
    (mul_nonneg hn0 hq0)
  have hqw := mul_le_mul_of_nonneg_right (show (384 : ℝ) ≤ q ^ 3 by linarith)
    (mul_nonneg hn0 hq0)
  apply le_min
  · nlinarith only [ha', hr, hqr]
  · nlinarith only [ha', hw, hqw]

#print axioms finite_dirichlet_norm_le_integral
#print axioms mean_endpoint_norm_upper
#print axioms hybrid_endpoint_fails_of_upper
#print axioms scaled_height_obstruction

end IRHR
