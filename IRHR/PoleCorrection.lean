import IRHR.DirichletCoefficients
import Mathlib.Algebra.GeomSum
import Mathlib.Algebra.BigOperators.Intervals

set_option warningAsError true

open scoped BigOperators
open Finset

namespace IRHR

/-- The partial convolution is computable using only rational pairs. -/
def rcConvolutionPartial (a b : ℕ → RatComplex) (j : ℕ) : ℕ → RatComplex
  | 0 => (0, 0)
  | m+1 => rcAdd (rcConvolutionPartial a b j m) (rcMul (a m) (b (j-m)))

theorem rc_convolution_partial_cast (a b : ℕ → RatComplex) (j m : ℕ) :
    rcEmbed (rcConvolutionPartial a b j m) =
      ∑ i ∈ range m, rcEmbed (a i) * rcEmbed (b (j-i)) := by
  induction m with
  | zero => apply Complex.ext <;> norm_num [rcConvolutionPartial, rcEmbed]
  | succ m ih =>
    rw [rcConvolutionPartial, rc_embed_add, ih, rc_embed_mul, Finset.sum_range_succ]

/-- Uniform input error times the finite absolute coefficient mass of an exact factor. -/
theorem rc_convolution_error (p : ℕ → ℂ) (a b : ℕ → RatComplex)
    (j : ℕ) (δ M : ℝ) (hδ : 0 ≤ δ)
    (hp : ∀ i, ‖p i - rcEmbed (a i)‖ ≤ δ)
    (hb : (∑ i ∈ range (j+1), ‖rcEmbed (b i)‖) ≤ M) :
    ‖(∑ i ∈ range (j+1), p i * rcEmbed (b (j-i))) -
      rcEmbed (rcConvolutionPartial a b j (j+1))‖ ≤ δ * M := by
  rw [rc_convolution_partial_cast, ← Finset.sum_sub_distrib]
  calc
    _ ≤ ∑ i ∈ range (j+1),
        ‖p i * rcEmbed (b (j-i)) - rcEmbed (a i) * rcEmbed (b (j-i))‖ :=
      norm_sum_le _ _
    _ ≤ ∑ i ∈ range (j+1), δ * ‖rcEmbed (b (j-i))‖ := by
      apply Finset.sum_le_sum
      intro i _
      rw [← sub_mul, norm_mul]
      exact mul_le_mul_of_nonneg_right (hp i) (norm_nonneg _)
    _ = δ * ∑ i ∈ range (j+1), ‖rcEmbed (b i)‖ := by
      rw [← Finset.mul_sum]
      have hr := Finset.sum_range_reflect (fun i => ‖rcEmbed (b i)‖) (j+1)
      simpa using congrArg (fun t : ℝ => δ * t) hr
    _ ≤ _ := mul_le_mul_of_nonneg_left hb hδ

theorem scalar_series_mul_coeff (p q : FormalMultilinearSeries ℂ ℂ ℂ) (j : ℕ) :
    (scalarSeriesMul p q).coeff j = ∑ i ∈ range (j+1), p.coeff i * q.coeff (j-i) := by
  simp only [scalarSeriesMul, FormalMultilinearSeries.coeff_ofScalars]

theorem scalar_const_mul_coeff (z : ℂ) (p : FormalMultilinearSeries ℂ ℂ ℂ) (j : ℕ) :
    (scalarSeriesMul (constFormalMultilinearSeries ℂ ℂ z) p).coeff j =
      z * p.coeff j := by
  rw [scalar_series_mul_coeff, Finset.sum_eq_single 0]
  · have h0 : (constFormalMultilinearSeries ℂ ℂ z).coeff 0 = z := by
      simp only [FormalMultilinearSeries.coeff, constFormalMultilinearSeries,
        ContinuousMultilinearMap.uncurry0_apply]
    rw [h0, Nat.sub_zero]
  · intro i _ hi
    have hz : (constFormalMultilinearSeries ℂ ℂ z).coeff i = 0 := by
      unfold FormalMultilinearSeries.coeff
      rw [constFormalMultilinearSeries_apply hi, ContinuousMultilinearMap.zero_apply]
    rw [hz, zero_mul]
  · intro h
    exact (h (Finset.mem_range.mpr (Nat.zero_lt_succ j))).elim

