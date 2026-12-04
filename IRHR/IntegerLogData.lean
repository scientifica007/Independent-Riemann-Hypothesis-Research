import IRHR.GridCertificate

set_option warningAsError true

open scoped BigOperators
open Finset

namespace IRHR

/-- Common multiple of the sixteen odd denominators. -/
def logWeight (j : ℕ) : ℤ :=
  4512611027925 / (2 * (j : ℤ) + 1)

def logNumeratorPartial (a b : ℤ) : ℕ → ℤ
  | 0 => 0
  | j+1 => logNumeratorPartial a b j +
      2 * logWeight j * a^(2*j+1) * b^(31-(2*j+1))

def logDenominator (b : ℤ) : ℤ := 4512611027925 * b^31

def logIntegerRatio (a b : ℤ) : ℚ :=
  (logNumeratorPartial a b 16 : ℚ) / (logDenominator b : ℚ)

theorem log_weight_identity (j : ℕ) (hj : j < 16) :
    (logWeight j : ℚ) * (2*(j : ℚ)+1) = 4512611027925 := by
  interval_cases j <;> norm_num [logWeight]

theorem log_numerator_cast (a b : ℤ) (m : ℕ) :
    (logNumeratorPartial a b m : ℚ) =
      ∑ j ∈ range m, (2 : ℚ) * (logWeight j : ℚ) *
        (a : ℚ)^(2*j+1) * (b : ℚ)^(31-(2*j+1)) := by
  induction m with
  | zero => simp [logNumeratorPartial]
  | succ m ih =>
    rw [logNumeratorPartial, Int.cast_add, ih, Finset.sum_range_succ]
    push_cast

