import IRHR.EulerIdentification

set_option warningAsError true

open scoped Topology
open Filter Set

namespace IRHR

noncomputable def certificateScore (N : ℕ) (s m : ℂ) : ℝ :=
  ‖1 - correctedApprox N s * m‖ + eulerErrorBound N s * ‖m‖

theorem euler_certificate_score_limit {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1)
    (m : ℂ) :
    Tendsto (fun N : ℕ => certificateScore N s m) atTop
      (𝓝 ‖1 - riemannZeta s * m‖) := by
  have hA := (euler_limit_spec hs h1).1
  rw [euler_limit_eq_zeta hs h1] at hA
  have hm : Tendsto (fun N : ℕ => correctedApprox N s * m) atTop
      (𝓝 (riemannZeta s * m)) :=
    hA.mul tendsto_const_nhds
  have hr : Tendsto (fun N : ℕ => ‖1 - correctedApprox N s * m‖) atTop
      (𝓝 ‖1 - riemannZeta s * m‖) :=
    (tendsto_const_nhds.sub hm).norm
  have he : Tendsto (fun N : ℕ => eulerErrorBound N s * ‖m‖) atTop (𝓝 0) := by
    simpa only [zero_mul] using
      (euler_budget_tendsto_zero hs).mul (tendsto_const_nhds (x := ‖m‖))
  simpa only [certificateScore, add_zero] using hr.add he

theorem euler_certificate_score_iff {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1)
    (m : ℂ) :
    (∃ N : ℕ, 0 < N ∧ certificateScore N s m < 1) ↔
      ‖1 - riemannZeta s * m‖ < 1 := by
  constructor
  · rintro ⟨N, hN, hcert⟩
    have herr : ‖correctedApprox N s - riemannZeta s‖ ≤ eulerErrorBound N s := by
      rw [norm_sub_rev]
      exact riemann_zeta_euler_error_bound hs h1 hN
    have h := residual_approx_bound (riemannZeta s) (correctedApprox N s) m
    have he := mul_le_mul_of_nonneg_right herr (norm_nonneg m)
    unfold certificateScore at hcert
    linarith
  · intro h
    obtain ⟨K, hK⟩ := Metric.tendsto_atTop.mp
      (euler_certificate_score_limit hs h1 m) (1 - ‖1 - riemannZeta s * m‖)
      (sub_pos.mpr h)
    let N := max K 1
    have hN : 0 < N := lt_of_lt_of_le Nat.zero_lt_one (le_max_right K 1)
    have hb := hK N (le_max_left K 1)
    rw [Real.dist_eq] at hb
    have hlt := (abs_lt.mp hb).2
    exact ⟨N, hN, by linarith⟩

theorem moebius_certificate_score_eq {N M : ℕ} (hN : 0 < N) (hM : 0 < M) (s : ℂ) :
    certificateScore N s (finiteMoebius M (dirichletWeight s)) =
      ‖boundaryResidual N M s + eulerCorrection N s * finiteMoebius M (dirichletWeight s)‖ +
        eulerErrorBound N s * ‖finiteMoebius M (dirichletWeight s)‖ := by
  unfold certificateScore
  rw [corrected_product hN hM s]
  have he : 1 - (1 + (boundaryResidual N M s +
      eulerCorrection N s * finiteMoebius M (dirichletWeight s))) =
      -(boundaryResidual N M s + eulerCorrection N s * finiteMoebius M (dirichletWeight s)) := by
    ring
  rw [he, norm_neg]

theorem verified_corrected_moebius_certificate {N M : ℕ} (hN : 0 < N) (hM : 0 < M)
    {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1)
    (hcert : ‖boundaryResidual N M s +
        eulerCorrection N s * finiteMoebius M (dirichletWeight s)‖ +
        eulerErrorBound N s * ‖finiteMoebius M (dirichletWeight s)‖ < 1) :
    riemannZeta s ≠ 0 := by
  apply corrected_moebius_certificate hN hM s (e := eulerErrorBound N s) _ hcert
  rw [norm_sub_rev]
  exact riemann_zeta_euler_error_bound hs h1 hN

theorem fixed_moebius_certificate_iff {M : ℕ} (hM : 0 < M)
    {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1) :
    (∃ N : ℕ, 0 < N ∧
      ‖boundaryResidual N M s + eulerCorrection N s * finiteMoebius M (dirichletWeight s)‖ +
        eulerErrorBound N s * ‖finiteMoebius M (dirichletWeight s)‖ < 1) ↔
      ‖1 - riemannZeta s * finiteMoebius M (dirichletWeight s)‖ < 1 := by
  constructor
  · rintro ⟨N, hN, hc⟩
    rw [← moebius_certificate_score_eq hN hM s] at hc
    exact (euler_certificate_score_iff hs h1 _).mp ⟨N, hN, hc⟩
  · intro h
    obtain ⟨N, hN, hc⟩ := (euler_certificate_score_iff hs h1 _).mpr h
    rw [moebius_certificate_score_eq hN hM s] at hc
    exact ⟨N, hN, hc⟩

theorem target_of_moebius_exact_residual
    (h : ∀ s : ℂ, 1 / 2 < s.re → s.re < 1 →
      ∃ M : ℕ, 0 < M ∧ ‖1 - riemannZeta s * finiteMoebius M (dirichletWeight s)‖ < 1) :
    Target := by
  apply target_iff_right_zero_free.mpr
  intro s hr hl
  obtain ⟨M, _, hc⟩ := h s hr hl
  exact inverse_residual_nonzero hc

#print axioms euler_certificate_score_limit
#print axioms euler_certificate_score_iff
#print axioms moebius_certificate_score_eq
#print axioms verified_corrected_moebius_certificate
#print axioms fixed_moebius_certificate_iff
#print axioms target_of_moebius_exact_residual

end IRHR