/-- Exact inverse of the rational complex number 1/4 + 14 I. -/
def calibrationPoleInverseRat : RatComplex :=
  (4 / 3137, -224 / 3137)

theorem calibration_pole_inverse_cast :
    rcEmbed calibrationPoleInverseRat = (calibrationCenter 14 - 1)⁻¹ := by
  apply Complex.ext <;>
    norm_num [rcEmbed, calibrationPoleInverseRat, calibrationCenter,
      Complex.inv_re, Complex.inv_im, Complex.normSq_apply, Complex.sub_re,
      Complex.sub_im, Complex.mul_re, Complex.mul_im]

theorem calibration_pole_inverse_norm :
    ‖rcEmbed calibrationPoleInverseRat‖ ≤ 1 / 10 := by
  calc
    _ ≤ |(rcEmbed calibrationPoleInverseRat).re| +
        |(rcEmbed calibrationPoleInverseRat).im| := Complex.norm_le_abs_re_add_abs_im _
    _ ≤ _ := by
      norm_num [rcEmbed, calibrationPoleInverseRat]
      rw [abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 4 / 3137),
        abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 224 / 3137)]
      norm_num

def calibrationReciprocalRat (j : ℕ) : RatComplex :=
  rcMul calibrationPoleInverseRat
    (rcPow (rcScale (-(37 / 50 : ℚ)) calibrationPoleInverseRat) j)

theorem calibration_reciprocal_cast (j : ℕ) :
    rcEmbed (calibrationReciprocalRat j) =
      (scalarReciprocalSeries (calibrationCenter 14 - 1) (calibrationRadius : ℂ)).coeff j := by
  rw [calibrationReciprocalRat, rc_embed_mul, rc_embed_pow, rc_embed_scale,
    calibration_pole_inverse_cast]
  simp only [scalarReciprocalSeries, FormalMultilinearSeries.coeff_ofScalars]
  have h : (((-(37 / 50 : ℚ) : ℚ) : ℝ) : ℂ) = -(calibrationRadius : ℂ) := by
    norm_num [calibrationRadius]
  rw [h, div_eq_mul_inv]

theorem calibration_reciprocal_norm (j : ℕ) :
    ‖rcEmbed (calibrationReciprocalRat j)‖ ≤ (1 / 10 : ℝ) * (1 / 10 : ℝ)^j := by
  have hratio : ‖rcEmbed (rcScale (-(37 / 50 : ℚ)) calibrationPoleInverseRat)‖ ≤ 1 / 10 := by
    rw [rc_embed_scale, norm_mul]
    have hS : ‖((( -(37 / 50 : ℚ) : ℚ) : ℝ) : ℂ)‖ = (37 / 50 : ℝ) := by
      rw [Complex.norm_real, Real.norm_eq_abs]
      norm_num
    rw [hS]
    linarith only [calibration_pole_inverse_norm]
  rw [calibrationReciprocalRat, rc_embed_mul, rc_embed_pow, norm_mul, norm_pow]
  exact mul_le_mul calibration_pole_inverse_norm
    (pow_le_pow_left₀ (norm_nonneg _) hratio j) (pow_nonneg (norm_nonneg _) j)
    (by norm_num)

theorem calibration_reciprocal_budget (m : ℕ) :
    ∑ i ∈ range m, ‖rcEmbed (calibrationReciprocalRat i)‖ ≤ 1 / 8 := by
  have he := geom_sum_mul_neg (1 / 10 : ℝ) m
  have hp : 0 ≤ (1 / 10 : ℝ)^m := by positivity
  calc
    _ ≤ ∑ i ∈ range m, (1 / 10 : ℝ) * (1 / 10 : ℝ)^i :=
      Finset.sum_le_sum fun i _ => calibration_reciprocal_norm i
    _ = (1 / 10 : ℝ) * ∑ i ∈ range m, (1 / 10 : ℝ)^i := by rw [Finset.mul_sum]
    _ ≤ _ := by linarith only [he, hp]

