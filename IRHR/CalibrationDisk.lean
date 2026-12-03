import IRHR.SixthEndpoint

set_option warningAsError true

open Set Filter
open scoped Topology BigOperators

namespace IRHR

noncomputable def calibrationCenter (t : ℝ) : ℂ :=
  ((5 / 4 : ℝ) : ℂ) + (t : ℂ) * Complex.I

noncomputable def calibrationRadius : ℝ := 37 / 50

noncomputable def calibrationPoint (t : ℝ) (w : ℂ) : ℂ :=
  calibrationCenter t + (calibrationRadius : ℂ) * w

noncomputable def calibrationError (N : ℕ) (t : ℝ) : ℝ :=
  (|t| + 7)^6 / 151200 * (N : ℝ) ^ (-(11 / 2 : ℝ))

noncomputable def calibrationBoundary (N : ℕ) (t : ℝ) : ℝ :=
  3 * (|t| + 2) + calibrationError N t

/-- Geometry of the entire outer disk, including both signs of t. -/
theorem calibration_disk_geometry (t : ℝ) (w : ℂ) (hw : ‖w‖ ≤ 1) :
    (51 / 100 : ℝ) ≤ (calibrationPoint t w).re ∧
    ‖calibrationPoint t w‖ ≤ |t| + 2 ∧
    |t| - 37 / 50 ≤ ‖calibrationPoint t w - 1‖ := by
  let d : ℂ := (calibrationRadius : ℂ) * w
  have hd : ‖d‖ ≤ 37 / 50 := by
    dsimp [d]
    rw [norm_mul, Complex.norm_of_nonneg (by norm_num [calibrationRadius])]
    unfold calibrationRadius
    linarith
  have ha : (calibrationCenter t).re = 5 / 4 := by
    simp [calibrationCenter, Complex.mul_re]
  have hci : (calibrationCenter t - 1).im = t := by
    simp [calibrationCenter, Complex.mul_im]
  have hcn : ‖calibrationCenter t‖ ≤ 5 / 4 + |t| := by
    unfold calibrationCenter
    have h := norm_add_le (((5 / 4 : ℝ) : ℂ)) ((t : ℂ) * Complex.I)
    rw [Complex.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 5 / 4), norm_mul,
      Complex.norm_real, Real.norm_eq_abs, Complex.norm_I, mul_one] at h
    exact h
  have hre := (abs_le.mp (Complex.abs_re_le_norm d)).1
  change (51 / 100 : ℝ) ≤ (calibrationCenter t + d).re ∧
    ‖calibrationCenter t + d‖ ≤ |t| + 2 ∧
    |t| - 37 / 50 ≤ ‖calibrationCenter t + d - 1‖
  refine ⟨?_, ?_, ?_⟩
  · rw [Complex.add_re, ha]
    linarith
  · have h := norm_add_le (calibrationCenter t) d
    linarith
  · have h := Complex.abs_im_le_norm (calibrationCenter t - 1)
    rw [hci] at h
    have htri := norm_sub_le (calibrationCenter t + d - 1) d
    rw [show calibrationCenter t + d - 1 - d = calibrationCenter t - 1 by ring] at htri
    linarith

theorem calibration_disk_pole_avoided (t : ℝ) (ht : 2 ≤ |t|) (w : ℂ)
    (hw : ‖w‖ ≤ 1) : calibrationPoint t w ≠ 1 := by
  have h := (calibration_disk_geometry t w hw).2.2
  intro he
  rw [he, sub_self, norm_zero] at h
  linarith

