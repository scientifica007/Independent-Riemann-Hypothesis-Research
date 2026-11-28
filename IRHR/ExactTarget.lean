import IRHR.AnalyticBaseline

set_option warningAsError true

namespace IRHR

theorem gamma_factor_nonzero {s : ℂ} (h0 : s ≠ 0)
    (ht : ¬ ∃ n : ℕ, s = -2 * (n + 1)) :
    Complex.Gammaℝ s ≠ 0 := by
  intro hg
  obtain ⟨n, hn⟩ := Complex.Gammaℝ_eq_zero_iff.mp hg
  cases n with
  | zero => exact h0 (by simpa using hn)
  | succ n =>
    apply ht
    refine ⟨n, ?_⟩
    rw [hn, Nat.cast_succ]
    ring

theorem nontrivial_zero_in_strip {s : ℂ} (hz : riemannZeta s = 0)
    (ht : ¬ ∃ n : ℕ, s = -2 * (n + 1)) :
    0 < s.re ∧ s.re < 1 := by
  have hlt : s.re < 1 := by
    by_contra h
    exact zeta_nonzero_closed_right (le_of_not_gt h) hz
  have h0 : s ≠ 0 := by
    intro he
    subst s
    rw [riemannZeta_zero] at hz
    norm_num at hz
  refine ⟨?_, hlt⟩
  by_contra hp
  have hs : s.re ≤ 0 := le_of_not_gt hp
  have hr : 1 ≤ (1 - s).re := by
    have hre : (1 - s).re = 1 - s.re := by simp [Complex.sub_re]
    linarith
  have hc : completedRiemannZeta s = 0 := by
    rw [riemannZeta_def_of_ne_zero h0] at hz
    have h := (div_eq_iff (gamma_factor_nonzero h0 ht)).mp hz
    simpa only [zero_mul] using h
  have h1 : 1 - s ≠ 0 := by
    intro he
    have hre := congrArg Complex.re he
    simp [Complex.sub_re] at hre
    linarith
  apply zeta_nonzero_closed_right hr
  rw [riemannZeta_def_of_ne_zero h1, completed_zeta_reflection, hc, zero_div]

theorem strip_implies_target : StripRH → Target := by
  intro h s hz ht _
  obtain ⟨hp, hl⟩ := nontrivial_zero_in_strip hz ht
  exact h s hp hl hz

theorem target_iff_strip : Target ↔ StripRH :=
  ⟨target_implies_strip, strip_implies_target⟩

theorem target_iff_right_zero_free : Target ↔ RightStripZeroFree :=
  target_iff_strip.trans strip_iff_right_zero_free

#print axioms gamma_factor_nonzero
#print axioms nontrivial_zero_in_strip
#print axioms strip_implies_target
#print axioms target_iff_strip
#print axioms target_iff_right_zero_free

end IRHR