def calibrationPoleCorrectionRat (j : ℕ) : RatComplex :=
  rcScale 128 (rcConvolutionPartial (calibrationDirichletCoeffRat 128)
    calibrationReciprocalRat j (j+1))

/-- The pole correction in the actual emThreeSeries, not a surrogate series. -/
theorem calibration_pole_correction_enclosure (j : ℕ) :
    ‖(scalarSeriesMul
        (scalarSeriesMul (constFormalMultilinearSeries ℂ ℂ (128 : ℂ))
          (emDirichletSeries 128 (calibrationCenter 14) calibrationRadius))
        (scalarReciprocalSeries (calibrationCenter 14 - 1) (calibrationRadius : ℂ))).coeff j -
      rcEmbed (calibrationPoleCorrectionRat j)‖ ≤ 4 / 10^11 := by
  have h := rc_convolution_error (calibrationDirichletCoeff 128)
    (calibrationDirichletCoeffRat 128) calibrationReciprocalRat j
    (2500 / 10^15) (1 / 8) (by norm_num)
    (fun i => calibration_dirichlet_coeff_enclosure 128 i (by norm_num) (by norm_num))
    (calibration_reciprocal_budget (j+1))
  have hactual :
      (scalarSeriesMul
        (scalarSeriesMul (constFormalMultilinearSeries ℂ ℂ (128 : ℂ))
          (emDirichletSeries 128 (calibrationCenter 14) calibrationRadius))
        (scalarReciprocalSeries (calibrationCenter 14 - 1) (calibrationRadius : ℂ))).coeff j =
      (128 : ℂ) * ∑ i ∈ range (j+1), calibrationDirichletCoeff 128 i *
        rcEmbed (calibrationReciprocalRat (j-i)) := by
    rw [scalar_series_mul_coeff]
    simp only [scalar_const_mul_coeff, calibrationDirichletCoeff,
      ← calibration_reciprocal_cast, mul_assoc, Finset.mul_sum]
  have hc : (((128 : ℚ) : ℝ) : ℂ) = (128 : ℂ) := by norm_num
  rw [hactual, calibrationPoleCorrectionRat, rc_embed_scale, hc, ← mul_sub, norm_mul]
  have hN : ‖(128 : ℂ)‖ = (128 : ℝ) := by norm_num
  rw [hN]
  exact (mul_le_mul_of_nonneg_left h (by norm_num : (0 : ℝ) ≤ 128)).trans (by norm_num)

def calibrationDirichletPoleRat (j : ℕ) : RatComplex :=
  rcAdd (rcDirichletSum j 127) (calibrationPoleCorrectionRat j)

theorem calibration_dirichlet_pole_sum_enclosure (j : ℕ) :
    ‖((∑ i ∈ range 127, calibrationDirichletCoeff (i+1) j) +
      (scalarSeriesMul
        (scalarSeriesMul (constFormalMultilinearSeries ℂ ℂ (128 : ℂ))
          (emDirichletSeries 128 (calibrationCenter 14) calibrationRadius))
        (scalarReciprocalSeries (calibrationCenter 14 - 1) (calibrationRadius : ℂ))).coeff j) -
      rcEmbed (calibrationDirichletPoleRat j)‖ ≤ 357500 / 10^15 := by
  rw [calibrationDirichletPoleRat, rc_embed_add, add_sub_add_comm]
  calc
    _ ≤ _ := norm_add_le _ _
    _ ≤ (317500 / 10^15 : ℝ) + 4 / 10^11 :=
      add_le_add (calibration_dirichlet_sum_enclosure j) (calibration_pole_correction_enclosure j)
    _ = _ := by norm_num

#print axioms rc_convolution_partial_cast
#print axioms rc_convolution_error
#print axioms scalar_series_mul_coeff
#print axioms scalar_const_mul_coeff
#print axioms calibration_pole_inverse_cast
#print axioms calibration_pole_inverse_norm
#print axioms calibration_reciprocal_cast
#print axioms calibration_reciprocal_norm
#print axioms calibration_reciprocal_budget
#print axioms calibration_pole_correction_enclosure
#print axioms calibration_dirichlet_pole_sum_enclosure

end IRHR
