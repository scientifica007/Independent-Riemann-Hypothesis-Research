import IRHR.PoleCorrection

set_option warningAsError true

open scoped BigOperators
open Finset

namespace IRHR

theorem scalar_add_coeff (p q : FormalMultilinearSeries ℂ ℂ ℂ) (j : ℕ) :
    (p + q).coeff j = p.coeff j + q.coeff j := by
  simp only [FormalMultilinearSeries.coeff, FormalMultilinearSeries.add_apply,
    ContinuousMultilinearMap.add_apply]

theorem scalar_sub_coeff (p q : FormalMultilinearSeries ℂ ℂ ℂ) (j : ℕ) :
    (p - q).coeff j = p.coeff j - q.coeff j := by
  simp only [FormalMultilinearSeries.coeff, FormalMultilinearSeries.sub_apply,
    ContinuousMultilinearMap.sub_apply]

theorem scalar_sum_coeff {ι : Type*} (I : Finset ι)
    (p : ι → FormalMultilinearSeries ℂ ℂ ℂ) (j : ℕ) :
    (∑ i ∈ I, p i).coeff j = ∑ i ∈ I, (p i).coeff j := by
  classical
  induction I using Finset.induction_on with
  | empty =>
    simp only [Finset.sum_empty, FormalMultilinearSeries.coeff,
      FormalMultilinearSeries.zero_apply, ContinuousMultilinearMap.zero_apply]
  | insert i I hi ih =>
    simp only [Finset.sum_insert hi, scalar_add_coeff, ih]

def rcAffine (u v : RatComplex) (j : ℕ) : RatComplex :=
  if j < 2 then (if j = 0 then u else v) else (0, 0)

def rcConstCoeff (q : ℚ) (j : ℕ) : RatComplex :=
  if j = 0 then (q, 0) else (0, 0)

def rcPolyMul (a b : ℕ → RatComplex) (j : ℕ) : RatComplex :=
  rcConvolutionPartial a b j (j+1)

theorem rc_affine_cast (u v : RatComplex) (j : ℕ) :
    rcEmbed (rcAffine u v j) =
      (scalarAffineSeries (rcEmbed u) (rcEmbed v)).coeff j := by
  simp only [rcAffine, scalarAffineSeries, FormalMultilinearSeries.coeff_ofScalars]
  by_cases hj : j < 2
  · by_cases h0 : j = 0
    · subst j
      norm_num
    · simp only [hj, h0, if_true, if_false]
  · simp only [hj, if_false]
    apply Complex.ext <;> norm_num [rcEmbed]

theorem rc_const_coeff_cast (q : ℚ) (j : ℕ) :
    rcEmbed (rcConstCoeff q j) =
      (constFormalMultilinearSeries ℂ ℂ ((q : ℝ) : ℂ)).coeff j := by
  by_cases h : j = 0
  · subst j
    simp only [rcConstCoeff, if_pos rfl, FormalMultilinearSeries.coeff,
      constFormalMultilinearSeries, ContinuousMultilinearMap.uncurry0_apply]
    apply Complex.ext <;> simp [rcEmbed]
  · simp only [rcConstCoeff, h, if_false, FormalMultilinearSeries.coeff,
      constFormalMultilinearSeries_apply h, ContinuousMultilinearMap.zero_apply]
    apply Complex.ext <;> norm_num [rcEmbed]

theorem rc_poly_mul_cast (a b : ℕ → RatComplex)
    (p q : FormalMultilinearSeries ℂ ℂ ℂ)
    (ha : ∀ j, rcEmbed (a j) = p.coeff j)
    (hb : ∀ j, rcEmbed (b j) = q.coeff j) (j : ℕ) :
    rcEmbed (rcPolyMul a b j) = (scalarSeriesMul p q).coeff j := by
  rw [rcPolyMul, rc_convolution_partial_cast, scalar_series_mul_coeff]
  simp only [ha, hb]

theorem rc_poly_mul_support (a b : ℕ → RatComplex) (d e j : ℕ)
    (ha : ∀ k, d < k → rcEmbed (a k) = 0)
    (hb : ∀ k, e < k → rcEmbed (b k) = 0) (hj : d+e < j) :
    rcEmbed (rcPolyMul a b j) = 0 := by
  rw [rcPolyMul, rc_convolution_partial_cast]
  apply Finset.sum_eq_zero
  intro i hi
  have hi' := Finset.mem_range.mp hi
  by_cases h : d < i
  · rw [ha i h, zero_mul]
  · have hk : e < j-i := by omega
    rw [hb _ hk, mul_zero]

