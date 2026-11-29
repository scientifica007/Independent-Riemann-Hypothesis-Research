import IRHR.CorrelatedSieve

set_option warningAsError true

open scoped Interval Topology
open Filter Set MeasureTheory

namespace IRHR

theorem weighted_cell_parts {a b : ℝ} (hab : a ≤ b)
    {u du : ℝ → ℝ} {f g : ℝ → ℂ}
    (hu : ∀ x ∈ Icc a b, HasDerivAt u (du x) x)
    (hf : ∀ x ∈ Icc a b, HasDerivAt f (g x) x)
    (hdu : ContinuousOn du (Icc a b)) (hg : ContinuousOn g (Icc a b)) :
    (∫ x in a..b, u x • g x) + (∫ x in a..b, du x • f x) =
      u b • f b - u a • f a := by
  have huc : ContinuousOn u (Icc a b) :=
    fun x hx => (hu x hx).continuousAt.continuousWithinAt
  have hfc : ContinuousOn f (Icc a b) :=
    fun x hx => (hf x hx).continuousAt.continuousWithinAt
  have hI := (huc.smul hg).intervalIntegrable_of_Icc (μ := volume) hab
  have hJ := (hdu.smul hfc).intervalIntegrable_of_Icc (μ := volume) hab
  rw [← intervalIntegral.integral_add hI hJ]
  apply intervalIntegral.integral_eq_sub_of_hasDerivAt
  · intro x hx
    rw [uIcc_of_le hab] at hx
    exact (hu x hx).smul (hf x hx)
  · exact hI.add hJ

