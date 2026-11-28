import IRHR.EulerConvergence

set_option warningAsError true

open scoped Topology
open Filter Set

namespace IRHR

def eulerDomain : Set ℂ := {s | 0 < s.re ∧ s ≠ 1}

noncomputable def eulerLimit (s : ℂ) : ℂ := by
  classical
  exact if h : 0 < s.re ∧ s ≠ 1 then
    Classical.choose (corrected_approx_limit_with_budget h.1 h.2)
  else 0

theorem euler_domain_open : IsOpen eulerDomain := by
  change IsOpen ({s : ℂ | 0 < s.re} ∩ ({1} : Set ℂ)ᶜ)
  exact (isOpen_lt continuous_const Complex.continuous_re).inter isOpen_compl_singleton

theorem euler_limit_spec {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1) :
    Tendsto (fun N : ℕ => correctedApprox N s) atTop (𝓝 (eulerLimit s)) ∧
      ∀ N : ℕ, 0 < N → ‖eulerLimit s - correctedApprox N s‖ ≤ eulerErrorBound N s := by
  classical
  unfold eulerLimit
  rw [dif_pos (And.intro hs h1)]
  exact Classical.choose_spec (corrected_approx_limit_with_budget hs h1)

theorem euler_limit_unique {s z : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1)
    (hz : Tendsto (fun N : ℕ => correctedApprox N s) atTop (𝓝 z)) :
    z = eulerLimit s :=
  tendsto_nhds_unique hz (euler_limit_spec hs h1).1

theorem euler_uniform_budget {N : ℕ} (hN : 0 < N) {s : ℂ} {δ R : ℝ}
    (hδ : 0 < δ) (hσ : δ ≤ s.re) (hR : ‖s‖ ≤ R) :
    eulerErrorBound N s ≤ R / δ * (N : ℝ) ^ (-δ) := by
  have hs : 0 < s.re := hδ.trans_le hσ
  have hR0 : 0 ≤ R := (norm_nonneg s).trans hR
  have hN1 : (1 : ℝ) ≤ (N : ℝ) := by exact_mod_cast hN
  have hratio : ‖s‖ / s.re ≤ R / δ := calc
    ‖s‖ / s.re ≤ R / s.re := div_le_div_of_nonneg_right hR hs.le
    _ ≤ R / δ := div_le_div_of_nonneg_left hR0 hδ hσ
  have hp : (N : ℝ) ^ (-s.re) ≤ (N : ℝ) ^ (-δ) :=
    Real.rpow_le_rpow_of_exponent_le hN1 (neg_le_neg hσ)
  unfold eulerErrorBound
  exact mul_le_mul hratio hp (Real.rpow_nonneg (Nat.cast_nonneg N) _)
    (div_nonneg hR0 hδ.le)

theorem corrected_approx_uniform_on {S : Set ℂ} {δ R : ℝ}
    (hδ : 0 < δ) (hR0 : 0 ≤ R) (hD : S ⊆ eulerDomain)
    (hσ : ∀ s ∈ S, δ ≤ s.re) (hR : ∀ s ∈ S, ‖s‖ ≤ R) :
    TendstoUniformlyOn correctedApprox eulerLimit atTop S := by
  have hp := (_root_.tendsto_rpow_neg_atTop hδ).comp
    (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop)
  have hlim : Tendsto (fun N : ℕ => R / δ * (N : ℝ) ^ (-δ)) atTop (𝓝 0) := by
    simpa only [Function.comp_def, mul_zero] using
      (tendsto_const_nhds (x := R / δ)).mul hp
  rw [Metric.tendstoUniformlyOn_iff]
  intro ε hε
  obtain ⟨K, hK⟩ := Metric.tendsto_atTop.mp hlim ε hε
  refine eventually_atTop.2 ⟨max K 1, fun N hN s hs => ?_⟩
  have hNpos : 0 < N := lt_of_lt_of_le Nat.zero_lt_one ((le_max_right K 1).trans hN)
  have hb0 : 0 ≤ R / δ * (N : ℝ) ^ (-δ) :=
    mul_nonneg (div_nonneg hR0 hδ.le) (Real.rpow_nonneg (Nat.cast_nonneg N) _)
  have hb : R / δ * (N : ℝ) ^ (-δ) < ε := by
    have h := hK N ((le_max_left K 1).trans hN)
    simpa only [Real.dist_eq, sub_zero, abs_of_nonneg hb0] using h
  have hsD : 0 < s.re ∧ s ≠ 1 := hD hs
  rw [dist_eq_norm]
  exact (((euler_limit_spec hsD.1 hsD.2).2 N hNpos).trans
    (euler_uniform_budget hNpos hδ (hσ s hs) (hR s hs))).trans_lt hb

theorem corrected_approx_locally_uniform :
    TendstoLocallyUniformlyOn correctedApprox eulerLimit atTop eulerDomain := by
  rw [Metric.tendstoLocallyUniformlyOn_iff]
  intro ε hε x hx
  have hxD : 0 < x.re ∧ x ≠ 1 := hx
  let δ : ℝ := x.re / 2
  let R : ℝ := ‖x‖ + 1
  have hδ : 0 < δ := by dsimp [δ]; linarith [hxD.1]
  have hR0 : 0 ≤ R := by dsimp [R]; linarith [norm_nonneg x]
  have hxδ : δ < x.re := by dsimp [δ]; linarith [hxD.1]
  have hxR : ‖x‖ < R := by dsimp [R]; linarith
  let t : Set ℂ := ({y : ℂ | δ < y.re} ∩ {y : ℂ | ‖y‖ < R}) ∩ eulerDomain
  have ht : IsOpen t :=
    ((isOpen_lt continuous_const Complex.continuous_re).inter
      (isOpen_lt continuous_norm continuous_const)).inter euler_domain_open
  have hxt : x ∈ t := ⟨⟨hxδ, hxR⟩, hx⟩
  have hu : TendstoUniformlyOn correctedApprox eulerLimit atTop t :=
    corrected_approx_uniform_on hδ hR0 (fun _ hy => hy.2)
      (fun _ hy => le_of_lt hy.1.1) (fun _ hy => le_of_lt hy.1.2)
  exact ⟨t, nhdsWithin_le_nhds (ht.mem_nhds hxt),
    Metric.tendstoUniformlyOn_iff.mp hu ε hε⟩

#print axioms euler_domain_open
#print axioms euler_limit_spec
#print axioms euler_limit_unique
#print axioms euler_uniform_budget
#print axioms corrected_approx_uniform_on
#print axioms corrected_approx_locally_uniform

end IRHR
