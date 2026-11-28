import IRHR.Foundations
import Mathlib.NumberTheory.LSeries.Nonvanishing

set_option warningAsError true

namespace IRHR

/-- The critical-strip formulation; equivalence to Target is not assumed. -/
def StripRH : Prop :=
  ∀ s : ℂ, 0 < s.re → s.re < 1 → riemannZeta s = 0 → s.re = 1 / 2

/-- Nonvanishing in the open right half of the critical strip. -/
def RightStripZeroFree : Prop :=
  ∀ s : ℂ, 1 / 2 < s.re → s.re < 1 → riemannZeta s ≠ 0

theorem completed_zeta_reflection (s : ℂ) :
    completedRiemannZeta (1 - s) = completedRiemannZeta s :=
  completedRiemannZeta_one_sub s

theorem zeta_nonzero_closed_right {s : ℂ} (h : 1 ≤ s.re) :
    riemannZeta s ≠ 0 :=
  riemannZeta_ne_zero_of_one_le_re h

theorem zeta_strip_zero_reflect {s : ℂ} (hp : 0 < s.re)
    (hl : s.re < 1) (hz : riemannZeta s = 0) :
    riemannZeta (1 - s) = 0 := by
  have hn : ∀ n : ℕ, s ≠ -(n : ℂ) := by
    intro n he
    have hr := congrArg Complex.re he
    simp at hr
    have hnn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
    linarith
  have h1 : s ≠ 1 := by
    intro he
    subst s
    norm_num at hl
  rw [riemannZeta_one_sub hn h1, hz, mul_zero]

theorem strip_iff_right_zero_free : StripRH ↔ RightStripZeroFree := by
  constructor
  · intro h s hr hl hz
    have hp : 0 < s.re := by linarith
    have he := h s hp hl hz
    linarith
  · intro h s hp hl hz
    by_contra he
    rcases lt_or_gt_of_ne he with hleft | hright
    · have hre : (1 - s).re = 1 - s.re := by
        simp [Complex.sub_re]
      have hr : 1 / 2 < (1 - s).re := by linarith
      have hlt : (1 - s).re < 1 := by linarith
      exact h (1 - s) hr hlt (zeta_strip_zero_reflect hp hl hz)
    · exact h s hright hl hz

theorem target_implies_strip : Target → StripRH := by
  intro h s hp hl hz
  apply h s hz
  · rintro ⟨n, hn⟩
    have hr := congrArg Complex.re hn
    simp [Complex.mul_re, Complex.add_re] at hr
    have hnn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
    linarith
  · intro he
    subst s
    norm_num at hl

#print axioms completed_zeta_reflection
#print axioms zeta_nonzero_closed_right
#print axioms zeta_strip_zero_reflect
#print axioms strip_iff_right_zero_free
#print axioms target_implies_strip

end IRHR
