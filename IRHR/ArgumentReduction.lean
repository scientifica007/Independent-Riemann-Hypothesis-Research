import IRHR.TranscendentalEnclosures
import IRHR.CalibrationDisk

set_option warningAsError true

open scoped BigOperators
open Finset

namespace IRHR

noncomputable def normalizedLog (u : ℝ) : ℝ :=
  2 * ∑ j ∈ range 16, ((u - 1) / (u + 1)) ^ (2 * j + 1) / (2 * (j : ℝ) + 1)

theorem normalized_log_enclosure (u : ℝ) (hu : 1 ≤ u) (hu2 : u ≤ 2) :
    0 ≤ Real.log u - normalizedLog u ∧
      Real.log u - normalizedLog u ≤ 1 / 10^15 := by
  let x : ℝ := (u - 1) / (u + 1)
  have hp : 0 < u + 1 := by linarith
  have hx : 0 ≤ x := div_nonneg (by linarith) hp.le
  have hx3 : x ≤ 1 / 3 := (div_le_iff₀ hp).2 (by linarith)
  have hx1 : x < 1 := by linarith
  have hxe : x * (u + 1) = u - 1 := div_mul_cancel₀ _ hp.ne'
  have he : (1 + x) / (1 - x) = u := by
    apply (div_eq_iff (by linarith : 1 - x ≠ 0)).2
    nlinarith only [hxe]
  have h := log_odd_series_enclosure x 16 hx hx1
  rw [he] at h
  have hp33 : x ^ (2 * 16 + 1) ≤ (1 / 3 : ℝ) ^ (2 * 16 + 1) := by
    gcongr
  have hx2 : x ^ 2 ≤ (1 / 3 : ℝ) ^ 2 := by
    gcongr
  have hd : (0 : ℝ) < (2 * (16 : ℝ) + 1) * (1 - (1 / 3 : ℝ) ^ 2) := by norm_num
  have hdle : (2 * (16 : ℝ) + 1) * (1 - (1 / 3 : ℝ) ^ 2) ≤
      (2 * (16 : ℝ) + 1) * (1 - x ^ 2) := by
    linarith
  have hbound :
      2 * x ^ (2 * 16 + 1) / ((2 * (16 : ℝ) + 1) * (1 - x ^ 2)) ≤ 1 / 10^15 := by
    calc
      _ ≤ 2 * (1 / 3 : ℝ) ^ (2 * 16 + 1) /
          ((2 * (16 : ℝ) + 1) * (1 - x ^ 2)) :=
        div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hp33 (by norm_num))
          (hd.le.trans hdle)
      _ ≤ 2 * (1 / 3 : ℝ) ^ (2 * 16 + 1) /
          ((2 * (16 : ℝ) + 1) * (1 - (1 / 3 : ℝ) ^ 2)) :=
        div_le_div_of_nonneg_left (by positivity) hd hdle
      _ ≤ _ := by norm_num
  exact ⟨h.1, h.2.trans hbound⟩

theorem dyadic_log_enclosure (k : ℕ) (u : ℝ) (hu : 1 ≤ u) (hu2 : u ≤ 2) :
    0 ≤ Real.log ((2 : ℝ)^k * u) -
      ((k : ℝ) * (693147180559 / 10^12) + normalizedLog u) ∧
    Real.log ((2 : ℝ)^k * u) -
      ((k : ℝ) * (693147180559 / 10^12) + normalizedLog u) ≤
      (k : ℝ) / 10^12 + 1 / 10^15 := by
  rw [Real.log_mul (by positivity) (by linarith : u ≠ 0), Real.log_pow]
  have h := normalized_log_enclosure u hu hu2
  have h2 := log_two_rational_enclosure
  have hk : (0 : ℝ) ≤ (k : ℝ) := Nat.cast_nonneg k
  have hl := mul_le_mul_of_nonneg_left h2.1 hk
  have hh := mul_le_mul_of_nonneg_left h2.2 hk
  constructor <;> linarith only [h.1, h.2, hl, hh]

theorem unit_square_error (a b : ℂ) (d : ℝ) (ha : ‖a‖ ≤ 1)
    (hab : ‖a - b‖ ≤ d) (hd : d ≤ 1) :
    ‖a^2 - b^2‖ ≤ 3 * d := by
  have hd0 : 0 ≤ d := (norm_nonneg _).trans hab
  have hb : ‖b‖ ≤ 1 + d := by
    have h := norm_add_le (b - a) a
    rw [sub_add_cancel, norm_sub_rev b a] at h
    linarith
  have hs : ‖a + b‖ ≤ 3 := by
    have h := norm_add_le a b
    linarith
  rw [show a^2 - b^2 = (a - b) * (a + b) by ring, norm_mul]
  calc
    _ ≤ d * 3 := mul_le_mul hab hs (norm_nonneg _) hd0
    _ = _ := by ring

