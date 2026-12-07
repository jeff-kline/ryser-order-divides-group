-- SPDX-License-Identifier: GPL-3.0-only
import Mathlib
import OAI.LinearAlgebra.CirculantHadamard.OrderProjection
import OAI.LinearAlgebra.CirculantHadamard.OrderDescent

namespace Ryser

open OAI.CirculantHadamard OAI.CirculantHadamard.CyclicRing
open scoped BigOperators

private theorem dyadic_part (n : ℕ) (hn : n ≠ 0) :
    ∃ u : ℕ, Odd u ∧ n = 2 ^ (n.factorization 2) * u := by
  refine ⟨ordCompl[2] n, Nat.not_even_iff_odd.mp ?_, (Nat.ordProj_mul_ordCompl_eq_self n 2).symm⟩
  exact fun h => Nat.not_dvd_ordCompl Nat.prime_two hn h.two_dvd

private theorem dyadic_factor_mul {x y : ℕ} (hx : x ≠ 0) (hy : y ≠ 0) :
    (x*y).factorization 2 = x.factorization 2 + y.factorization 2 := by
  rw [Nat.factorization_mul hx hy, Finsupp.add_apply]

/-- Of the two even integers K-M and K+M, one has exactly one factor of
two and the other has at least two. Here K and M are the odd parts. -/
private theorem dyadic_split {K M : ℕ} (hKM : M < K) (hK : Odd K) (hM : Odd M) :
    ((K-M).factorization 2 = 1 ∧ 2 ≤ (K+M).factorization 2) ∨
    ((K+M).factorization 2 = 1 ∧ 2 ≤ (K-M).factorization 2) := by
  have one_iff (n : ℕ) (hn : n ≠ 0) :
      2 ∣ n ↔ 1 ≤ n.factorization 2 :=
    Nat.prime_two.dvd_iff_one_le_factorization hn
  have two_iff (n : ℕ) (hn : n ≠ 0) :
      4 ∣ n ↔ 2 ≤ n.factorization 2 :=
    Nat.prime_two.pow_dvd_iff_le_factorization (k := 2) hn
  have hplus := one_iff (K+M) (by omega)
  have hminus := one_iff (K-M) (by omega)
  have hplus' := two_iff (K+M) (by omega)
  have hminus' := two_iff (K-M) (by omega)
  obtain ⟨a, ha⟩ := hK
  obtain ⟨b, hb⟩ := hM
  omega

