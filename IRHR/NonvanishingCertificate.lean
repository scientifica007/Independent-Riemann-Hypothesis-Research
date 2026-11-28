import IRHR.ExactTarget

set_option warningAsError true

namespace IRHR

theorem inverse_residual_nonzero {z m : ℂ} (h : ‖1 - z * m‖ < 1) :
    z ≠ 0 := by
  intro hz
  simp [hz] at h

theorem residual_lower_bound (z m : ℂ) :
    1 - ‖1 - z * m‖ ≤ ‖z‖ * ‖m‖ := by
  have h := norm_add_le (1 - z * m) (z * m)
  rw [sub_add_cancel, norm_one, norm_mul] at h
  linarith

theorem residual_approx_bound (z a m : ℂ) :
    ‖1 - z * m‖ ≤ ‖1 - a * m‖ + ‖a - z‖ * ‖m‖ := by
  calc
    ‖1 - z * m‖ = ‖(1 - a * m) + (a - z) * m‖ := by
      congr 1
      ring
    _ ≤ ‖1 - a * m‖ + ‖(a - z) * m‖ := norm_add_le _ _
    _ = ‖1 - a * m‖ + ‖a - z‖ * ‖m‖ := by rw [norm_mul]

theorem approx_inverse_lower_bound (z a m : ℂ) :
    1 - (‖1 - a * m‖ + ‖a - z‖ * ‖m‖) ≤ ‖z‖ * ‖m‖ := by
  have h₁ := residual_lower_bound z m
  have h₂ := residual_approx_bound z a m
  linarith

theorem zeta_nonzero_of_certificate {s a m : ℂ} {e : ℝ}
    (herr : ‖a - riemannZeta s‖ ≤ e)
    (hcert : ‖1 - a * m‖ + e * ‖m‖ < 1) :
    riemannZeta s ≠ 0 := by
  apply inverse_residual_nonzero (m := m)
  have h := residual_approx_bound (riemannZeta s) a m
  have he := mul_le_mul_of_nonneg_right herr (norm_nonneg m)
  linarith

theorem zero_saturates_exact_inverse {a m : ℂ} (h : a * m = 1) :
    ‖1 - a * m‖ + ‖a - 0‖ * ‖m‖ = 1 := by
  rw [h, sub_self, norm_zero, zero_add, sub_zero, ← norm_mul, h, norm_one]

theorem strict_threshold_necessary :
    ∃ z a m : ℂ, z = 0 ∧ a * m = 1 ∧
      ‖1 - a * m‖ + ‖a - z‖ * ‖m‖ ≤ 1 := by
  refine ⟨0, 1, 1, rfl, by simp, ?_⟩
  exact le_of_eq (zero_saturates_exact_inverse (a := 1) (m := 1) (by simp))

#print axioms inverse_residual_nonzero
#print axioms residual_lower_bound
#print axioms residual_approx_bound
#print axioms approx_inverse_lower_bound
#print axioms zeta_nonzero_of_certificate
#print axioms zero_saturates_exact_inverse
#print axioms strict_threshold_necessary

end IRHR
