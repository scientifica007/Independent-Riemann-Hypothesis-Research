import IRHR.EndpointComparison

set_option warningAsError true

namespace IRHR

theorem directional_square_identity (u v : ℂ) :
    Complex.normSq (u + v) = Complex.normSq u + Complex.normSq v +
      2 * (u.re * v.re + u.im * v.im) := by
  simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im]
  ring

noncomputable def signedDiskBudget (c b v : ℂ) (e : ℝ) : ℝ :=
  Complex.normSq c * e ^ 2 + Complex.normSq v +
    2 * ((c * b).re * v.re + (c * b).im * v.im)

theorem directional_disk_bound {c b v : ℂ} {e g : ℝ}
    (he : 0 ≤ e) (hg : 0 ≤ g) (hb : ‖b‖ ≤ e)
    (hd : signedDiskBudget c b v e ≤ g ^ 2) :
    ‖c * b + v‖ ≤ g := by
  have hb2 : Complex.normSq b ≤ e ^ 2 := by
    rw [← Complex.sq_norm b]
    nlinarith only [mul_nonneg (sub_nonneg.mpr hb) (add_nonneg he (norm_nonneg b))]
  have hm := mul_le_mul_of_nonneg_left hb2 (Complex.normSq_nonneg c)
  unfold signedDiskBudget at hd
  have hsq : ‖c * b + v‖ ^ 2 ≤ g ^ 2 := by
    rw [Complex.sq_norm, directional_square_identity, Complex.normSq_mul]
    linarith only [hm, hd]
  by_contra hn
  have hl := lt_of_not_ge hn
  have hp := mul_pos (sub_pos.mpr hl)
    (add_pos_of_pos_of_nonneg (lt_of_le_of_lt hg hl) hg)
  nlinarith only [hsq, hp]

theorem directional_budget_le_triangle_of_failure {c b v : ℂ} {e : ℝ}
    (hb : ‖b‖ ≤ e) :
    signedDiskBudget c b v e ≤ (‖c‖ * e + ‖v‖) ^ 2 := by
  have ht := norm_add_le (c * b) v
  have hsq : Complex.normSq (c * b + v) ≤ (‖c * b‖ + ‖v‖) ^ 2 := by
    rw [← Complex.sq_norm]
    nlinarith only [mul_nonneg (sub_nonneg.mpr ht)
      (add_nonneg (add_nonneg (norm_nonneg (c * b)) (norm_nonneg v))
        (norm_nonneg (c * b + v)))]
  rw [directional_square_identity, ← Complex.sq_norm (c * b), ← Complex.sq_norm v] at hsq
  have hcross : 2 * ((c * b).re * v.re + (c * b).im * v.im) ≤
      2 * ‖c * b‖ * ‖v‖ := by
    nlinarith only [hsq]
  rw [norm_mul] at hcross
  have hm := mul_le_mul_of_nonneg_left hb (norm_nonneg c)
  have hm2 := mul_le_mul_of_nonneg_right hm (norm_nonneg v)
  unfold signedDiskBudget
  rw [← Complex.sq_norm c, ← Complex.sq_norm v]
  nlinarith only [hcross, hm2]

theorem odd_sieve_endpoint_dominated_of_direction (N : ℕ) {s : ℂ}
    (hs : 0 < s.re)
    (hd : signedDiskBudget (1 - dirichletWeight s 2)
      (endpointApprox (2 * N) s)
      (dirichletWeight s 2 * (endpointApprox (2 * N) s - endpointApprox N s))
      (endpointBudget (2 * N) s) ≤ oddSieveBudget N s ^ 2)
    (hc : oddSieveBudget N s < ‖sieveApprox 2 N s‖) :
    endpointBudget (2 * N) s < ‖endpointApprox (2 * N) s‖ := by
  by_contra hn
  have h := directional_disk_bound (endpoint_budget_nonneg (2 * N) hs)
    (odd_sieve_budget_nonneg N hs) (le_of_not_gt hn) hd
  have he : sieveApprox 2 N s =
      (1 - dirichletWeight s 2) * endpointApprox (2 * N) s +
        dirichletWeight s 2 * (endpointApprox (2 * N) s - endpointApprox N s) := by
    rw [odd_sieve_endpoint_identity]
    ring
  rw [← he] at h
  exact (not_lt_of_ge h) hc

theorem directional_budget_strict_gain :
    ∃ c b v : ℂ, ∃ e g : ℝ,
      0 < e ∧ 0 < g ∧ ‖b‖ ≤ e ∧
      g < ‖c‖ * e + ‖v‖ ∧ signedDiskBudget c b v e ≤ g ^ 2 := by
  refine ⟨((5 / 3 : ℝ) : ℂ), 1, ((-2 / 3 : ℝ) : ℂ), 1, 2, ?_⟩
  norm_num [signedDiskBudget, Complex.norm_real, Real.norm_eq_abs,
    Complex.normSq_ofReal, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
    Complex.ofReal_im]

#print axioms directional_square_identity
#print axioms directional_disk_bound
#print axioms directional_budget_le_triangle_of_failure
#print axioms odd_sieve_endpoint_dominated_of_direction
#print axioms directional_budget_strict_gain

end IRHR
