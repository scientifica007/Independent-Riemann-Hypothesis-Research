import IRHR.OscillatoryFourth
import IRHR.ZeroImprint

set_option warningAsError true

open scoped BigOperators Interval Topology
open Filter Set MeasureTheory

namespace IRHR

theorem sixth_trapezoid_cell_bound {a : ℝ} {f g h j l m n : ℝ → ℂ}
    (hf : ∀ x ∈ Icc a (a + 1), HasDerivAt f (g x) x)
    (hg : ∀ x ∈ Icc a (a + 1), HasDerivAt g (h x) x)
    (hh : ∀ x ∈ Icc a (a + 1), HasDerivAt h (j x) x)
    (hj : ∀ x ∈ Icc a (a + 1), HasDerivAt j (l x) x)
    (hl : ∀ x ∈ Icc a (a + 1), HasDerivAt l (m x) x)
    (hm : ∀ x ∈ Icc a (a + 1), HasDerivAt m (n x) x)
    (hn : ContinuousOn n (Icc a (a + 1))) :
    ‖(1 / 2 : ℝ) • (f a + f (a + 1)) - (∫ x in a..(a + 1), f x) -
      (1 / 12 : ℝ) • (g (a + 1) - g a) +
      (1 / 720 : ℝ) • (j (a + 1) - j a) -
      (1 / 30240 : ℝ) • (m (a + 1) - m a)‖ ≤
      (1 / 30240 : ℝ) * ∫ x in a..(a + 1), ‖n x‖ := by
  have hlc : ContinuousOn l (Icc a (a + 1)) :=
    fun x hx => (hl x hx).continuousAt.continuousWithinAt
  have hab : a ≤ a + 1 := by linarith
  let q : ℝ → ℝ := fun x => 2 * (x - a) * (a + 1 - x)
  let u : ℝ → ℝ := fun x => (1 / 4 : ℝ) * q x - 1 / 12
  have hhc : ContinuousOn h (Icc a (a + 1)) :=
    fun x hx => (hh x hx).continuousAt.continuousWithinAt
  have hqc : ContinuousOn q (Icc a (a + 1)) := by dsimp [q]; fun_prop
  have huc : ContinuousOn u (Icc a (a + 1)) := by dsimp [u, q]; fun_prop
  have hH := hhc.intervalIntegrable_of_Icc (μ := volume) hab
  have hQ : (∫ x in a..(a + 1), (1 / 4 : ℝ) • (q x • h x)) =
      (1 / 4 : ℝ) • (∫ x in a..(a + 1), q x • h x) := by
    rw [intervalIntegral.integral_smul]
  have hFTC : (∫ x in a..(a + 1), h x) = g (a + 1) - g a := by
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt
    · intro x hx
      rw [uIcc_of_le hab] at hx
      exact hg x hx
    · exact hH
  have he : (∫ x in a..(a + 1), u x • h x) =
      (1 / 4 : ℝ) • (∫ x in a..(a + 1), q x • h x) -
        (1 / 12 : ℝ) • (g (a + 1) - g a) := by
    simp only [u, sub_smul, mul_smul]
    have hI' : IntervalIntegrable (fun x => (1 / 4 : ℝ) • (q x • h x))
        volume a (a + 1) :=
      (continuous_const.continuousOn.smul (hqc.smul hhc)).intervalIntegrable_of_Icc hab
    have hH' : IntervalIntegrable (fun x => (1 / 12 : ℝ) • h x)
        volume a (a + 1) :=
      (continuous_const.continuousOn.smul hhc).intervalIntegrable_of_Icc hab
    rw [intervalIntegral.integral_sub hI' hH', hQ,
      intervalIntegral.integral_smul, hFTC]
  have hk := trapezoid_kernel_identity hf hg hhc
  change (1 / 2 : ℝ) • (f a + f (a + 1)) - (∫ x in a..(a + 1), f x) =
      (1 / 4 : ℝ) • (∫ x in a..(a + 1), q x • h x) at hk
  let p : ℝ → ℝ := fun x => (x - a)^2 / 4 - (x - a)^3 / 6 - (x - a) / 12
  have hp : ∀ x ∈ Icc a (a + 1), HasDerivAt p (u x) x := by
    intro x _
    dsimp [p, u, q]
    have h2 := (((hasDerivAt_id' x).sub_const a).pow 2).div_const 4
    have h3 := (((hasDerivAt_id' x).sub_const a).pow 3).div_const 6
    have h1 := ((hasDerivAt_id' x).sub_const a).div_const 12
    convert (h2.sub h3).sub h1 using 1
    ring
  have hjc : ContinuousOn j (Icc a (a + 1)) :=
    fun x hx => (hj x hx).continuousAt.continuousWithinAt
  have hpc : ContinuousOn p (Icc a (a + 1)) := by dsimp [p]; fun_prop
  have hparts := weighted_cell_parts hab hp hh huc hjc
  have hp0 : p a = 0 := by dsimp [p]; ring
  have hp1 : p (a + 1) = 0 := by dsimp [p]; ring
  simp only [hp0, hp1, zero_smul, sub_self] at hparts
  have he' : (∫ x in a..(a + 1), u x • h x) =
      -(∫ x in a..(a + 1), p x • j x) := by
    linear_combination hparts
  let v : ℝ → ℝ := fun x => (x - a)^3 / 12 - (x - a)^4 / 24 - (x - a)^2 / 24
  have hv : ∀ x ∈ Icc a (a + 1), HasDerivAt v (p x) x := by
    intro x _
    dsimp [v, p]
    have h3 := (((hasDerivAt_id' x).sub_const a).pow 3).div_const 12
    have h4 := (((hasDerivAt_id' x).sub_const a).pow 4).div_const 24
    have h2 := (((hasDerivAt_id' x).sub_const a).pow 2).div_const 24
    convert (h3.sub h4).sub h2 using 1
    ring
  have hvc : ContinuousOn v (Icc a (a + 1)) := by dsimp [v]; fun_prop
  have hparts2 := weighted_cell_parts hab hv hj hpc hlc
  have hv0 : v a = 0 := by dsimp [v]; ring
  have hv1 : v (a + 1) = 0 := by dsimp [v]; ring
  simp only [hv0, hv1, zero_smul, sub_self] at hparts2
  have he'' : -(∫ x in a..(a + 1), p x • j x) =
      (∫ x in a..(a + 1), v x • l x) := by
    linear_combination -hparts2

  let b : ℝ → ℝ := fun x => v x + 1 / 720
  have hbc : ContinuousOn b (Icc a (a + 1)) := by
    dsimp [b]
    exact hvc.add continuousOn_const
  have hFTC' : (∫ x in a..(a + 1), l x) = j (a + 1) - j a := by
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt
    · intro x hx
      rw [uIcc_of_le hab] at hx
      exact hj x hx
    · exact hlc.intervalIntegrable_of_Icc hab
  have hsum : (∫ x in a..(a + 1), b x • l x) =
      (∫ x in a..(a + 1), v x • l x) +
        (1 / 720 : ℝ) • (j (a + 1) - j a) := by
    simp only [b, add_smul]
    rw [intervalIntegral.integral_add
      ((hvc.smul hlc).intervalIntegrable_of_Icc hab)
      ((continuous_const.continuousOn.smul hlc).intervalIntegrable_of_Icc hab),
      intervalIntegral.integral_smul, hFTC']
  let w : ℝ → ℝ := fun x => -(x - a)^5 / 120 + (x - a)^4 / 48 -
    (x - a)^3 / 72 + (x - a) / 720
  have hw : ∀ x ∈ Icc a (a + 1), HasDerivAt w (b x) x := by
    intro x _
    dsimp [w, b, v]
    have h5 := ((((hasDerivAt_id' x).sub_const a).pow 5).neg).div_const 120
    have h4 := (((hasDerivAt_id' x).sub_const a).pow 4).div_const 48
    have h3 := (((hasDerivAt_id' x).sub_const a).pow 3).div_const 72
    have h1 := ((hasDerivAt_id' x).sub_const a).div_const 720
    convert ((h5.add h4).sub h3).add h1 using 1
    ring
  have hmc : ContinuousOn m (Icc a (a + 1)) :=
    fun x hx => (hm x hx).continuousAt.continuousWithinAt
  have hwc : ContinuousOn w (Icc a (a + 1)) := by dsimp [w]; fun_prop
  have hparts3 := weighted_cell_parts hab hw hl hbc hmc
  have hw0 : w a = 0 := by dsimp [w]; ring
  have hw1 : w (a + 1) = 0 := by dsimp [w]; ring
  simp only [hw0, hw1, zero_smul, sub_self] at hparts3
  have he3 : (∫ x in a..(a + 1), b x • l x) =
      -(∫ x in a..(a + 1), w x • m x) := by
    linear_combination hparts3
  let p6 : ℝ → ℝ := fun x => -(x - a)^6 / 720 + (x - a)^5 / 240 -
    (x - a)^4 / 288 + (x - a)^2 / 1440
  have hp6 : ∀ x ∈ Icc a (a + 1), HasDerivAt p6 (w x) x := by
    intro x _
    dsimp [p6, w]
    have h6 := ((((hasDerivAt_id' x).sub_const a).pow 6).neg).div_const 720
    have h5 := (((hasDerivAt_id' x).sub_const a).pow 5).div_const 240
    have h4 := (((hasDerivAt_id' x).sub_const a).pow 4).div_const 288
    have h2 := (((hasDerivAt_id' x).sub_const a).pow 2).div_const 1440
    convert ((h6.add h5).sub h4).add h2 using 1
    ring
  have hp6c : ContinuousOn p6 (Icc a (a + 1)) := by dsimp [p6]; fun_prop
  have hparts4 := weighted_cell_parts hab hp6 hm hwc hn
  have hp60 : p6 a = 0 := by dsimp [p6]; ring
  have hp61 : p6 (a + 1) = 0 := by dsimp [p6]; ring
  simp only [hp60, hp61, zero_smul, sub_self] at hparts4
  have he4 : -(∫ x in a..(a + 1), w x • m x) =
      (∫ x in a..(a + 1), p6 x • n x) := by
    linear_combination -hparts4
  let K : ℝ → ℝ := fun x => p6 x - 1 / 30240
  have hKc : ContinuousOn K (Icc a (a + 1)) := by
    dsimp [K]
    exact hp6c.sub continuousOn_const
  have hFTC'' : (∫ x in a..(a + 1), n x) = m (a + 1) - m a := by
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt
    · intro x hx
      rw [uIcc_of_le hab] at hx
      exact hm x hx
    · exact hn.intervalIntegrable_of_Icc hab
  have hsum2 : (∫ x in a..(a + 1), K x • n x) =
      (∫ x in a..(a + 1), p6 x • n x) -
        (1 / 30240 : ℝ) • (m (a + 1) - m a) := by
    simp only [K, sub_smul]
    rw [intervalIntegral.integral_sub
      ((hp6c.smul hn).intervalIntegrable_of_Icc hab)
      ((continuous_const.continuousOn.smul hn).intervalIntegrable_of_Icc hab),
      intervalIntegral.integral_smul, hFTC'']
  rw [hk, ← he, he', he'', ← hsum, he3, he4, ← hsum2,
    ← intervalIntegral.integral_const_mul]
  apply (intervalIntegral.norm_integral_le_integral_norm hab).trans
  apply intervalIntegral.integral_mono_on hab
    ((hKc.smul hn).norm.intervalIntegrable_of_Icc hab)
    ((continuous_const.continuousOn.mul hn.norm).intervalIntegrable_of_Icc hab)
  intro x hx
  rw [norm_smul, Real.norm_eq_abs]
  apply mul_le_mul_of_nonneg_right _ (norm_nonneg (n x))
  let y : ℝ := (x - a) * (1 - (x - a))
  have hy0 : 0 ≤ y := mul_nonneg (sub_nonneg.mpr hx.1) (by linarith [hx.2])
  have hy1 : y ≤ 1 / 4 := by
    dsimp [y]
    nlinarith [sq_nonneg (x - a - 1 / 2)]
  have hy2 : y^2 ≤ (1 / 4 : ℝ)^2 :=
    pow_le_pow_left₀ hy0 hy1 2
  have hprod : y^2 * (1 + 2 * y) ≤ (1 / 4 : ℝ)^2 * (1 + 2 * (1 / 4 : ℝ)) :=
    mul_le_mul hy2 (by linarith) (by linarith) (by positivity)
  have hnon : 0 ≤ y^2 * (1 + 2 * y) :=
    mul_nonneg (sq_nonneg _) (by linarith)
  have hfac : K x = y^2 * (1 + 2*y) / 1440 - 1 / 30240 := by
    dsimp [K, p6, y]
    ring
  rw [hfac]
  apply abs_le.mpr
  constructor <;> nlinarith only [hprod, hnon]

theorem zeta_power_fifth_derivative {s : ℂ} (hs : 0 < s.re) {x : ℝ} (hx : 0 < x) :
    HasDerivAt (fun y : ℝ => (s * (s + 1) * (s + 2) * (s + 3)) * (y : ℂ) ^ (-s - 4))
      (-(s * (s + 1) * (s + 2) * (s + 3) * (s + 4)) * (x : ℂ) ^ (-s - 5)) x := by
  have hr : -s - 4 ≠ 0 := by
    intro he
    have hre := congrArg Complex.re he
    simp [Complex.sub_re] at hre
    linarith
  have h := (hasDerivAt_ofReal_cpow_const hx.ne' hr).const_mul (s * (s + 1) * (s + 2) * (s + 3))
  rw [show -s - 4 - 1 = -s - 5 by ring] at h
  convert h using 1
  ring

theorem zeta_power_sixth_derivative {s : ℂ} (hs : 0 < s.re) {x : ℝ} (hx : 0 < x) :
    HasDerivAt (fun y : ℝ => -(s * (s + 1) * (s + 2) * (s + 3) * (s + 4)) * (y : ℂ) ^ (-s - 5))
      ((s * (s + 1) * (s + 2) * (s + 3) * (s + 4) * (s + 5)) * (x : ℂ) ^ (-s - 6)) x := by
  have hr : -s - 5 ≠ 0 := by
    intro he
    have hre := congrArg Complex.re he
    simp [Complex.sub_re] at hre
    linarith
  have h := (hasDerivAt_ofReal_cpow_const hx.ne' hr).const_mul (-(s * (s + 1) * (s + 2) * (s + 3) * (s + 4)))
  rw [show -s - 5 - 1 = -s - 6 by ring] at h
  convert h using 1
  ring

theorem zeta_power_sixth_derivative_norm {s : ℂ} {x : ℝ} (hx : 0 < x) :
    ‖s * (s + 1) * (s + 2) * (s + 3) * (s + 4) * (s + 5) * (x : ℂ) ^ (-s - 6)‖ =
      ‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ * ‖s + 4‖ * ‖s + 5‖ * x ^ (-s.re - 6) := by
  rw [norm_mul, norm_mul, norm_mul, norm_mul, norm_mul, norm_mul,
    Complex.norm_cpow_eq_rpow_re_of_pos hx]
  simp [Complex.sub_re]

noncomputable def sixthEndpointBudget (N : ℕ) (s : ℂ) : ℝ :=
  ‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ * ‖s + 4‖ * ‖s + 5‖ / (30240 * (s.re + 5)) * (N : ℝ) ^ (-s.re - 5)

theorem zeta_sixth_trapezoid_cell_error {s : ℂ} (hs : 0 < s.re) {a : ℝ} (ha : 0 < a) :
    ‖(1 / 2 : ℝ) • ((a : ℂ) ^ (-s) + ((a + 1 : ℝ) : ℂ) ^ (-s)) -
        (∫ x in a..(a + 1), (x : ℂ) ^ (-s)) -
      (1 / 12 : ℝ) • ((-s) * ((a + 1 : ℝ) : ℂ) ^ (-s - 1) -
        (-s) * (a : ℂ) ^ (-s - 1)) +
      (1 / 720 : ℝ) • (-(s * (s + 1) * (s + 2)) * ((a + 1 : ℝ) : ℂ) ^ (-s - 3) -
        (-(s * (s + 1) * (s + 2))) * (a : ℂ) ^ (-s - 3)) -
      (1 / 30240 : ℝ) • (-(s * (s + 1) * (s + 2) * (s + 3) * (s + 4)) * ((a + 1 : ℝ) : ℂ) ^ (-s - 5) -
        (-(s * (s + 1) * (s + 2) * (s + 3) * (s + 4))) * (a : ℂ) ^ (-s - 5))‖ ≤
      ‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ * ‖s + 4‖ * ‖s + 5‖ / (30240 * (s.re + 5)) *
        (a ^ (-s.re - 5) - (a + 1) ^ (-s.re - 5)) := by
  have hab : a ≤ a + 1 := by linarith
  have hh : ContinuousOn (fun x : ℝ => s * (s + 1) * (s + 2) * (s + 3) * (s + 4) * (s + 5) * (x : ℂ) ^ (-s - 6))
      (Icc a (a + 1)) := by
    apply continuousOn_const.mul
    intro x hx
    exact (Complex.continuousAt_ofReal_cpow_const x (-s - 6)
      (Or.inr (ha.trans_le hx.1).ne')).continuousWithinAt
  have h := sixth_trapezoid_cell_bound
    (fun x hx => zeta_power_derivative hs (ha.trans_le hx.1))
    (fun x hx => zeta_power_second_derivative hs (ha.trans_le hx.1))
    (fun x hx => zeta_power_third_derivative hs (ha.trans_le hx.1))
    (fun x hx => zeta_power_fourth_derivative hs (ha.trans_le hx.1))
    (fun x hx => zeta_power_fifth_derivative hs (ha.trans_le hx.1))
    (fun x hx => zeta_power_sixth_derivative hs (ha.trans_le hx.1)) hh
  have heq : (∫ x in a..(a + 1), ‖s * (s + 1) * (s + 2) * (s + 3) * (s + 4) * (s + 5) * (x : ℂ) ^ (-s - 6)‖) =
      ∫ x in a..(a + 1), (‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ * ‖s + 4‖ * ‖s + 5‖) * x ^ (-s.re - 6) := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [uIcc_of_le hab] at hx
    exact zeta_power_sixth_derivative_norm (ha.trans_le hx.1)
  rw [heq, intervalIntegral.integral_const_mul] at h
  have hzero : (0 : ℝ) ∉ uIcc a (a + 1) := by
    rw [uIcc_of_le hab]
    intro hz
    exact (not_le_of_gt ha) hz.1
  have hr : -s.re - 6 ≠ -1 := by linarith
  have hi := integral_rpow (a := a) (b := a + 1) (r := -s.re - 6)
    (Or.inr ⟨hr, hzero⟩)
  rw [show -s.re - 6 + 1 = -s.re - 5 by ring] at hi
  rw [hi] at h
  have hpos : 0 < s.re + 5 := by linarith
  have halg : (1 / 30240 : ℝ) * (‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ * ‖s + 4‖ * ‖s + 5‖ *
      (((a + 1) ^ (-s.re - 5) - a ^ (-s.re - 5)) / (-s.re - 5))) =
      ‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ * ‖s + 4‖ * ‖s + 5‖ / (30240 * (s.re + 5)) *
        (a ^ (-s.re - 5) - (a + 1) ^ (-s.re - 5)) := by
    have hd : -s.re - 5 ≠ 0 := by linarith
    field_simp [hpos.ne', hd]
    ring
  rw [halg] at h
  exact h

noncomputable def endpointFifthDerivative (N : ℕ) (s : ℂ) : ℂ :=
  -(s * (s + 1) * (s + 2) * (s + 3) * (s + 4)) * ((N : ℝ) : ℂ) ^ (-s - 5)

noncomputable def sixthEndpoint (N : ℕ) (s : ℂ) : ℂ :=
  meanEndpoint N s + (1 / 720 : ℝ) • endpointThirdDerivative N s -
    (1 / 30240 : ℝ) • endpointFifthDerivative N s

theorem sixth_endpoint_step_bound {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖sixthEndpoint (N + 1) s - sixthEndpoint N s‖ ≤
      sixthEndpointBudget N s - sixthEndpointBudget (N + 1) s := by
  have ha : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
  have h := zeta_sixth_trapezoid_cell_error hs ha
  unfold sixthEndpoint meanEndpoint
  have he : endpointApprox (N + 1) s - (1 / 12 : ℝ) • endpointDerivative (N + 1) s +
        (1 / 720 : ℝ) • endpointThirdDerivative (N + 1) s -
        (1 / 30240 : ℝ) • endpointFifthDerivative (N + 1) s -
      (endpointApprox N s - (1 / 12 : ℝ) • endpointDerivative N s +
        (1 / 720 : ℝ) • endpointThirdDerivative N s -
        (1 / 30240 : ℝ) • endpointFifthDerivative N s) =
      (endpointApprox (N + 1) s - endpointApprox N s) -
        (1 / 12 : ℝ) • (endpointDerivative (N + 1) s - endpointDerivative N s) +
        (1 / 720 : ℝ) • (endpointThirdDerivative (N + 1) s - endpointThirdDerivative N s) -
        (1 / 30240 : ℝ) • (endpointFifthDerivative (N + 1) s - endpointFifthDerivative N s) := by
    rw [smul_sub, smul_sub, smul_sub]
    abel
  rw [he, endpoint_step_identity hN h1]
  unfold endpointDerivative endpointThirdDerivative endpointFifthDerivative sixthEndpointBudget dirichletWeight
  have hc : ((N + 1 : ℕ) : ℝ) = (N : ℝ) + 1 := by simp
  rw [hc]
  simpa only [Complex.ofReal_add, Complex.ofReal_natCast, Complex.ofReal_one,
    Nat.cast_add, Nat.cast_one, mul_sub] using h

theorem sixth_endpoint_finite_budget {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) (k : ℕ) :
    ‖sixthEndpoint (N + k) s - sixthEndpoint N s‖ ≤
      sixthEndpointBudget N s - sixthEndpointBudget (N + k) s := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hstep := sixth_endpoint_step_bound (by omega : 0 < N + k) hs h1
    have htri := norm_add_le
      (sixthEndpoint (N + k + 1) s - sixthEndpoint (N + k) s)
      (sixthEndpoint (N + k) s - sixthEndpoint N s)
    have he : sixthEndpoint (N + k + 1) s - sixthEndpoint (N + k) s +
        (sixthEndpoint (N + k) s - sixthEndpoint N s) =
        sixthEndpoint (N + k + 1) s - sixthEndpoint N s := by ring
    rw [he] at htri
    rw [Nat.add_succ]
    linarith

/-- Decay of all shifted powers needed in the endpoint corrections. -/
theorem endpoint_shifted_power_tendsto_zero {s : ℂ} (hs : 0 < s.re) (j : ℕ) :
    Tendsto (fun N : ℕ => (N : ℂ) ^ (-s - (j : ℂ))) atTop (𝓝 0) := by
  have hpos : 0 < s.re + (j : ℝ) := add_pos_of_pos_of_nonneg hs (Nat.cast_nonneg j)
  have hp : Tendsto (fun N : ℕ => (N : ℝ) ^ (-(s.re + (j : ℝ)))) atTop (𝓝 0) :=
    (_root_.tendsto_rpow_neg_atTop hpos).comp
      (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop)
  rw [Metric.tendsto_atTop] at hp ⊢
  intro ε hε
  obtain ⟨M, hM⟩ := hp ε hε
  refine ⟨max M 1, fun N hN => ?_⟩
  have hNpos : (0 : ℝ) < (N : ℝ) := by
    exact_mod_cast (by omega : 0 < N)
  have h := hM N (by omega : M ≤ N)
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (Real.rpow_nonneg (Nat.cast_nonneg N) _)] at h
  rw [dist_eq_norm, sub_zero, ← Complex.ofReal_natCast,
    Complex.norm_cpow_eq_rpow_re_of_pos hNpos]
  simpa only [Complex.sub_re, Complex.neg_re, Complex.natCast_re, neg_add_rev, sub_eq_add_neg,
    add_comm] using h

theorem sixth_endpoint_tendsto_zeta {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1) :
    Tendsto (fun N : ℕ => sixthEndpoint N s) atTop (𝓝 (riemannZeta s)) := by
  have hA := (euler_limit_spec hs h1).1
  rw [euler_limit_eq_zeta hs h1] at hA
  have h0 : Tendsto (fun N : ℕ => dirichletWeight s N) atTop (𝓝 0) := by
    simpa [dirichletWeight] using endpoint_shifted_power_tendsto_zero hs 0
  have hd : Tendsto (fun N : ℕ => endpointDerivative N s) atTop (𝓝 0) := by
    simpa only [endpointDerivative, Complex.ofReal_natCast, Nat.cast_one, mul_zero] using
      (tendsto_const_nhds (x := -s)).mul (endpoint_shifted_power_tendsto_zero hs 1)
  have h3 : Tendsto (fun N : ℕ => endpointThirdDerivative N s) atTop (𝓝 0) := by
    simpa only [endpointThirdDerivative, Complex.ofReal_natCast, Nat.cast_ofNat, mul_zero] using
      (tendsto_const_nhds (x := -(s * (s + 1) * (s + 2)))).mul (endpoint_shifted_power_tendsto_zero hs 3)
  have h5 : Tendsto (fun N : ℕ => endpointFifthDerivative N s) atTop (𝓝 0) := by
    simpa only [endpointFifthDerivative, Complex.ofReal_natCast, Nat.cast_ofNat, mul_zero] using
      (tendsto_const_nhds (x := -(s * (s + 1) * (s + 2) * (s + 3) * (s + 4)))).mul (endpoint_shifted_power_tendsto_zero hs 5)
  unfold sixthEndpoint meanEndpoint endpointApprox
  simpa only [Complex.real_smul, mul_zero, sub_zero, add_zero] using
    (((hA.sub ((tendsto_const_nhds (x := ((1 / 2 : ℝ) : ℂ))).mul h0)).sub
      ((tendsto_const_nhds (x := ((1 / 12 : ℝ) : ℂ))).mul hd)).add
      ((tendsto_const_nhds (x := ((1 / 720 : ℝ) : ℂ))).mul h3)).sub
      ((tendsto_const_nhds (x := ((1 / 30240 : ℝ) : ℂ))).mul h5)

theorem sixth_endpoint_error {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖riemannZeta s - sixthEndpoint N s‖ ≤ sixthEndpointBudget N s := by
  apply limit_error_of_finite_budget (a := fun n => sixthEndpoint n s) N
  · have h := sixth_endpoint_tendsto_zeta hs h1
    rw [Metric.tendsto_atTop] at h ⊢
    intro ε hε
    obtain ⟨L, hL⟩ := h ε hε
    exact ⟨L, fun k hk => hL (N + k) (by omega)⟩
  · intro k
    have h := sixth_endpoint_finite_budget hN hs h1 k
    have hn : 0 ≤ sixthEndpointBudget (N + k) s := by
      unfold sixthEndpointBudget
      positivity
    linarith

theorem finite_zeta_eq_shifted_range (N : ℕ) (w : ℕ → ℂ) :
    finiteZeta N w = ∑ j ∈ Finset.range N, w (j + 1) := by
  induction N with
  | zero => simp [finiteZeta]
  | succ N ih =>
    rw [finite_zeta_succ, Finset.sum_range_succ, ih]

theorem em_dirichlet_eq_cpow {N : ℕ} (hN : 0 < N) (s : ℂ) :
    emDirichletTerm N s = (N : ℂ) ^ (-s) := by
  have h0 : (N : ℂ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hN)
  unfold emDirichletTerm
  rw [Complex.cpow_def_of_ne_zero h0, ← Complex.natCast_log, mul_comm]

/-- The approximation with endpoint derivatives is exactly the EM function
    whose full Taylor series was certified in FV-014-14. -/
theorem sixth_endpoint_eq_em_three {N : ℕ} (hN : 0 < N) (s : ℂ) :
    sixthEndpoint N s = emThree N s := by
  have h0 : (N : ℂ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hN)
  have hsum : finiteZeta N (dirichletWeight s) =
      (∑ j ∈ Finset.range (N - 1), emDirichletTerm (j + 1) s) + dirichletWeight s N := by
    rw [finite_zeta_eq_shifted_range]
    have hN' : N - 1 + 1 = N := by omega
    calc
      (∑ j ∈ Finset.range N, dirichletWeight s (j + 1)) =
          ∑ j ∈ Finset.range (N - 1 + 1), dirichletWeight s (j + 1) := by rw [hN']
      _ = _ := by
        rw [Finset.sum_range_succ, hN']
        congr 1
        apply Finset.sum_congr rfl
        intro j _
        exact (em_dirichlet_eq_cpow (by omega : 0 < j + 1) s).symm
  have hpole : (N : ℂ) ^ (1 - s) = (N : ℂ) * (N : ℂ) ^ (-s) := by
    rw [sub_eq_add_neg, Complex.cpow_add _ _ h0, Complex.cpow_one]
  have hp1 : (N : ℂ) ^ (-s - 1) = (N : ℂ) ^ (-s) / (N : ℂ) := by
    rw [Complex.cpow_sub _ _ h0, Complex.cpow_one]
  have hp3 : (N : ℂ) ^ (-s - 3) = (N : ℂ) ^ (-s) / (N : ℂ)^3 := by
    rw [Complex.cpow_sub _ _ h0]
    exact congrArg (fun v : ℂ => (N : ℂ) ^ (-s) / v) (Complex.cpow_natCast (N : ℂ) 3)
  have hp5 : (N : ℂ) ^ (-s - 5) = (N : ℂ) ^ (-s) / (N : ℂ)^5 := by
    rw [Complex.cpow_sub _ _ h0]
    exact congrArg (fun v : ℂ => (N : ℂ) ^ (-s) / v) (Complex.cpow_natCast (N : ℂ) 5)
  unfold sixthEndpoint meanEndpoint endpointApprox correctedApprox eulerCorrection
  rw [hsum]
  unfold endpointDerivative endpointThirdDerivative endpointFifthDerivative dirichletWeight emThree
  simp only [Complex.ofReal_natCast, Complex.real_smul]
  rw [hpole, hp1, hp3, hp5, em_dirichlet_eq_cpow hN]
  simp only [Complex.ofReal_div, Complex.ofReal_one, Complex.ofReal_ofNat]
  ring

theorem riemann_zeta_em_three_error {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖riemannZeta s - emThree N s‖ ≤ sixthEndpointBudget N s := by
  rw [← sixth_endpoint_eq_em_three hN]
  exact sixth_endpoint_error hN hs h1

#print axioms sixth_trapezoid_cell_bound
#print axioms zeta_power_fifth_derivative
#print axioms zeta_power_sixth_derivative
#print axioms zeta_power_sixth_derivative_norm
#print axioms zeta_sixth_trapezoid_cell_error
#print axioms sixth_endpoint_step_bound
#print axioms sixth_endpoint_finite_budget
#print axioms endpoint_shifted_power_tendsto_zero
#print axioms sixth_endpoint_tendsto_zeta
#print axioms sixth_endpoint_error
#print axioms finite_zeta_eq_shifted_range
#print axioms em_dirichlet_eq_cpow
#print axioms sixth_endpoint_eq_em_three
#print axioms riemann_zeta_em_three_error

end IRHR