theorem log_integer_ratio_sum (a b : ℤ) (hb : b ≠ 0) :
    2 * (∑ j ∈ range 16, ((a : ℚ)/(b : ℚ))^(2*j+1) / (2*(j : ℚ)+1)) =
      logIntegerRatio a b := by
  have hb' : (b : ℚ) ≠ 0 := by exact_mod_cast hb
  have hD : (logDenominator b : ℚ) = (4512611027925 : ℚ) * (b : ℚ)^31 := by
    simp [logDenominator]
  rw [logIntegerRatio, log_numerator_cast, hD, Finset.sum_div, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  have hj' := Finset.mem_range.mp hj
  have hn : (2*(j : ℚ)+1) ≠ 0 := ne_of_gt (by positivity)
  have hw : (logWeight j : ℚ) = 4512611027925 / (2*(j : ℚ)+1) :=
    (eq_div_iff hn).2 (log_weight_identity j hj')
  have he : (2*j+1)+(31-(2*j+1)) = (31 : ℕ) := by omega
  have hp : (b : ℚ)^31 = (b : ℚ)^(2*j+1) * (b : ℚ)^(31-(2*j+1)) := by
    rw [← pow_add, he]
  rw [hw, div_pow, hp]
  field_simp [hb', hn] <;> ring

theorem normalized_log_integer_ratio (n d : ℤ) (hd : d ≠ 0)
    (hnd : n+d ≠ 0) :
    normalizedLogRat ((n : ℚ)/(d : ℚ)) = logIntegerRatio (n-d) (n+d) := by
  have hd' : (d : ℚ) ≠ 0 := by exact_mod_cast hd
  have hnd' : (n : ℚ)+(d : ℚ) ≠ 0 := by exact_mod_cast hnd
  have hplus : (n : ℚ)/(d : ℚ)+1 = ((n : ℚ)+(d : ℚ))/(d : ℚ) := by
    field_simp [hd'] <;> ring
  have hminus : (n : ℚ)/(d : ℚ)-1 = ((n : ℚ)-(d : ℚ))/(d : ℚ) := by
    field_simp [hd'] <;> ring
  have he : (((n : ℚ)/(d : ℚ)-1)/((n : ℚ)/(d : ℚ)+1)) =
      ((n-d : ℤ) : ℚ)/((n+d : ℤ) : ℚ) := by
    rw [hplus, hminus]
    push_cast
    field_simp [hd', hnd'] <;> ring
  unfold normalizedLogRat
  rw [he]
  exact log_integer_ratio_sum (n-d) (n+d) hnd

def calibrationLogInteger (n : ℕ) : ℚ :=
  let k := Nat.log 2 n
  let d : ℤ := 2^k
  (k : ℚ) * logIntegerRatio 1 3 +
    logIntegerRatio ((n : ℤ)-d) ((n : ℤ)+d)

theorem calibration_log_integer_eq (n : ℕ) :
    calibrationLogInteger n = calibrationLogRat n := by
  have h2 : normalizedLogRat 2 = logIntegerRatio 1 3 := by
    have h := normalized_log_integer_ratio 2 1 (by norm_num) (by norm_num)
    norm_num at h
    exact h
  have hd : (2 : ℤ)^Nat.log 2 n ≠ 0 := pow_ne_zero _ (by norm_num)
  have hnd : (n : ℤ)+(2 : ℤ)^Nat.log 2 n ≠ 0 := ne_of_gt (by positivity)
  have hn := normalized_log_integer_ratio (n : ℤ) ((2 : ℤ)^Nat.log 2 n) hd hnd
  push_cast at hn
  unfold calibrationLogInteger calibrationLogRat
  rw [h2, hn]

/-- External numerator and denominator require checked integer equalities. -/
theorem log_ratio_from_integer_certificate (a b N Q : ℤ)
    (hN : logNumeratorPartial a b 16 = N)
    (hQ : logDenominator b = Q) :
    logIntegerRatio a b = (N : ℚ)/(Q : ℚ) := by
  rw [logIntegerRatio, hN, hQ]

theorem log_integer_pilot_2 :
    logNumeratorPartial 1 3 16 = 1932022846636618564260061056 ∧
    logDenominator 3 = 2787319779726827946846219975 := by
  constructor
  · norm_num [logNumeratorPartial, logWeight]
  · norm_num [logDenominator]

theorem log_integer_pilot_3 :
    logNumeratorPartial 1 5 16 = 8520233995689567755175156837161600 ∧
    logDenominator 5 = 21013482603826560080051422119140625 := by
  constructor
  · norm_num [logNumeratorPartial, logWeight]
  · norm_num [logDenominator]

theorem log_integer_pilot_5 :
    logNumeratorPartial 1 9 16 = 384175825886965898795344795051793676981504 ∧
    logDenominator 9 = 1721653274873292859730305796744428723241325 := by
  constructor
  · norm_num [logNumeratorPartial, logWeight]
  · norm_num [logDenominator]

theorem log_integer_pilot_127 :
    logNumeratorPartial 63 191 16 = 159347609903371655272866029891402133197622897157062975584047061962350600763693650432 ∧
    logDenominator 191 = 232521055156262979188372277784808565523669290939188858232183170519881845749686893675 := by
  constructor
  · norm_num [logNumeratorPartial, logWeight]
  · norm_num [logDenominator]

theorem log_integer_pilot_128 :
    logNumeratorPartial 0 256 16 = 0 ∧
    logDenominator 256 = 2041111948589018616791448607165077753567431037400645519994818275114788708119435070668800 := by
  constructor
  · norm_num [logNumeratorPartial, logWeight]
  · norm_num [logDenominator]

#print axioms log_weight_identity
#print axioms log_numerator_cast
#print axioms log_integer_ratio_sum
#print axioms normalized_log_integer_ratio
#print axioms calibration_log_integer_eq
#print axioms log_ratio_from_integer_certificate
#print axioms log_integer_pilot_2
#print axioms log_integer_pilot_3
#print axioms log_integer_pilot_5
#print axioms log_integer_pilot_127
#print axioms log_integer_pilot_128

end IRHR
