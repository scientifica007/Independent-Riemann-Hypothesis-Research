import IRHR.EulerHolomorphic
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Analysis.Normed.Group.Continuity

set_option warningAsError true

open scoped BigOperators Topology
open Filter Set

namespace IRHR

theorem finite_zeta_eq_range (N : ℕ) (w : ℕ → ℂ) (h0 : w 0 = 0) :
    finiteZeta N w = ∑ n ∈ Finset.range (N + 1), w n := by
  induction N with
  | zero =>
    have he : Finset.Icc (1 : ℕ) 0 = ∅ := by
      ext n
      simp only [Finset.mem_Icc, Finset.not_mem_empty, iff_false]
      omega
    simp [finiteZeta, he, h0]
  | succ N ih =>
    rw [finite_zeta_succ, ih]
    exact (Finset.sum_range_succ w (N + 1)).symm

theorem finite_zeta_tendsto_riemannZeta {s : ℂ} (hs : 1 < s.re) :
    Tendsto (fun N : ℕ => finiteZeta N (dirichletWeight s)) atTop (𝓝 (riemannZeta s)) := by
  have hs0 : s ≠ 0 := by
    intro he
    subst s
    norm_num at hs
  have h0 : dirichletWeight s 0 = 0 := by
    unfold dirichletWeight
    rw [Nat.cast_zero, Complex.zero_cpow (neg_ne_zero.mpr hs0)]
  have hsum : HasSum (fun n : ℕ => 1 / (n : ℂ) ^ s) (riemannZeta s) := by
    rw [zeta_eq_tsum_one_div_nat_cpow hs]
    exact (Complex.summable_one_div_nat_cpow.mpr hs).hasSum
  have hw : HasSum (dirichletWeight s) (riemannZeta s) := by
    change HasSum (fun n : ℕ => (n : ℂ) ^ (-s)) (riemannZeta s)
    simpa only [Complex.cpow_neg, one_div] using hsum
  have h := hw.tendsto_sum_nat.comp (tendsto_add_atTop_nat 1)
  exact h.congr (fun N => (finite_zeta_eq_range N (dirichletWeight s) h0).symm)

theorem euler_correction_tendsto_zero {s : ℂ} (hs : 1 < s.re) :
    Tendsto (fun N : ℕ => eulerCorrection N s) atTop (𝓝 0) := by
  have hp := (_root_.tendsto_rpow_neg_atTop (sub_pos.mpr hs)).comp
    (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop)
  have hre : (1 - s).re = -(s.re - 1) := by
    simp only [Complex.sub_re, Complex.one_re]
    ring
  have hn : Tendsto (fun N : ℕ => ‖(N : ℂ) ^ (1 - s)‖) atTop (𝓝 0) := by
    apply hp.congr'
    filter_upwards [eventually_ge_atTop (1 : ℕ)] with N hN
    have hpos : (0 : ℝ) < (N : ℝ) := by
      exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hN)
    change (N : ℝ) ^ (-(s.re - 1)) = ‖(N : ℂ) ^ (1 - s)‖
    rw [← Complex.ofReal_natCast, Complex.norm_cpow_eq_rpow_re_of_pos hpos, hre]
  have hc : Tendsto (fun N : ℕ => (N : ℂ) ^ (1 - s)) atTop (𝓝 0) :=
    tendsto_zero_iff_norm_tendsto_zero.mpr hn
  unfold eulerCorrection
  simpa only [div_eq_mul_inv, zero_mul] using
    hc.mul (tendsto_const_nhds (x := (s - 1)⁻¹))

theorem corrected_approx_tendsto_riemannZeta_right {s : ℂ} (hs : 1 < s.re) :
    Tendsto (fun N : ℕ => correctedApprox N s) atTop (𝓝 (riemannZeta s)) := by
  simpa only [correctedApprox, add_zero] using
    (finite_zeta_tendsto_riemannZeta hs).add (euler_correction_tendsto_zero hs)

theorem euler_limit_eq_zeta_right {s : ℂ} (hs : 1 < s.re) :
    eulerLimit s = riemannZeta s := by
  have h1 : s ≠ 1 := by
    intro he
    subst s
    norm_num at hs
  exact (euler_limit_unique (zero_lt_one.trans hs) h1
    (corrected_approx_tendsto_riemannZeta_right hs)).symm

#print axioms finite_zeta_eq_range
#print axioms finite_zeta_tendsto_riemannZeta
#print axioms euler_correction_tendsto_zero
#print axioms corrected_approx_tendsto_riemannZeta_right
#print axioms euler_limit_eq_zeta_right

end IRHR