theorem calibration_disk_zeta_bound (t : ℝ) (ht : 2 ≤ |t|) (w : ℂ)
    (hw : ‖w‖ ≤ 1) : ‖riemannZeta (calibrationPoint t w)‖ ≤ 3 * (|t| + 2) := by
  let s := calibrationPoint t w
  obtain ⟨hr, hn, hp⟩ := calibration_disk_geometry t w hw
  change (51 / 100 : ℝ) ≤ s.re at hr
  change ‖s‖ ≤ |t| + 2 at hn
  change |t| - 37 / 50 ≤ ‖s - 1‖ at hp
  have hs : 0 < s.re := by linarith
  have hp' : (63 / 50 : ℝ) ≤ ‖s - 1‖ := by linarith
  have hz := riemann_zeta_norm_bound_from_euler hs (calibration_disk_pole_avoided t ht w hw)
  have h1 : ‖s‖ / s.re ≤ (|t| + 2) / (51 / 100 : ℝ) :=
    (div_le_div_of_nonneg_right hn hs.le).trans
      (div_le_div_of_nonneg_left (by positivity) (by norm_num) hr)
  have h2 : ‖s‖ / ‖s - 1‖ ≤ (|t| + 2) / (63 / 50 : ℝ) :=
    (div_le_div_of_nonneg_right hn (norm_nonneg _)).trans
      (div_le_div_of_nonneg_left (by positivity) (by norm_num) hp')
  change ‖riemannZeta s‖ ≤ 3 * (|t| + 2)
  linarith only [hz, h1, h2, ht]

/-- The sixth derivative budget is uniform over the whole outer disk. -/
theorem calibration_disk_error_budget {N : ℕ} (hN : 0 < N) (t : ℝ) (w : ℂ)
    (hw : ‖w‖ ≤ 1) : sixthEndpointBudget N (calibrationPoint t w) ≤ calibrationError N t := by
  let s := calibrationPoint t w
  obtain ⟨hr, hn, _⟩ := calibration_disk_geometry t w hw
  change (51 / 100 : ℝ) ≤ s.re at hr
  change ‖s‖ ≤ |t| + 2 at hn
  have h0 : ‖s‖ ≤ |t| + 7 := by linarith
  have h1 : ‖s + 1‖ ≤ |t| + 7 := by
    have h := norm_add_le s (1 : ℂ)
    rw [norm_one] at h
    linarith
  have h2 : ‖s + 2‖ ≤ |t| + 7 := by
    have h := norm_add_le s (2 : ℂ)
    norm_num at h
    linarith
  have h3 : ‖s + 3‖ ≤ |t| + 7 := by
    have h := norm_add_le s (3 : ℂ)
    norm_num at h
    linarith
  have h4 : ‖s + 4‖ ≤ |t| + 7 := by
    have h := norm_add_le s (4 : ℂ)
    norm_num at h
    linarith
  have h5 : ‖s + 5‖ ≤ |t| + 7 := by
    have h := norm_add_le s (5 : ℂ)
    norm_num at h
    linarith
  have hp2 : ‖s‖ * ‖s + 1‖ ≤ (|t| + 7)^2 := by
    calc
      _ ≤ (|t| + 7)^1 * (|t| + 7) :=
        mul_le_mul (by simpa only [pow_one] using h0) h1 (norm_nonneg _) (by positivity)
      _ = _ := by ring
  have hp3 : ‖s‖ * ‖s + 1‖ * ‖s + 2‖ ≤ (|t| + 7)^3 := by
    calc
      _ ≤ (|t| + 7)^2 * (|t| + 7) :=
        mul_le_mul hp2 h2 (norm_nonneg _) (by positivity)
      _ = _ := by ring
  have hp4 : ‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ ≤ (|t| + 7)^4 := by
    calc
      _ ≤ (|t| + 7)^3 * (|t| + 7) :=
        mul_le_mul hp3 h3 (norm_nonneg _) (by positivity)
      _ = _ := by ring
  have hp5 : ‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ * ‖s + 4‖ ≤ (|t| + 7)^5 := by
    calc
      _ ≤ (|t| + 7)^4 * (|t| + 7) :=
        mul_le_mul hp4 h4 (norm_nonneg _) (by positivity)
      _ = _ := by ring
  have hp6 : ‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ * ‖s + 4‖ * ‖s + 5‖ ≤ (|t| + 7)^6 := by
    calc
      _ ≤ (|t| + 7)^5 * (|t| + 7) :=
        mul_le_mul hp5 h5 (norm_nonneg _) (by positivity)
      _ = _ := by ring
  have hd : (151200 : ℝ) ≤ 30240 * (s.re + 5) := by linarith
  have hdp : 0 < 30240 * (s.re + 5) := by linarith
  have hratio : (‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ * ‖s + 4‖ * ‖s + 5‖) / (30240 * (s.re + 5)) ≤
      (|t| + 7)^6 / 151200 :=
    (div_le_div_of_nonneg_right hp6 hdp.le).trans
      (div_le_div_of_nonneg_left (by positivity) (by norm_num) hd)
  have hbase : (1 : ℝ) ≤ (N : ℝ) := by exact_mod_cast (by omega : 1 ≤ N)
  have hpow : (N : ℝ) ^ (-s.re - 5) ≤ (N : ℝ) ^ (-(11 / 2 : ℝ)) :=
    Real.rpow_le_rpow_of_exponent_le hbase (by linarith)
  change (‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ * ‖s + 4‖ * ‖s + 5‖) / (30240 * (s.re + 5)) * (N : ℝ) ^ (-s.re - 5) ≤
    (|t| + 7)^6 / 151200 * (N : ℝ) ^ (-(11 / 2 : ℝ))
  exact mul_le_mul hratio hpow (Real.rpow_nonneg (Nat.cast_nonneg N) _) (by positivity)

theorem calibration_disk_actual_error {N : ℕ} (hN : 0 < N) (t : ℝ) (ht : 2 ≤ |t|)
    (w : ℂ) (hw : ‖w‖ ≤ 1) :
    ‖emThree N (calibrationPoint t w) - riemannZeta (calibrationPoint t w)‖ ≤
      calibrationError N t := by
  have hr := (calibration_disk_geometry t w hw).1
  have he := riemann_zeta_em_three_error hN (by linarith : 0 < (calibrationPoint t w).re)
    (calibration_disk_pole_avoided t ht w hw)
  rw [norm_sub_rev]
  exact he.trans (calibration_disk_error_budget hN t w hw)

theorem calibration_disk_em_bound {N : ℕ} (hN : 0 < N) (t : ℝ) (ht : 2 ≤ |t|)
    (w : ℂ) (hw : ‖w‖ ≤ 1) :
    ‖emThree N (calibrationPoint t w)‖ ≤ calibrationBoundary N t := by
  have he := calibration_disk_actual_error hN t ht w hw
  have hz := calibration_disk_zeta_bound t ht w hw
  have h := norm_add_le
    (emThree N (calibrationPoint t w) - riemannZeta (calibrationPoint t w))
    (riemannZeta (calibrationPoint t w))
  rw [sub_add_cancel] at h
  unfold calibrationBoundary
  linarith

/-- Every analytic and geometric obligation is now discharged.
    Only the explicit finite coefficient-budget inequality remains. -/
theorem calibration_disk_certificate {N : ℕ} (hN : 0 < N) (k : ℕ)
    (t : ℝ) (ht : 2 ≤ |t|) (b : ℕ → ℂ) (q : ℝ) (hq : 0 ≤ q) (hq1 : q < 1)
    (hsmall : (calibrationError N t * diskCoeffBudget k b q +
      diskCoeffBudget k (diskTaylorCorrection k (emThreeSeries N (calibrationCenter t) calibrationRadius) b) q) +
      q ^ k * (1 + calibrationBoundary N t * diskCoeffBudget k b 1 +
        diskCoeffBudget k (diskTaylorCorrection k (emThreeSeries N (calibrationCenter t) calibrationRadius) b) 1) < 1)
    (z : ℂ) (hz : ‖z‖ ≤ q) :
    riemannZeta (calibrationPoint t z) ≠ 0 := by
  have herr : 0 ≤ calibrationError N t := by
    unfold calibrationError
    positivity
  have hB : 0 ≤ calibrationBoundary N t := by
    unfold calibrationBoundary
    positivity
  have hclosed : ∀ w ∈ closure (Metric.ball (0 : ℂ) 1), ‖w‖ ≤ 1 := by
    intro w hw
    have hc := Metric.closure_ball_subset_closedBall hw
    simpa only [Metric.mem_closedBall, dist_zero_right] using hc
  exact zeta_disk_em_three_explicit_series_certificate N k (calibrationCenter t)
    calibrationRadius b q (calibrationError N t) (calibrationBoundary N t)
    hq hq1 herr hB
    (fun w hw => calibration_disk_pole_avoided t ht w (hclosed w hw))
    (fun w hw => calibration_disk_em_bound hN t ht w
      (hclosed w (frontier_subset_closure hw)))
    (fun w hw => calibration_disk_actual_error hN t ht w (hw.trans hq1.le))
    hsmall z hz

#print axioms calibration_disk_geometry
#print axioms calibration_disk_pole_avoided
#print axioms calibration_disk_zeta_bound
#print axioms calibration_disk_error_budget
#print axioms calibration_disk_actual_error
#print axioms calibration_disk_em_bound
#print axioms calibration_disk_certificate

end IRHR
