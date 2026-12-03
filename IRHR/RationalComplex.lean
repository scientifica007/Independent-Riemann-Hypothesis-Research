import IRHR.RationalInput
import Mathlib.Data.Rat.Floor

set_option warningAsError true

open scoped BigOperators
open Finset

namespace IRHR

abbrev RatComplex := ℚ × ℚ

noncomputable def rcEmbed (a : RatComplex) : ℂ :=
  ⟨(a.1 : ℝ), (a.2 : ℝ)⟩

def rcAdd (a b : RatComplex) : RatComplex :=
  (a.1 + b.1, a.2 + b.2)

def rcMul (a b : RatComplex) : RatComplex :=
  (a.1 * b.1 - a.2 * b.2, a.1 * b.2 + a.2 * b.1)

def rcScale (t : ℚ) (a : RatComplex) : RatComplex :=
  (t * a.1, t * a.2)

def rcPow (a : RatComplex) : ℕ → RatComplex
  | 0 => (1, 0)
  | k+1 => rcMul (rcPow a k) a

def rcTaylor (w : RatComplex) : ℕ → RatComplex
  | 0 => (0, 0)
  | m+1 => rcAdd (rcTaylor w m) (rcScale (1 / (m.factorial : ℚ)) (rcPow w m))

theorem rc_embed_add (a b : RatComplex) :
    rcEmbed (rcAdd a b) = rcEmbed a + rcEmbed b := by
  apply Complex.ext <;> simp [rcEmbed, rcAdd, Complex.add_re, Complex.add_im]

theorem rc_embed_mul (a b : RatComplex) :
    rcEmbed (rcMul a b) = rcEmbed a * rcEmbed b := by
  apply Complex.ext <;> simp [rcEmbed, rcMul, Complex.mul_re, Complex.mul_im]

theorem rc_embed_scale (t : ℚ) (a : RatComplex) :
    rcEmbed (rcScale t a) = ((t : ℝ) : ℂ) * rcEmbed a := by
  apply Complex.ext <;> simp [rcEmbed, rcScale, Complex.mul_re, Complex.mul_im]

theorem rc_embed_pow (a : RatComplex) (k : ℕ) :
    rcEmbed (rcPow a k) = rcEmbed a ^ k := by
  induction k with
  | zero => apply Complex.ext <;> norm_num [rcPow, rcEmbed]
  | succ k ih => simp only [rcPow, rc_embed_mul, ih, pow_succ]

theorem rc_embed_taylor (w : RatComplex) (m : ℕ) :
    rcEmbed (rcTaylor w m) =
      ∑ j ∈ range m, rcEmbed w ^ j / (j.factorial : ℂ) := by
  induction m with
  | zero => apply Complex.ext <;> norm_num [rcTaylor, rcEmbed]
  | succ m ih =>
    rw [rcTaylor, rc_embed_add, ih, rc_embed_scale, rc_embed_pow, Finset.sum_range_succ]
    simp [div_eq_mul_inv, mul_comm]

/-- Floor rounding to a fixed rational grid; both signs are supported. -/
def rcRoundScalar (q : ℚ) : ℚ :=
  (⌊q * 10^18⌋ : ℤ) / (10^18 : ℚ)

def rcRound (a : RatComplex) : RatComplex :=
  (rcRoundScalar a.1, rcRoundScalar a.2)

theorem rc_round_scalar_error (q : ℚ) :
    0 ≤ (q : ℝ) - (rcRoundScalar q : ℝ) ∧
      (q : ℝ) - (rcRoundScalar q : ℝ) ≤ 1 / 10^18 := by
  have h1 := Int.floor_le (q * (10^18 : ℚ))
  have h2 := Int.lt_floor_add_one (q * (10^18 : ℚ))
  have hD : (0 : ℚ) < 10^18 := by norm_num
  have hlow : rcRoundScalar q ≤ q := by
    unfold rcRoundScalar
    exact (div_le_iff₀ hD).2 h1
  have he : rcRoundScalar q * (10^18 : ℚ) = (⌊q * (10^18 : ℚ)⌋ : ℤ) := by
    unfold rcRoundScalar
    exact div_mul_cancel₀ _ hD.ne'
  have hu : q - rcRoundScalar q ≤ 1 / (10^18 : ℚ) := by
    apply (le_div_iff₀ hD).2
    rw [sub_mul, he]
    linarith only [h2]
  have hlowR : (rcRoundScalar q : ℝ) ≤ (q : ℝ) := by
    exact_mod_cast hlow
  have huR : ((q - rcRoundScalar q : ℚ) : ℝ) ≤
      ((1 / (10^18 : ℚ) : ℚ) : ℝ) := by
    exact_mod_cast hu
  constructor
  · exact sub_nonneg.mpr hlowR
  · push_cast at huR
    exact huR

