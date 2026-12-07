-- SPDX-License-Identifier: GPL-3.0-only
import Mathlib

namespace Ryser

private theorem nonneg_square_factor {a b k : ℤ} (ha : 0 < a) (hab : IsCoprime a b)
    (h : a * b = k^2) : ∃ m : ℤ, 0 ≤ m ∧ a = m^2 := by
  obtain ⟨d, hd | hd⟩ := Int.sq_of_isCoprime hab h
  · exact ⟨|d|, abs_nonneg d, by simpa only [sq_abs] using hd⟩
  · nlinarith only [ha, hd, sq_nonneg d]

/-- Arithmetic of the parameters and of their complements (paper Lemma 3.1). -/
theorem parameters_proof (v k lam : ℤ) (hk1 : 1 < k) (hkv : k < v - 1)
    (hcount : lam * (v - 1) = k * (k - 1)) (hn : 1 < k - lam)
    (hdvd : k - lam ∣ v) :
    ∃ m u A Ap : ℤ,
      1 < m ∧ k - lam = m^2 ∧ k = m * u ∧ IsCoprime u m ∧
      lam = m * A ∧ A = u - m ∧ 1 ≤ A ∧ IsCoprime A m ∧
      A ∣ m^2 - 1 ∧ m ∣ A^2 - 1 ∧
      A * v = m * ((m + A)^2 - 1) ∧ k = m * (m + A) ∧
      (v - k) - (v - 2*k + lam) = k - lam ∧
      v - 2*k + lam = m * Ap ∧ v - k = m * (m + Ap) ∧
      1 ≤ Ap ∧ A * Ap = m^2 - 1 ∧
      ((1 ≤ A ∧ A ≤ m - 1) ↔ ¬ (1 ≤ Ap ∧ Ap ≤ m - 1)) := by
  let n := k - lam
  change 1 < n at hn
  obtain ⟨c, hc⟩ := hdvd
  change v = n * c at hc
  let b := 1 + c * lam
  have hprod : n * b = k^2 := by
    calc n * b = (k - lam) + lam * (n * c) := by dsimp [n, b]; ring
         _ = k^2 := by rw [← hc]; linear_combination hcount
  -- Modulo n we have k² = 0, so 1 - c*k is an inverse of b = 1 + c*lam.
  have hcop : IsCoprime n b := by
    refine ⟨c + c^2 * (b - k), 1 - c*k, ?_⟩
    dsimp only [n, b] at hprod ⊢
    linear_combination c^2 * hprod
  have hbpos : 0 < b := by
    by_contra! hb
    have hnonpos := mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ n by omega) hb
    have hkpos : 0 < k^2 := pow_pos (by omega) _
    omega
  obtain ⟨m, hm0, hmn⟩ := nonneg_square_factor (by omega : 0 < n) hcop hprod
  obtain ⟨u, hu0, hub⟩ := nonneg_square_factor hbpos hcop.symm
    (show b * n = k^2 by rw [mul_comm b n]; exact hprod)
  have hm1 : 1 < m := by
    by_contra! h
    have hm01 : m = 0 ∨ m = 1 := by omega
    rcases hm01 with h0 | h1 <;> simp_all
  have hku : k = m * u := by
    have hsq : k^2 = (m * u)^2 := by rw [← hprod, hmn, hub, mul_pow]
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp hsq with h | h
    · exact h
    · have := mul_nonneg hm0 hu0
      omega
  have hum : IsCoprime u m := by
    have h : IsCoprime (m^2) (u^2) := by simpa only [hmn, hub] using hcop
    exact ((IsCoprime.pow_iff (by decide : 0 < 2) (by decide : 0 < 2)).mp h).symm
  let A := u - m
  have hlam : lam = m * A := by
    change k - lam = m^2 at hmn
    dsimp only [A]
    linear_combination hku - hmn
  have hA : 1 ≤ A := by
    have hpositive := mul_pos (show 0 < k by omega) (show 0 < k - 1 by omega)
    have hposlam : 0 < lam := by
      by_contra! h
      have := mul_nonpos_of_nonpos_of_nonneg h (show 0 ≤ v - 1 by omega)
      omega
    by_contra! h
    have := mul_nonpos_of_nonneg_of_nonpos hm0 (show A ≤ 0 by omega)
    omega
  have hcopA : IsCoprime A m := by
    obtain ⟨x, y, h⟩ := hum
    exact ⟨x, x + y, by dsimp only [A]; linear_combination h⟩
  have hu : u = m + A := by dsimp only [A]; ring
  have hrel : (m + A)^2 - 1 = c*m*A := by
    calc (m + A)^2 - 1 = b - 1 := by rw [← hu, hub]
         _ = c*m*A := by dsimp only [b]; rw [hlam]; ring
  let Ap := c*m - 2*m - A
  have hAAp : A * Ap = m^2 - 1 := by
    dsimp only [Ap]
    linear_combination -hrel
  have hAp : 1 ≤ Ap := by
    by_contra! h
    have hnonpos := mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ A by omega) (show Ap ≤ 0 by omega)
    nlinarith only [hAAp, hnonpos, show 2 ≤ m by omega, sq_nonneg (m-2)]
  have hvc : v = m^2 * c := by rw [hc, hmn]
  have hkc : k = m * (m + A) := hku.trans (congrArg (m * ·) hu)
  refine ⟨m, u, A, Ap, hm1, hmn, hku, hum, hlam, rfl, hA, hcopA,
    ⟨Ap, hAAp.symm⟩, ⟨c*A - 2*A - m, by linear_combination hrel⟩,
    ?_, hkc, by ring, ?_, ?_, hAp, hAAp, ?_⟩
  · rw [hvc, hrel]
    ring
  · rw [hvc, hkc, hlam]
    dsimp only [Ap]
    ring
  · rw [hvc, hkc]
    dsimp only [Ap]
    ring
  · constructor
    · rintro ⟨_, ha⟩ ⟨_, hap⟩
      have hsmall := mul_le_mul ha hap (show 0 ≤ Ap by omega) (show 0 ≤ m - 1 by omega)
      nlinarith only [hsmall, hAAp, hm1]
    · intro houtside
      refine ⟨hA, ?_⟩
      have hmap : m ≤ Ap := by omega
      by_contra! h
      have hma : m ≤ A := by omega
      have hlarge := mul_le_mul hma hmap hm0 (show 0 ≤ A by omega)
      nlinarith only [hlarge, hAAp]

end Ryser
