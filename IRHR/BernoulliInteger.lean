import IRHR.PoleGridTable

set_option warningAsError true

open scoped BigOperators
open Finset

namespace IRHR

/-- Exact rational decoding of an integer convolution with fixed denominators. -/
theorem grid_convolution_rat_decode (a b : ℕ → GridComplex) (d e : ℤ)
    (hd : d ≠ 0) (he : e ≠ 0) (j m : ℕ) :
    rcConvolutionPartial (fun i => intPairRat (a i) d)
      (fun i => intPairRat (b i) e) j m =
      intPairRat (gridConvolution a b j m) (d*e) := by
  induction m with
  | zero => norm_num [rcConvolutionPartial, gridConvolution, intPairRat]
  | succ m ih =>
    rw [rcConvolutionPartial, gridConvolution, ih,
      ← int_pair_rat_mul (a m) (b (j-m)) d e hd he, ← int_pair_rat_add]

def gridPolyMul (a b : ℕ → GridComplex) (j : ℕ) : GridComplex :=
  gridConvolution a b j (j+1)

theorem grid_poly_mul_decode (a b : ℕ → GridComplex) (d e : ℤ)
    (hd : d ≠ 0) (he : e ≠ 0) (f g : ℕ → RatComplex)
    (hf : ∀ j, f j = intPairRat (a j) d)
    (hg : ∀ j, g j = intPairRat (b j) e) (j : ℕ) :
    rcPolyMul f g j = intPairRat (gridPolyMul a b j) (d*e) := by
  rw [rcPolyMul, funext hf, funext hg, gridPolyMul]
  exact grid_convolution_rat_decode a b d e hd he j (j+1)

/-- Each affine factor has denominator 100. -/
def bernoulliAffineGrid (k j : ℕ) : GridComplex :=
  if j < 2 then (if j = 0 then (125+100*(k : ℤ),1400) else (74,0)) else (0,0)

theorem bernoulli_affine_decode (k j : ℕ) :
    calibrationBernoulliAffineRat k j = intPairRat (bernoulliAffineGrid k j) 100 := by
  by_cases hj : j < 2
  · by_cases h0 : j = 0
    · apply Prod.ext <;> norm_num [calibrationBernoulliAffineRat, rcAffine,
        bernoulliAffineGrid, intPairRat, hj, h0]
      all_goals ring
    · norm_num [calibrationBernoulliAffineRat, rcAffine, bernoulliAffineGrid,
        intPairRat, hj, h0]
  · norm_num [calibrationBernoulliAffineRat, rcAffine, bernoulliAffineGrid, intPairRat, hj]

def bernoulliP02Grid : ℕ → GridComplex :=
  gridPolyMul (bernoulliAffineGrid 0) (bernoulliAffineGrid 1)

def bernoulliP03Grid : ℕ → GridComplex :=
  gridPolyMul bernoulliP02Grid (bernoulliAffineGrid 2)

def bernoulliP04Grid : ℕ → GridComplex :=
  gridPolyMul bernoulliP03Grid (bernoulliAffineGrid 3)

def bernoulliP05Grid : ℕ → GridComplex :=
  gridPolyMul bernoulliP04Grid (bernoulliAffineGrid 4)

theorem bernoulli_p02_decode (j : ℕ) :
    rcPolyMul (calibrationBernoulliAffineRat 0) (calibrationBernoulliAffineRat 1) j =
      intPairRat (bernoulliP02Grid j) (100^2) := by
  unfold bernoulliP02Grid
  simpa only [pow_two] using
    grid_poly_mul_decode (bernoulliAffineGrid 0) (bernoulliAffineGrid 1) 100 100
      (by norm_num) (by norm_num) _ _ (bernoulli_affine_decode 0)
      (bernoulli_affine_decode 1) j

theorem bernoulli_p03_decode (j : ℕ) :
    calibrationBernoulliP03 j = intPairRat (bernoulliP03Grid j) (100^3) := by
  unfold calibrationBernoulliP03 bernoulliP03Grid
  simpa only [show (100 : ℤ)^3 = 100^2*100 by decide] using
    grid_poly_mul_decode bernoulliP02Grid (bernoulliAffineGrid 2) (100^2) 100
      (by norm_num) (by norm_num) _ _ bernoulli_p02_decode
      (bernoulli_affine_decode 2) j

theorem bernoulli_p04_decode (j : ℕ) :
    rcPolyMul calibrationBernoulliP03 (calibrationBernoulliAffineRat 3) j =
      intPairRat (bernoulliP04Grid j) (100^4) := by
  unfold bernoulliP04Grid
  simpa only [show (100 : ℤ)^4 = 100^3*100 by decide] using
    grid_poly_mul_decode bernoulliP03Grid (bernoulliAffineGrid 3) (100^3) 100
      (by norm_num) (by norm_num) _ _ bernoulli_p03_decode
      (bernoulli_affine_decode 3) j