def calibrationBernoulliAffineRat (k : ℕ) : ℕ → RatComplex :=
  rcAffine (5 / 4 + (k : ℚ), 14) (37 / 50, 0)

theorem calibration_bernoulli_affine_cast (k j : ℕ) :
    rcEmbed (calibrationBernoulliAffineRat k j) =
      (scalarAffineSeries (calibrationCenter 14 + (k : ℂ))
        (calibrationRadius : ℂ)).coeff j := by
  unfold calibrationBernoulliAffineRat
  rw [rc_affine_cast]
  have hu : rcEmbed (5 / 4 + (k : ℚ), 14) = calibrationCenter 14 + (k : ℂ) := by
    apply Complex.ext <;>
      simp [rcEmbed, calibrationCenter, Complex.add_re, Complex.add_im,
        Complex.mul_re, Complex.mul_im]
  have hv : rcEmbed (37 / 50, 0) = (calibrationRadius : ℂ) := by
    apply Complex.ext <;> norm_num [rcEmbed, calibrationRadius]
  rw [hu, hv]

theorem calibration_bernoulli_affine_support (k j : ℕ) (hj : 1 < j) :
    rcEmbed (calibrationBernoulliAffineRat k j) = 0 := by
  have h : ¬ j < 2 := by omega
  simp only [calibrationBernoulliAffineRat, rcAffine, h, if_false]
  apply Complex.ext <;> norm_num [rcEmbed]

def calibrationBernoulliP03 : ℕ → RatComplex :=
  rcPolyMul (rcPolyMul (calibrationBernoulliAffineRat 0)
    (calibrationBernoulliAffineRat 1)) (calibrationBernoulliAffineRat 2)

def calibrationBernoulliP05 : ℕ → RatComplex :=
  rcPolyMul (rcPolyMul calibrationBernoulliP03
    (calibrationBernoulliAffineRat 3)) (calibrationBernoulliAffineRat 4)

def calibrationBernoulliRat (j : ℕ) : RatComplex :=
  rcAdd (rcAdd (rcConstCoeff (1/2) j)
    (rcScale (1 / (12 * 128 : ℚ)) (calibrationBernoulliAffineRat 0 j)))
    (rcAdd (rcScale (-1 / (720 * 128^3 : ℚ)) (calibrationBernoulliP03 j))
      (rcScale (1 / (30240 * 128^5 : ℚ)) (calibrationBernoulliP05 j)))

theorem calibration_bernoulli_cast (j : ℕ) :
    rcEmbed (calibrationBernoulliRat j) =
      (emBernoulliSeries 128 (calibrationCenter 14) calibrationRadius).coeff j := by
  let P (k : ℕ) := scalarAffineSeries (calibrationCenter 14 + (k : ℂ))
    (calibrationRadius : ℂ)
  have hP : ∀ k i, rcEmbed (calibrationBernoulliAffineRat k i) = (P k).coeff i :=
    calibration_bernoulli_affine_cast
  have h3 : ∀ i, rcEmbed (calibrationBernoulliP03 i) =
      (scalarSeriesMul (scalarSeriesMul (P 0) (P 1)) (P 2)).coeff i := by
    intro i
    unfold calibrationBernoulliP03
    exact rc_poly_mul_cast _ _ _ _
      (rc_poly_mul_cast _ _ _ _ (hP 0) (hP 1)) (hP 2) i
  have h5 : ∀ i, rcEmbed (calibrationBernoulliP05 i) =
      (scalarSeriesMul (scalarSeriesMul
        (scalarSeriesMul (scalarSeriesMul (P 0) (P 1)) (P 2)) (P 3)) (P 4)).coeff i := by
    intro i
    unfold calibrationBernoulliP05
    exact rc_poly_mul_cast _ _ _ _
      (rc_poly_mul_cast _ _ _ _ h3 (hP 3)) (hP 4) i
  rw [calibrationBernoulliRat]
  simp only [rc_embed_add, rc_embed_scale, rc_const_coeff_cast, hP, h3, h5]
  unfold emBernoulliSeries
  simp only [scalar_add_coeff, scalar_sub_coeff, scalar_const_mul_coeff]
  simp only [P, Nat.cast_zero, add_zero, Nat.cast_one, Nat.cast_ofNat]
  have hhalf : ((((1 / 2 : ℚ) : ℝ) : ℂ)) = (1/2 : ℂ) := by norm_num
  rw [hhalf]
  push_cast
  ring

