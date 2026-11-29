import IRHR.DilationSieve

set_option warningAsError true

namespace IRHR

theorem shifted_disk_error (z a b w : ℂ) :
    ‖(1 - w) * z - (b - w * a)‖ ≤
      ‖1 - w‖ * ‖z - b‖ + ‖w‖ * ‖b - a‖ := by
  have he : (1 - w) * z - (b - w * a) =
      (1 - w) * (z - b) - w * (b - a) := by ring
  rw [he]
  calc
    _ ≤ ‖(1 - w) * (z - b)‖ + ‖w * (b - a)‖ := norm_sub_le _ _
    _ = _ := by simp only [norm_mul]

theorem shifted_disk_certificate_dominated (a b w : ℂ) {e : ℝ}
    (h : ‖1 - w‖ * e + ‖w‖ * ‖b - a‖ < ‖b - w * a‖) :
    e < ‖b‖ := by
  have ht : ‖b - w * a‖ ≤ ‖1 - w‖ * ‖b‖ + ‖w‖ * ‖b - a‖ := by
    rw [show b - w * a = (1 - w) * b + w * (b - a) by ring]
    calc
      _ ≤ ‖(1 - w) * b‖ + ‖w * (b - a)‖ := norm_add_le _ _
      _ = _ := by simp only [norm_mul]
  by_contra hn
  have hm := mul_le_mul_of_nonneg_left (le_of_not_gt hn) (norm_nonneg (1 - w))
  linarith

theorem dilation_increment_budget {p N : ℕ} (hp : 0 < p) (hN : 0 < N)
    {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖correctedApprox (p * N) s - correctedApprox N s‖ ≤
      eulerErrorBound N s - eulerErrorBound (p * N) s := by
  have hp1 : 1 ≤ p := by omega
  have hle : N ≤ p * N := by
    calc
      N = 1 * N := (Nat.one_mul N).symm
      _ ≤ p * N := Nat.mul_le_mul_right N hp1
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hle
  rw [hk]
  exact corrected_finite_budget hN hs h1 k

noncomputable def correlatedSieveBudget (p N : ℕ) (s : ℂ) : ℝ :=
  ‖1 - dirichletWeight s p‖ * eulerErrorBound (p * N) s +
    ‖dirichletWeight s p‖ * ‖correctedApprox (p * N) s - correctedApprox N s‖

theorem sieve_correlated_error {p N : ℕ} (hp : 0 < p) (hN : 0 < N)
    {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖(1 - dirichletWeight s p) * riemannZeta s - sieveApprox p N s‖ ≤
      correlatedSieveBudget p N s := by
  unfold sieveApprox correlatedSieveBudget
  apply (shifted_disk_error (riemannZeta s) (correctedApprox N s)
    (correctedApprox (p * N) s) (dirichletWeight s p)).trans
  exact add_le_add_right
    (mul_le_mul_of_nonneg_left
      (riemann_zeta_euler_error_bound hs h1 (Nat.mul_pos hp hN))
      (norm_nonneg (1 - dirichletWeight s p))) _

theorem sieve_correlated_budget_le {p N : ℕ} (hp : 0 < p) (hN : 0 < N)
    {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1) :
    correlatedSieveBudget p N s ≤
      (‖1 - dirichletWeight s p‖ + 1 - ‖dirichletWeight s p‖) *
        eulerErrorBound (p * N) s := by
  have hm := mul_le_mul_of_nonneg_left (dilation_increment_budget hp hN hs h1)
    (norm_nonneg (dirichletWeight s p))
  unfold correlatedSieveBudget
  calc
    _ ≤ ‖1 - dirichletWeight s p‖ * eulerErrorBound (p * N) s +
        ‖dirichletWeight s p‖ * (eulerErrorBound N s - eulerErrorBound (p * N) s) :=
      add_le_add_left hm _
    _ = _ := by
      rw [mul_sub, dilation_error_budget hp]
      ring

theorem sieve_correlated_budget_le_old {p N : ℕ} (hp : 0 < p) (hN : 0 < N)
    {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1) :
    correlatedSieveBudget p N s ≤ 2 * eulerErrorBound (p * N) s := by
  have ht := norm_sub_le (1 : ℂ) (dirichletWeight s p)
  rw [norm_one] at ht
  have hc : ‖1 - dirichletWeight s p‖ + 1 - ‖dirichletWeight s p‖ ≤ 2 := by linarith
  exact (sieve_correlated_budget_le hp hN hs h1).trans
    (mul_le_mul_of_nonneg_right hc (euler_budget_nonneg (p * N) hs))

theorem sieve_correlated_certificate_dominated (p N : ℕ) (s : ℂ)
    (h : correlatedSieveBudget p N s < ‖sieveApprox p N s‖) :
    eulerErrorBound (p * N) s < ‖correctedApprox (p * N) s‖ := by
  unfold correlatedSieveBudget sieveApprox at h
  exact shifted_disk_certificate_dominated (correctedApprox N s)
    (correctedApprox (p * N) s) (dirichletWeight s p) h

theorem sieve_original_certificate_dominated {p N : ℕ} (hp : 0 < p) (hN : 0 < N)
    {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1)
    (h : 2 * eulerErrorBound (p * N) s < ‖sieveApprox p N s‖) :
    eulerErrorBound (p * N) s < ‖correctedApprox (p * N) s‖ := by
  exact sieve_correlated_certificate_dominated p N s
    ((sieve_correlated_budget_le_old hp hN hs h1).trans_lt h)

#print axioms shifted_disk_error
#print axioms shifted_disk_certificate_dominated
#print axioms dilation_increment_budget
#print axioms sieve_correlated_error
#print axioms sieve_correlated_budget_le
#print axioms sieve_correlated_budget_le_old
#print axioms sieve_correlated_certificate_dominated
#print axioms sieve_original_certificate_dominated

end IRHR
