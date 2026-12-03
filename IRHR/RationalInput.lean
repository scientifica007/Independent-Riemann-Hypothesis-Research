import IRHR.ArgumentReduction
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Data.Nat.Log

set_option warningAsError true

open scoped BigOperators
open Finset

namespace IRHR

/-- The actual complex exponential is nonexpansive on the closed left half-plane. -/
theorem complex_exp_left_nonexpansive (z v : ℂ) (hz : z.re ≤ 0) (hv : v.re ≤ 0) :
    ‖Complex.exp z - Complex.exp v‖ ≤ ‖z - v‖ := by
  let S : Set ℂ := {w | w.re ≤ 0}
  have hS : Convex ℝ S := by
    intro a ha b hb p q hp hq _
    change a.re ≤ 0 at ha
    change b.re ≤ 0 at hb
    change (p • a + q • b).re ≤ 0
    simp only [Complex.add_re, Complex.smul_re, smul_eq_mul]
    exact add_nonpos (mul_nonpos_of_nonneg_of_nonpos hp ha)
      (mul_nonpos_of_nonneg_of_nonpos hq hb)
  have h := Convex.norm_image_sub_le_of_norm_hasDerivWithin_le
    (s := S) (f := Complex.exp) (f' := Complex.exp) (C := 1)
    (fun w _ => (Complex.hasDerivAt_exp w).hasDerivWithinAt)
    (fun w hw => by
      rw [Complex.norm_exp]
      exact Real.exp_le_one_iff.mpr hw)
    hS (show v ∈ S from hv) (show z ∈ S from hz)
  simpa only [one_mul] using h

/-- A computable rational expression, not a floating point approximation. -/
def normalizedLogRat (u : ℚ) : ℚ :=
  2 * ∑ j ∈ range 16, ((u - 1) / (u + 1)) ^ (2 * j + 1) / (2 * (j : ℚ) + 1)

theorem normalized_log_rat_cast (u : ℚ) :
    (normalizedLogRat u : ℝ) = normalizedLog (u : ℝ) := by
  have h (f : ℕ → ℚ) :
      ((∑ j ∈ range 16, f j : ℚ) : ℝ) = ∑ j ∈ range 16, (f j : ℝ) :=
    map_sum (Rat.castHom ℝ) f (range 16)
  simp [normalizedLogRat, normalizedLog, h]

theorem normalized_log_nonneg (u : ℝ) (hu : 1 ≤ u) : 0 ≤ normalizedLog u := by
  unfold normalizedLog
  apply mul_nonneg (by norm_num)
  apply Finset.sum_nonneg
  intro j _
  have hx : 0 ≤ (u - 1) / (u + 1) := div_nonneg (by linarith) (by linarith)
  positivity

/-- The dyadic normalization index is computed by Nat.log; the output is rational. -/
def calibrationLogRat (n : ℕ) : ℚ :=
  (Nat.log 2 n : ℚ) * normalizedLogRat 2 +
    normalizedLogRat ((n : ℚ) / (2 : ℚ) ^ Nat.log 2 n)

theorem calibration_log_rat_enclosure (n : ℕ) (hn : 1 ≤ n) (hn128 : n ≤ 128) :
    0 ≤ (calibrationLogRat n : ℝ) ∧
    0 ≤ Real.log (n : ℝ) - (calibrationLogRat n : ℝ) ∧
    Real.log (n : ℝ) - (calibrationLogRat n : ℝ) ≤ 8 / 10^15 := by
  let k : ℕ := Nat.log 2 n
  let u : ℝ := (n : ℝ) / (2 : ℝ)^k
  have hn0 : n ≠ 0 := by omega
  have hk : k ≤ 7 := by
    have h : Nat.log 2 n < 8 := Nat.log_lt_of_lt_pow hn0 (by omega : n < 2^8)
    exact Nat.le_of_lt_succ h
  have hp : 0 < (2 : ℝ)^k := by positivity
  have hlow : (2 : ℝ)^k ≤ (n : ℝ) := by
    exact_mod_cast Nat.pow_log_le_self 2 hn0
  have hupp : (n : ℝ) < (2 : ℝ)^(k+1) := by
    exact_mod_cast Nat.lt_pow_succ_log_self (by decide : 1 < (2 : ℕ)) n
  have hu : 1 ≤ u := by
    dsimp [u]
    exact (le_div_iff₀ hp).2 (by simpa only [one_mul] using hlow)
  have hu2 : u ≤ 2 := by
    dsimp [u]
    apply (div_le_iff₀ hp).2
    rw [pow_succ] at hupp
    linarith only [hupp]
  have he : (2 : ℝ)^k * u = (n : ℝ) := by
    dsimp [u]
    rw [mul_comm]
    exact div_mul_cancel₀ _ hp.ne'
  have hA : (calibrationLogRat n : ℝ) =
      (k : ℝ) * normalizedLog 2 + normalizedLog u := by
    simp [calibrationLogRat, normalized_log_rat_cast, k, u]
  have hlog : Real.log (n : ℝ) = (k : ℝ) * Real.log 2 + Real.log u := by
    rw [← he, Real.log_mul hp.ne' (by linarith : u ≠ 0), Real.log_pow]
  have h2 := normalized_log_enclosure 2 (by norm_num) (by norm_num)
  have hU := normalized_log_enclosure u hu hu2
  have hk0 : (0 : ℝ) ≤ (k : ℝ) := Nat.cast_nonneg k
  have hk7 : (k : ℝ) ≤ 7 := by exact_mod_cast hk
  have hL := mul_nonneg hk0 (normalized_log_nonneg 2 (by norm_num))
  have hU0 := normalized_log_nonneg u hu
  have hM0 := mul_nonneg hk0 h2.1
  have hM1 := mul_le_mul_of_nonneg_left h2.2 hk0
  rw [hA, hlog]
  refine ⟨?_, ?_, ?_⟩
  · linarith only [hL, hU0]
  · linarith only [hM0, hU.1]
  · linarith only [hM1, hU.2, hk7]

/-- Reuse the verified dyadic truncation for any nonnegative real log input up to five. -/
theorem calibration_exp_real_input_enclosure (t : ℝ) (ht : 0 ≤ t) (ht5 : t ≤ 5) :
    let w : ℂ := ((1 / 128 : ℝ) : ℂ) * (-calibrationCenter 14 * (t : ℂ))
    ‖Complex.exp (-calibrationCenter 14 * (t : ℂ)) -
      (∑ j ∈ range 24, w^j / (j.factorial : ℂ))^128‖ ≤ 1 / 10^20 := by
  dsimp only
  let z : ℂ := -calibrationCenter 14 * (t : ℂ)
  let w : ℂ := ((1 / 128 : ℝ) : ℂ) * z
  have hcenter : ‖calibrationCenter 14‖ ≤ 16 := by
    have h := (calibration_disk_geometry 14 0 (by simp)).2.1
    simp [calibrationPoint] at h
    linarith only [h]
  have hz : ‖z‖ ≤ 80 := by
    dsimp [z]
    rw [norm_mul, norm_neg, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg ht]
    calc
      _ ≤ (16 : ℝ) * 5 := mul_le_mul hcenter ht5 ht (by norm_num)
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

/-- Finite polynomial and power, with a rational logarithm input. -/
noncomputable def calibrationExpApprox (n : ℕ) : ℂ :=
  let w : ℂ := ((1 / 128 : ℝ) : ℂ) *
    (-calibrationCenter 14 * ((calibrationLogRat n : ℝ) : ℂ))
  (∑ j ∈ range 24, w^j / (j.factorial : ℂ))^128

theorem calibration_dirichlet_rat_input_enclosure (n : ℕ) (hn : 1 ≤ n) (hn128 : n ≤ 128) :
    ‖emDirichletTerm n (calibrationCenter 14) - calibrationExpApprox n‖ ≤ 1 / 10^12 := by
  let t : ℝ := (calibrationLogRat n : ℝ)
  let l : ℝ := Real.log (n : ℝ)
  obtain ⟨ht, hd0, hd⟩ := calibration_log_rat_enclosure n hn hn128
  change 0 ≤ t at ht
  change 0 ≤ l - t at hd0
  change l - t ≤ 8 / 10^15 at hd
  have hl0 : 0 ≤ l := by linarith
  have hl5 : l ≤ 5 := by
    have hn1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    have hn2 : (n : ℝ) ≤ 128 := by exact_mod_cast hn128
    have h := Real.log_le_log (by linarith : 0 < (n : ℝ)) hn2
    have h128 := Real.log_pow (2 : ℝ) 7
    norm_num at h128
    rw [h128] at h
    change l ≤ 5
    linarith [log_two_rational_enclosure.2]
  have ht5 : t ≤ 5 := by linarith
  let z : ℂ := -calibrationCenter 14 * (l : ℂ)
  let v : ℂ := -calibrationCenter 14 * (t : ℂ)
  have hc : (calibrationCenter 14).re = 5 / 4 := by
    simp [calibrationCenter, Complex.mul_re]
  have hz : z.re ≤ 0 := by
    simp only [z, Complex.mul_re, Complex.neg_re, Complex.neg_im,
      Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero]
    rw [hc]
    nlinarith
  have hv : v.re ≤ 0 := by
    simp only [v, Complex.mul_re, Complex.neg_re, Complex.neg_im,
      Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero]
    rw [hc]
    nlinarith
  have hcenter : ‖calibrationCenter 14‖ ≤ 16 := by
    have h := (calibration_disk_geometry 14 0 (by simp)).2.1
    simp [calibrationPoint] at h
    linarith only [h]
  have hdist : ‖z - v‖ ≤ 16 * (8 / 10^15) := by
    have he : z - v = -calibrationCenter 14 * ((l - t : ℝ) : ℂ) := by
      simp only [z, v, Complex.ofReal_sub]
      ring
    rw [he, norm_mul, norm_neg, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hd0]
    exact mul_le_mul hcenter hd hd0 (by norm_num)
  have hE := (complex_exp_left_nonexpansive z v hz hv).trans hdist
  have hT : ‖Complex.exp v - calibrationExpApprox n‖ ≤ 1 / 10^20 :=
    calibration_exp_real_input_enclosure t ht ht5
  change ‖Complex.exp z - calibrationExpApprox n‖ ≤ _
  have htri := norm_add_le (Complex.exp z - Complex.exp v)
    (Complex.exp v - calibrationExpApprox n)
  rw [sub_add_sub_cancel] at htri
  linarith only [hE, hT, htri]

#print axioms complex_exp_left_nonexpansive
#print axioms normalized_log_rat_cast
#print axioms normalized_log_nonneg
#print axioms calibration_log_rat_enclosure
#print axioms calibration_exp_real_input_enclosure
#print axioms calibration_dirichlet_rat_input_enclosure

end IRHR
