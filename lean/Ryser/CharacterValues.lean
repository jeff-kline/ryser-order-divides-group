-- SPDX-License-Identifier: GPL-3.0-only
import Ryser.Twisted
import Ryser.Centered
import OAI.LinearAlgebra.CirculantHadamard.CyclicEvaluationProjection

namespace Ryser
noncomputable section

open OAI.CirculantHadamard
open CyclotomicRings PrimeComponents PrimeCharacterEvaluations CyclicPolynomial CyclicRing
open scoped BigOperators

variable {U v : ℕ} [NeZero v]
variable (hd : ∀ q : PrimeIndex U, q.val ∣ v)

/-- Replace the empty evaluation by m, so every vertex has the same complex norm. -/
def dsValue (m : ℕ) (D : Finset (ZMod v)) (T : Finset (PrimeIndex U)) : B U :=
  if T = ∅ then m else evaluate (Int.castRingHom _) (dsChar hd T) (dsIndicator D)

theorem dsValue_norm {k lam m : ℕ} {D : Finset (ZMod v)} (hD : IsCyclicDS v k lam D)
    (ho : k = lam + m^2) (T : Finset (PrimeIndex U)) :
    dsValue hd m D T * star (dsValue hd m D T) = (m : B U)^2 := by
  classical
  by_cases hT : T = ∅
  · simp [dsValue, hT, pow_two]
  rw [dsValue, if_neg hT, ← evaluate_int_ringStar _ (dsChar_star hd T), ← map_mul,
    dsIndicator_norm hD ho, map_add, evaluate_scalar,
    evaluate_constant_of_nontrivial _ _ (dsChar_nontrivial hd (Finset.nonempty_iff_ne_empty.mpr hT))]
  simp

theorem twisted_at_one {d : ℕ} [NeZero d] (h : d ∣ v) (p : PrimeIndex U)
    {T : Finset (PrimeIndex U)} (hp : p ∉ T) (F : Elem ℤ v) :
    evaluate (awayInclusion U p.val).toRingHom 1 (dsTwist h hd p T F) =
      evaluate (Int.castRingHom _) (dsChar hd T) F := by
  let f := (ZMod.castHom h (ZMod d)).toAddMonoidHom
  let ψ := (awayInclusion U p.val).toRingHom
  have hc : ψ.comp (Int.castRingHom _) = Int.castRingHom (B U) := by apply RingHom.ext_int
  have h₁ : (1 : Multiplicative (ZMod d) →* B U).comp f.toMultiplicative = 1 := by ext; rfl
  have heq := evaluate_weightedProjection (Int.castRingHom _) ψ f (dsAway hd p T)
    (1 : Multiplicative (ZMod d) →* B U)
  rw [hc, h₁, mul_one, dsAway_map hd p T hp] at heq
  exact DFunLike.congr_fun heq F

theorem twisted_at_root {d : ℕ} [NeZero d] (h : d ∣ v) (p : PrimeIndex U)
    (hr : rhoB U p ^ d = 1) {T : Finset (PrimeIndex U)} (hp : p ∉ T) (F : Elem ℤ v) :
    evaluate (awayInclusion U p.val).toRingHom (powerCharacter d (rhoB U p) hr)
        (dsTwist h hd p T F) =
      evaluate (Int.castRingHom _) (dsChar hd (insert p T)) F := by
  classical
  let f := (ZMod.castHom h (ZMod d)).toAddMonoidHom
  let ψ := (awayInclusion U p.val).toRingHom
  have hc : ψ.comp (Int.castRingHom _) = Int.castRingHom (B U) := by apply RingHom.ext_int
  have heq := evaluate_weightedProjection (Int.castRingHom _) ψ f (dsAway hd p T)
    (powerCharacter d (rhoB U p) hr)
  rw [hc, dsAway_map hd p T hp] at heq
  have hχ : dsChar hd T * (powerCharacter d (rhoB U p) hr).comp f.toMultiplicative =
      dsChar hd (insert p T) := by
    apply MonoidHom.ext
    intro a
    change (∏ q ∈ T, rhoB U q)^a.toAdd.val *
      (rhoB U p)^((ZMod.castHom h (ZMod d)) a.toAdd).val = (∏ q ∈ insert p T, rhoB U q)^a.toAdd.val
    rw [Finset.prod_insert hp, mul_pow, ZMod.castHom_apply, ZMod.cast_eq_val, ZMod.val_natCast,
      ← pow_eq_pow_mod _ hr, mul_comm]
  rw [hχ] at heq
  exact DFunLike.congr_fun heq F

theorem centered_at_root {d : ℕ} [NeZero d] (h : d ∣ v) (p : PrimeIndex U)
    (hr : rhoB U p ^ d = 1) (D : Finset (ZMod v)) (u : ℤ) :
    evaluate (Int.castRingHom (B U)) (powerCharacter d (rhoB U p) hr) (centeredProjection h D u) =
      evaluate (Int.castRingHom _) (dsChar hd {p}) (dsIndicator D) := by
  have hvroot : rhoB U p ^ v = 1 := by
    obtain ⟨w, hw⟩ := h
    rw [hw, pow_mul, hr, one_pow]
  have hχ : ∃ a, powerCharacter d (rhoB U p) hr a ≠ 1 :=
    ⟨Multiplicative.ofAdd 1, by rw [powerCharacter_generator]; exact rhoB_ne_one U p⟩
  rw [evaluate_centered h D u _ _ hχ]
  have hproj := evaluateAt_cyclicProjection h (rhoB U p) hr hvroot (dsIndicator D)
  change (evaluateAt (A := ℤ) d (rhoB U p) hr).toRingHom _ =
    (evaluateAt (A := ℤ) v (rhoB U p) hvroot).toRingHom _ at hproj
  rw [evaluateAt_eq_evaluate, evaluateAt_eq_evaluate] at hproj
  have he : dsChar hd {p} = powerCharacter v (rhoB U p) hvroot := by
    apply MonoidHom.ext
    intro a
    change (∏ q ∈ ({p} : Finset (PrimeIndex U)), rhoB U q)^a.toAdd.val = _
    simp [powerCharacter]
  rw [he]
  exact hproj

end
end Ryser
