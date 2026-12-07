-- SPDX-License-Identifier: GPL-3.0-only
import OAI.LinearAlgebra.CirculantHadamard.PrimeCharacterEvaluations

open scoped BigOperators

namespace Ryser
noncomputable section

open OAI.CirculantHadamard
open CyclotomicRings PrimeComponents PrimeCharacterEvaluations CyclicPolynomial

variable {U v : ℕ} [NeZero v]

private theorem roots_pow {A : Type*} [CommMonoid A]
    (r : PrimeIndex U → A) (hr : ∀ q, r q ^ q.val = 1)
    (hd : ∀ q : PrimeIndex U, q.val ∣ v) (T : Finset (PrimeIndex U)) :
    (∏ q ∈ T, r q)^v = 1 := by
  rw [← Finset.prod_pow]
  apply Finset.prod_eq_one
  intro q _
  obtain ⟨b, hb⟩ := hd q
  rw [hb, pow_mul, hr, one_pow]

/-- The product character on the original cyclic group. -/
def dsChar (hd : ∀ q : PrimeIndex U, q.val ∣ v) (T : Finset (PrimeIndex U)) :
    Multiplicative (ZMod v) →* B U :=
  powerCharacter v (∏ q ∈ T, rhoB U q) (roots_pow _ (rhoB_pow U) hd T)

/-- Before adjoining the p-th root the other selected roots lie in the away ring. -/
def dsAway (hd : ∀ q : PrimeIndex U, q.val ∣ v) (p : PrimeIndex U)
    (T : Finset (PrimeIndex U)) : Multiplicative (ZMod v) →* awayRing U p.val :=
  powerCharacter v (∏ q ∈ T, rhoAway U p q) (roots_pow _ (rhoAway_pow U p) hd T)

theorem dsAway_map (hd : ∀ q : PrimeIndex U, q.val ∣ v) (p : PrimeIndex U)
    (T : Finset (PrimeIndex U)) (hp : p ∉ T) :
    (awayInclusion U p.val).toMonoidHom.comp (dsAway hd p T) = dsChar hd T := by
  classical
  apply MonoidHom.ext
  intro a
  change awayInclusion U p.val ((∏ q ∈ T, rhoAway U p q)^a.toAdd.val) =
    (∏ q ∈ T, rhoB U q)^a.toAdd.val
  rw [map_pow, map_prod]
  congr 1
  apply Finset.prod_congr rfl
  intro q hq
  have h : q ≠ p := fun he => hp (he ▸ hq)
  apply Subtype.ext
  simp [rhoAway, rhoB, h, awayInclusion]

private theorem complex_order (T : Finset (PrimeIndex U)) :
    IsPrimitiveRoot (∏ q ∈ T, rho q.val) (∏ q ∈ T, q.val) := by
  let emb : PrimeIndex U ↪ ℕ := ⟨Subtype.val, Subtype.val_injective⟩
  have h := prime_roots_prod_primitive (T.map emb) (by
    intro p hp
    obtain ⟨q, _, rfl⟩ := Finset.mem_map.mp hp
    exact prime_of_mem q.property)
  simpa only [Finset.prod_map, emb, Function.Embedding.coeFn_mk] using h

/-- If the subset character kills an integer a, every prime in its support divides a. -/
theorem dvd_of_dsChar_eq_one (hd : ∀ q : PrimeIndex U, q.val ∣ v)
    (T : Finset (PrimeIndex U)) (a : ℕ)
    (ha : dsChar hd T (Multiplicative.ofAdd (a : ZMod v)) = 1) :
    ∀ q ∈ T, q.val ∣ a := by
  change (∏ q ∈ T, rhoB U q) ^ (a : ZMod v).val = 1 at ha
  rw [ZMod.val_natCast, ← pow_eq_pow_mod _ (roots_pow _ (rhoB_pow U) hd T)] at ha
  have hc := congrArg (B U).val.toRingHom ha
  simp only [map_pow, map_prod, map_one] at hc
  change (∏ q ∈ T, rho q.val)^a = 1 at hc
  intro q hq
  exact (Finset.dvd_prod_of_mem (fun j : PrimeIndex U => j.val) hq).trans
    ((complex_order T).dvd_of_pow_eq_one _ hc)

theorem dsChar_nontrivial (hd : ∀ q : PrimeIndex U, q.val ∣ v)
    {T : Finset (PrimeIndex U)} (hT : T.Nonempty) :
    ∃ a, dsChar hd T a ≠ 1 := by
  obtain ⟨q, hq⟩ := hT
  exact ⟨Multiplicative.ofAdd ((1 : ℕ) : ZMod v), fun h =>
    (prime_of_mem q.property).not_dvd_one (dvd_of_dsChar_eq_one hd T 1 h q hq)⟩

theorem dsAway_kernel (hd : ∀ q : PrimeIndex U, q.val ∣ v)
    (p : PrimeIndex U) {T : Finset (PrimeIndex U)} (hp : p ∉ T) (hT : T.Nonempty)
    (e : ℕ) : dsAway hd p T (Multiplicative.ofAdd ((p.val^e : ℕ) : ZMod v)) ≠ 1 := by
  intro h
  have h' := congrArg (awayInclusion U p.val) h
  have hg := DFunLike.congr_fun (dsAway_map hd p T hp)
    (Multiplicative.ofAdd ((p.val^e : ℕ) : ZMod v))
  rw [map_one] at h'
  obtain ⟨q, hq⟩ := hT
  have hdvd := dvd_of_dsChar_eq_one hd T (p.val^e) (hg.symm.trans h') q hq
  have he := (Nat.prime_dvd_prime_iff_eq (prime_of_mem q.property)
    (prime_of_mem p.property)).mp ((prime_of_mem q.property).dvd_of_dvd_pow hdvd)
  exact hp ((Subtype.ext he : q = p) ▸ hq)

theorem dsChar_star (hd : ∀ q : PrimeIndex U, q.val ∣ v) (T : Finset (PrimeIndex U))
    (a : ZMod v) : dsChar hd T (Multiplicative.ofAdd (-a)) =
      star (dsChar hd T (Multiplicative.ofAdd a)) := by
  let χ := dsChar hd T
  have h₁ : χ (Multiplicative.ofAdd (-a)) * χ (Multiplicative.ofAdd a) = 1 := by
    rw [← map_mul]
    change χ (Multiplicative.ofAdd (-a + a)) = 1
    simp
  have h₂ : χ (Multiplicative.ofAdd a) * star (χ (Multiplicative.ofAdd a)) = 1 := by
    change (∏ p ∈ T, rhoB U p)^a.val * star ((∏ p ∈ T, rhoB U p)^a.val) = 1
    rw [star_pow, ← mul_pow, star_prod, ← Finset.prod_mul_distrib]
    simp_rw [rhoB_mul_star]
    simp
  change χ (Multiplicative.ofAdd (-a)) = _
  rw [← one_mul (star _), ← h₁, mul_assoc, h₂, mul_one]

end
end Ryser
