import IRHR.ResidualGeometry
import Mathlib.NumberTheory.LSeries.Dirichlet

set_option warningAsError true

open scoped BigOperators Topology
open Filter Set

namespace IRHR

theorem weighted_prefix_le_last (a b : ℕ → ℝ) (hb : Antitone b)
    (ha : ∀ N : ℕ, (∑ i ∈ Finset.range N, a i) ≤ 0) (N : ℕ) :
    (∑ i ∈ Finset.range (N + 1), a i * b i) ≤
      (∑ i ∈ Finset.range (N + 1), a i) * b N := by
  induction N with
  | zero => simp
  | succ N ih =>
    change (∑ i ∈ Finset.range (N + 1 + 1), a i * b i) ≤
      (∑ i ∈ Finset.range (N + 1 + 1), a i) * b (N + 1)
    rw [Finset.sum_range_succ (fun i => a i * b i) (N + 1),
      Finset.sum_range_succ a (N + 1)]
    have h := mul_le_mul_of_nonpos_left (hb (Nat.le_succ N)) (ha (N + 1))
    calc
      _ ≤ (∑ i ∈ Finset.range (N + 1), a i) * b N + a (N + 1) * b (N + 1) :=
        add_le_add_right ih _
      _ ≤ (∑ i ∈ Finset.range (N + 1), a i) * b (N + 1) + a (N + 1) * b (N + 1) :=
        add_le_add_right h _
      _ = _ := by ring

theorem weighted_prefix_nonpos (a b : ℕ → ℝ) (hb : Antitone b)
    (hb0 : ∀ n, 0 ≤ b n) (ha : ∀ N : ℕ, (∑ i ∈ Finset.range N, a i) ≤ 0)
    (N : ℕ) : (∑ i ∈ Finset.range N, a i * b i) ≤ 0 := by
  cases N with
  | zero => simp
  | succ N =>
    exact (weighted_prefix_le_last a b hb ha N).trans
      (mul_nonpos_of_nonpos_of_nonneg (ha (N + 1)) (hb0 N))

theorem positive_damped_sum_has_positive_prefix (a b : ℕ → ℝ) (hb : Antitone b)
    (hb0 : ∀ n, 0 ≤ b n) {v : ℝ}
    (hlim : Tendsto (fun N : ℕ => ∑ i ∈ Finset.range N, a i * b i) atTop (𝓝 v))
    (hv : 0 < v) :
    ∃ N : ℕ, 0 < N ∧ 0 < ∑ i ∈ Finset.range N, a i := by
  by_contra h
  have ha (N : ℕ) : (∑ i ∈ Finset.range N, a i) ≤ 0 := by
    by_contra hn
    have hp : 0 < ∑ i ∈ Finset.range N, a i := lt_of_not_ge hn
    have hN : 0 < N := by
      by_contra hN
      have he : N = 0 := by omega
      subst N
      simp at hp
    exact h ⟨N, hN, hp⟩
  have hv' : v ≤ 0 := le_of_tendsto hlim
    (Eventually.of_forall (weighted_prefix_nonpos a b hb hb0 ha))
  linarith

noncomputable def moebiusProjectionTerm (z s : ℂ) (i : ℕ) : ℝ :=
  (z * ((ArithmeticFunction.moebius (i + 1) : ℂ) * dirichletWeight s (i + 1))).re

theorem moebius_projection_prefix (z s : ℂ) (N : ℕ) :
    (∑ i ∈ Finset.range N, moebiusProjectionTerm z s i) =
      (z * finiteMoebius N (dirichletWeight s)).re := by
  induction N with
  | zero =>
    have he : Finset.Icc (1 : ℕ) 0 = ∅ := by
      ext n
      simp only [Finset.mem_Icc, Finset.not_mem_empty, iff_false]
      omega
    simp [finiteMoebius, he]
  | succ N ih =>
    rw [Finset.sum_range_succ, ih]
    have hm : finiteMoebius (N + 1) (dirichletWeight s) =
        finiteMoebius N (dirichletWeight s) +
          (ArithmeticFunction.moebius (N + 1) : ℂ) * dirichletWeight s (N + 1) :=
      finite_zeta_succ N (fun n => (ArithmeticFunction.moebius n : ℂ) * dirichletWeight s n)
    change (z * finiteMoebius N (dirichletWeight s)).re +
      (z * ((ArithmeticFunction.moebius (N + 1) : ℂ) * dirichletWeight s (N + 1))).re =
      (z * finiteMoebius (N + 1) (dirichletWeight s)).re
    rw [hm, mul_add, Complex.add_re]

