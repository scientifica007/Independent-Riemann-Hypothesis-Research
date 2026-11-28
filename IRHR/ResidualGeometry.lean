import IRHR.CertificateAttainability

set_option warningAsError true

namespace IRHR

theorem residual_square_identity (w : ℂ) :
    ‖1 - w‖ ^ 2 = 1 + Complex.normSq w - 2 * w.re := by
  rw [Complex.sq_norm]
  simp only [Complex.normSq_apply, Complex.sub_re, Complex.sub_im,
    Complex.one_re, Complex.one_im]
  ring

theorem residual_disk_iff (w : ℂ) :
    ‖1 - w‖ < 1 ↔ Complex.normSq w < 2 * w.re := by
  rw [← sq_lt_one_iff₀ (norm_nonneg (1 - w)), residual_square_identity]
  constructor <;> intro h <;> linarith

theorem positive_scaled_residual_iff (w : ℂ) {a : ℝ} (ha : 0 < a) :
    ‖1 - (a : ℂ) * w‖ < 1 ↔ a * Complex.normSq w < 2 * w.re := by
  rw [residual_disk_iff, Complex.normSq_mul, Complex.normSq_ofReal,
    Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero]
  constructor
  · intro h
    apply (mul_lt_mul_left ha).mp
    nlinarith only [h]
  · intro h
    have h' := (mul_lt_mul_left ha).mpr h
    nlinarith only [h']

theorem positive_scale_exists_iff (w : ℂ) :
    (∃ a : ℝ, 0 < a ∧ ‖1 - (a : ℂ) * w‖ < 1) ↔ 0 < w.re := by
  constructor
  · rintro ⟨a, ha, h⟩
    have h' := (positive_scaled_residual_iff w ha).mp h
    have hn := mul_nonneg ha.le (Complex.normSq_nonneg w)
    linarith
  · intro h
    have hw : w ≠ 0 := by
      intro he
      subst w
      simp at h
    have hd := Complex.normSq_pos.mpr hw
    refine ⟨w.re / Complex.normSq w, div_pos h hd, ?_⟩
    apply (positive_scaled_residual_iff w (div_pos h hd)).mpr
    have he : w.re / Complex.normSq w * Complex.normSq w = w.re := by
      field_simp [ne_of_gt hd]
    rw [he]
    linarith

theorem unscaled_magnitude_obstruction :
    ∃ w : ℂ, 0 < w.re ∧ ¬ ‖1 - w‖ < 1 ∧
      ∃ a : ℝ, 0 < a ∧ ‖1 - (a : ℂ) * w‖ < 1 := by
  refine ⟨3, by norm_num, ?_, ?_⟩
  · rw [residual_disk_iff]
    norm_num [Complex.normSq_apply]
  · exact (positive_scale_exists_iff (3 : ℂ)).mpr (by norm_num)

theorem scaled_euler_certificate_iff {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1)
    (m : ℂ) :
    (∃ a : ℝ, 0 < a ∧ ∃ N : ℕ, 0 < N ∧
      certificateScore N s ((a : ℂ) * m) < 1) ↔
      0 < (riemannZeta s * m).re := by
  constructor
  · rintro ⟨a, ha, N, hN, hc⟩
    have h := (euler_certificate_score_iff hs h1 ((a : ℂ) * m)).mp
      ⟨N, hN, hc⟩
    rw [show riemannZeta s * ((a : ℂ) * m) =
      (a : ℂ) * (riemannZeta s * m) by ring] at h
    exact (positive_scale_exists_iff (riemannZeta s * m)).mp ⟨a, ha, h⟩
  · intro h
    obtain ⟨a, ha, hc⟩ := (positive_scale_exists_iff (riemannZeta s * m)).mpr h
    rw [← show riemannZeta s * ((a : ℂ) * m) =
      (a : ℂ) * (riemannZeta s * m) by ring] at hc
    obtain ⟨N, hN, hcert⟩ :=
      (euler_certificate_score_iff hs h1 ((a : ℂ) * m)).mpr hc
    exact ⟨a, ha, N, hN, hcert⟩

theorem target_of_moebius_positive_direction
    (h : ∀ s : ℂ, 1 / 2 < s.re → s.re < 1 →
      ∃ M : ℕ, 0 < M ∧ 0 < (riemannZeta s * finiteMoebius M (dirichletWeight s)).re) :
    Target := by
  apply target_iff_right_zero_free.mpr
  intro s hr hl hz
  obtain ⟨M, _, hc⟩ := h s hr hl
  simp [hz] at hc

#print axioms residual_square_identity
#print axioms residual_disk_iff
#print axioms positive_scaled_residual_iff
#print axioms positive_scale_exists_iff
#print axioms unscaled_magnitude_obstruction
#print axioms scaled_euler_certificate_iff
#print axioms target_of_moebius_positive_direction

end IRHR