theorem dyadic_power_error (a b : ℂ) (d : ℝ) (ha : ‖a‖ ≤ 1)
    (hab : ‖a - b‖ ≤ d) (k : ℕ) (hk : (3 : ℝ)^k * d ≤ 1) :
    ‖a^((2 : ℕ)^k) - b^((2 : ℕ)^k)‖ ≤ (3 : ℝ)^k * d := by
  have hd : 0 ≤ d := (norm_nonneg _).trans hab
  induction k with
  | zero => simpa using hab
  | succ k ih =>
    have hprev : (3 : ℝ)^k * d ≤ 1 := by
      rw [pow_succ] at hk
      nlinarith only [hk, mul_nonneg (pow_nonneg (by norm_num : (0 : ℝ) ≤ 3) k) hd]
    have hpow : ‖a^((2 : ℕ)^k)‖ ≤ 1 := by
      rw [norm_pow]
      exact pow_le_one₀ (norm_nonneg _) ha
    have hstep := unit_square_error (a^((2 : ℕ)^k)) (b^((2 : ℕ)^k))
      ((3 : ℝ)^k * d) hpow (ih hprev) hprev
    have he (c : ℂ) : c^((2 : ℕ)^(k+1)) = (c^((2 : ℕ)^k))^2 := by
      rw [pow_succ (2 : ℕ) k, pow_mul]
    rw [he a, he b, pow_succ (3 : ℝ) k]
    simpa only [mul_assoc, mul_left_comm, mul_comm] using hstep

theorem complex_exp_dyadic_enclosure (w : ℂ) (m k : ℕ)
    (hw : ‖w‖ ≤ 1) (hre : w.re ≤ 0) (hm : 1 ≤ m)
    (hk : (3 : ℝ)^k * (2 / (m.factorial : ℝ)) ≤ 1) :
    ‖Complex.exp (((2^k : ℕ) : ℂ) * w) -
      (∑ j ∈ range m, w^j / (j.factorial : ℂ))^((2 : ℕ)^k)‖ ≤
      (3 : ℝ)^k * (2 / (m.factorial : ℝ)) := by
  rw [Complex.exp_nat_mul]
  apply dyadic_power_error _ _ _ _ (complex_exp_unit_enclosure w m hw hm) k hk
  rw [Complex.norm_exp]
  exact Real.exp_le_one_iff.mpr hre

theorem calibration_dirichlet_exp_enclosure (n : ℕ) (hn : 1 ≤ n) (hn128 : n ≤ 128) :
    let w : ℂ := ((1 / 128 : ℝ) : ℂ) *
      (-calibrationCenter 14 * (Real.log (n : ℝ) : ℂ))
    ‖emDirichletTerm n (calibrationCenter 14) -
      (∑ j ∈ range 24, w^j / (j.factorial : ℂ))^128‖ ≤ 1 / 10^20 := by
  dsimp only
  let z : ℂ := -calibrationCenter 14 * (Real.log (n : ℝ) : ℂ)
  let w : ℂ := ((1 / 128 : ℝ) : ℂ) * z
  have hn1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  have hn2 : (n : ℝ) ≤ 128 := by exact_mod_cast hn128
  have hl0 := Real.log_nonneg hn1
  have hl128 : Real.log (128 : ℝ) = 7 * Real.log 2 := by
    have h := Real.log_pow (2 : ℝ) 7
    norm_num at h
    exact h
  have hl5 : Real.log (n : ℝ) ≤ 5 := by
    have h := Real.log_le_log (by linarith : 0 < (n : ℝ)) hn2
    rw [hl128] at h
    linarith [log_two_rational_enclosure.2]
  have hcenter : ‖calibrationCenter 14‖ ≤ 16 := by
    have h := (calibration_disk_geometry 14 0 (by simp)).2.1
    simp [calibrationPoint] at h
    linarith only [h]
  have hz : ‖z‖ ≤ 80 := by
    dsimp [z]
    rw [norm_mul, norm_neg, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hl0]
    calc
      _ ≤ (16 : ℝ) * 5 := mul_le_mul hcenter hl5 hl0 (by norm_num)
      _ = 80 := by norm_num
  have hw : ‖w‖ ≤ 1 := by
    dsimp [w]
    rw [norm_mul, Complex.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 128)]
    linarith
  have hzr : z.re ≤ 0 := by
    simp only [z, Complex.mul_re, Complex.neg_re, Complex.neg_im,
      Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero]
    have hc : (calibrationCenter 14).re = 5 / 4 := by
      simp [calibrationCenter, Complex.mul_re]
    rw [hc]
    nlinarith
  have hwr : w.re ≤ 0 := by
    simp only [w, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero]
    linarith
  have h := complex_exp_dyadic_enclosure w 24 7 hw hwr (by norm_num)
    (by norm_num [Nat.factorial])
  have he : (((2^7 : ℕ) : ℂ) * w) = z := by
    dsimp [w]
    rw [← mul_assoc]
    norm_num [Complex.ofReal_div]
  rw [he] at h
  change ‖Complex.exp z - (∑ j ∈ range 24, w^j / (j.factorial : ℂ))^128‖ ≤ _
  exact h.trans (by norm_num [Nat.factorial])

#print axioms normalized_log_enclosure
#print axioms dyadic_log_enclosure
#print axioms unit_square_error
#print axioms dyadic_power_error
#print axioms complex_exp_dyadic_enclosure
#print axioms calibration_dirichlet_exp_enclosure

end IRHR
