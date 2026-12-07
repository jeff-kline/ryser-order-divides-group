-- SPDX-License-Identifier: GPL-3.0-only
import Ryser.EdgeStatement
import OAI.LinearAlgebra.CirculantHadamard.AlternatingTorsion

namespace Ryser

open OAI.CirculantHadamard
open OAI.CirculantHadamard.CyclotomicRings
open OAI.CirculantHadamard.PrimeComponents
open OAI.CirculantHadamard.AlternatingLocalization
open scoped BigOperators

noncomputable section

/-- The alternating product of the character values in the common fraction field. -/
abbrev characterAlternatingProduct {U : ℕ} (x : Finset (PrimeIndex U) → B U) : FractionRing (B U) :=
  alternatingProduct Finset.univ (fun T => algebraMap (B U) (FractionRing (B U)) (x T))

/-- Multiplying the inverse edge ratios with their alternating exponents gives
a local unit representing the same global fraction. Only the empty edge
contributes to its residue, and rational signs are their own inverses. -/
private theorem signed_product_unit {U : ℕ} {x : Finset (PrimeIndex U) → B U}
    {sign : PrimeIndex U → ℤ} (hs : ∀ p, sign p = 1 ∨ sign p = -1)
    (hedge : SignedLocalEdges x sign) (p : PrimeIndex U) (M : MaximalSpectrum (B U))
    (hM : (p.val : B U) ∈ M.asIdeal) :
    ∃ w : (AtMaximal (B U) M)ˣ,
      toFraction (FractionRing (B U)) M (w : AtMaximal (B U) M) = characterAlternatingProduct x ∧
      IsLocalRing.residue (AtMaximal (B U) M) (w : AtMaximal (B U) M) =
        (sign p : IsLocalRing.ResidueField (AtMaximal (B U) M)) := by
  classical
  let E := ((Finset.univ : Finset (PrimeIndex U)).erase p).powerset
  have hvalid {T : Finset (PrimeIndex U)} (hT : T ∈ E) : p ∉ T :=
    fun hp => Finset.notMem_erase p _ ((Finset.mem_powerset.mp hT) hp)
  let edge (T : Finset (PrimeIndex U)) : (AtMaximal (B U) M)ˣ :=
    if hT : T ∈ E then (hedge p M hM T (hvalid hT)).choose else 1
  have spec (T : Finset (PrimeIndex U)) (hT : T ∈ E) := (hedge p M hM T (hvalid hT)).choose_spec
  let v := ∏ T ∈ E, (edge T)⁻¹ ^ subsetSign T
  let f := (toFraction (FractionRing (B U)) M).toRingHom.toMonoidHom.comp
    (Units.coeHom (AtMaximal (B U) M))
  let r := (IsLocalRing.residue (AtMaximal (B U) M)).toMonoidHom.comp
    (Units.coeHom (AtMaximal (B U) M))
  refine ⟨v, ?_, ?_⟩
  · change f v = _
    rw [characterAlternatingProduct, alternatingProduct_pair _ _ p (Finset.mem_univ p)]
    simp only [v, map_prod, map_zpow, map_inv]
    apply Finset.prod_congr rfl
    intro T hT
    change (toFraction (FractionRing (B U)) M (edge T : AtMaximal (B U) M))⁻¹ ^ _ = _
    simp only [edge, dite_eq_left hT, (spec T hT).1, inv_div]
  · change r v = _
    simp only [v, map_prod, map_zpow, map_inv]
    have h0 : (∅ : Finset (PrimeIndex U)) ∈ E := by simp [E]
    rw [Finset.prod_eq_single (∅ : Finset (PrimeIndex U))]
    · change (IsLocalRing.residue _ (edge ∅ : AtMaximal (B U) M))⁻¹ ^ _ = _
      rw [show edge ∅ = _ from dite_eq_left h0, (spec ∅ h0).2, ite_eq_left rfl,
        subsetSign_empty, zpow_one]
      rcases hs p with h | h <;> simp [h]
    · intro T hT hne
      change (IsLocalRing.residue _ (edge T : AtMaximal (B U) M))⁻¹ ^ _ = 1
      rw [show edge T = _ from dite_eq_left hT, (spec T hT).2,
        ite_eq_right hne, inv_one, one_zpow]
    · exact fun h => (h h0).elim

