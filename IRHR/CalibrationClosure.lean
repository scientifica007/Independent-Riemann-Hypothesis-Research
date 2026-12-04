import IRHR.EMResidualTable

set_option warningAsError true

namespace IRHR

/-- Coordinate-free statement of the already verified finite disk certificate. -/
theorem calibration_height14_closed_disk (s : ℂ)
    (hs : ‖s - calibrationCenter 14‖ ≤ (7 / 10 : ℝ)) :
    riemannZeta s ≠ 0 := by
  let z := (s - calibrationCenter 14) / (calibrationRadius : ℂ)
  have hR : (calibrationRadius : ℂ) ≠ 0 := by
    norm_num [calibrationRadius]
  have hz : ‖z‖ ≤ (35 / 37 : ℝ) := by
    dsimp [z]
    rw [norm_div, Complex.norm_of_nonneg (by norm_num [calibrationRadius])]
    unfold calibrationRadius
    apply (div_le_iff₀ (by norm_num : (0 : ℝ) < 37 / 50)).2
    linarith
  have hp : (calibrationRadius : ℂ) * z = s - calibrationCenter 14 := by
    dsimp [z]
    rw [mul_comm, div_mul_cancel₀ _ hR]
  have he : calibrationPoint 14 z = s := by
    rw [calibrationPoint, hp]
    abel
  rw [← he]
  exact calibration_height14_grid_verified z hz

#print axioms calibration_height14_closed_disk

end IRHR
