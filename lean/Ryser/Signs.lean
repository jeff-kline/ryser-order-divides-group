-- SPDX-License-Identifier: GPL-3.0-only
import Ryser.Residues
import Ryser.Alternating

namespace Ryser
open OAI.CirculantHadamard.PrimeComponents

/-- The two allowed prime sets provide odd conductors m and q*m. -/
private theorem prime_set_conductor {m : ℕ} (hm : 1 < m) (S : Finset ℕ)
    (hS : S = m.primeFactors ∨ ∃ q : ℕ, ¬ q ∣ m ∧ S = insert q m.primeFactors)
    (hodd : ∀ p ∈ S, Odd p) (hprime : ∀ p ∈ S, p.Prime) :
    ∃ U : ℕ, Odd U ∧ U.primeFactors = S ∧ m.primeFactors ⊆ S := by
  have hsub : m.primeFactors ⊆ S := by
    rcases hS with h | ⟨q, _, h⟩
    · simpa only [h] using (Finset.Subset.rfl : m.primeFactors ⊆ m.primeFactors)
    · rw [h]
      exact Finset.subset_insert _ _
  have hmOdd : Odd m := by
    apply Nat.not_even_iff_odd.mp
    intro he
    have h₂ : 2 ∈ m.primeFactors := Nat.mem_primeFactors.mpr ⟨Nat.prime_two, he.two_dvd, by omega⟩
    exact (hodd 2 (hsub h₂)).not_two_dvd_nat (dvd_refl 2)
  rcases hS with h | ⟨q, _, h⟩
  · exact ⟨m, hmOdd, h.symm, hsub⟩
  · have hq : q ∈ S := by rw [h]; exact Finset.mem_insert_self _ _
    have hp := hprime q hq
    refine ⟨q*m, (hodd q hq).mul hmOdd, ?_, hsub⟩
    rw [Nat.primeFactors_mul hp.ne_zero (by omega), hp.primeFactors, h, Finset.singleton_union]

theorem signs_eq_proof (v k lam m : ℕ) (D : Finset (ZMod v)) (hD : IsCyclicDS v k lam D)
    (hv : 0 < v) (hm : 1 < m) (ho : k = lam + m^2) (S : Finset ℕ) (sign : ℕ → ℤ)
    (hS : S = m.primeFactors ∨ ∃ q : ℕ, ¬ q ∣ m ∧ S = insert q m.primeFactors)
    (hel : ∀ r ∈ S, r.Prime ∧ Odd r ∧ r ∣ v ∧ 2*m.factorization r ≤ v.factorization r)
    (hs : ∀ r ∈ S, (sign r = 1 ∨ sign r = -1) ∧
        (r : ℤ)^v.factorization r ∣ (k : ℤ) - sign r*m) : ∀ p ∈ S, ∀ q ∈ S, sign p = sign q := by
  have : NeZero v := ⟨hv.ne'⟩
  obtain ⟨U, hU, hUS, hsub⟩ := prime_set_conductor hm S hS
    (fun p hp => (hel p hp).2.1) (fun p hp => (hel p hp).1)
  have hmem (p : PrimeIndex U) : p.val ∈ S := hUS ▸ p.property
  let hd (p : PrimeIndex U) := (hel p.val (hmem p)).2.2.1
  let sig (p : PrimeIndex U) := sign p.val
  have hsign (p : PrimeIndex U) : sig p = 1 ∨ sig p = -1 := (hs _ (hmem p)).1
  have hE := ds_signed_edges hU hd D hD ho (by omega : 0 < m) sig hsign
    (fun p => (hel _ (hmem p)).2.2.2) (fun p => (hs _ (hmem p)).2)
  have hall := signs_eq_of_local_edges hU (by omega : 0 < m)
    (show m.primeFactors ⊆ U.primeFactors by simpa only [hUS] using hsub)
    (dsValue hd m D) sig hsign (dsValue_norm hd hD ho) hE
  intro p hp q hq
  exact hall ⟨p, by simpa only [primes, hUS] using hp⟩ ⟨q, by simpa only [primes, hUS] using hq⟩

end Ryser
