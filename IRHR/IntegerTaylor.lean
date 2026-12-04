import IRHR.LogTable

set_option warningAsError true

namespace IRHR

/-- Signed Gaussian-integer numerator and a common integer denominator. -/
def intPairRat (a : GridComplex) (b : ℤ) : RatComplex :=
  ((a.1 : ℚ)/(b : ℚ), (a.2 : ℚ)/(b : ℚ))

def intPairScale (k : ℤ) (a : GridComplex) : GridComplex :=
  (k*a.1,k*a.2)

def intPairPow (a : GridComplex) : ℕ → GridComplex
  | 0 => (1,0)
  | k+1 => gridMul (intPairPow a k) a

theorem int_pair_rat_mul (a c : GridComplex) (b d : ℤ)
    (hb : b ≠ 0) (hd : d ≠ 0) :
    intPairRat (gridMul a c) (b*d) =
      rcMul (intPairRat a b) (intPairRat c d) := by
  have hb' : (b : ℚ) ≠ 0 := by exact_mod_cast hb
  have hd' : (d : ℚ) ≠ 0 := by exact_mod_cast hd
  apply Prod.ext
  · simp only [intPairRat, gridMul, rcMul, Int.cast_mul, Int.cast_sub]
    field_simp [hb', hd']
    ring
  · simp only [intPairRat, gridMul, rcMul, Int.cast_mul, Int.cast_add]
    field_simp [hb', hd']
    ring

theorem int_pair_pow_eq (a : GridComplex) (b : ℤ) (hb : b ≠ 0) (k : ℕ) :
    rcPow (intPairRat a b) k = intPairRat (intPairPow a k) (b^k) := by
  induction k with
  | zero => norm_num [rcPow, intPairPow, intPairRat]
  | succ k ih =>
    rw [rcPow, intPairPow, ih, pow_succ,
      int_pair_rat_mul _ _ _ _ (pow_ne_zero _ hb) hb]

/-- The degree-m Taylor numerator over m! b^m, with no intermediate
    rational normalization. The next term is the Gaussian power a^(m+1). -/
def intTaylorNumerator (a : GridComplex) (b : ℤ) : ℕ → GridComplex
  | 0 => (1,0)
  | m+1 => gridAdd
      (intPairScale ((m+1 : ℕ) : ℤ) (intPairScale b (intTaylorNumerator a b m)))
      (intPairPow a (m+1))

def intTaylorDenominator (b : ℤ) (m : ℕ) : ℤ :=
  (m.factorial : ℤ) * b^m