/-- At every maximal ideal of the coefficient ring, the original alternating
product is represented by a unit in the localized ring. -/
theorem alternatingProduct_local_unit {U m : ℕ} (hm : 0 < m)
    (hcover : m.primeFactors ⊆ U.primeFactors) (x : Finset (PrimeIndex U) → B U)
    (sign : PrimeIndex U → ℤ) (hs : ∀ p, sign p = 1 ∨ sign p = -1)
    (hnorm : ∀ T, x T * star (x T) = (m : B U)^2) (hedge : SignedLocalEdges x sign)
    (M : MaximalSpectrum (B U)) :
    ∃ w : (AtMaximal (B U) M)ˣ,
      toFraction (FractionRing (B U)) M (w : AtMaximal (B U) M) =
        characterAlternatingProduct x := by
  classical
  by_cases h : ∃ p ∈ m.primeFactors, (p : B U) ∈ M.asIdeal
  · obtain ⟨p, hp, hpM⟩ := h
    obtain ⟨w, hw, _⟩ := signed_product_unit hs hedge ⟨p, hcover hp⟩ M hpM
    exact ⟨w, hw⟩
  · exact exists_local_unit_away (K := FractionRing (B U)) M m hm.ne' Finset.univ x
      (fun T => star (x T)) (fun T _ => hnorm T)
      (fun p hp hpM => h ⟨p, hp, hpM⟩)