theorem rc_round_error (a : RatComplex) :
    ‖rcEmbed a - rcEmbed (rcRound a)‖ ≤ 2 / 10^18 := by
  have h := Complex.norm_le_abs_re_add_abs_im (rcEmbed a - rcEmbed (rcRound a))
  have hr := rc_round_scalar_error a.1
  have hi := rc_round_scalar_error a.2
  change ‖rcEmbed a - rcEmbed (rcRound a)‖ ≤
    |(a.1 : ℝ) - (rcRoundScalar a.1 : ℝ)| +
    |(a.2 : ℝ) - (rcRoundScalar a.2 : ℝ)| at h
  rw [abs_of_nonneg hr.1, abs_of_nonneg hi.1] at h
  calc
    _ ≤ _ := h
    _ ≤ 1 / (10^18 : ℝ) + 1 / (10^18 : ℝ) := add_le_add hr.2 hi.2
    _ = _ := by ring

def rcRoundedSquares (b : RatComplex) : ℕ → RatComplex
  | 0 => b
  | k+1 => let p := rcRoundedSquares b k; rcRound (rcMul p p)

/-- The reference powers stay inside the unit disk. Each rounded step
    incurs at most 2/10^18 extra error, so a factor four suffices. -/
theorem rc_rounded_square_error (a : ℂ) (b : RatComplex) (d : ℝ)
    (ha : ‖a‖ ≤ 1) (hab : ‖a - rcEmbed b‖ ≤ d) (hd : 2 / 10^18 ≤ d)
    (k : ℕ) (hk : (4 : ℝ)^k * d ≤ 1) :
    ‖a^((2 : ℕ)^k) - rcEmbed (rcRoundedSquares b k)‖ ≤ (4 : ℝ)^k * d := by
  have hd0 : 0 ≤ d := (norm_nonneg _).trans hab
  induction k with
  | zero => simpa [rcRoundedSquares] using hab
  | succ k ih =>
    have hp : (1 : ℝ) ≤ 4^k := one_le_pow₀ (by norm_num) 
    have hD : 2 / 10^18 ≤ (4 : ℝ)^k * d := by
      calc
        _ ≤ d := hd
        _ = 1 * d := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_right hp hd0
    have hprev : (4 : ℝ)^k * d ≤ 1 := by
      rw [pow_succ] at hk
      nlinarith only [hk, mul_nonneg (pow_nonneg (by norm_num : (0 : ℝ) ≤ 4) k) hd0]
    have hpow : ‖a^((2 : ℕ)^k)‖ ≤ 1 := by
      rw [norm_pow]
      exact pow_le_one₀ (norm_nonneg _) ha
    let p := rcRoundedSquares b k
    have hstep := unit_square_error (a^((2 : ℕ)^k)) (rcEmbed p)
      ((4 : ℝ)^k * d) hpow (ih hprev) hprev
    have hr := rc_round_error (rcMul p p)
    rw [rc_embed_mul, ← pow_two] at hr
    have htri := norm_add_le ((a^((2 : ℕ)^k))^2 - (rcEmbed p)^2)
      ((rcEmbed p)^2 - rcEmbed (rcRound (rcMul p p)))
    rw [sub_add_sub_cancel] at htri
    rw [show a^((2 : ℕ)^(k+1)) = (a^((2 : ℕ)^k))^2 by
      rw [pow_succ (2 : ℕ) k, pow_mul], pow_succ (4 : ℝ) k]
    change ‖(a^((2 : ℕ)^k))^2 - rcEmbed (rcRound (rcMul p p))‖ ≤ _
    nlinarith only [htri, hstep, hr, hD]

def rcRoundedExp (w : RatComplex) : RatComplex :=
  rcRoundedSquares (rcRound (rcTaylor w 24)) 7