theorem int_taylor_decode (a : GridComplex) (b : ℤ) (hb : b ≠ 0) (m : ℕ) :
    rcTaylor (intPairRat a b) (m+1) =
      intPairRat (intTaylorNumerator a b m) (intTaylorDenominator b m) := by
  have hb' : (b : ℚ) ≠ 0 := by exact_mod_cast hb
  induction m with
  | zero =>
    norm_num [rcTaylor, rcAdd, rcScale, rcPow, intPairRat,
      intTaylorNumerator, intTaylorDenominator]
  | succ m ih =>
    have hf : (m.factorial : ℚ) ≠ 0 := by
      exact_mod_cast Nat.factorial_ne_zero m
    have hm : (m : ℚ)+1 ≠ 0 := by positivity
    rw [rcTaylor, ih, int_pair_pow_eq a b hb (m+1)]
    apply Prod.ext
    · simp only [intPairRat, rcAdd, rcScale, intTaylorNumerator, gridAdd,
        intPairScale, intTaylorDenominator, Nat.factorial_succ,
        Int.cast_add, Int.cast_mul, Int.cast_pow, Int.cast_natCast,
        Nat.cast_mul, Nat.cast_succ, pow_succ]
      field_simp [hb', hf, hm]
      ring
    · simp only [intPairRat, rcAdd, rcScale, intTaylorNumerator, gridAdd,
        intPairScale, intTaylorDenominator, Nat.factorial_succ,
        Int.cast_add, Int.cast_mul, Int.cast_pow, Int.cast_natCast,
        Nat.cast_mul, Nat.cast_succ, pow_succ]
      field_simp [hb', hf, hm]
      ring

/-- Integer interval certificate for floor rounding, valid for both signs. -/
theorem integer_floor_certificate (p q k : ℤ) (hq : 0 < q)
    (hl : k*q ≤ p*10^18) (hu : p*10^18 < (k+1)*q) :
    ⌊((p : ℚ)/(q : ℚ))*10^18⌋ = k := by
  have hq' : (0 : ℚ) < (q : ℚ) := by exact_mod_cast hq
  apply Int.floor_eq_iff.mpr
  constructor
  · rw [div_mul_eq_mul_div]
    apply (le_div_iff₀ hq').2
    exact_mod_cast hl
  · rw [div_mul_eq_mul_div]
    apply (div_lt_iff₀ hq').2
    exact_mod_cast hu

theorem grid_encode_integer_certificate (a g : GridComplex) (q : ℤ)
    (hq : 0 < q)
    (hrl : g.1*q ≤ a.1*10^18) (hru : a.1*10^18 < (g.1+1)*q)
    (hil : g.2*q ≤ a.2*10^18) (hiu : a.2*10^18 < (g.2+1)*q) :
    gridEncode (intPairRat a q) = g := by
  apply Prod.ext
  · exact integer_floor_certificate a.1 q g.1 hq hrl hru
  · exact integer_floor_certificate a.2 q g.2 hq hil hiu

theorem log_table_denominator_pos (n : ℕ) (hl : 1 ≤ n) (hu : n ≤ 128) :
    0 < (logTablePair n).2 := by
  rw [← (log_table_integer_certificate n hl hu).2, logDenominator]
  positivity

/-- Combine the two certified log ratios without a rational normalization. -/
def logTableFullNumerator (n : ℕ) : ℤ :=
  (Nat.log 2 n : ℤ)*1932022846636618564260061056*(logTablePair n).2 +
    2787319779726827946846219975*(logTablePair n).1

def logTableFullDenominator (n : ℕ) : ℤ :=
  2787319779726827946846219975*(logTablePair n).2

def calibrationArgumentNumerator (n : ℕ) : GridComplex :=
  (-5*logTableFullNumerator n,-56*logTableFullNumerator n)

def calibrationArgumentDenominator (n : ℕ) : ℤ :=
  512*logTableFullDenominator n

theorem calibration_argument_integer_eq (n : ℕ) (hl : 1 ≤ n) (hu : n ≤ 128) :
    intPairRat (calibrationArgumentNumerator n) (calibrationArgumentDenominator n) =
      calibrationRatArgument n := by
  have hq : ((logTablePair n).2 : ℚ) ≠ 0 := by
    exact_mod_cast (log_table_denominator_pos n hl hu).ne'
  unfold calibrationRatArgument
  rw [← calibration_log_table_eq n hl hu]
  apply Prod.ext
  · simp only [intPairRat, calibrationArgumentNumerator, calibrationArgumentDenominator,
      logTableFullNumerator, logTableFullDenominator, calibrationLogTable,
      Int.cast_add, Int.cast_mul, Int.cast_neg, Int.cast_natCast]
    push_cast
    field_simp [hq]
    ring
  · simp only [intPairRat, calibrationArgumentNumerator, calibrationArgumentDenominator,
      logTableFullNumerator, logTableFullDenominator, calibrationLogTable,
      Int.cast_add, Int.cast_mul, Int.cast_neg, Int.cast_natCast]
    push_cast
    field_simp [hq]
    ring

theorem calibration_argument_denominator_pos (n : ℕ) (hl : 1 ≤ n) (hu : n ≤ 128) :
    0 < calibrationArgumentDenominator n := by
  have h := log_table_denominator_pos n hl hu
  unfold calibrationArgumentDenominator logTableFullDenominator
  positivity

theorem integer_taylor_grid_certificate (a g : GridComplex) (b : ℤ)
    (hb : 0 < b)
    (hrl : g.1*intTaylorDenominator b 23 ≤ (intTaylorNumerator a b 23).1*10^18)
    (hru : (intTaylorNumerator a b 23).1*10^18 < (g.1+1)*intTaylorDenominator b 23)
    (hil : g.2*intTaylorDenominator b 23 ≤ (intTaylorNumerator a b 23).2*10^18)
    (hiu : (intTaylorNumerator a b 23).2*10^18 < (g.2+1)*intTaylorDenominator b 23) :
    gridEncode (rcTaylor (intPairRat a b) 24) = g := by
  rw [show (24 : ℕ) = 23+1 by decide, int_taylor_decode a b hb.ne' 23]
  apply grid_encode_integer_certificate _ _ _ _ hrl hru hil hiu
  unfold intTaylorDenominator
  positivity

/-- A checked integer certificate gives exactly the first rounded Taylor grid
    of the existing rational algorithm at the actual calibration argument. -/
theorem calibration_initial_grid_certificate (n : ℕ) (hl : 1 ≤ n) (hu : n ≤ 128)
    (g : GridComplex)
    (hrl : g.1*intTaylorDenominator (calibrationArgumentDenominator n) 23 ≤
      (intTaylorNumerator (calibrationArgumentNumerator n) (calibrationArgumentDenominator n) 23).1*10^18)
    (hru : (intTaylorNumerator (calibrationArgumentNumerator n) (calibrationArgumentDenominator n) 23).1*10^18 <
      (g.1+1)*intTaylorDenominator (calibrationArgumentDenominator n) 23)
    (hil : g.2*intTaylorDenominator (calibrationArgumentDenominator n) 23 ≤
      (intTaylorNumerator (calibrationArgumentNumerator n) (calibrationArgumentDenominator n) 23).2*10^18)
    (hiu : (intTaylorNumerator (calibrationArgumentNumerator n) (calibrationArgumentDenominator n) 23).2*10^18 <
      (g.2+1)*intTaylorDenominator (calibrationArgumentDenominator n) 23) :
    gridEncode (rcTaylor (calibrationRatArgument n) 24) = g := by
  rw [← calibration_argument_integer_eq n hl hu]
  exact integer_taylor_grid_certificate _ _ _
    (calibration_argument_denominator_pos n hl hu) hrl hru hil hiu

/-- Small signed, non-real pilot at w = -1/4 - i/2. -/
set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem integer_taylor_pilot :
    gridEncode (rcTaylor (intPairRat (-1,-2) 4) 24) =
      (683461986410031898,-373376984889383342) := by
  apply integer_taylor_grid_certificate _ _ _ (by norm_num)
  all_goals decide

#print axioms int_pair_rat_mul
#print axioms int_pair_pow_eq
#print axioms int_taylor_decode
#print axioms integer_floor_certificate
#print axioms grid_encode_integer_certificate
#print axioms log_table_denominator_pos
#print axioms calibration_argument_integer_eq
#print axioms calibration_argument_denominator_pos
#print axioms integer_taylor_grid_certificate
#print axioms calibration_initial_grid_certificate
#print axioms integer_taylor_pilot

end IRHR
