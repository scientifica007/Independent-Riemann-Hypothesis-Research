import IRHR.MoebiusDamping

set_option warningAsError true

open scoped BigOperators Topology
open Filter Set

namespace IRHR

theorem real_dirichlet_weight (x : ℝ) (n : ℕ) :
    dirichletWeight (x : ℂ) n = (((n : ℝ) ^ (-x) : ℝ) : ℂ) := by
  unfold dirichletWeight
  rw [Complex.ofReal_cpow (Nat.cast_nonneg n), Complex.ofReal_natCast, Complex.ofReal_neg]

theorem finite_zeta_real_coordinates (x : ℝ) (N : ℕ) :
    (finiteZeta N (dirichletWeight (x : ℂ))).im = 0 ∧
      (0 < N → 1 ≤ (finiteZeta N (dirichletWeight (x : ℂ))).re) := by
  induction N with
  | zero =>
    have he : Finset.Icc (1 : ℕ) 0 = ∅ := by decide
    simp [finiteZeta, he]
  | succ N ih =>
    rw [finite_zeta_succ, real_dirichlet_weight, Complex.add_im, Complex.add_re,
      Complex.ofReal_im, Complex.ofReal_re, ih.1, add_zero]
    refine ⟨rfl, fun _ => ?_⟩
    cases N with
    | zero =>
      have he : Finset.Icc (1 : ℕ) 0 = ∅ := by decide
      simp [finiteZeta, he]
    | succ N =>
      exact le_add_of_le_of_nonneg (ih.2 (Nat.succ_pos N))
        (Real.rpow_nonneg (Nat.cast_nonneg _) _)

theorem riemann_zeta_real_right_positive {x : ℝ} (hx : 1 < x) :
    ∃ y : ℝ, 1 ≤ y ∧ riemannZeta (x : ℂ) = (y : ℂ) := by
  have ht := finite_zeta_tendsto_riemannZeta (s := (x : ℂ))
    (by simpa only [Complex.ofReal_re] using hx)
  have hr := (Complex.continuous_re.tendsto _).comp ht
  have hi := (Complex.continuous_im.tendsto _).comp ht
  have hzero : Tendsto (fun N : ℕ => (finiteZeta N (dirichletWeight (x : ℂ))).im)
      atTop (𝓝 0) :=
    (tendsto_const_nhds (x := (0 : ℝ))).congr
      (fun N => (finite_zeta_real_coordinates x N).1.symm)
  have him : (riemannZeta (x : ℂ)).im = 0 := tendsto_nhds_unique hi hzero
  have hre : 1 ≤ (riemannZeta (x : ℂ)).re := by
    apply ge_of_tendsto hr
    filter_upwards [eventually_ge_atTop (1 : ℕ)] with N hN
    exact (finite_zeta_real_coordinates x N).2 hN
  refine ⟨(riemannZeta (x : ℂ)).re, hre, ?_⟩
  apply Complex.ext
  · exact rfl
  · simpa only [Complex.ofReal_im] using him

theorem riemann_zeta_real_half_strip_negative_re {x : ℝ}
    (hx : 1 / 2 < x) (h1 : x < 1) :
    (riemannZeta (x : ℂ)).re < 0 := by
  have hp : 0 < x := by linarith
  have hne : (x : ℂ) ≠ 1 := by
    intro h
    have he := congrArg Complex.re h
    simp only [Complex.ofReal_re, Complex.one_re] at he
    linarith
  have hA : correctedApprox 1 (x : ℂ) = ((1 + 1 / (x - 1) : ℝ) : ℂ) := by
    calc
      correctedApprox 1 (x : ℂ) = 1 + 1 / ((x : ℂ) - 1) := by
        simp [correctedApprox, finiteZeta, dirichletWeight, eulerCorrection]
      _ = _ := by push_cast; rfl
  have hE : eulerErrorBound 1 (x : ℂ) = 1 := by
    unfold eulerErrorBound
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos hp, Complex.ofReal_re,
      div_self hp.ne', Nat.cast_one, Real.one_rpow, mul_one]
  have herr := riemann_zeta_euler_error_bound (s := (x : ℂ))
    (by simpa only [Complex.ofReal_re] using hp) hne (N := 1) (by decide)
  have h := (Complex.re_le_norm (riemannZeta (x : ℂ) - correctedApprox 1 (x : ℂ))).trans herr
  rw [Complex.sub_re, hA, Complex.ofReal_re, hE] at h
  have hden : 0 < 1 - x := sub_pos.mpr h1
  have hlt : (2 : ℝ) < 1 / (1 - x) := (lt_div_iff₀ hden).mpr (by linarith)
  rw [show x - 1 = -(1 - x) by ring, div_neg] at h
  linarith

theorem real_half_strip_shift_ratio_negative {x d : ℝ}
    (hx : 1 / 2 < x) (h1 : x < 1) (hd : 1 < x + d) :
    (riemannZeta (x : ℂ) / riemannZeta ((x : ℂ) + (d : ℂ))).re < 0 := by
  obtain ⟨y, hy, he⟩ := riemann_zeta_real_right_positive hd
  rw [← Complex.ofReal_add, he, Complex.div_ofReal_re]
  exact div_neg_of_neg_of_pos (riemann_zeta_real_half_strip_negative_re hx h1)
    (zero_lt_one.trans_le hy)