theorem dirichlet_weight_real_shift {n : ℕ} (hn : 0 < n) (s : ℂ) (d : ℝ) :
    dirichletWeight (s + (d : ℂ)) n =
      dirichletWeight s n * (((n : ℝ) ^ (-d) : ℝ) : ℂ) := by
  have hn0 : (n : ℂ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hn)
  have hp : (n : ℂ) ^ (-(d : ℂ)) = (((n : ℝ) ^ (-d) : ℝ) : ℂ) := by
    rw [Complex.ofReal_cpow (Nat.cast_nonneg n), Complex.ofReal_natCast, Complex.ofReal_neg]
  unfold dirichletWeight
  rw [show -(s + (d : ℂ)) = -s + -(d : ℂ) by ring,
    Complex.cpow_add _ _ hn0, hp]

theorem finite_moebius_tendsto_reciprocal {s : ℂ} (hs : 1 < s.re) :
    Tendsto (fun N : ℕ => finiteMoebius N (dirichletWeight s)) atTop
      (𝓝 (riemannZeta s)⁻¹) := by
  let f : ℕ → ℂ := fun n => (ArithmeticFunction.moebius n : ℂ)
  have hz : riemannZeta s ≠ 0 := zeta_nonzero_closed_right hs.le
  have hprod : riemannZeta s * LSeries f s = 1 := by
    have h := ArithmeticFunction.LSeries_zeta_mul_Lseries_moebius hs
    rw [ArithmeticFunction.LSeries_zeta_eq_riemannZeta hs] at h
    exact h
  have hL : LSeries f s = (riemannZeta s)⁻¹ := by
    calc
      LSeries f s = (riemannZeta s)⁻¹ * (riemannZeta s * LSeries f s) := by
        rw [← mul_assoc, inv_mul_cancel₀ hz, one_mul]
      _ = _ := by rw [hprod, mul_one]
  have hsum : HasSum (LSeries.term f s) (LSeries f s) :=
    (ArithmeticFunction.LSeriesSummable_moebius_iff.mpr hs).LSeriesHasSum
  have heq : (fun n : ℕ => (ArithmeticFunction.moebius n : ℂ) * dirichletWeight s n) =
      LSeries.term f s := by
    funext n
    by_cases hn : n = 0
    · subst n
      simp [LSeries.term_zero]
    · rw [LSeries.term_of_ne_zero hn, dirichletWeight, Complex.cpow_neg, div_eq_mul_inv]
  have hzero : (ArithmeticFunction.moebius 0 : ℂ) * dirichletWeight s 0 = 0 := by
    simpa only [LSeries.term_zero] using congrFun heq 0
  rw [← heq, hL] at hsum
  have h := hsum.tendsto_sum_nat.comp (tendsto_add_atTop_nat 1)
  exact h.congr (fun N => (finite_zeta_eq_range N
    (fun n => (ArithmeticFunction.moebius n : ℂ) * dirichletWeight s n) hzero).symm)