theorem calibration_bernoulli_support (j : ℕ) (hj : 5 < j) :
    rcEmbed (calibrationBernoulliRat j) = 0 := by
  have h2 : ∀ i, 2 < i → rcEmbed (rcPolyMul (calibrationBernoulliAffineRat 0)
      (calibrationBernoulliAffineRat 1) i) = 0 := by
    intro i hi
    exact rc_poly_mul_support _ _ 1 1 i
      (calibration_bernoulli_affine_support 0) (calibration_bernoulli_affine_support 1) hi
  have h3 : ∀ i, 3 < i → rcEmbed (calibrationBernoulliP03 i) = 0 := by
    intro i hi
    unfold calibrationBernoulliP03
    exact rc_poly_mul_support _ _ 2 1 i h2 (calibration_bernoulli_affine_support 2) hi
  have h4 : ∀ i, 4 < i → rcEmbed (rcPolyMul calibrationBernoulliP03
      (calibrationBernoulliAffineRat 3) i) = 0 := by
    intro i hi
    exact rc_poly_mul_support _ _ 3 1 i h3 (calibration_bernoulli_affine_support 3) hi
  have h5 : rcEmbed (calibrationBernoulliP05 j) = 0 := by
    unfold calibrationBernoulliP05
    exact rc_poly_mul_support _ _ 4 1 j h4 (calibration_bernoulli_affine_support 4) hj
  have h0 : rcEmbed (rcConstCoeff (1/2) j) = 0 := by
    have hn : j ≠ 0 := by omega
    simp only [rcConstCoeff, hn, if_false]
    apply Complex.ext <;> norm_num [rcEmbed]
  simp only [calibrationBernoulliRat, rc_embed_add, rc_embed_scale, h0,
    calibration_bernoulli_affine_support 0 j (by omega : 1 < j), h3 j (by omega : 3 < j),
    h5, mul_zero, add_zero]

/-- Bound a finite convolution without expanding its rational arithmetic. -/
private theorem rc_poly_mul_norm_bound_six (a b : ℕ → RatComplex) (M K : ℝ)
    (hM : 0 ≤ M) (hK : 0 ≤ K)
    (ha : ∀ i < 6, ‖rcEmbed (a i)‖ ≤ M)
    (hb : ∀ i < 6, ‖rcEmbed (b i)‖ ≤ K)
    (j : ℕ) (hj : j < 6) :
    ‖rcEmbed (rcPolyMul a b j)‖ ≤ 6*M*K := by
  rw [rcPolyMul, rc_convolution_partial_cast]
  have hJ : ((j+1 : ℕ) : ℝ) ≤ 6 := by
    exact_mod_cast (show j+1 ≤ 6 by omega)
  calc
    _ ≤ ∑ i ∈ range (j+1), ‖rcEmbed (a i) * rcEmbed (b (j-i))‖ := norm_sum_le _ _
    _ ≤ ∑ _i ∈ range (j+1), M*K := by
      apply Finset.sum_le_sum
      intro i hi
      have hi' := Finset.mem_range.mp hi
      rw [norm_mul]
      exact mul_le_mul (ha i (by omega)) (hb (j-i) (by omega)) (norm_nonneg _) hM
    _ = ((j+1 : ℕ) : ℝ) * (M*K) := by simp [nsmul_eq_mul]
    _ ≤ 6*(M*K) := mul_le_mul_of_nonneg_right hJ (mul_nonneg hM hK)
    _ = _ := by ring