private theorem centering_integer {v k lam m t e : ℕ}
    (hv : 0 < v) (ht : 1 ≤ t) (hk : k.factorization 2 = t)
    (hm : m.factorization 2 = t) (hl : lam.factorization 2 = t)
    (he : v.factorization 2 = e) (hmk : m < k)
    (hp : (k-m)*(k+m) = lam*v) :
    t+3 ≤ e ∧ ∃ b : ℕ, Odd b ∧
      (2^e*b = 2*(k-m) ∨ 2^e*b = 2*(k+m)) := by
  have hm0 : m ≠ 0 := by rintro rfl; simp at hm; omega
  have hl0 : lam ≠ 0 := by rintro rfl; simp at hl; omega
  obtain ⟨K, hK, hKeq⟩ := dyadic_part k (by omega)
  obtain ⟨M, hM, hMeq⟩ := dyadic_part m hm0
  rw [hk] at hKeq
  rw [hm] at hMeq
  have hKM : M < K := by
    by_contra! h
    have := Nat.mul_le_mul_left (2^t) h
    omega
  have hplus : k+m = 2^t*(K+M) := by rw [hKeq, hMeq, Nat.mul_add]
  have hminus : k-m = 2^t*(K-M) := by rw [hKeq, hMeq, Nat.mul_sub]
  have hDminus : (k-m).factorization 2 = t + (K-M).factorization 2 := by
    rw [hminus, dyadic_factor_mul (by positivity) (by omega),
      Nat.factorization_pow_self Nat.prime_two]
  have hDplus : (k+m).factorization 2 = t + (K+M).factorization 2 := by
    rw [hplus, dyadic_factor_mul (by positivity) (by omega),
      Nat.factorization_pow_self Nat.prime_two]
  have hval := congrArg (fun n : ℕ => n.factorization 2) hp
  change ((k-m)*(k+m)).factorization 2 = (lam*v).factorization 2 at hval
  rw [dyadic_factor_mul (by omega) (by omega),
    dyadic_factor_mul hl0 hv.ne', hl, he] at hval
  have choose (x : ℕ) (hx : x ≠ 0) (hex : e = x.factorization 2 + 1) :
      ∃ b : ℕ, Odd b ∧ 2^e*b = 2*x := by
    obtain ⟨b, hb, hxb⟩ := dyadic_part x hx
    refine ⟨b, hb, ?_⟩
    calc
      2^e*b = 2*(2^(x.factorization 2)*b) := by rw [hex, pow_succ]; ring
      _ = 2*x := by rw [← hxb]
  rcases dyadic_split hKM hK hM with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
  · obtain ⟨b, hb, hb'⟩ := choose (k+m) (by omega) (by omega)
    exact ⟨by omega, b, hb, Or.inr hb'⟩
  · obtain ⟨b, hb, hb'⟩ := choose (k-m) (by omega) (by omega)
    exact ⟨by omega, b, hb, Or.inl hb'⟩

/-- Projection to C_d leaves the identity term alone and adds the same
number of copies of the constant term to each fiber. -/
theorem projected_correlation {v d w m lam : ℕ} [NeZero v] [NeZero d]
    (h : d ∣ v) (hdw : v = d*w) (F : Elem ℤ v)
    (hF : F * ringStar F = scalar v ((m : ℤ)^2) +
      ofCoeffs (fun _ : ZMod v => (lam : ℤ))) (g : ZMod d) :
    (cyclicProjection ℤ h F * ringStar (cyclicProjection ℤ h F)).coeff g =
      (if g = 0 then (m : ℤ)^2 else 0) + (lam : ℤ)*w := by
  classical
  let J := ofCoeffs (fun _ : ZMod v => (lam : ℤ))
  have hq := congrArg (cyclicProjection ℤ h) hF
  simp only [map_mul, cyclicProjection_ringStar, map_add, cyclicProjection_scalar] at hq
  rw [hq]
  change (scalar d ((m : ℤ)^2)).coeff g +
    (cyclicProjection ℤ h J).coeff g = _
  rw [scalar_apply, cyclicProjection_apply_fiber]
  simp only [J, ofCoeffs_apply, Finset.sum_const, Finset.card_univ,
    cyclic_reduction_fiber_card h hdw g, nsmul_eq_mul, mul_comm (w : ℤ) (lam : ℤ)]

/-- The correlation of the row 2 B - b J. -/
private theorem doubled_center_correlation {d : ℕ} [NeZero d] (B : Elem ℤ d)
    (b k : ℤ) (hB : augmentation d B = k) (g : ZMod d) :
    let T := ofCoeffs (fun j : ZMod d => 2*B.coeff j - b)
    (T * ringStar T).coeff g =
      4*(B * ringStar B).coeff g - 4*b*k + (d : ℤ)*b^2 := by
  classical
  dsimp only
  simp only [mul_ringStar_apply, ofCoeffs_apply, star_trivial]
  have hsum : (∑ j, B.coeff j) = k := by simpa only [augmentation_apply] using hB
  have hshift : (∑ j, B.coeff (j-g)) = k :=
    (Equiv.sum_comp (Equiv.subRight g) (fun j => B.coeff j)).trans hsum
  calc
    _ = ∑ j : ZMod d, ((4*(B.coeff j * B.coeff (j-g)) - (2*b)*B.coeff j) -
        (2*b)*B.coeff (j-g) + b^2) := by
      apply Finset.sum_congr rfl
      intro j _
      ring
    _ = _ := by
      rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_sub_distrib,
        ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.mul_sum, hsum, hshift]
      simp only [Finset.sum_const, Finset.card_univ, ZMod.card, nsmul_eq_mul]
      ring

