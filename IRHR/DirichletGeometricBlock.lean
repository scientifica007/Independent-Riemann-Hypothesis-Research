import IRHR.GeometricBlock
import Mathlib.Analysis.Calculus.Deriv.MeanValue

set_option warningAsError true

open scoped BigOperators
open Set

namespace IRHR

theorem log_linearization_error {x : ℝ} (hx : 0 ≤ x) :
    0 ≤ x - Real.log (1 + x) ∧ x - Real.log (1 + x) ≤ x ^ 2 / 2 := by
  have hp : 0 < 1 + x := by linarith
  have hlo := Real.log_le_sub_one_of_pos hp
  constructor
  · linarith
  · let f : ℝ → ℝ := fun y => y ^ 2 / 2 - y + Real.log (1 + y)
    let g : ℝ → ℝ := fun y => y - 1 + (1 + y)⁻¹
    have hd : ∀ y ∈ Ici (0 : ℝ), HasDerivAt f (g y) y := by
      intro y hy
      have hy' : 0 ≤ y := hy
      have hpos : 0 < 1 + y := by linarith
      have hlog := ((hasDerivAt_id' y).const_add 1).log hpos.ne'
      have h := ((((hasDerivAt_id' y).pow 2).div_const 2).sub
        (hasDerivAt_id' y)).add hlog
      convert h using 1
      dsimp [g]
      ring
    have hc : ContinuousOn f (Ici (0 : ℝ)) :=
      fun y hy => (hd y hy).continuousAt.continuousWithinAt
    have hm : MonotoneOn f (Ici (0 : ℝ)) := by
      apply monotoneOn_of_hasDerivWithinAt_nonneg (f' := g) (convex_Ici _) hc
      · intro y hy
        exact (hd y (interior_subset hy)).hasDerivWithinAt
      · intro y hy
        have hy' : 0 ≤ y := interior_subset hy
        have hpos : 0 < 1 + y := by linarith
        change 0 ≤ y - 1 + (1 + y)⁻¹
        have he : (y - 1 + (1 + y)⁻¹) * (1 + y) = y ^ 2 := by
          field_simp [hpos.ne']
          ring
        by_contra hn
        have hneg := mul_neg_of_neg_of_pos (lt_of_not_ge hn) hpos
        rw [he] at hneg
        exact (not_lt_of_ge (sq_nonneg y)) hneg
    have h := hm (Set.mem_Ici.mpr (le_refl (0 : ℝ))) (Set.mem_Ici.mpr hx) hx
    have hzero : f 0 = 0 := by simp [f]
    rw [hzero] at h
    dsimp [f] at h
    linarith

theorem negative_exp_segment_bound {s : ℂ} (hs : 0 ≤ s.re) {u v : ℝ}
    (hu : 0 ≤ u) (huv : u ≤ v) :
    ‖Complex.exp (-s * (v : ℂ)) - Complex.exp (-s * (u : ℂ))‖ ≤ ‖s‖ * (v - u) := by
  let f : ℝ → ℂ := fun x => Complex.exp (-s * (x : ℂ))
  let g : ℝ → ℂ := fun x => Complex.exp (-s * (x : ℂ)) * (-s)
  have hd (x : ℝ) : HasDerivAt f (g x) x := by
    have h := ((hasDerivAt_id' (x : ℂ)).const_mul (-s)).cexp
    simpa only [f, g, mul_one] using h.comp_ofReal
  have hb : ∀ x ∈ Ico u v, ‖g x‖ ≤ ‖s‖ := by
    intro x hx
    have hx' : 0 ≤ x := hu.trans hx.1
    dsimp [g]
    rw [norm_mul, norm_neg, Complex.norm_exp]
    have hre : (-s * (x : ℂ)).re = -s.re * x := by
      simp [Complex.mul_re]
    rw [hre]
    have he : Real.exp (-s.re * x) ≤ 1 := by
      rw [← Real.exp_zero]
      exact Real.exp_le_exp.mpr (by nlinarith only [mul_nonneg hs hx'])
    simpa only [one_mul] using mul_le_mul_of_nonneg_right he (norm_nonneg s)
  exact norm_image_sub_le_of_norm_deriv_le_segment'
    (fun x _ => (hd x).hasDerivWithinAt) hb v ⟨huv, le_rfl⟩

noncomputable def dirichletGeometricRatio (s : ℂ) (m : ℕ) : ℂ :=
  Complex.exp (-s / (m : ℂ))

theorem dirichlet_block_exp_identity (s : ℂ) {m : ℕ} (hm : 0 < m) (j : ℕ) :
    dirichletWeight s (m + j) = dirichletWeight s m *
      Complex.exp (-s * (Real.log (1 + (j : ℝ) / (m : ℝ)) : ℂ)) := by
  have hmR : 0 < (m : ℝ) := by exact_mod_cast hm
  have hmC : (m : ℂ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hm)
  have hmj : (m + j : ℕ) ≠ 0 := by omega
  have hmjC : ((m + j : ℕ) : ℂ) ≠ 0 := by exact_mod_cast hmj
  have hp : 0 < 1 + (j : ℝ) / (m : ℝ) := by positivity
  have he : ((m + j : ℕ) : ℝ) = (m : ℝ) * (1 + (j : ℝ) / (m : ℝ)) := by
    push_cast
    field_simp [hmR.ne']
  have hlog : Real.log ((m + j : ℕ) : ℝ) =
      Real.log (m : ℝ) + Real.log (1 + (j : ℝ) / (m : ℝ)) := by
    rw [he, Real.log_mul hmR.ne' hp.ne']
  unfold dirichletWeight
  rw [Complex.cpow_def_of_ne_zero hmjC, Complex.cpow_def_of_ne_zero hmC]
  rw [← Complex.ofReal_natCast (m + j), ← Complex.ofReal_natCast m,
    ← Complex.ofReal_log (Nat.cast_nonneg (m + j)),
    ← Complex.ofReal_log (Nat.cast_nonneg m), hlog, Complex.ofReal_add]
  rw [← Complex.exp_add]
  congr 1
  ring

theorem geometric_ratio_power (s : ℂ) (m j : ℕ) :
    dirichletGeometricRatio s m ^ j =
      Complex.exp (-s * (((j : ℝ) / (m : ℝ)) : ℂ)) := by
  unfold dirichletGeometricRatio
  rw [← Complex.exp_nat_mul]
  simp only [Complex.ofReal_natCast]
  congr 1
  simp only [div_eq_mul_inv]
  ring

theorem dirichlet_geometric_point_error {s : ℂ} (hs : 0 < s.re)
    {m : ℕ} (hm : 0 < m) (j : ℕ) :
    ‖dirichletWeight s (m + j) - dirichletWeight s m *
      dirichletGeometricRatio s m ^ j‖ ≤
      ((m : ℝ) ^ (-s.re) * ‖s‖ / (2 * (m : ℝ) ^ 2)) * (j : ℝ) ^ 2 := by
  let x : ℝ := (j : ℝ) / (m : ℝ)
  have hmR : 0 < (m : ℝ) := by exact_mod_cast hm
  have hx : 0 ≤ x := by dsimp [x]; positivity
  have hl : 0 ≤ Real.log (1 + x) := Real.log_nonneg (by linarith)
  have he := log_linearization_error hx
  have hlu : Real.log (1 + x) ≤ x := by linarith only [he.1]
  have hb := negative_exp_segment_bound hs.le hl hlu
  rw [norm_sub_rev] at hb
  rw [dirichlet_block_exp_identity s hm j, geometric_ratio_power, ← mul_sub, norm_mul,
    dirichlet_weight_norm hm]
  have hcast : (x : ℂ) = ((j : ℝ) : ℂ) / ((m : ℝ) : ℂ) :=
    Complex.ofReal_div (j : ℝ) (m : ℝ)
  rw [← hcast]
  change (m : ℝ) ^ (-s.re) *
    ‖Complex.exp (-s * (Real.log (1 + x) : ℂ)) - Complex.exp (-s * (x : ℂ))‖ ≤ _
  have hp : 0 ≤ (m : ℝ) ^ (-s.re) := Real.rpow_nonneg hmR.le _
  calc
    _ ≤ (m : ℝ) ^ (-s.re) * (‖s‖ * (x - Real.log (1 + x))) :=
      mul_le_mul_of_nonneg_left hb hp
    _ ≤ (m : ℝ) ^ (-s.re) * (‖s‖ * (x ^ 2 / 2)) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left he.2 (norm_nonneg s)) hp
    _ = _ := by
      dsimp [x]
      field_simp [hmR.ne']
      ring

noncomputable def dirichletGeometricBudget (s : ℂ) (m k : ℕ) : ℝ :=
  ((m : ℝ) ^ (-s.re) * ‖s‖ / (2 * (m : ℝ) ^ 2)) *
    ((k : ℝ) * ((k : ℝ) - 1) * (2 * (k : ℝ) - 1) / 6)

theorem dirichlet_geometric_block_error {s : ℂ} (hs : 0 < s.re)
    {m : ℕ} (hm : 0 < m) (k : ℕ) :
    ‖(∑ j ∈ Finset.range k, dirichletWeight s (m + j)) -
      geometricBlock (dirichletWeight s m) (dirichletGeometricRatio s m) k‖ ≤
      dirichletGeometricBudget s m k := by
  exact geometric_block_quadratic_error _ _ _ _ _
    (fun j _ => dirichlet_geometric_point_error hs hm j)

theorem dirichlet_geometric_block_norm_upper {s : ℂ} (hs : 0 < s.re)
    {m : ℕ} (hm : 0 < m) (k : ℕ) :
    ‖∑ j ∈ Finset.range k, dirichletWeight s (m + j)‖ ≤
      ‖geometricBlock (dirichletWeight s m) (dirichletGeometricRatio s m) k‖ +
        dirichletGeometricBudget s m k := by
  exact geometric_block_norm_upper (dirichlet_geometric_block_error hs hm k)

#print axioms log_linearization_error
#print axioms negative_exp_segment_bound
#print axioms dirichlet_block_exp_identity
#print axioms geometric_ratio_power
#print axioms dirichlet_geometric_point_error
#print axioms dirichlet_geometric_block_error
#print axioms dirichlet_geometric_block_norm_upper

end IRHR