/-- Every affine factor has coefficient norm at most twenty. -/
private theorem calibration_affine_norm_twenty (k : ℕ) (hk : k ≤ 4) (j : ℕ) :
    ‖rcEmbed (calibrationBernoulliAffineRat k j)‖ ≤ 20 := by
  have hc : ‖calibrationCenter 14‖ ≤ 16 := by
    have h := (calibration_disk_geometry 14 0 (by simp)).2.1
    simp [calibrationPoint] at h
    linarith only [h]
  have hk' : ‖(k : ℂ)‖ ≤ 4 := by
    rw [Complex.norm_natCast]
    exact_mod_cast hk
  rw [calibration_bernoulli_affine_cast]
  simp only [scalarAffineSeries, FormalMultilinearSeries.coeff_ofScalars]
  by_cases hi : j < 2
  · rw [if_pos hi]
    by_cases h0 : j = 0
    · rw [if_pos h0]
      exact (norm_add_le _ _).trans (by linarith only [hc, hk'])
    · rw [if_neg h0, Complex.norm_of_nonneg (by norm_num [calibrationRadius] :
        0 ≤ calibrationRadius)]
      norm_num [calibrationRadius]
  · rw [if_neg hi, norm_zero]
    norm_num

/-- Scaling bound, keeping the numerical proof separate from polynomial expansion. -/
private theorem rc_scale_norm_bound (t : ℚ) (a : RatComplex) (M : ℝ)
    (ha : ‖rcEmbed a‖ ≤ M) :
    ‖rcEmbed (rcScale t a)‖ ≤ |(t : ℝ)| * M := by
  rw [rc_embed_scale, norm_mul, Complex.norm_real, Real.norm_eq_abs]
  exact mul_le_mul_of_nonneg_left ha (abs_nonneg _)

/-- A conservative bound for each coefficient, via analytic norm budgets
    rather than reduction of nested rational polynomial computations. -/
theorem calibration_bernoulli_small_norm (j : ℕ) (hj : j < 6) :
    ‖rcEmbed (calibrationBernoulliRat j)‖ ≤ 1 := by
  have hA (k : ℕ) (hk : k ≤ 4) : ∀ i < 6,
      ‖rcEmbed (calibrationBernoulliAffineRat k i)‖ ≤ 20 := by
    intro i _
    exact calibration_affine_norm_twenty k hk i
  have h2 : ∀ i < 6, ‖rcEmbed (rcPolyMul (calibrationBernoulliAffineRat 0)
      (calibrationBernoulliAffineRat 1) i)‖ ≤ 2400 := by
    intro i hi
    exact (rc_poly_mul_norm_bound_six _ _ 20 20 (by norm_num) (by norm_num)
      (hA 0 (by omega)) (hA 1 (by omega)) i hi).trans (by norm_num)
  have h3 : ∀ i < 6, ‖rcEmbed (calibrationBernoulliP03 i)‖ ≤ 288000 := by
    intro i hi
    unfold calibrationBernoulliP03
    exact (rc_poly_mul_norm_bound_six _ _ 2400 20 (by norm_num) (by norm_num)
      h2 (hA 2 (by omega)) i hi).trans (by norm_num)
  have h4 : ∀ i < 6, ‖rcEmbed (rcPolyMul calibrationBernoulliP03
      (calibrationBernoulliAffineRat 3) i)‖ ≤ 34560000 := by
    intro i hi
    exact (rc_poly_mul_norm_bound_six _ _ 288000 20 (by norm_num) (by norm_num)
      h3 (hA 3 (by omega)) i hi).trans (by norm_num)
  have h5 : ∀ i < 6, ‖rcEmbed (calibrationBernoulliP05 i)‖ ≤ 4147200000 := by
    intro i hi
    unfold calibrationBernoulliP05
    exact (rc_poly_mul_norm_bound_six _ _ 34560000 20 (by norm_num) (by norm_num)
      h4 (hA 4 (by omega)) i hi).trans (by norm_num)
  have hconst : ‖rcEmbed (rcConstCoeff (1/2) j)‖ ≤ 1/2 := by
    rw [rc_const_coeff_cast]
    by_cases hj0 : j = 0
    · rw [hj0]
      simp only [FormalMultilinearSeries.coeff, constFormalMultilinearSeries,
        ContinuousMultilinearMap.uncurry0_apply]
      rw [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (by norm_num)]
      norm_num
    · simp only [FormalMultilinearSeries.coeff, constFormalMultilinearSeries_apply hj0,
        ContinuousMultilinearMap.zero_apply, norm_zero]
      norm_num
  have h1 : ‖rcEmbed (rcScale (1 / (12 * 128 : ℚ))
      (calibrationBernoulliAffineRat 0 j))‖ ≤ 1/10 := by
    refine (rc_scale_norm_bound _ _ _ (hA 0 (by omega) j hj)).trans ?_
    rw [abs_of_nonneg (by norm_num)]
    norm_num
  have h3' : ‖rcEmbed (rcScale (-1 / (720 * 128^3 : ℚ))
      (calibrationBernoulliP03 j))‖ ≤ 1/10 := by
    refine (rc_scale_norm_bound _ _ _ (h3 j hj)).trans ?_
    rw [abs_of_nonpos (by norm_num)]
    norm_num
  have h5' : ‖rcEmbed (rcScale (1 / (30240 * 128^5 : ℚ))
      (calibrationBernoulliP05 j))‖ ≤ 1/10 := by
    refine (rc_scale_norm_bound _ _ _ (h5 j hj)).trans ?_
    rw [abs_of_nonneg (by norm_num)]
    norm_num
  simp only [calibrationBernoulliRat, rc_embed_add]
  calc
    _ ≤ _ := norm_add_le _ _
    _ ≤ (1/2 + 1/10 : ℝ) + (1/10 + 1/10) :=
      add_le_add ((norm_add_le _ _).trans (add_le_add hconst h1))
        ((norm_add_le _ _).trans (add_le_add h3' h5'))
    _ ≤ _ := by norm_num

