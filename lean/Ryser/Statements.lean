-- SPDX-License-Identifier: GPL-3.0-only
import Ryser.Signs
import Ryser.Assembly
import Ryser.Basic
import Ryser.Parameters
import Ryser.Menon
import Ryser.Turyn

open scoped Finset

namespace Ryser

/-- For a nontrivial difference set the order can be computed by natural subtraction. -/
theorem lam_lt_k (v k lam : ℕ) (D : Finset (ZMod v)) (hD : IsCyclicDS v k lam D)
    (hk1 : 1 < k) (hkv : k + 1 < v) : lam < k := by
  have h := one_lt_order hD hk1 hkv
  omega

/-- Paper Theorem 1. -/
theorem not_dvd (v k lam : ℕ) (D : Finset (ZMod v)) (hD : IsCyclicDS v k lam D)
    (hk1 : 1 < k) (hkv : k + 1 < v) : ¬ (k - lam) ∣ v := by
  exact not_dvd_proof signs_eq_proof v k lam D hD hk1 hkv

/-- The McFarland corollary includes composite m. -/
theorem not_mcfarland (m : ℕ) (hm : 2 ≤ m) (D : Finset (ZMod (m^2 * (m+2)))) :
    ¬ IsCyclicDS (m^2 * (m+2)) (m * (m+1)) m D := by
  exact not_mcfarland_proof signs_eq_proof m hm D

/-- Paper Lemma 3.1. Ap is the parameter A of the complement. -/
theorem parameters (v k lam : ℤ) (hk1 : 1 < k) (hkv : k < v - 1)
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
  exact parameters_proof v k lam hk1 hkv hcount hn hdvd

/-- Complementation in a finite cyclic group. Adding lam first avoids truncated
subtraction when the original set contains more than half of the group. -/
theorem complement (v k lam : ℕ) [NeZero v] (D : Finset (ZMod v))
    (hD : IsCyclicDS v k lam D) :
    IsCyclicDS v (v - k) (v + lam - 2*k) Dᶜ := by
  exact complement_proof v k lam D hD

/-- Paper Lemma 5.1, with the exact dyadic exponents recorded by factorization. -/
theorem turyn_parity (v k lam m t e : ℕ) (D : Finset (ZMod v))
    (hv : 0 < v) (horder : k = lam + m^2) (ht : 1 ≤ t)
    (hk : k.factorization 2 = t) (hm : m.factorization 2 = t)
    (hlam : lam.factorization 2 = t) (he : v.factorization 2 = e) (hte : t ≤ e) :
    ¬ IsCyclicDS v k lam D := by
  exact turyn_parity_proof v k lam m t e D hv horder ht hk hm hlam he hte

/-- Theorem 2 for all primes of m, optionally with one further odd prime of v. -/
theorem signs_eq (v k lam m : ℕ) (D : Finset (ZMod v)) (hD : IsCyclicDS v k lam D)
    (hv : 0 < v) (hm : 1 < m) (horder : k = lam + m^2)
    (S : Finset ℕ) (sign : ℕ → ℤ)
    (hS : S = m.primeFactors ∨ ∃ q : ℕ, ¬ q ∣ m ∧ S = insert q m.primeFactors)
    (heligible : ∀ r ∈ S, r.Prime ∧ Odd r ∧ r ∣ v ∧
      2 * m.factorization r ≤ v.factorization r)
    (hsign : ∀ r ∈ S, (sign r = 1 ∨ sign r = -1) ∧
      (r : ℤ) ^ (v.factorization r) ∣ (k : ℤ) - sign r * (m : ℤ)) :
    ∀ p ∈ S, ∀ q ∈ S, sign p = sign q := by
  exact signs_eq_proof v k lam m D hD hv hm horder S sign hS heligible hsign

/-- The Menon parameters give a real circulant sign Hadamard matrix. -/
theorem menon_bridge (u : ℕ) (hu : 0 < u) (D : Finset (ZMod (4*u^2)))
    (hD : IsCyclicDS (4*u^2) (2*u^2-u) (u^2-u) D) :
    OAI.CirculantHadamard.ExistsRealCirculantHadamard (4*u^2) := by
  exact menon_bridge_proof u hu D hD

end Ryser
