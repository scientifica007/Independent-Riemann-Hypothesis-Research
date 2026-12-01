import IRHR.FiniteConvolution

set_option warningAsError true

namespace IRHR

/-- Scalar calibration of the classical positive zero-imprint budget. -/
theorem calibrated_zero_imprint_budget (h d L : ℝ)
    (hh : 0 < h) (hd : 0 ≤ d) (hscale : h * L = 1 / 5)
    (hbudget : 4 / (h + d) < (35 / 2) * L) :
    (1 : ℝ) / 35 < d * L := by
  have hp : 0 < h + d := add_pos_of_pos_of_nonneg hh hd
  have hb := (div_lt_iff₀ hp).mp hbudget
  nlinarith only [hb, hscale]

#print axioms calibrated_zero_imprint_budget

end IRHR