theorem rc_rounded_exp_enclosure (w : RatComplex) (hw : ‖rcEmbed w‖ ≤ 1)
    (hre : (rcEmbed w).re ≤ 0) :
    ‖Complex.exp ((128 : ℂ) * rcEmbed w) - rcEmbed (rcRoundedExp w)‖ ≤
      49152 / 10^18 := by
  have ha : ‖Complex.exp (rcEmbed w)‖ ≤ 1 := by
    rw [Complex.norm_exp]
    exact Real.exp_le_one_iff.mpr hre
  have ht := complex_exp_unit_enclosure (rcEmbed w) 24 hw (by norm_num)
  have hr := rc_round_error (rcTaylor w 24)
  rw [rc_embed_taylor] at hr
  have htri := norm_add_le (Complex.exp (rcEmbed w) -
      ∑ j ∈ range 24, rcEmbed w ^ j / (j.factorial : ℂ))
    ((∑ j ∈ range 24, rcEmbed w ^ j / (j.factorial : ℂ)) -
      rcEmbed (rcRound (rcTaylor w 24)))
  rw [sub_add_sub_cancel] at htri
  have hb : ‖Complex.exp (rcEmbed w) - rcEmbed (rcRound (rcTaylor w 24))‖ ≤
      3 / 10^18 := by
    norm_num [Nat.factorial] at ht
    linarith only [ht, hr, htri]
  have h := rc_rounded_square_error (Complex.exp (rcEmbed w))
    (rcRound (rcTaylor w 24)) (3 / 10^18) ha hb (by norm_num) 7 (by norm_num)
  rw [show (128 : ℂ) = ((2^7 : ℕ) : ℂ) by norm_num, Complex.exp_nat_mul]
  change ‖Complex.exp (rcEmbed w)^((2 : ℕ)^7) -
    rcEmbed (rcRoundedSquares (rcRound (rcTaylor w 24)) 7)‖ ≤ 49152 / 10^18
  exact h.trans (by norm_num)

def calibrationRatArgument (n : ℕ) : RatComplex :=
  (-(5 / 512 : ℚ) * calibrationLogRat n, -(14 / 128 : ℚ) * calibrationLogRat n)

def calibrationDirichletRat (n : ℕ) : RatComplex :=
  rcRoundedExp (calibrationRatArgument n)

theorem calibration_rat_argument_cast (n : ℕ) :
    rcEmbed (calibrationRatArgument n) =
      ((1 / 128 : ℝ) : ℂ) * (-calibrationCenter 14 * ((calibrationLogRat n : ℝ) : ℂ)) := by
  apply Complex.ext <;>
    simp [rcEmbed, calibrationRatArgument, calibrationCenter, Complex.mul_re,
      Complex.mul_im] <;> ring

theorem calibration_dirichlet_computable_enclosure (n : ℕ) (hn : 1 ≤ n)
    (hn128 : n ≤ 128) :
    ‖emDirichletTerm n (calibrationCenter 14) -
      rcEmbed (calibrationDirichletRat n)‖ ≤ 1 / 10^12 := by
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
  have hvnorm : ‖v‖ ≤ 80 := by
    dsimp [v]
    rw [norm_mul, norm_neg, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg ht]
    calc
      _ ≤ (16 : ℝ) * 5 := mul_le_mul hcenter ht5 ht (by norm_num)
      _ = 80 := by norm_num
  have hwEq : rcEmbed (calibrationRatArgument n) = ((1 / 128 : ℝ) : ℂ) * v :=
    calibration_rat_argument_cast n
  have hw : ‖rcEmbed (calibrationRatArgument n)‖ ≤ 1 := by
    rw [hwEq, norm_mul, Complex.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 128)]
    linarith
  have hwr : (rcEmbed (calibrationRatArgument n)).re ≤ 0 := by
    rw [hwEq]
    simp only [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero]
    linarith
  have hT := rc_rounded_exp_enclosure (calibrationRatArgument n) hw hwr
  have he : (128 : ℂ) * rcEmbed (calibrationRatArgument n) = v := by
    rw [hwEq, ← mul_assoc]
    norm_num [Complex.ofReal_div]
  rw [he] at hT
  change ‖Complex.exp v - rcEmbed (calibrationDirichletRat n)‖ ≤ _ at hT
  have htri := norm_add_le (Complex.exp z - Complex.exp v)
    (Complex.exp v - rcEmbed (calibrationDirichletRat n))
  rw [sub_add_sub_cancel] at htri
  change ‖Complex.exp z - rcEmbed (calibrationDirichletRat n)‖ ≤ _
  linarith only [hE, hT, htri]

#print axioms rc_embed_add
#print axioms rc_embed_mul
#print axioms rc_embed_scale
#print axioms rc_embed_pow
#print axioms rc_embed_taylor
#print axioms rc_round_scalar_error
#print axioms rc_round_error
#print axioms rc_rounded_square_error
#print axioms rc_rounded_exp_enclosure
#print axioms calibration_rat_argument_cast
#print axioms calibration_dirichlet_computable_enclosure

end IRHR
