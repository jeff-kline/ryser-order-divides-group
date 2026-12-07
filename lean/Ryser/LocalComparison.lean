-- SPDX-License-Identifier: GPL-3.0-only
import Mathlib
import OAI.LinearAlgebra.CirculantHadamard.AlternatingLocalization

namespace Ryser

noncomputable section

open OAI.CirculantHadamard
open CyclicRing CyclotomicRings PrimeComponents PrimeCharacterEvaluations AlternatingLocalization

/-- Paper Corollary 2.2 for a square norm. The roots in the away ring are indexed
by U; the norm m² and the exponent e of the cyclic quotient are independent. -/
theorem local_square_comparison (U : ℕ) (hU : Odd U) (p : PrimeIndex U)
    (P : MaximalSpectrum (B U)) (hpP : (p.val : B U) ∈ P.asIdeal)
    (d e m : ℕ) [NeZero d] (he : 0 < e) (hd : d = p.val^e) (hm : 0 < m)
    (hle : 2*m.factorization p.val ≤ e) (hr : rhoB U p ^ d = 1)
    (F K : Elem (awayRing U p.val) d) (hFK : F*K = scalar d ((m : awayRing U p.val)^2)) :
    LocalComparison.ResidueOneAssociated (IsLocalRing.residue (AtMaximal (B U) P))
      (algebraMap (B U) (AtMaximal (B U) P)
        (evaluate (awayInclusion U p.val).toRingHom
          (CyclicPolynomial.powerCharacter d (rhoB U p) hr) F))
      (algebraMap (B U) (AtMaximal (B U) P)
        (evaluate (awayInclusion U p.val).toRingHom 1 F)) := by
  let f := (awayInclusion U p.val).toRingHom
  let A := AtComap f P
  have hp := prime_of_mem p.property
  let : NeZero p.val := ⟨hp.ne_zero⟩
  let : CharZero A := CyclotomicAwayLocal.awayLocal_charZero U p.val P.asIdeal
  let : IsDiscreteValuationRing A :=
    CyclotomicAwayLocal.awayLocal_isDiscreteValuationRing U p.val hU p.property P.asIdeal hpP
  have hmax : IsLocalRing.maximalIdeal A = Ideal.span {(p.val : A)} :=
    CyclotomicAwayLocal.awayLocal_maximalIdeal_eq_span U p.val hU p.property P.asIdeal hpP
  let a := exponent m p.val
  let c := cofactor m p.val
  let q := p.val^(e-a)
  have ha : a ≤ e := by simpa only [a, exponent_eq_two_mul] using hle
  have hmc : m^2 = p.val^a*c := (order_mul_cofactor m p.val).symm
  have hpc : Nat.Coprime p.val c := Nat.coprime_ordCompl hp (pow_ne_zero 2 hm.ne')
  have hunit : IsUnit (c : A) :=
    coprime_natCast_isUnit (P.asIdeal.comap f) p.val c hpc
      (CyclotomicAwayLocal.prime_mem_awayPrime U p.val P.asIdeal hpP)
  have he' : e-1+1 = e := by omega
  have hd' : d = p.val^(e-1+1) := by rw [he', hd]
  have hnum : q*m^2 = p.val^(e-1+1)*c := by
    calc
      q*m^2 = q*(p.val^a*c) := congrArg (q * ·) hmc
      _ = p.val^(e-a+a)*c := by rw [pow_add]; dsimp [q]; ring
      _ = _ := by rw [Nat.sub_add_cancel ha, he']
  let K' : Elem (awayRing U p.val) d := (q : Elem (awayRing U p.val) d)*K
  have hscaled : F*K' = scalar d ((p.val : awayRing U p.val)^(e-1+1)*
      (c : awayRing U p.val)) := by
    calc
      F*K' = (q : Elem (awayRing U p.val) d)*(F*K) := by dsimp [K']; ring
      _ = (q : Elem (awayRing U p.val) d)*scalar d ((m^2 : ℕ) : awayRing U p.val) := by
        rw [hFK, Nat.cast_pow (α := awayRing U p.val) m 2]
      _ = ((q*m^2 : ℕ) : Elem (awayRing U p.val) d) := by rw [scalar_natCast, Nat.cast_mul]
      _ = scalar d ((p.val^(e-1+1)*c : ℕ) : awayRing U p.val) := by rw [hnum, scalar_natCast]
      _ = _ := by simp only [Nat.cast_mul, Nat.cast_pow]
  exact actual_local_character_association f P p.val hp hpP hmax (rhoB U p)
    (rhoB_pow U p) (rhoB_cyclotomic_root U p) d (e-1) c hd' hr hunit F K' hscaled

/-- Apply the local comparison to an integer row by mapping F and F* to the
away ring before rescaling. Conjugation of the localized coefficients is unnecessary. -/
theorem local_int_square_comparison (U : ℕ) (hU : Odd U) (p : PrimeIndex U)
    (P : MaximalSpectrum (B U)) (hpP : (p.val : B U) ∈ P.asIdeal)
    (d e m : ℕ) [NeZero d] (he : 0 < e) (hd : d = p.val^e) (hm : 0 < m)
    (hle : 2*m.factorization p.val ≤ e) (hr : rhoB U p ^ d = 1)
    (F : Elem ℤ d) (hF : F*ringStar F = scalar d ((m : ℤ)^2)) :
    LocalComparison.ResidueOneAssociated (IsLocalRing.residue (AtMaximal (B U) P))
      (algebraMap (B U) (AtMaximal (B U) P)
        (evaluate (Int.castRingHom (B U)) (CyclicPolynomial.powerCharacter d (rhoB U p) hr) F))
      (algebraMap (B U) (AtMaximal (B U) P) ((augmentation d F : ℤ) : B U)) := by
  let φ := Int.castRingHom (awayRing U p.val)
  let ψ := (awayInclusion U p.val).toRingHom
  have hcomp : ψ.comp φ = Int.castRingHom (B U) := by
    apply RingHom.ext_int
  have h := congrArg (coefficientMap φ d) hF
  simp only [map_mul, coefficientMap_scalar, map_pow, map_natCast] at h
  have hlocal := local_square_comparison U hU p P hpP d e m he hd hm hle hr
    (coefficientMap φ d F) (coefficientMap φ d (ringStar F)) h
  change LocalComparison.ResidueOneAssociated _
    (algebraMap (B U) (AtMaximal (B U) P)
      (evaluate ψ (CyclicPolynomial.powerCharacter d (rhoB U p) hr) (coefficientMap φ d F)))
    (algebraMap (B U) (AtMaximal (B U) P) (evaluate ψ 1 (coefficientMap φ d F))) at hlocal
  simpa only [evaluate_coefficientMap, hcomp, evaluate_trivial_eq_augmentation,
    Int.coe_castRingHom] using hlocal

end
end Ryser