/-- Squaring every vertex makes every edge residue one. The ordinary integrality
theorem then applies with norm parameter m² and yields an integral representative
of Δ². All its conjugates have absolute value one. -/
private theorem integral_square {U m : ℕ} (hm : 0 < m)
    (hcover : m.primeFactors ⊆ U.primeFactors) (p : PrimeIndex U)
    (x : Finset (PrimeIndex U) → B U) (sign : PrimeIndex U → ℤ)
    (hs : ∀ r, sign r = 1 ∨ sign r = -1)
    (hnorm : ∀ T, x T * star (x T) = (m : B U)^2) (hedge : SignedLocalEdges x sign) :
    ∃ z : B U, algebraMap (B U) (FractionRing (B U)) z = characterAlternatingProduct x ^ 2 ∧
      ∃ n : ℕ, 0 < n ∧ z ^ n = 1 := by
  classical
  let X (T : Finset (PrimeIndex U)) : B U := x T ^ 2
  have normX (T : Finset (PrimeIndex U)) : X T * star (X T) = ((m^2 : ℕ) : B U)^2 := by
    simp only [X, star_pow, ← mul_pow, hnorm, Nat.cast_pow]
  have hpr : ∀ r ∈ (m^2).primeFactors, ∃ i ∈ (Finset.univ : Finset (PrimeIndex U)), i.val = r := by
    intro r hr
    rw [Nat.primeFactors_pow m (by decide : 2 ≠ 0)] at hr
    exact ⟨⟨r, hcover hr⟩, Finset.mem_univ _, rfl⟩
  obtain ⟨z, hz⟩ := exists_base_of_edges_and_norm (K := FractionRing (B U))
    (m^2) (pow_ne_zero 2 hm.ne') Finset.univ Subtype.val hpr X (fun T => star (X T))
    (fun T _ => normX T) (by
      intro M r _ hr T hT
      have hrt : r ∉ T := fun h => Finset.notMem_erase r _ ((Finset.mem_powerset.mp hT) h)
      obtain ⟨w, hw, hwres⟩ := hedge r M hr T hrt
      refine ⟨w^2, ?_, ?_⟩
      · simp only [X, Units.val_pow_eq_pow_val, map_pow, hw, div_pow]
      · rw [Units.val_pow_eq_pow_val, map_pow, hwres]
        by_cases h : T = ∅ <;> rcases hs r with hsign | hsign <;> simp [h, hsign])
  have hzsq : algebraMap (B U) (FractionRing (B U)) z = characterAlternatingProduct x ^ 2 := by
    simpa only [X, pow_two, map_mul, alternatingProduct_mul, characterAlternatingProduct] using hz
  refine ⟨z, hzsq, B_root_of_unity U z ?_⟩
  intro σ
  have hnonzero (T : Finset (PrimeIndex U)) :
      algebraMap (B U) (FractionRing (B U)) (X T) ≠ 0 := by
    intro hzero
    have hz' : X T = 0 := IsFractionRing.injective (B U) (FractionRing (B U))
      (by simpa only [map_zero] using hzero)
    have h := normX T
    rw [hz', zero_mul] at h
    have hmB : ((m^2 : ℕ) : B U) ≠ 0 := Nat.cast_ne_zero.mpr (pow_ne_zero 2 hm.ne')
    exact (pow_ne_zero 2 hmB) h.symm
  have hmodulus (T : Finset (PrimeIndex U)) : ‖σ (X T)‖ = ((m^2 : ℕ) : ℝ) := by
    have hn := congrArg (fun z : B U => ‖σ z‖) (normX T)
    simp only [map_mul, map_star_B, norm_mul, norm_star, map_pow, map_natCast, norm_pow,
      RCLike.norm_natCast] at hn
    exact (sq_eq_sq₀ (norm_nonneg _) (Nat.cast_nonneg _)).mp (by simpa only [pow_two] using hn)
  exact norm_hom_integral_alternatingProduct (algebraMap (B U) (FractionRing (B U)))
    (IsFractionRing.injective (B U) (FractionRing (B U)))
    Finset.univ ⟨p, Finset.mem_univ _⟩ X z (fun T _ => hnonzero T) hz σ
    ((m^2 : ℕ) : ℝ) (by positivity) (fun T _ => hmodulus T)

/-- For a nonempty set of prime directions the alternating product is a root
of unity in the common fraction field. -/
theorem alternatingProduct_root_of_unity {U m : ℕ} (hm : 0 < m)
    (hcover : m.primeFactors ⊆ U.primeFactors) (hne : Nonempty (PrimeIndex U))
    (x : Finset (PrimeIndex U) → B U) (sign : PrimeIndex U → ℤ)
    (hs : ∀ p, sign p = 1 ∨ sign p = -1)
    (hnorm : ∀ T, x T * star (x T) = (m : B U)^2) (hedge : SignedLocalEdges x sign) :
    ∃ n : ℕ, 0 < n ∧ characterAlternatingProduct x ^ n = 1 := by
  obtain ⟨p⟩ := hne
  obtain ⟨z, hz, n, hn, hpow⟩ := integral_square hm hcover p x sign hs hnorm hedge
  refine ⟨2*n, Nat.mul_pos (by decide) hn, ?_⟩
  rw [pow_mul, ← hz, ← map_pow, hpow, map_one]

private theorem prime_direction {U : ℕ} (hU : Odd U) (x : Finset (PrimeIndex U) → B U)
    (sign : PrimeIndex U → ℤ) (hs : ∀ p, sign p = 1 ∨ sign p = -1)
    (hedge : SignedLocalEdges x sign) (z : B U)
    (hz : algebraMap (B U) (FractionRing (B U)) z = characterAlternatingProduct x ^ 2)
    (hfin : ∃ n : ℕ, 0 < n ∧ z ^ n = 1) (p : PrimeIndex U) :
    (∃ a : ℕ, z ^ (p.val ^ a) = 1) ∧
      ∀ s : ℤ, (s = 1 ∨ s = -1) → characterAlternatingProduct x = (s : FractionRing (B U)) → sign p = s := by
  classical
  have hp : p.val.Prime := prime_of_mem p.property
  obtain ⟨I, hI, _, hpI⟩ := exists_maximal_ideal_over_nat_prime_of_charZero (B U) hp
  let M : MaximalSpectrum (B U) := ⟨I, hI⟩
  let L := AtMaximal (B U) M
  let k := IsLocalRing.ResidueField L
  letI : CharP k p.val := residue_charP M p.val hp hpI
  letI : Fact (2 < p.val) := ⟨by
    have := hp.two_le
    have := prime_ne_two_of_odd hU p.property
    omega⟩
  obtain ⟨w, hw, hres⟩ := signed_product_unit hs hedge p M hpI
  have hloc : algebraMap (B U) L z = (w : L)^2 := by
    apply local_representative_eq (FractionRing (B U)) M
    rw [map_pow, hw, hz]
  let f : B U →+* k := (IsLocalRing.residue L).comp (algebraMap (B U) L)
  have hred : f z = 1 := by
    change IsLocalRing.residue L (algebraMap (B U) L z) = 1
    rw [hloc, map_pow, hres]
    rcases hs p with h | h <;> simp [h]
  refine ⟨exists_prime_power_of_residue_one f z hp hred hfin, ?_⟩
  intro s hsign hdelta
  have hw' : (w : L) = (s : L) := by
    apply toFraction_injective (FractionRing (B U)) M
    rw [hw, hdelta, map_intCast]
  have hcast : (sign p : k) = (s : k) := by rw [← hres, hw', map_intCast]
  have hneg := CharP.neg_one_ne_one k p.val
  rcases hs p with hp' | hp' <;> rcases hsign with hs' | hs' <;>
    simp [hp', hs', hneg, Ne.symm hneg] at hcast ⊢

/-- Sign agreement from the character norm and the actual local comparisons,
with all primes of m present among the prime divisors of U. -/
theorem signs_eq_of_local_edges {U m : ℕ} (hU : Odd U) (hm : 0 < m)
    (hcover : m.primeFactors ⊆ U.primeFactors) (x : Finset (PrimeIndex U) → B U)
    (sign : PrimeIndex U → ℤ) (hs : ∀ p, sign p = 1 ∨ sign p = -1)
    (hnorm : ∀ T, x T * star (x T) = (m : B U)^2) (hedge : SignedLocalEdges x sign) :
    ∀ p q, sign p = sign q := by
  intro p q
  by_cases hpq : p = q
  · rw [hpq]
  obtain ⟨z, hz, hfin⟩ := integral_square hm hcover p x sign hs hnorm hedge
  obtain ⟨⟨a, ha⟩, hsp⟩ := prime_direction hU x sign hs hedge z hz hfin p
  obtain ⟨⟨b, hb⟩, hsq⟩ := prime_direction hU x sign hs hedge z hz hfin q
  have hcop := Nat.coprime_pow_primes a b (prime_of_mem p.property) (prime_of_mem q.property)
    (fun h => hpq (Subtype.ext h))
  have hod := Nat.dvd_gcd (orderOf_dvd_of_pow_eq_one ha) (orderOf_dvd_of_pow_eq_one hb)
  rw [hcop.gcd_eq_one] at hod
  have hz1 : z = 1 := orderOf_eq_one_iff.mp (Nat.dvd_one.mp hod)
  have hdelta : characterAlternatingProduct x ^ 2 = 1 := by rw [← hz, hz1, map_one]
  obtain h | h := sq_eq_one_iff.mp hdelta
  · have h' : characterAlternatingProduct x = ((1 : ℤ) : FractionRing (B U)) := by simpa using h
    exact (hsp 1 (Or.inl rfl) h').trans (hsq 1 (Or.inl rfl) h').symm
  · have h' : characterAlternatingProduct x = ((-1 : ℤ) : FractionRing (B U)) := by simpa using h
    exact (hsp (-1) (Or.inr rfl) h').trans (hsq (-1) (Or.inr rfl) h').symm

end

end Ryser
