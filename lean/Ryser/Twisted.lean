-- SPDX-License-Identifier: GPL-3.0-only
import Ryser.Characters
import Ryser.GroupRing

open scoped BigOperators

namespace Ryser
noncomputable section

open OAI.CirculantHadamard
open CyclotomicRings PrimeComponents PrimeCharacterEvaluations CyclicPolynomial CyclicRing

variable {U v : ℕ} [NeZero v]

/-- Retain the cyclic quotient of order d and evaluate the other prime characters. -/
def dsTwist {d : ℕ} (h : d ∣ v) (hd : ∀ q : PrimeIndex U, q.val ∣ v)
    (p : PrimeIndex U) (T : Finset (PrimeIndex U)) :
    Elem ℤ v →+* Elem (awayRing U p.val) d :=
  weightedProjection (Int.castRingHom _) (ZMod.castHom h (ZMod d)).toAddMonoidHom (dsAway hd p T)

private theorem twist_constant {e : ℕ} (p : PrimeIndex U) (h : p.val^e ∣ v)
    (hd : ∀ q : PrimeIndex U, q.val ∣ v) {T : Finset (PrimeIndex U)}
    (hp : p ∉ T) (hT : T.Nonempty) (c : ℤ) :
    dsTwist h hd p T (ofCoeffs (fun _ : ZMod v => c)) = 0 := by
  classical
  let d := p.val^e
  let a : ZMod v := (d : ℕ)
  let J := ofCoeffs (fun _ : ZMod v => c)
  let P := dsTwist h hd p T
  have ha : ZMod.castHom h (ZMod d) a = 0 := by
    dsimp only [a]
    rw [map_natCast, ZMod.natCast_self]
  have hJ : AddMonoidAlgebra.single a (1 : ℤ) * J = J := by
    ext x
    simp [J, AddMonoidAlgebra.coeff_single_mul_apply]
  have hP : P (AddMonoidAlgebra.single a 1) =
      AddMonoidAlgebra.single 0 (dsAway hd p T (Multiplicative.ofAdd a)) := by
    simp only [P, dsTwist, weightedProjection_single, RingHom.toAddMonoidHom_eq_coe,
      AddMonoidHom.coe_coe, map_one, one_mul]
    exact congrArg (fun y => AddMonoidAlgebra.single y (dsAway hd p T (Multiplicative.ofAdd a))) ha
  have heq := congrArg P hJ
  rw [map_mul, hP] at heq
  change P J = 0
  apply AddMonoidAlgebra.coeff_injective
  apply Finsupp.ext
  intro x
  have he := congrArg (fun F : Elem (awayRing U p.val) d => F.coeff x) heq
  change (AddMonoidAlgebra.single 0 _ * P J).coeff x = (P J).coeff x at he
  simp only [AddMonoidAlgebra.coeff_single_mul_apply, neg_zero, zero_add] at he
  change (P J).coeff x = 0
  exact (mul_eq_zero.mp (show (dsAway hd p T (Multiplicative.ofAdd a) - 1) *
      (P J).coeff x = 0 by rw [sub_mul, he, one_mul, sub_self])).resolve_left
        (sub_ne_zero.mpr (dsAway_kernel hd p hp hT e))

private theorem rhoAway_norm (p q : PrimeIndex U) : rhoAway U p q * star (rhoAway U p q) = 1 := by
  classical
  by_cases h : q = p
  · simp [rhoAway, h]
  · apply Subtype.ext
    simpa [rhoAway, h, coe_star_rootRing] using rho_mul_star q.val

private theorem dsAway_star (hd : ∀ q : PrimeIndex U, q.val ∣ v)
    (p : PrimeIndex U) (T : Finset (PrimeIndex U)) (a : ZMod v) :
    dsAway hd p T (Multiplicative.ofAdd (-a)) = star (dsAway hd p T (Multiplicative.ofAdd a)) := by
  let χ := dsAway hd p T
  have h₁ : χ (Multiplicative.ofAdd (-a)) * χ (Multiplicative.ofAdd a) = 1 := by
    rw [← map_mul]
    change χ (Multiplicative.ofAdd (-a + a)) = 1
    simp
  have h₂ : χ (Multiplicative.ofAdd a) * star (χ (Multiplicative.ofAdd a)) = 1 := by
    change (∏ q ∈ T, rhoAway U p q)^a.val * star ((∏ q ∈ T, rhoAway U p q)^a.val) = 1
    rw [star_pow, ← mul_pow, star_prod, ← Finset.prod_mul_distrib]
    simp_rw [rhoAway_norm]
    simp
  change χ (Multiplicative.ofAdd (-a)) = _
  rw [← one_mul (star _), ← h₁, mul_assoc, h₂, mul_one]

theorem dsTwist_star {d : ℕ} [NeZero d] (h : d ∣ v)
    (hd : ∀ q : PrimeIndex U, q.val ∣ v) (p : PrimeIndex U)
    (T : Finset (PrimeIndex U)) (F : Elem ℤ v) :
    dsTwist h hd p T (ringStar F) = ringStar (dsTwist h hd p T F) := by
  refine AddMonoidAlgebra.induction_linear F ?_ ?_ ?_
  · simp
  · intro F G hF hG
    change dsTwist h hd p T (ringStar (F + G)) = ringStar (dsTwist h hd p T (F + G))
    simp only [ringStar_add, map_add, hF, hG]
  · intro a r
    simp only [dsTwist, ringStar_single, weightedProjection_single, map_neg, star_trivial,
      dsAway_star hd p T, star_mul, Int.coe_castRingHom, star_intCast]
    rw [mul_comm (r : awayRing U p.val)]

/-- The nonempty twist kills the constant part of the difference-set identity. -/
theorem dsTwist_norm {k lam m e : ℕ} (D : Finset (ZMod v)) (hD : IsCyclicDS v k lam D)
    (ho : k = lam + m^2) (hd : ∀ q : PrimeIndex U, q.val ∣ v)
    (p : PrimeIndex U) [NeZero (p.val^e)] (h : p.val^e ∣ v) {T : Finset (PrimeIndex U)}
    (hp : p ∉ T) (hT : T.Nonempty) :
    let F := dsTwist h hd p T (dsIndicator D)
    F * ringStar F = scalar (p.val^e) ((m : awayRing U p.val)^2) := by
  dsimp only
  rw [← dsTwist_star h hd p T, ← map_mul, dsIndicator_norm hD ho, map_add,
    twist_constant p h hd hp hT, add_zero]
  simp only [dsTwist, weightedProjection_scalar, map_pow, map_natCast]

end
end Ryser
