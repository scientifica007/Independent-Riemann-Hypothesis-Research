import IRHR.EulerRightHalfPlane
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Complex.CauchyIntegral

set_option warningAsError true

open scoped Topology
open Filter Set

namespace IRHR

theorem euler_domain_preconnected : IsPreconnected eulerDomain := by
  let R : Set ℂ := {z | 1 < z.re}
  let U : Set ℂ := {z | 0 < z.re ∧ 0 < z.im}
  let B : Set ℂ := {z | 0 < z.re ∧ z.im < 0}
  let L : Set ℂ := {z | 0 < z.re ∧ z.re < 1}
  have hR : Convex ℝ R := (convex_Ioi (1 : ℝ)).linear_preimage Complex.reLm
  have hU : Convex ℝ U :=
    ((convex_Ioi (0 : ℝ)).linear_preimage Complex.reLm).inter
      ((convex_Ioi (0 : ℝ)).linear_preimage Complex.imLm)
  have hB : Convex ℝ B :=
    ((convex_Ioi (0 : ℝ)).linear_preimage Complex.reLm).inter
      ((convex_Iio (0 : ℝ)).linear_preimage Complex.imLm)
  have hL : Convex ℝ L :=
    ((convex_Ioi (0 : ℝ)).linear_preimage Complex.reLm).inter
      ((convex_Iio (1 : ℝ)).linear_preimage Complex.reLm)
  have hu : (R ∩ U).Nonempty := by
    refine ⟨⟨2, 1⟩, ?_⟩
    change (1 : ℝ) < 2 ∧ (0 : ℝ) < 2 ∧ (0 : ℝ) < 1
    norm_num
  have hb : ((R ∪ U) ∩ B).Nonempty := by
    refine ⟨⟨2, -1⟩, Or.inl ?_, ?_⟩
    · change (1 : ℝ) < 2
      norm_num
    · change (0 : ℝ) < 2 ∧ (-1 : ℝ) < 0
      norm_num
  have hl : (((R ∪ U) ∪ B) ∩ L).Nonempty := by
    refine ⟨⟨1 / 2, 1⟩, Or.inl (Or.inr ?_), ?_⟩
    · change (0 : ℝ) < 1 / 2 ∧ (0 : ℝ) < 1
      norm_num
    · change (0 : ℝ) < 1 / 2 ∧ (1 / 2 : ℝ) < 1
      norm_num
  have hc : IsPreconnected (((R ∪ U) ∪ B) ∪ L) :=
    (((hR.isPreconnected.union' hu hU.isPreconnected).union' hb hB.isPreconnected).union'
      hl hL.isPreconnected)
  have hcover : ((R ∪ U) ∪ B) ∪ L = eulerDomain := by
    ext z
    change (((1 < z.re ∨ (0 < z.re ∧ 0 < z.im)) ∨
      (0 < z.re ∧ z.im < 0)) ∨ (0 < z.re ∧ z.re < 1)) ↔
      (0 < z.re ∧ z ≠ 1)
    constructor
    · intro hz
      rcases hz with ((hr | hu') | hb') | hl'
      · refine ⟨zero_lt_one.trans hr, ?_⟩
        intro he
        subst z
        norm_num at hr
      · refine ⟨hu'.1, ?_⟩
        intro he
        subst z
        norm_num at hu'
      · refine ⟨hb'.1, ?_⟩
        intro he
        subst z
        norm_num at hb'
      · refine ⟨hl'.1, ?_⟩
        intro he
        subst z
        norm_num at hl'
    · rintro ⟨hp, hne⟩
      by_cases hr : 1 < z.re
      · exact Or.inl (Or.inl (Or.inl hr))
      by_cases hl' : z.re < 1
      · exact Or.inr ⟨hp, hl'⟩
      by_cases hu' : 0 < z.im
      · exact Or.inl (Or.inl (Or.inr ⟨hp, hu'⟩))
      by_cases hb' : z.im < 0
      · exact Or.inl (Or.inr ⟨hp, hb'⟩)
      exfalso
      apply hne
      apply Complex.ext
      · simp only [Complex.one_re]
        linarith
      · simp only [Complex.one_im]
        linarith
  rw [← hcover]
  exact hc

theorem riemann_zeta_holomorphic_on_euler_domain :
    DifferentiableOn ℂ riemannZeta eulerDomain := by
  intro s hs
  have h : 0 < s.re ∧ s ≠ 1 := hs
  exact (differentiableAt_riemannZeta h.2).differentiableWithinAt

theorem euler_limit_eq_zeta {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1) :
    eulerLimit s = riemannZeta s := by
  have h2 : (2 : ℂ) ∈ eulerDomain := by
    change 0 < (2 : ℂ).re ∧ (2 : ℂ) ≠ 1
    norm_num
  have hopen : IsOpen {z : ℂ | 1 < z.re} :=
    isOpen_lt continuous_const Complex.continuous_re
  have hmem : (2 : ℂ) ∈ {z : ℂ | 1 < z.re} := by
    change 1 < (2 : ℂ).re
    norm_num
  have hnear : ∀ᶠ z : ℂ in 𝓝 (2 : ℂ), 1 < z.re :=
    hopen.mem_nhds hmem
  have heq : eulerLimit =ᶠ[𝓝 (2 : ℂ)] riemannZeta :=
    hnear.mono (fun z hz => euler_limit_eq_zeta_right hz)
  have hL : AnalyticOnNhd ℂ eulerLimit eulerDomain :=
    euler_limit_holomorphic.analyticOnNhd euler_domain_open
  have hZ : AnalyticOnNhd ℂ riemannZeta eulerDomain :=
    riemann_zeta_holomorphic_on_euler_domain.analyticOnNhd euler_domain_open
  have h : EqOn eulerLimit riemannZeta eulerDomain :=
    AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq hL hZ
      euler_domain_preconnected h2 heq
  exact h (show s ∈ eulerDomain from ⟨hs, h1⟩)

theorem riemann_zeta_euler_error_bound {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1)
    {N : ℕ} (hN : 0 < N) :
    ‖riemannZeta s - correctedApprox N s‖ ≤ eulerErrorBound N s := by
  rw [← euler_limit_eq_zeta hs h1]
  exact (euler_limit_spec hs h1).2 N hN

#print axioms euler_domain_preconnected
#print axioms riemann_zeta_holomorphic_on_euler_domain
#print axioms euler_limit_eq_zeta
#print axioms riemann_zeta_euler_error_bound

end IRHR
