-- SPDX-License-Identifier: GPL-3.0-only
import Ryser.CharacterValues
import Ryser.LocalComparison
import Ryser.EdgeStatement

namespace Ryser
noncomputable section

open OAI.CirculantHadamard
open CyclotomicRings PrimeComponents PrimeCharacterEvaluations CyclicPolynomial CyclicRing
open AlternatingLocalization

/-- Comparing a with s*b gives a/b a local unit whose residue is s. -/
private theorem signed_edge {U : ℕ} (M : MaximalSpectrum (B U)) (a b : B U)
    (s : ℤ) (hs : s = 1 ∨ s = -1) (hb : algebraMap (B U) (FractionRing (B U)) b ≠ 0)
    (h : LocalComparison.ResidueOneAssociated (IsLocalRing.residue (AtMaximal (B U) M))
      (algebraMap (B U) (AtMaximal (B U) M) a)
      (algebraMap (B U) (AtMaximal (B U) M) ((s : B U)*b))) :
    ∃ w : (AtMaximal (B U) M)ˣ, toFraction (FractionRing (B U)) M (w : AtMaximal (B U) M) =
        algebraMap (B U) (FractionRing (B U)) a / algebraMap (B U) (FractionRing (B U)) b ∧
      IsLocalRing.residue _ (w : AtMaximal (B U) M) = (s : IsLocalRing.ResidueField _) := by
  rcases hs with rfl | rfl
  · simpa using local_edge_of_associated M a b hb (by simpa using h)
  · obtain ⟨w, hw, hr⟩ := local_edge_of_associated (K := FractionRing (B U))
      M a (-b) (by simpa using hb) (by simpa using h)
    refine ⟨-w, ?_, ?_⟩
    · simp [hw]
      let f := algebraMap (B U) (FractionRing (B U))
      change -(f a / -f b) = f a / f b
      exact (congrArg Neg.neg (div_neg_eq_neg_div (f b) (f a))).trans (neg_neg _)
    · simp [hr]

theorem ds_signed_edges {U v k lam m : ℕ} [NeZero v] (hU : Odd U)
    (hd : ∀ q : PrimeIndex U, q.val ∣ v) (D : Finset (ZMod v))
    (hD : IsCyclicDS v k lam D) (ho : k = lam + m^2) (hm : 0 < m)
    (sign : PrimeIndex U → ℤ) (hs : ∀ p, sign p = 1 ∨ sign p = -1)
    (hel : ∀ p : PrimeIndex U, 2 * m.factorization p.val ≤ v.factorization p.val)
    (hdiv : ∀ p : PrimeIndex U, (p.val : ℤ)^v.factorization p.val ∣ (k : ℤ) - sign p*m) :
    SignedLocalEdges (dsValue hd m D) sign := by
  classical
  intro p M hpM T hp
  let e := v.factorization p.val
  let d := p.val^e
  have hpp := prime_of_mem p.property
  have he : 0 < e := hpp.factorization_pos_of_dvd (NeZero.ne v) (hd p)
  let : NeZero d := ⟨pow_ne_zero _ hpp.ne_zero⟩
  have h : d ∣ v := Nat.ordProj_dvd v p.val
  have hr : rhoB U p ^ d = 1 := by
    obtain ⟨t, ht⟩ := dvd_pow_self p.val he.ne'
    change rhoB U p ^ (p.val^e) = 1
    rw [ht, pow_mul, rhoB_pow, one_pow]
  have hne (V : Finset (PrimeIndex U)) :
      algebraMap (B U) (FractionRing (B U)) (dsValue hd m D V) ≠ 0 := by
    intro hz
    have hz' := (IsFractionRing.injective (B U) (FractionRing (B U)))
      (hz.trans (map_zero _).symm)
    have hn := dsValue_norm hd hD ho V
    rw [hz', zero_mul] at hn
    exact (pow_ne_zero 2 (Nat.cast_ne_zero.mpr hm.ne' : (m : B U) ≠ 0)) hn.symm
  by_cases hT : T = ∅
  · subst T
    have hdZ : (d : ℤ) ∣ (k : ℤ) - sign p*m := by
      simpa only [d, e, Nat.cast_pow] using hdiv p
    let u := ((k : ℤ) - sign p*m)/d
    let F := centeredProjection h D u
    have ⟨hn, ha⟩ := centered_of_dvd h hD ho (hs p) hdZ
    have hc := local_int_square_comparison U hU p M hpM d e m he rfl hm (hel p) hr F hn
    have ha' : augmentation d F = sign p*m := ha
    change LocalComparison.ResidueOneAssociated _
      (algebraMap (B U) (AtMaximal (B U) M)
        (evaluate (Int.castRingHom (B U)) (powerCharacter d (rhoB U p) hr) (centeredProjection h D u)))
      (algebraMap (B U) (AtMaximal (B U) M) ((augmentation d F : ℤ) : B U)) at hc
    rw [centered_at_root hd h p hr, ha'] at hc
    push_cast at hc
    simpa only [eq_self, ite_true] using signed_edge M (dsValue hd m D (insert p ∅))
      (dsValue hd m D ∅) (sign p) (hs p) (hne ∅) (by simpa [dsValue] using hc)
  · have hn := dsTwist_norm D hD ho hd p h hp (Finset.nonempty_iff_ne_empty.mpr hT)
    let F := dsTwist h hd p T (dsIndicator D)
    have hc := local_square_comparison U hU p M hpM d e m he rfl hm (hel p) hr
      F (ringStar F) hn
    dsimp only [F] at hc
    rw [twisted_at_root hd h p hr hp, twisted_at_one hd h p hp] at hc
    simpa only [ite_eq_right hT] using local_edge_of_associated M
      (dsValue hd m D (insert p T)) (dsValue hd m D T) (hne T) (by simpa [dsValue, hT] using hc)

end
end Ryser
