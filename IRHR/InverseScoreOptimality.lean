import IRHR.CertificateAttainability

set_option warningAsError true

namespace IRHR

theorem inverse_score_at_reciprocal {a : ℂ} (ha : a ≠ 0) (e : ℝ) :
    ‖1 - a * a⁻¹‖ + e * ‖a⁻¹‖ = e / ‖a‖ := by
  rw [mul_inv_cancel₀ ha, sub_self, norm_zero, zero_add, norm_inv, div_eq_mul_inv]

theorem inverse_score_large_error (a m : ℂ) {e : ℝ} (he : ‖a‖ ≤ e) :
    1 ≤ ‖1 - a * m‖ + e * ‖m‖ := by
  have h := residual_lower_bound a m
  have hm := mul_le_mul_of_nonneg_right he (norm_nonneg m)
  linarith

theorem inverse_score_small_error_optimal {a : ℂ} (ha : a ≠ 0)
    {e : ℝ} (he : 0 ≤ e) (hle : e ≤ ‖a‖) (m : ℂ) :
    e / ‖a‖ ≤ ‖1 - a * m‖ + e * ‖m‖ := by
  have hnorm : 0 < ‖a‖ := norm_pos_iff.mpr ha
  have hr0 : 0 ≤ e / ‖a‖ := div_nonneg he hnorm.le
  have hr1 : e / ‖a‖ ≤ 1 := (div_le_iff₀ hnorm).mpr (by simpa only [one_mul] using hle)
  have hmul : (e / ‖a‖) * ‖a‖ = e := by
    field_simp [hnorm.ne']
  have h := residual_lower_bound a m
  have hb : 1 ≤ ‖1 - a * m‖ + ‖a‖ * ‖m‖ := by linarith
  have hc := mul_le_mul_of_nonneg_left hb hr0
  rw [mul_one, mul_add, ← mul_assoc, hmul] at hc
  have hd : (e / ‖a‖) * ‖1 - a * m‖ ≤ ‖1 - a * m‖ := by
    simpa only [one_mul] using
      mul_le_mul_of_nonneg_right hr1 (norm_nonneg (1 - a * m))
  linarith

theorem inverse_score_exists_iff (a : ℂ) {e : ℝ} (he : 0 ≤ e) :
    (∃ m : ℂ, ‖1 - a * m‖ + e * ‖m‖ < 1) ↔ e < ‖a‖ := by
  constructor
  · rintro ⟨m, hm⟩
    by_contra hn
    exact (not_lt_of_ge (inverse_score_large_error a m (le_of_not_gt hn))) hm
  · intro h
    have ha : a ≠ 0 := norm_pos_iff.mp (lt_of_le_of_lt he h)
    refine ⟨a⁻¹, ?_⟩
    rw [inverse_score_at_reciprocal ha e]
    exact (div_lt_iff₀ (norm_pos_iff.mpr ha)).mpr (by simpa only [one_mul] using h)

theorem adaptive_euler_disk_iff {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1) :
    (∃ N : ℕ, 0 < N ∧ eulerErrorBound N s < ‖correctedApprox N s‖) ↔
      riemannZeta s ≠ 0 := by
  constructor
  · rintro ⟨N, hN, h⟩
    obtain ⟨m, hm⟩ := (inverse_score_exists_iff (correctedApprox N s)
      (euler_budget_nonneg N hs)).mpr h
    have hc : certificateScore N s m < 1 := hm
    exact inverse_residual_nonzero ((euler_certificate_score_iff hs h1 m).mp ⟨N, hN, hc⟩)
  · intro hz
    have hr : ‖1 - riemannZeta s * (riemannZeta s)⁻¹‖ < 1 := by simp [hz]
    obtain ⟨N, hN, hc⟩ := (euler_certificate_score_iff hs h1 (riemannZeta s)⁻¹).mpr hr
    refine ⟨N, hN, (inverse_score_exists_iff (correctedApprox N s)
      (euler_budget_nonneg N hs)).mp ?_⟩
    exact ⟨(riemannZeta s)⁻¹, hc⟩

#print axioms inverse_score_at_reciprocal
#print axioms inverse_score_large_error
#print axioms inverse_score_small_error_optimal
#print axioms inverse_score_exists_iff
#print axioms adaptive_euler_disk_iff

end IRHR