theorem midpoint_kernel_identity {a : ℝ} {f g h : ℝ → ℂ}
    (hf : ∀ x ∈ Icc a (a + 2), HasDerivAt f (g x) x)
    (hg : ∀ x ∈ Icc a (a + 2), HasDerivAt g (h x) x)
    (hh : ContinuousOn h (Icc a (a + 2))) :
    f (a + 1) - (1 / 2 : ℝ) • (∫ x in a..(a + 2), f x) =
      -(1 / 2 : ℝ) •
        ((∫ x in a..(a + 1), ((x - a)^2 / 2) • h x) +
         (∫ x in (a + 1)..(a + 2), ((a + 2 - x)^2 / 2) • h x)) := by
  have hL : Icc a (a + 1) ⊆ Icc a (a + 2) := fun x hx => ⟨hx.1, by linarith [hx.2]⟩
  have hR : Icc (a + 1) (a + 2) ⊆ Icc a (a + 2) := fun x hx => ⟨by linarith [hx.1], hx.2⟩
  have hab : a ≤ a + 1 := by linarith
  have hbc : a + 1 ≤ a + 2 := by linarith
  have hgc : ContinuousOn g (Icc a (a + 2)) :=
    fun x hx => (hg x hx).continuousAt.continuousWithinAt
  have hfc : ContinuousOn f (Icc a (a + 2)) :=
    fun x hx => (hf x hx).continuousAt.continuousWithinAt
  have hleft := weighted_cell_parts hab
    (u := fun x => x - a) (du := fun _ => 1)
    (fun x _ => (hasDerivAt_id' x).sub_const a)
    (fun x hx => hf x (hL hx)) continuous_const.continuousOn (hgc.mono hL)
  have hright := weighted_cell_parts hbc
    (u := fun x => a + 2 - x) (du := fun _ => -1)
    (fun x _ => (hasDerivAt_id' x).const_sub (a + 2))
    (fun x hx => hf x (hR hx)) continuous_const.continuousOn (hgc.mono hR)
  have hquadL : ∀ x ∈ Icc a (a + 1),
      HasDerivAt (fun y : ℝ => (y - a)^2 / 2) (x - a) x := by
    intro x _
    convert (((hasDerivAt_id' x).sub_const a).pow 2).div_const 2 using 1
    ring
  have hquadR : ∀ x ∈ Icc (a + 1) (a + 2),
      HasDerivAt (fun y : ℝ => (a + 2 - y)^2 / 2) (-(a + 2 - x)) x := by
    intro x _
    convert (((hasDerivAt_id' x).const_sub (a + 2)).pow 2).div_const 2 using 1
    ring
  have hleft2 := weighted_cell_parts hab hquadL (fun x hx => hg x (hL hx))
    (continuous_id.sub continuous_const).continuousOn (hh.mono hL)
  have hright2 := weighted_cell_parts hbc hquadR (fun x hx => hg x (hR hx))
    ((continuous_const.sub continuous_id).neg).continuousOn (hh.mono hR)
  have hsum := intervalIntegral.integral_add_adjacent_intervals
    ((hfc.mono hL).intervalIntegrable_of_Icc (μ := volume) hab) ((hfc.mono hR).intervalIntegrable_of_Icc (μ := volume) hbc)
  have h1 : a + 1 - a = 1 := by ring
  have h2 : a + 2 - (a + 1) = 1 := by ring
  rw [← hsum]
  simp only [one_smul, neg_one_smul, neg_smul, intervalIntegral.integral_neg,
    h1, h2, sub_self, zero_smul, sub_zero] at hleft hright hleft2 hright2
  norm_num [Complex.real_smul] at hleft hright hleft2 hright2 ⊢
  linear_combination -(1/2 : ℂ) * hleft + (1/2 : ℂ) * hright +
    (1/2 : ℂ) * hleft2 + (1/2 : ℂ) * hright2

theorem bounded_weight_integral {a b : ℝ} (hab : a ≤ b)
    {u : ℝ → ℝ} {h : ℝ → ℂ}
    (hu : ContinuousOn u (Icc a b)) (hh : ContinuousOn h (Icc a b))
    (hw : ∀ x ∈ Icc a b, 0 ≤ u x ∧ u x ≤ 1 / 2) :
    ‖∫ x in a..b, u x • h x‖ ≤ (1 / 2 : ℝ) * ∫ x in a..b, ‖h x‖ := by
  have hI := (hu.smul hh).norm.intervalIntegrable_of_Icc (μ := volume) hab
  have hJ : IntervalIntegrable (fun x => (1 / 2 : ℝ) * ‖h x‖) volume a b :=
    (continuous_const.continuousOn.mul hh.norm).intervalIntegrable_of_Icc hab
  rw [← intervalIntegral.integral_const_mul]
  apply (intervalIntegral.norm_integral_le_integral_norm hab).trans
  apply intervalIntegral.integral_mono_on hab hI hJ
  intro x hx
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (hw x hx).1]
  exact mul_le_mul_of_nonneg_right (hw x hx).2 (norm_nonneg (h x))

theorem midpoint_cell_bound {a : ℝ} {f g h : ℝ → ℂ}
    (hf : ∀ x ∈ Icc a (a + 2), HasDerivAt f (g x) x)
    (hg : ∀ x ∈ Icc a (a + 2), HasDerivAt g (h x) x)
    (hh : ContinuousOn h (Icc a (a + 2))) :
    ‖f (a + 1) - (1 / 2 : ℝ) • (∫ x in a..(a + 2), f x)‖ ≤
      (1 / 4 : ℝ) * ∫ x in a..(a + 2), ‖h x‖ := by
  have hL : Icc a (a + 1) ⊆ Icc a (a + 2) := fun x hx => ⟨hx.1, by linarith [hx.2]⟩
  have hR : Icc (a + 1) (a + 2) ⊆ Icc a (a + 2) := fun x hx => ⟨by linarith [hx.1], hx.2⟩
  have hab : a ≤ a + 1 := by linarith
  have hbc : a + 1 ≤ a + 2 := by linarith
  have hleft := bounded_weight_integral hab
    (u := fun x => (x - a)^2 / 2)
    (by fun_prop) (hh.mono hL) (by
      intro x hx
      have h0 : 0 ≤ x - a := by linarith [hx.1]
      have h1 : x - a ≤ 1 := by linarith [hx.2]
      constructor
      · positivity
      · nlinarith [mul_nonneg h0 (sub_nonneg.mpr h1)])
  have hright := bounded_weight_integral hbc
    (u := fun x => (a + 2 - x)^2 / 2)
    (by fun_prop) (hh.mono hR) (by
      intro x hx
      have h0 : 0 ≤ a + 2 - x := by linarith [hx.2]
      have h1 : a + 2 - x ≤ 1 := by linarith [hx.1]
      constructor
      · positivity
      · nlinarith [mul_nonneg h0 (sub_nonneg.mpr h1)])
  have hsum := intervalIntegral.integral_add_adjacent_intervals
    (((hh.mono hL).norm).intervalIntegrable_of_Icc (μ := volume) hab)
    (((hh.mono hR).norm).intervalIntegrable_of_Icc (μ := volume) hbc)
  rw [midpoint_kernel_identity hf hg hh, norm_smul]
  have hc : ‖(-(1 / 2 : ℝ))‖ = 1 / 2 := by norm_num [Real.norm_eq_abs]
  rw [hc]
  have ht := norm_add_le (∫ x in a..(a + 1), ((x - a)^2 / 2) • h x)
    (∫ x in (a + 1)..(a + 2), ((a + 2 - x)^2 / 2) • h x)
  linarith

theorem odd_sieve_midpoint_step {N : ℕ} (hN : 0 < N) {s : ℂ} (h1 : s ≠ 1) :
    sieveApprox 2 (N + 1) s - sieveApprox 2 N s =
      (((2 * N : ℝ) + 1 : ℝ) : ℂ) ^ (-s) -
        (1 / 2 : ℝ) • (∫ x in (2 * N : ℝ)..(2 * N + 2 : ℝ), (x : ℂ) ^ (-s)) := by
  have ha : (0 : ℝ) < ((2 * N : ℕ) : ℝ) := by exact_mod_cast (by omega : 0 < 2 * N)
  have hb : ((2 * N : ℕ) : ℝ) ≤ ((2 * (N + 1) : ℕ) : ℝ) := by exact_mod_cast (by omega : 2 * N ≤ 2 * (N + 1))
  have hi : (∫ x : ℝ in ((2 * N : ℕ) : ℝ)..((2 * (N + 1) : ℕ) : ℝ), (x : ℂ) ^ (-s)) =
      eulerCorrection (2 * N) s - eulerCorrection (2 * (N + 1)) s := by
    rw [euler_cell_integral ha hb h1]
    unfold eulerCorrection
    simp only [Complex.ofReal_natCast]
    have hd (x : ℂ) : x / (1 - s) = -(x / (s - 1)) := by
      rw [← neg_sub s 1, div_neg]
    rw [hd, sub_div]
    ring
  have hs2 : finiteZeta (2 * (N + 1)) (dirichletWeight s) =
      finiteZeta (2 * N) (dirichletWeight s) + dirichletWeight s (2 * N + 1) +
        dirichletWeight s (2 * (N + 1)) := by
    rw [show 2 * (N + 1) = 2 * N + 1 + 1 by omega, finite_zeta_succ, finite_zeta_succ]
  have hmul := dirichlet_weight_mul s 2 (N + 1)
  have hC1 := dilation_euler_correction (p := 2) (by decide) (N + 1) s
  have hC0 := dilation_euler_correction (p := 2) (by decide) N s
  have hI : (∫ x : ℝ in (2 * N : ℝ)..(2 * N + 2 : ℝ), (x : ℂ) ^ (-s)) =
      eulerCorrection (2 * N) s - eulerCorrection (2 * (N + 1)) s := by
    have ha' : ((2 * N : ℕ) : ℝ) = 2 * (N : ℝ) := by
      push_cast
      norm_num
    have hb' : ((2 * (N + 1) : ℕ) : ℝ) = 2 * (N : ℝ) + 2 := by
      push_cast
      ring
    rw [ha', hb'] at hi
    exact hi
  have hw : dirichletWeight s (2 * N + 1) = (((2 * N : ℝ) + 1 : ℝ) : ℂ) ^ (-s) := by
    unfold dirichletWeight
    push_cast
    norm_num
  rw [hI, ← hw]
  unfold sieveApprox correctedApprox
  rw [hs2, finite_zeta_succ N, hmul, hC1, hC0]
  norm_num [Complex.real_smul]
  ring

#print axioms weighted_cell_parts
#print axioms midpoint_kernel_identity
#print axioms bounded_weight_integral
#print axioms midpoint_cell_bound
#print axioms odd_sieve_midpoint_step

end IRHR