theorem calibration_bernoulli_budget (m : ℕ) :
    ∑ i ∈ range m, ‖rcEmbed (calibrationBernoulliRat i)‖ ≤ 6 := by
  have hsmall : ∀ k ≤ 6, ∑ i ∈ range k, ‖rcEmbed (calibrationBernoulliRat i)‖ ≤ 6 := by
    intro k hk
    calc
      _ ≤ ∑ _i ∈ range k, (1 : ℝ) := by
        apply Finset.sum_le_sum
        intro i hi
        exact calibration_bernoulli_small_norm i (lt_of_lt_of_le (Finset.mem_range.mp hi) hk)
      _ = (k : ℝ) := by simp
      _ ≤ 6 := by exact_mod_cast hk
  by_cases hm : m ≤ 6
  · exact hsmall m hm
  · have h : 6 ≤ m := by omega
    have he : (∑ i ∈ range 6, ‖rcEmbed (calibrationBernoulliRat i)‖) =
        ∑ i ∈ range m, ‖rcEmbed (calibrationBernoulliRat i)‖ := by
      apply Finset.sum_subset (Finset.range_mono h)
      intro i _ hi
      have hi' : 5 < i := by
        have hn : ¬ i < 6 := fun hh => hi (Finset.mem_range.mpr hh)
        omega
      rw [calibration_bernoulli_support i hi', norm_zero]
    rw [← he]
    exact hsmall 6 (by omega)

def calibrationBernoulliCorrectionRat (j : ℕ) : RatComplex :=
  rcPolyMul (calibrationDirichletCoeffRat 128) calibrationBernoulliRat j

theorem calibration_bernoulli_correction_enclosure (j : ℕ) :
    ‖(scalarSeriesMul (emDirichletSeries 128 (calibrationCenter 14) calibrationRadius)
      (emBernoulliSeries 128 (calibrationCenter 14) calibrationRadius)).coeff j -
      rcEmbed (calibrationBernoulliCorrectionRat j)‖ ≤ 15000 / 10^15 := by
  have h := rc_convolution_error (calibrationDirichletCoeff 128)
    (calibrationDirichletCoeffRat 128) calibrationBernoulliRat j
    (2500 / 10^15) 6 (by norm_num)
    (fun i => calibration_dirichlet_coeff_enclosure 128 i (by norm_num) (by norm_num))
    (calibration_bernoulli_budget (j+1))
  rw [scalar_series_mul_coeff, calibrationBernoulliCorrectionRat, rcPolyMul]
  simp only [← calibration_bernoulli_cast]
  exact h.trans (by norm_num)

def calibrationEMCoeffRat (j : ℕ) : RatComplex :=
  rcAdd (calibrationDirichletPoleRat j) (calibrationBernoulliCorrectionRat j)

theorem calibration_em_three_coeff_enclosure (j : ℕ) :
    ‖(emThreeSeries 128 (calibrationCenter 14) calibrationRadius).coeff j -
      rcEmbed (calibrationEMCoeffRat j)‖ ≤ 372500 / 10^15 := by
  have h := calibration_dirichlet_pole_sum_enclosure j
  have hb := calibration_bernoulli_correction_enclosure j
  have hN : 128 - 1 = (127 : ℕ) := by decide
  simp only [emThreeSeries, scalar_add_coeff, scalar_sum_coeff, hN,
    calibrationEMCoeffRat, rc_embed_add, add_sub_add_comm]
  exact (norm_add_le _ _).trans ((add_le_add h hb).trans (by norm_num))

#print axioms scalar_add_coeff
#print axioms scalar_sub_coeff
#print axioms scalar_sum_coeff
#print axioms rc_affine_cast
#print axioms rc_const_coeff_cast
#print axioms rc_poly_mul_cast
#print axioms rc_poly_mul_support
#print axioms calibration_bernoulli_affine_cast
#print axioms calibration_bernoulli_affine_support
#print axioms calibration_bernoulli_cast
#print axioms calibration_bernoulli_support
#print axioms calibration_bernoulli_small_norm
#print axioms calibration_bernoulli_budget
#print axioms calibration_bernoulli_correction_enclosure
#print axioms calibration_em_three_coeff_enclosure

end IRHR
