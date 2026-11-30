import IRHR.ParityLocal

set_option warningAsError true

open scoped BigOperators

namespace IRHR

noncomputable def dyadicMertens (n : ℕ) : ℝ :=
  mertensReal (2 * n) - mertensReal n

theorem mertens_real_succ (n : ℕ) :
    mertensReal (n + 1) = mertensReal n + (ArithmeticFunction.moebius (n + 1) : ℝ) := by
  classical
  have h := moebius_segment_difference (by omega : n ≤ n + 1)
  have hf : (Finset.Icc 1 (n + 1)).filter (fun d => ¬ d ≤ n) =
      ({n + 1} : Finset ℕ) := by
    ext d
    simp only [Finset.mem_filter, Finset.mem_Icc, Finset.mem_singleton]
    omega
  unfold moebiusSegment at h
  rw [hf, Finset.sum_singleton] at h
  linarith

theorem local_parity_increment {M x : ℕ} (hM : 0 < M)
    (hMx : M ≤ x) (h3 : 2 * x ≤ 3 * M) :
    paritySum M (2 * x) - paritySum M (2 * M) =
      dyadicMertens M - dyadicMertens x := by
  rw [local_parity_mertens_identity (by omega : 0 < x) hMx h3,
    local_parity_mertens_identity hM (le_refl M) (by omega : 2 * M ≤ 3 * M)]
  unfold dyadicMertens
  ring

theorem mertens_halving_residual (n : ℕ) :
    |mertensReal n - (mertensReal (n / 2) + dyadicMertens (n / 2))| ≤ 1 := by
  let m := n / 2
  change |mertensReal n - (mertensReal m + dyadicMertens m)| ≤ 1
  have he : mertensReal m + dyadicMertens m = mertensReal (2 * m) := by
    unfold dyadicMertens
    ring
  rw [he]
  by_cases h : n % 2 = 0
  · have hn : n = 2 * m := by dsimp [m]; omega
    have hval : mertensReal n = mertensReal (2 * m) := congrArg mertensReal hn
    rw [hval, sub_self, abs_zero]
    norm_num
  · have hn : n = 2 * m + 1 := by dsimp [m]; omega
    have hval : mertensReal n = mertensReal (2 * m) +
        (ArithmeticFunction.moebius (2 * m + 1) : ℝ) := by
      calc
        mertensReal n = mertensReal (2 * m + 1) := congrArg mertensReal hn
        _ = _ := mertens_real_succ (2 * m)
    rw [hval, show mertensReal (2 * m) +
      (ArithmeticFunction.moebius (2 * m + 1) : ℝ) - mertensReal (2 * m) =
        (ArithmeticFunction.moebius (2 * m + 1) : ℝ) by ring]
    exact_mod_cast (ArithmeticFunction.abs_moebius_le_one (n := 2 * m + 1))

theorem mertens_halving_bound (n : ℕ) :
    |mertensReal n| ≤ |mertensReal (n / 2)| + |dyadicMertens (n / 2)| + 1 := by
  have hr := mertens_halving_residual n
  have ht := abs_add_le
    (mertensReal n - (mertensReal (n / 2) + dyadicMertens (n / 2)))
    (mertensReal (n / 2) + dyadicMertens (n / 2))
  rw [sub_add_cancel] at ht
  have ht' := abs_add_le (mertensReal (n / 2)) (dyadicMertens (n / 2))
  linarith only [hr, ht, ht']

theorem dyadic_from_local_budget (b c : ℕ → ℝ)
    (hsmall : ∀ n < 6, |dyadicMertens n| ≤ b n)
    (hlocal : ∀ M x : ℕ, 0 < M → M ≤ x → 2 * x ≤ 3 * M →
      |paritySum M (2 * x) - paritySum M (2 * M)| ≤ c M)
    (hbudget : ∀ n : ℕ, 6 ≤ n →
      b ((2 * n + 2) / 3) + c ((2 * n + 2) / 3) ≤ b n)
    (n : ℕ) : |dyadicMertens n| ≤ b n := by
  refine Nat.strongRecOn n ?_
  intro k ih
  by_cases hs : k < 6
  · exact hsmall k hs
  · let m := (2 * k + 2) / 3
    have hm : 0 < m := by dsimp [m]; omega
    have hmk : m < k := by dsimp [m]; omega
    have h3 : 2 * k ≤ 3 * m := by dsimp [m]; omega
    have hl := hlocal m k hm hmk.le h3
    rw [local_parity_increment hm hmk.le h3, abs_sub_comm] at hl
    have hb : b m + c m ≤ b k := hbudget k (by omega)
    have ht := abs_add_le (dyadicMertens k - dyadicMertens m) (dyadicMertens m)
    rw [sub_add_cancel] at ht
    have hi := ih m hmk
    linarith only [hl, hb, ht, hi]

theorem mertens_from_dyadic_budget (b c : ℕ → ℝ)
    (hbase : |mertensReal 0| ≤ b 0)
    (hdyadic : ∀ n, |dyadicMertens n| ≤ c n)
    (hbudget : ∀ n : ℕ, 0 < n → b (n / 2) + c (n / 2) + 1 ≤ b n)
    (n : ℕ) : |mertensReal n| ≤ b n := by
  refine Nat.strongRecOn n ?_
  intro k ih
  by_cases hk : k = 0
  · simpa only [hk] using hbase
  · have hpos : 0 < k := by omega
    have hm : k / 2 < k := by omega
    have hi := ih (k / 2) hm
    have hd := hdyadic (k / 2)
    have hb := hbudget k hpos
    have ht := mertens_halving_bound k
    linarith only [hi, hd, hb, ht]

theorem contractive_halving_bound (u : ℕ → ℝ) (q c K : ℝ)
    (hq : 0 ≤ q) (hbase : ∀ n < 2, |u n| ≤ K)
    (hstep : ∀ n : ℕ, 2 ≤ n → |u n| ≤ q * |u (n / 2)| + c)
    (hbudget : q * K + c ≤ K) (n : ℕ) : |u n| ≤ K := by
  refine Nat.strongRecOn n ?_
  intro k ih
  by_cases hk : k < 2
  · exact hbase k hk
  · have hpos : 2 ≤ k := by omega
    have hm : k / 2 < k := by omega
    have hi := ih (k / 2) hm
    have hmul := mul_le_mul_of_nonneg_left hi hq
    have hs := hstep k hpos
    linarith only [hmul, hs, hbudget]

#print axioms contractive_halving_bound
#print axioms mertens_real_succ
#print axioms local_parity_increment
#print axioms mertens_halving_residual
#print axioms mertens_halving_bound
#print axioms dyadic_from_local_budget
#print axioms mertens_from_dyadic_budget

end IRHR
