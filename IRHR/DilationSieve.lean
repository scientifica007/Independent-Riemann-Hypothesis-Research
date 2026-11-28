import IRHR.InverseScoreOptimality

set_option warningAsError true

open scoped BigOperators

namespace IRHR

theorem dilation_sum {p N : ℕ} (hp : 0 < p) (w : ℕ → ℂ)
    (hw : ∀ a b : ℕ, w (a * b) = w a * w b) :
    w p * finiteZeta N w =
      ∑ n ∈ (Finset.Icc 1 (p * N)).filter (fun n => p ∣ n), w n := by
  unfold finiteZeta
  rw [Finset.mul_sum]
  apply Finset.sum_bij (fun k _ => p * k)
  · intro k hk
    obtain ⟨hk1, hkN⟩ := Finset.mem_Icc.mp hk
    exact Finset.mem_filter.mpr
      ⟨Finset.mem_Icc.mpr ⟨Nat.mul_pos hp hk1, Nat.mul_le_mul_left p hkN⟩, ⟨k, rfl⟩⟩
  · intro k _ l _ h
    exact Nat.eq_of_mul_eq_mul_left hp h
  · intro n hn
    obtain ⟨hi, k, he⟩ := Finset.mem_filter.mp hn
    obtain ⟨hn1, hnN⟩ := Finset.mem_Icc.mp hi
    have hk : 0 < k := by
      by_contra h
      have hk0 : k = 0 := by omega
      simp [he, hk0] at hn1
    have hkN : k ≤ N := Nat.le_of_mul_le_mul_left (by simpa only [he] using hnN) hp
    exact ⟨k, Finset.mem_Icc.mpr ⟨hk, hkN⟩, he.symm⟩
  · intro k _
    exact (hw p k).symm

theorem dilation_sieved_sum {p N : ℕ} (hp : 0 < p) (w : ℕ → ℂ)
    (hw : ∀ a b : ℕ, w (a * b) = w a * w b) :
    finiteZeta (p * N) w - w p * finiteZeta N w =
      ∑ n ∈ (Finset.Icc 1 (p * N)).filter (fun n => ¬ p ∣ n), w n := by
  rw [dilation_sum hp w hw]
  unfold finiteZeta
  rw [← Finset.sum_filter_add_sum_filter_not (Finset.Icc 1 (p * N))
    (fun n => p ∣ n) w]
  ring

theorem dirichlet_weight_norm {p : ℕ} (hp : 0 < p) (s : ℂ) :
    ‖dirichletWeight s p‖ = (p : ℝ) ^ (-s.re) := by
  have hpos : (0 : ℝ) < (p : ℝ) := by exact_mod_cast hp
  unfold dirichletWeight
  rw [← Complex.ofReal_natCast, Complex.norm_cpow_eq_rpow_re_of_pos hpos, Complex.neg_re]

theorem dilation_error_budget {p : ℕ} (hp : 0 < p) (N : ℕ) (s : ℂ) :
    ‖dirichletWeight s p‖ * eulerErrorBound N s = eulerErrorBound (p * N) s := by
  rw [dirichlet_weight_norm hp]
  unfold eulerErrorBound
  rw [Nat.cast_mul, Real.mul_rpow (Nat.cast_nonneg p) (Nat.cast_nonneg N)]
  ring

theorem dilation_euler_correction {p : ℕ} (hp : 0 < p) (N : ℕ) (s : ℂ) :
    eulerCorrection (p * N) s =
      (p : ℂ) * dirichletWeight s p * eulerCorrection N s := by
  have hp0 : (p : ℂ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hp)
  have hpow : (p : ℂ) ^ (1 - s) = (p : ℂ) * (p : ℂ) ^ (-s) := by
    rw [sub_eq_add_neg, Complex.cpow_add _ _ hp0, Complex.cpow_one]
  unfold eulerCorrection dirichletWeight
  rw [Nat.cast_mul, Complex.natCast_mul_natCast_cpow, hpow]
  ring

noncomputable def sieveApprox (p N : ℕ) (s : ℂ) : ℂ :=
  correctedApprox (p * N) s - dirichletWeight s p * correctedApprox N s

theorem sieve_approx_identity {p : ℕ} (hp : 0 < p) (N : ℕ) (s : ℂ) :
    sieveApprox p N s =
      (∑ n ∈ (Finset.Icc 1 (p * N)).filter (fun n => ¬ p ∣ n), dirichletWeight s n) +
        ((p : ℂ) - 1) * dirichletWeight s p * eulerCorrection N s := by
  unfold sieveApprox correctedApprox
  rw [dilation_euler_correction hp]
  rw [← dilation_sieved_sum hp (dirichletWeight s) (dirichlet_weight_mul s)]
  ring

theorem sieve_approx_error {p N : ℕ} (hp : 0 < p) (hN : 0 < N)
    {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖(1 - dirichletWeight s p) * riemannZeta s - sieveApprox p N s‖ ≤
      2 * eulerErrorBound (p * N) s := by
  have hA := riemann_zeta_euler_error_bound hs h1 (Nat.mul_pos hp hN)
  have hB := riemann_zeta_euler_error_bound hs h1 hN
  have hmul := mul_le_mul_of_nonneg_left hB (norm_nonneg (dirichletWeight s p))
  have he : (1 - dirichletWeight s p) * riemannZeta s - sieveApprox p N s =
      (riemannZeta s - correctedApprox (p * N) s) -
        dirichletWeight s p * (riemannZeta s - correctedApprox N s) := by
    unfold sieveApprox
    ring
  rw [he]
  calc
    _ ≤ ‖riemannZeta s - correctedApprox (p * N) s‖ +
        ‖dirichletWeight s p * (riemannZeta s - correctedApprox N s)‖ := norm_sub_le _ _
    _ ≤ eulerErrorBound (p * N) s + ‖dirichletWeight s p‖ * eulerErrorBound N s := by
      rw [norm_mul]
      exact add_le_add hA hmul
    _ = _ := by rw [dilation_error_budget hp]; ring

theorem finite_euler_factor_nonzero {p : ℕ} (hp : 1 < p) {s : ℂ} (hs : 0 < s.re) :
    1 - dirichletWeight s p ≠ 0 := by
  have hpR : (1 : ℝ) < (p : ℝ) := by exact_mod_cast hp
  have hnorm : ‖dirichletWeight s p‖ < 1 := by
    rw [dirichlet_weight_norm (by omega : 0 < p)]
    exact Real.rpow_lt_one_of_one_lt_of_neg hpR (neg_neg_of_pos hs)
  intro he
  have hw : dirichletWeight s p = 1 := (sub_eq_zero.mp he).symm
  rw [hw, norm_one] at hnorm
  exact (lt_irrefl 1) hnorm

#print axioms dilation_sum
#print axioms dilation_sieved_sum
#print axioms dirichlet_weight_norm
#print axioms dilation_error_budget
#print axioms dilation_euler_correction
#print axioms sieve_approx_identity
#print axioms sieve_approx_error
#print axioms finite_euler_factor_nonzero

end IRHR