/-- Turyn's parity obstruction. Centering twice the dyadic projection gives
an odd-coefficient row with scalar norm, to which the vendored halving
and mod-eight theorems apply. -/
theorem dyadic_norm_impossible (v k lam m t e : ℕ) [NeZero v] (F : Elem ℤ v)
    (hv : 0 < v) (horder : k = lam + m^2) (ht : 1 ≤ t)
    (hk : k.factorization 2 = t) (hm : m.factorization 2 = t)
    (hlam : lam.factorization 2 = t) (he : v.factorization 2 = e)
    (hcount : (k : ℤ)^2 = ((k : ℤ) - lam) + (lam : ℤ)*v)
    (hFaug : augmentation v F = (k : ℤ))
    (hFnorm : F * ringStar F = scalar v ((m : ℤ)^2) +
      ofCoeffs (fun _ : ZMod v => (lam : ℤ))) : False := by
  have hm0 : m ≠ 0 := by rintro rfl; simp at hm; omega
  have hl0 : lam ≠ 0 := by rintro rfl; simp at hlam; omega
  have hmk : m < k := by nlinarith [Nat.one_le_iff_ne_zero.mpr hm0,
    Nat.one_le_iff_ne_zero.mpr hl0, Nat.le_mul_self m]
  have horderZ : (k : ℤ) = lam + (m : ℤ)^2 := by exact_mod_cast horder
  have hp : (k-m)*(k+m) = lam*v := by
    zify [hmk.le]
    nlinarith
  obtain ⟨hbound, b, hb, hcenter⟩ := centering_integer hv ht hk hm hlam he hmk hp
  obtain ⟨u, hu, hmu⟩ := dyadic_part m hm0
  rw [hm] at hmu
  obtain ⟨w, _, hvw⟩ := dyadic_part v hv.ne'
  rw [he] at hvw
  let d := 2^e
  have hdpos : 0 < d := pow_pos (by decide) e
  letI : NeZero d := ⟨hdpos.ne'⟩
  have hdvd : d ∣ v := ⟨w, hvw⟩
  let B := cyclicProjection ℤ hdvd F
  have hB : augmentation d B = (k : ℤ) := by
    rw [show B = cyclicProjection ℤ hdvd F from rfl, augmentation_cyclicProjection]
    exact hFaug
  have hproj (g : ZMod d) := projected_correlation hdvd hvw F hFnorm g
  have hdvwZ : (v : ℤ) = (d : ℤ) * (w : ℤ) := by exact_mod_cast hvw
  have hcancel : 4*(lam : ℤ)*w - 4*(b : ℤ)*k + (d : ℤ)*b^2 = 0 := by
    apply (mul_left_cancel₀ (show (d : ℤ) ≠ 0 by exact_mod_cast hdpos.ne'))
    rw [mul_zero]
    rcases hcenter with h | h
    · have hc : (d : ℤ)*b = 2*((k : ℤ)-m) := by
        zify [hmk.le] at h
        exact h
      linear_combination 4 * hcount.symm + 4 * horderZ.symm +
        4 * (lam : ℤ) * hdvwZ.symm + ((d : ℤ)*b-2*k-2*m) * hc
    · have hc : (d : ℤ)*b = 2*((k : ℤ)+m) := by exact_mod_cast h
      linear_combination 4 * hcount.symm + 4 * horderZ.symm +
        4 * (lam : ℤ) * hdvwZ.symm + ((d : ℤ)*b-2*k+2*m) * hc
  let T := ofCoeffs (fun j : ZMod d => 2*B.coeff j - (b : ℤ))
  have hOdd : ∀ j, Odd (T.coeff j) := by
    intro j
    obtain ⟨c, hc⟩ := (Int.odd_coe_nat b).mpr hb
    exact ⟨B.coeff j-c-1, by change 2*B.coeff j-b = _; omega⟩
  have hscalar : ((2^(2*(t+1))*u^2 : ℕ) : ℤ) = 4*(m : ℤ)^2 := by
    rw [hmu]
    push_cast
    rw [show 2*(t+1) = t*2+2 by omega, pow_add, pow_mul]
    ring
  apply odd_norm_impossible (t := t+1) (by omega) (by omega : t+1+2 ≤ e) hu T hOdd
  apply AddMonoidAlgebra.coeff_injective
  apply Finsupp.ext
  intro g
  rw [show (T * ringStar T).coeff g = _ from doubled_center_correlation B b k hB g,
    show (B * ringStar B).coeff g = _ from hproj g, scalar_apply, hscalar]
  by_cases hg : g = 0 <;> simp only [hg, ite_true, ite_false] <;> linarith
end Ryser