theorem rpow_neg_two_thirds_lower {x c : ℝ} (hx : 0 < x)
    (h : c ^ 3 < (x ^ 2)⁻¹) : c < x ^ (-(2 / 3 : ℝ)) := by
  have hcube : (x ^ (-(2 / 3 : ℝ))) ^ (3 : ℕ) = (x ^ 2)⁻¹ := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hx.le]
    rw [show -(2 / 3 : ℝ) * (3 : ℕ) = -(2 : ℝ) by norm_num,
      Real.rpow_neg hx.le]
    norm_num [Real.rpow_natCast]
  by_contra hn
  have hh := pow_le_pow_left₀ (Real.rpow_nonneg hx.le (-(2 / 3 : ℝ))) (le_of_not_gt hn) 3
  rw [hcube] at hh
  exact (not_lt_of_ge hh) h

theorem moebius_three_real_negative :
    ∃ y : ℝ, y < 0 ∧
      finiteMoebius 3 (dirichletWeight ((2 / 3 : ℝ) : ℂ)) = (y : ℂ) := by
  have h2 : (3 / 5 : ℝ) < (2 : ℝ) ^ (-(2 / 3 : ℝ)) :=
    rpow_neg_two_thirds_lower (by norm_num) (by norm_num)
  have h3 : (2 / 5 : ℝ) < (3 : ℝ) ^ (-(2 / 3 : ℝ)) :=
    rpow_neg_two_thirds_lower (by norm_num) (by norm_num)
  refine ⟨1 - (2 : ℝ) ^ (-(2 / 3 : ℝ)) - (3 : ℝ) ^ (-(2 / 3 : ℝ)), by linarith, ?_⟩
  have he : Finset.Icc (1 : ℕ) 3 = {1, 2, 3} := by decide
  have hmu2 := ArithmeticFunction.moebius_apply_prime (by decide : Nat.Prime 2)
  have hmu3 := ArithmeticFunction.moebius_apply_prime (by decide : Nat.Prime 3)
  unfold finiteMoebius
  rw [he]
  simp [Finset.sum_insert, hmu2, hmu3, real_dirichlet_weight,
    Complex.ofReal_sub, sub_eq_add_neg, add_assoc]
  change dirichletWeight ((2 / 3 : ℝ) : ℂ) 1 +
      (-dirichletWeight ((2 / 3 : ℝ) : ℂ) 2 +
        -dirichletWeight ((2 / 3 : ℝ) : ℂ) 3) =
      1 + (-(((2 : ℝ) ^ (-(2 / 3 : ℝ))) : ℂ) +
        -(((3 : ℝ) ^ (-(2 / 3 : ℝ))) : ℂ))
  rw [real_dirichlet_weight (2 / 3 : ℝ) 1,
    real_dirichlet_weight (2 / 3 : ℝ) 2,
    real_dirichlet_weight (2 / 3 : ℝ) 3]
  simp only [Nat.cast_one, Nat.cast_ofNat, Real.one_rpow, Complex.ofReal_one]

theorem shift_ratio_test_not_necessary :
    ∃ s : ℂ, 1 / 2 < s.re ∧ s.re < 1 ∧ riemannZeta s ≠ 0 ∧
      (∃ M : ℕ, 0 < M ∧ 0 < (riemannZeta s * finiteMoebius M (dirichletWeight s)).re) ∧
      (∀ d : ℝ, 0 ≤ d → 1 < (s + (d : ℂ)).re →
        (riemannZeta s / riemannZeta (s + (d : ℂ))).re < 0) := by
  let s : ℂ := ((2 / 3 : ℝ) : ℂ)
  have hx : (1 / 2 : ℝ) < 2 / 3 := by norm_num
  have h1 : (2 / 3 : ℝ) < 1 := by norm_num
  have hz : (riemannZeta s).re < 0 := riemann_zeta_real_half_strip_negative_re hx h1
  refine ⟨s, hx, h1, ?_, ?_, ?_⟩
  · intro he
    rw [he, Complex.zero_re] at hz
    exact (lt_irrefl 0) hz
  · obtain ⟨y, hy, he⟩ := moebius_three_real_negative
    refine ⟨3, by decide, ?_⟩
    change 0 < (riemannZeta s * finiteMoebius 3 (dirichletWeight ((2 / 3 : ℝ) : ℂ))).re
    rw [he, Complex.re_mul_ofReal]
    exact mul_pos_of_neg_of_neg hz hy
  · intro d _ hd
    apply real_half_strip_shift_ratio_negative hx h1
    simpa only [s, Complex.add_re, Complex.ofReal_re] using hd

#print axioms real_dirichlet_weight
#print axioms finite_zeta_real_coordinates
#print axioms riemann_zeta_real_right_positive
#print axioms riemann_zeta_real_half_strip_negative_re
#print axioms real_half_strip_shift_ratio_negative
#print axioms rpow_neg_two_thirds_lower
#print axioms moebius_three_real_negative
#print axioms shift_ratio_test_not_necessary

end IRHR
