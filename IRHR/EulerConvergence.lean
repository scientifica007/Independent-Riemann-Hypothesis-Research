import IRHR.EulerCellError
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

set_option warningAsError true

open scoped BigOperators Interval Topology
open Filter Set

namespace IRHR

theorem finite_zeta_succ (N : ℕ) (w : ℕ → ℂ) :
    finiteZeta (N + 1) w = finiteZeta N w + w (N + 1) := by
  unfold finiteZeta
  rw [← Nat.Icc_insert_succ_right (a := 1) (b := N) (by omega)]
  rw [Finset.sum_insert (by simp [Finset.mem_Icc])]
  exact add_comm _ _

theorem corrected_step_identity {N : ℕ} (hN : 0 < N) {s : ℂ} (hs : s ≠ 1) :
    correctedApprox (N + 1) s - correctedApprox N s =
      dirichletWeight s (N + 1) -
        ∫ x : ℝ in (N : ℝ)..((N + 1 : ℕ) : ℝ), (x : ℂ) ^ (-s) := by
  have ha : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
  have hab : (N : ℝ) ≤ ((N + 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : N ≤ N + 1)
  rw [euler_cell_integral ha hab hs]
  unfold correctedApprox eulerCorrection
  rw [finite_zeta_succ]
  simp only [Complex.ofReal_natCast]
  have hd (x : ℂ) : x / (1 - s) = -(x / (s - 1)) := by
    rw [← neg_sub s 1, div_neg]
  rw [hd, sub_div]
  ring

theorem corrected_step_bound {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖correctedApprox (N + 1) s - correctedApprox N s‖ ≤
      eulerErrorBound N s - eulerErrorBound (N + 1) s := by
  have ha : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
  have hab : (N : ℝ) ≤ ((N + 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : N ≤ N + 1)
  have hlen : ((N + 1 : ℕ) : ℝ) - (N : ℝ) = 1 := by push_cast; ring
  have h := zeta_cell_error hs ha hab hlen
  rw [corrected_step_identity hN h1]
  unfold dirichletWeight eulerErrorBound
  simp only [Complex.ofReal_natCast] at h
  rw [← mul_sub]
  exact h

theorem corrected_finite_budget {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) (k : ℕ) :
    ‖correctedApprox (N + k) s - correctedApprox N s‖ ≤
      eulerErrorBound N s - eulerErrorBound (N + k) s := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hstep := corrected_step_bound (by omega : 0 < N + k) hs h1
    have htri := norm_add_le
      (correctedApprox (N + k + 1) s - correctedApprox (N + k) s)
      (correctedApprox (N + k) s - correctedApprox N s)
    have he : correctedApprox (N + k + 1) s - correctedApprox (N + k) s +
        (correctedApprox (N + k) s - correctedApprox N s) =
        correctedApprox (N + k + 1) s - correctedApprox N s := by ring
    rw [he] at htri
    rw [Nat.add_succ]
    linarith

theorem euler_budget_nonneg (N : ℕ) {s : ℂ} (hs : 0 < s.re) :
    0 ≤ eulerErrorBound N s := by
  unfold eulerErrorBound
  exact mul_nonneg (div_nonneg (norm_nonneg s) hs.le)
    (Real.rpow_nonneg (Nat.cast_nonneg N) _)

theorem euler_budget_tendsto_zero {s : ℂ} (hs : 0 < s.re) :
    Tendsto (fun N : ℕ => eulerErrorBound N s) atTop (𝓝 0) := by
  have h := (_root_.tendsto_rpow_neg_atTop hs).comp
    (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop)
  simpa only [Function.comp_def, eulerErrorBound, mul_zero] using
    (tendsto_const_nhds (x := ‖s‖ / s.re)).mul h

theorem corrected_approx_cauchy {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1) :
    CauchySeq (fun N : ℕ => correctedApprox N s) := by
  rw [Metric.cauchySeq_iff']
  intro ε hε
  obtain ⟨L, hL⟩ := Metric.tendsto_atTop.mp (euler_budget_tendsto_zero hs) ε hε
  let N := max L 1
  have hN : 0 < N := lt_of_lt_of_le Nat.zero_lt_one (le_max_right L 1)
  have hb : eulerErrorBound N s < ε := by
    have h := hL N (le_max_left L 1)
    simpa [Real.dist_eq, abs_of_nonneg (euler_budget_nonneg N hs)] using h
  refine ⟨N, fun n hn => ?_⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [dist_eq_norm]
  have h := corrected_finite_budget hN hs h1 k
  have hn0 := euler_budget_nonneg (N + k) hs
  linarith

theorem corrected_approx_limit_with_budget {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1) :
    ∃ z : ℂ, Tendsto (fun N : ℕ => correctedApprox N s) atTop (𝓝 z) ∧
      ∀ N : ℕ, 0 < N → ‖z - correctedApprox N s‖ ≤ eulerErrorBound N s := by
  obtain ⟨z, hz⟩ := cauchySeq_tendsto_of_complete (corrected_approx_cauchy hs h1)
  refine ⟨z, hz, fun N hN => ?_⟩
  apply limit_error_of_finite_budget (a := fun n => correctedApprox n s) N
  · rw [Metric.tendsto_atTop] at hz ⊢
    intro ε hε
    obtain ⟨L, hL⟩ := hz ε hε
    exact ⟨L, fun k hk => hL (N + k) (by omega)⟩
  · intro k
    have h := corrected_finite_budget hN hs h1 k
    have hn0 := euler_budget_nonneg (N + k) hs
    linarith

#print axioms finite_zeta_succ
#print axioms corrected_step_identity
#print axioms corrected_step_bound
#print axioms corrected_finite_budget
#print axioms euler_budget_nonneg
#print axioms euler_budget_tendsto_zero
#print axioms corrected_approx_cauchy
#print axioms corrected_approx_limit_with_budget

end IRHR