theorem bernoulli_p05_decode (j : ℕ) :
    calibrationBernoulliP05 j = intPairRat (bernoulliP05Grid j) (100^5) := by
  unfold calibrationBernoulliP05 bernoulliP05Grid
  simpa only [show (100 : ℤ)^5 = 100^4*100 by decide] using
    grid_poly_mul_decode bernoulliP04Grid (bernoulliAffineGrid 4) (100^4) 100
      (by norm_num) (by norm_num) _ _ bernoulli_p04_decode
      (bernoulli_affine_decode 4) j

def bernoulliConstGrid (j : ℕ) : GridComplex :=
  if j = 0 then (1,0) else (0,0)

theorem bernoulli_const_decode (j : ℕ) :
    rcConstCoeff (1/2) j = intPairRat (bernoulliConstGrid j) 2 := by
  by_cases h : j = 0 <;> norm_num [rcConstCoeff, bernoulliConstGrid, intPairRat, h]

/-- Common denominator: 30240 * 128^5 * 100^5. No grid rounding here. -/
def bernoulliDenom : ℤ := 10390384882483200000000000

theorem bernoulli_denom_pos : 0 < bernoulliDenom := by
  decide

def bernoulliIntNumerator (j : ℕ) : GridComplex :=
  gridAdd (gridAdd (intPairScale 5195192441241600000000000 (bernoulliConstGrid j))
    (intPairScale 67645734912000000000 (bernoulliAffineGrid 0 j)))
    (gridAdd (intPairScale (-6881280000) (bernoulliP03Grid j))
      (bernoulliP05Grid j))

theorem bernoulli_integer_decode (j : ℕ) :
    calibrationBernoulliRat j = intPairRat (bernoulliIntNumerator j) bernoulliDenom := by
  rw [calibrationBernoulliRat, bernoulli_const_decode, bernoulli_affine_decode,
    bernoulli_p03_decode, bernoulli_p05_decode]
  apply Prod.ext <;> simp only [rcAdd, rcScale, intPairRat, bernoulliIntNumerator,
    gridAdd, intPairScale, Int.cast_add, Int.cast_mul, Int.cast_neg,
    Int.cast_ofNat, bernoulliDenom]
  all_goals ring

theorem rc_embed_injective_exact : Function.Injective rcEmbed := by
  intro a b h
  apply Prod.ext
  · have hr := congrArg Complex.re h
    change (a.1 : ℝ) = (b.1 : ℝ) at hr
    exact_mod_cast hr
  · have hi := congrArg Complex.im h
    change (a.2 : ℝ) = (b.2 : ℝ) at hi
    exact_mod_cast hi

theorem bernoulli_rat_zero_tail (j : ℕ) (hj : 6 ≤ j) :
    calibrationBernoulliRat j = (0,0) := by
  apply rc_embed_injective_exact
  rw [calibration_bernoulli_support j (by omega)]
  apply Complex.ext <;> norm_num [rcEmbed]

def bernoulliNumeratorData : List GridComplex :=
  [(5203657204807198251953125,94721546988445234375000), (5008707307740819531250,-963674657925000000), (-25538308770875000,-158391053471000000), (-2795994440470000,3687538400000), (48728186000,209906032000), (2219006624,0)]

def bernoulliNumeratorTable (j : ℕ) : GridComplex :=
  if j < 6 then gridRowAt bernoulliNumeratorData j else (0,0)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem bernoulli_numerator_table_small (j : ℕ) (hj : j < 6) :
    bernoulliIntNumerator j = bernoulliNumeratorTable j := by
  interval_cases j <;> decide

theorem bernoulli_table_decode (j : ℕ) :
    calibrationBernoulliRat j = intPairRat (bernoulliNumeratorTable j) bernoulliDenom := by
  by_cases hj : j < 6
  · rw [bernoulli_integer_decode, bernoulli_numerator_table_small j hj]
  · rw [bernoulli_rat_zero_tail j (by omega), bernoulliNumeratorTable, if_neg hj]
    norm_num [intPairRat]

theorem bernoulli_table_cast (j : ℕ) :
    rcEmbed (intPairRat (bernoulliNumeratorTable j) bernoulliDenom) =
      (emBernoulliSeries 128 (calibrationCenter 14) calibrationRadius).coeff j := by
  rw [← bernoulli_table_decode]
  exact calibration_bernoulli_cast j

#print axioms grid_convolution_rat_decode
#print axioms grid_poly_mul_decode
#print axioms bernoulli_affine_decode
#print axioms bernoulli_p02_decode
#print axioms bernoulli_p03_decode
#print axioms bernoulli_p04_decode
#print axioms bernoulli_p05_decode
#print axioms bernoulli_const_decode
#print axioms bernoulli_denom_pos
#print axioms bernoulli_integer_decode
#print axioms rc_embed_injective_exact
#print axioms bernoulli_rat_zero_tail
#print axioms bernoulli_numerator_table_small
#print axioms bernoulli_table_decode
#print axioms bernoulli_table_cast

end IRHR