theorem shifted_ratio_positive_implies_moebius_direction {s : ℂ} {d : ℝ}
    (hd : 0 ≤ d) (hs : 1 < (s + (d : ℂ)).re)
    (hpos : 0 < (riemannZeta s / riemannZeta (s + (d : ℂ))).re) :
    ∃ M : ℕ, 0 < M ∧ 0 < (riemannZeta s * finiteMoebius M (dirichletWeight s)).re := by
  let a : ℕ → ℝ := moebiusProjectionTerm (riemannZeta s) s
  let b : ℕ → ℝ := fun i => ((i + 1 : ℕ) : ℝ) ^ (-d)
  have hb : Antitone b := by
    intro i j hij
    change ((j + 1 : ℕ) : ℝ) ^ (-d) ≤ ((i + 1 : ℕ) : ℝ) ^ (-d)
    apply Real.rpow_le_rpow_of_nonpos
    · exact_mod_cast (Nat.succ_pos i)
    · exact_mod_cast (Nat.succ_le_succ hij)
    · linarith
  have hb0 (i : ℕ) : 0 ≤ b i := Real.rpow_nonneg (Nat.cast_nonneg _) _
  have heq (N : ℕ) : (∑ i ∈ Finset.range N, a i * b i) =
      (riemannZeta s * finiteMoebius N (dirichletWeight (s + (d : ℂ)))).re := by
    rw [← moebius_projection_prefix]
    apply Finset.sum_congr rfl
    intro i _
    change (riemannZeta s * ((ArithmeticFunction.moebius (i + 1) : ℂ) *
      dirichletWeight s (i + 1))).re * (((i + 1 : ℕ) : ℝ) ^ (-d)) =
      (riemannZeta s * ((ArithmeticFunction.moebius (i + 1) : ℂ) *
        dirichletWeight (s + (d : ℂ)) (i + 1))).re
    rw [dirichlet_weight_real_shift (n := i + 1) (by omega) s d]
    have hm : riemannZeta s * ((ArithmeticFunction.moebius (i + 1) : ℂ) *
        (dirichletWeight s (i + 1) * ((((i + 1 : ℕ) : ℝ) ^ (-d) : ℝ) : ℂ))) =
        (riemannZeta s * ((ArithmeticFunction.moebius (i + 1) : ℂ) *
          dirichletWeight s (i + 1))) * ((((i + 1 : ℕ) : ℝ) ^ (-d) : ℝ) : ℂ) := by ring
    have hre (z : ℂ) (t : ℝ) : (z * (t : ℂ)).re = z.re * t := by
      simp only [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero]
    rw [hm, hre]
  have ht : Tendsto (fun N : ℕ =>
      riemannZeta s * finiteMoebius N (dirichletWeight (s + (d : ℂ)))) atTop
      (𝓝 (riemannZeta s / riemannZeta (s + (d : ℂ)))) := by
    simpa only [div_eq_mul_inv] using
      (tendsto_const_nhds (x := riemannZeta s)).mul (finite_moebius_tendsto_reciprocal hs)
  have hr : Tendsto (fun N : ℕ =>
      (riemannZeta s * finiteMoebius N (dirichletWeight (s + (d : ℂ)))).re) atTop
      (𝓝 (riemannZeta s / riemannZeta (s + (d : ℂ))).re) :=
    (Complex.continuous_re.tendsto _).comp ht
  have hlim : Tendsto (fun N : ℕ => ∑ i ∈ Finset.range N, a i * b i) atTop
      (𝓝 (riemannZeta s / riemannZeta (s + (d : ℂ))).re) :=
    hr.congr (fun N => (heq N).symm)
  obtain ⟨M, hM, hproj⟩ := positive_damped_sum_has_positive_prefix a b hb hb0 hlim hpos
  change 0 < ∑ i ∈ Finset.range M, moebiusProjectionTerm (riemannZeta s) s i at hproj
  rw [moebius_projection_prefix] at hproj
  exact ⟨M, hM, hproj⟩

#print axioms weighted_prefix_le_last
#print axioms weighted_prefix_nonpos
#print axioms positive_damped_sum_has_positive_prefix
#print axioms moebius_projection_prefix
#print axioms dirichlet_weight_real_shift
#print axioms finite_moebius_tendsto_reciprocal
#print axioms shifted_ratio_positive_implies_moebius_direction

end IRHR
