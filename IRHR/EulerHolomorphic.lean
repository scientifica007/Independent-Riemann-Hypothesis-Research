import IRHR.EulerLimit
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

set_option warningAsError true

open scoped BigOperators Topology
open Filter Set

namespace IRHR

theorem dirichlet_weight_differentiable {n : ℕ} (hn : 0 < n) :
    Differentiable ℂ (fun s : ℂ => dirichletWeight s n) := by
  have hn0 : (n : ℂ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hn)
  unfold dirichletWeight
  exact differentiable_id.neg.const_cpow (Or.inl hn0)

theorem finite_zeta_differentiable (N : ℕ) :
    Differentiable ℂ (fun s : ℂ => finiteZeta N (dirichletWeight s)) := by
  unfold finiteZeta
  apply Differentiable.sum
  intro n hn
  exact dirichlet_weight_differentiable
    (lt_of_lt_of_le Nat.zero_lt_one (Finset.mem_Icc.mp hn).1)

theorem euler_correction_differentiable_at {N : ℕ} (hN : 0 < N)
    {s : ℂ} (hs : s ≠ 1) :
    DifferentiableAt ℂ (eulerCorrection N) s := by
  have hN0 : (N : ℂ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hN)
  have hconst : DifferentiableAt ℂ (fun _ : ℂ => (1 : ℂ)) s :=
    differentiableAt_const (1 : ℂ)
  have hsub : DifferentiableAt ℂ (fun z : ℂ => 1 - z) s :=
    hconst.sub differentiableAt_id
  have hnum : DifferentiableAt ℂ (fun z : ℂ => (N : ℂ) ^ (1 - z)) s :=
    hsub.const_cpow (Or.inl hN0)
  have hden : DifferentiableAt ℂ (fun z : ℂ => z - 1) s :=
    differentiableAt_id.sub hconst
  unfold eulerCorrection
  exact hnum.div hden (sub_ne_zero.mpr hs)

theorem corrected_approx_holomorphic {N : ℕ} (hN : 0 < N) :
    DifferentiableOn ℂ (correctedApprox N) eulerDomain := by
  intro s hs
  have hsD : 0 < s.re ∧ s ≠ 1 := hs
  have hsum := finite_zeta_differentiable N s
  have hcorr := euler_correction_differentiable_at hN hsD.2
  exact (hsum.add hcorr).differentiableWithinAt

theorem euler_limit_holomorphic : DifferentiableOn ℂ eulerLimit eulerDomain := by
  apply corrected_approx_locally_uniform.differentiableOn _ euler_domain_open
  exact eventually_atTop.2 ⟨1, fun N hN =>
    corrected_approx_holomorphic (lt_of_lt_of_le Nat.zero_lt_one hN)⟩

#print axioms dirichlet_weight_differentiable
#print axioms finite_zeta_differentiable
#print axioms euler_correction_differentiable_at
#print axioms corrected_approx_holomorphic
#print axioms euler_limit_holomorphic

end IRHR
