-- SPDX-License-Identifier: GPL-3.0-only
import Ryser.Basic

namespace Ryser.Assembly

/-- The sign of a prime of m, read from the two factors m + A ± 1. -/
def localSign (m A p : ℕ) : ℤ :=
  if (p : ℤ) ∣ (m : ℤ) + A - 1 then 1 else -1

theorem localSign_cases (m A p : ℕ) : localSign m A p = 1 ∨ localSign m A p = -1 := by
  unfold localSign
  split <;> simp

theorem odd_prime_not_dvd_two {p : ℕ} (hp : p.Prime) (ho : Odd p) : ¬ (p : ℤ) ∣ 2 := by
  intro h
  have hd : p ∣ 2 := by exact_mod_cast h
  have := Nat.le_of_dvd (by decide : 0 < 2) hd
  have := hp.odd_iff.mp ho
  omega

private theorem localSign_coprime (m A p : ℕ) (hp : p.Prime) (ho : Odd p) :
    IsCoprime (p : ℤ) ((m : ℤ) + A + localSign m A p) := by
  apply (Nat.prime_iff_prime_int.mp hp).coprime_iff_not_dvd.mpr
  by_cases h : (p : ℤ) ∣ (m : ℤ) + A - 1
  · rw [localSign, ite_eq_left h]
    intro hplus
    apply odd_prime_not_dvd_two hp ho
    convert dvd_sub hplus h using 1 <;> ring
  · rw [localSign, ite_eq_right h]
    simpa only [sub_eq_add_neg] using h

theorem primePart_dvd (n p : ℕ) : (p : ℤ) ^ n.factorization p ∣ (n : ℤ) := by
  exact_mod_cast (show p ^ n.factorization p ∣ n from Nat.ordProj_dvd n p)

/-- The prime-to-p factor may be cancelled both before and after multiplication by m.
The first cancellation gives the residue of A, the second the full sign congruence. -/
theorem lift_localSign {v m A c p : ℕ} (hp : p.Prime) (ho : Odd p)
    (hvc : v = m^2 * c)
    (hrel : ((m : ℤ) + A)^2 = 1 + (m : ℤ)*A*c) :
    (p : ℤ)^m.factorization p ∣ (A : ℤ) - localSign m A p ∧
    (p : ℤ)^v.factorization p ∣ (m : ℤ) * (m + A) - localSign m A p * m := by
  let s := localSign m A p
  have hs : s^2 = 1 := by
    rcases localSign_cases m A p with h | h <;> dsimp only [s] <;> rw [h] <;> norm_num
  have hcop : IsCoprime (p : ℤ) ((m : ℤ) + A + s) := localSign_coprime m A p hp ho
  have hproduct : ((m : ℤ) + A - s) * (m + A + s) = (m : ℤ)*A*c := by
    linear_combination hrel - hs
  have hmd := primePart_dvd m p
  have hdiv : (p : ℤ)^m.factorization p ∣ (m : ℤ) + A - s := by
    apply hcop.pow_left.dvd_of_dvd_mul_right
    rw [hproduct]
    exact (hmd.mul_right _).mul_right _
  constructor
  · convert dvd_sub hdiv hmd using 1
    ring
  · have hprod : ((m : ℤ) * (m + A) - s * m) * (m + A + s) = (A : ℤ) * v := by
      rw [hvc]
      push_cast
      linear_combination (m : ℤ) * hproduct
    apply hcop.pow_left.dvd_of_dvd_mul_right
    rw [hprod]
    exact (primePart_dvd v p).mul_left _

/-- Divisibility by every full prime power of m implies divisibility by m. -/
theorem dvd_of_primeParts {m : ℕ} (hm : m ≠ 0) {z : ℤ}
    (h : ∀ p ∈ m.primeFactors, (p : ℤ)^m.factorization p ∣ z) : (m : ℤ) ∣ z := by
  apply Int.natCast_dvd.mpr
  apply (Nat.dvd_iff_prime_pow_dvd_dvd _ _).mpr
  intro p a hp hpa
  by_cases ha : a = 0
  · simp [ha]
  have hpm := (dvd_pow_self p ha).trans hpa
  have hle := (hp.pow_dvd_iff_le_factorization hm).mp hpa
  apply Int.natCast_dvd.mp
  rw [Nat.cast_pow]
  exact (pow_dvd_pow (p : ℤ) hle).trans (h p (hp.mem_primeFactors hpm hm))

theorem eligible {m v : ℕ} (hm : m ≠ 0) (hv : v ≠ 0) (ho : Odd m) (hd : m^2 ∣ v)
    {p : ℕ} (hp : p ∈ m.primeFactors) :
    p.Prime ∧ Odd p ∧ p ∣ v ∧ 2 * m.factorization p ≤ v.factorization p := by
  obtain ⟨hpp, hpm, _⟩ := Nat.mem_primeFactors.mp hp
  have hval := (Nat.factorization_le_iff_dvd (pow_ne_zero 2 hm) hv).mpr hd p
  refine ⟨hpp, ho.of_dvd_nat hpm, hpm.trans ((dvd_pow_self m (by decide : 2 ≠ 0)).trans hd), ?_⟩
  simpa only [Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul] using hval

end Ryser.Assembly
