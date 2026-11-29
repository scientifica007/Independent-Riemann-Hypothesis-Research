import IRHR.EndpointCorrection
import IRHR.ResidualGeometry

set_option warningAsError true

namespace IRHR

theorem endpoint_dilation_budget (N : ℕ) (s : ℂ) :
    ‖dirichletWeight s 2‖ * endpointBudget N s =
      2 * endpointBudget (2 * N) s := by
  rw [dirichlet_weight_norm (by decide : 0 < (2 : ℕ))]
  unfold endpointBudget
  push_cast
  rw [Real.mul_rpow (by norm_num : (0 : ℝ) ≤ 2) (Nat.cast_nonneg N)]
  have hpow : (2 : ℝ) ^ (-s.re) = 2 ^ (-s.re - 1) * 2 := by
    rw [← Real.rpow_add_one (by norm_num : (2 : ℝ) ≠ 0)]
    congr 1
    ring
  rw [hpow]
  ring

theorem halfplane_norm_comparison (w : ℂ) :
    ‖1 - w‖ ≤ ‖w‖ ↔ (1 / 2 : ℝ) ≤ w.re := by
  constructor
  · intro h
    have hsq := mul_le_mul h h (norm_nonneg (1 - w)) (norm_nonneg w)
    have he := residual_square_identity w
    rw [← Complex.sq_norm w] at he
    nlinarith only [hsq, he]
  · intro h
    have he := residual_square_identity w
    rw [← Complex.sq_norm w] at he
    by_contra hn
    have hlt := lt_of_not_ge hn
    have hpos : 0 < ‖1 - w‖ + ‖w‖ :=
      add_pos_of_pos_of_nonneg (lt_of_le_of_lt (norm_nonneg w) hlt) (norm_nonneg w)
    have hsq := mul_pos (sub_pos.mpr hlt) hpos
    nlinarith only [he, hsq, h]

theorem odd_sieve_endpoint_dominated_of_increment (N : ℕ) (s : ℂ)
    (hinc : ‖1 - dirichletWeight s 2‖ * endpointBudget (2 * N) s +
      ‖dirichletWeight s 2‖ * ‖endpointApprox (2 * N) s - endpointApprox N s‖ ≤
        oddSieveBudget N s)
    (hc : oddSieveBudget N s < ‖sieveApprox 2 N s‖) :
    endpointBudget (2 * N) s < ‖endpointApprox (2 * N) s‖ := by
  have h := hinc.trans_lt hc
  rw [odd_sieve_endpoint_identity] at h
  exact shifted_disk_certificate_dominated (endpointApprox N s)
    (endpointApprox (2 * N) s) (dirichletWeight s 2) h

theorem odd_sieve_endpoint_dominated_in_sector {N : ℕ} (hN : 0 < N)
    {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1)
    (hphase : (1 / 2 : ℝ) ≤ (dirichletWeight s 2).re)
    (hc : oddSieveBudget N s < ‖sieveApprox 2 N s‖) :
    endpointBudget (2 * N) s < ‖endpointApprox (2 * N) s‖ := by
  apply odd_sieve_endpoint_dominated_of_increment N s _ hc
  have hinc := endpoint_finite_budget hN hs h1 N
  rw [← two_mul N] at hinc
  have hm := mul_le_mul_of_nonneg_left hinc (norm_nonneg (dirichletWeight s 2))
  rw [mul_sub, endpoint_dilation_budget] at hm
  have hp := mul_le_mul_of_nonneg_right
    ((halfplane_norm_comparison (dirichletWeight s 2)).mpr hphase)
    (endpoint_budget_nonneg (2 * N) hs)
  rw [odd_sieve_endpoint_budget_ratio]
  linarith only [hm, hp]

theorem second_order_scalar_budget_countermodel :
    ∃ a b w : ℂ, ∃ e : ℝ,
      0 < e ∧ 0 < ‖w‖ ∧ ‖w‖ < 1 ∧
      ‖b‖ ≤ e ∧ ‖w‖ * ‖b - a‖ ≤ (2 - ‖w‖) * e ∧
      2 * e < ‖b - w * a‖ := by
  refine ⟨3, 1, -(2 / 3 : ℂ), 1, ?_⟩
  have hd : (1 : ℂ) - 3 = -2 := by norm_num
  have hb : (1 : ℂ) - (-(2 / 3 : ℂ)) * 3 = 3 := by norm_num
  rw [hd, hb, norm_neg, norm_div]
  norm_num

#print axioms endpoint_dilation_budget
#print axioms halfplane_norm_comparison
#print axioms odd_sieve_endpoint_dominated_of_increment
#print axioms odd_sieve_endpoint_dominated_in_sector
#print axioms second_order_scalar_budget_countermodel

end IRHR
