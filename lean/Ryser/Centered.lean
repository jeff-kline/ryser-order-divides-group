-- SPDX-License-Identifier: GPL-3.0-only
import Ryser.Dyadic
import Ryser.GroupRing
import OAI.LinearAlgebra.CirculantHadamard.BinaryCharacterSum

namespace Ryser

open OAI.CirculantHadamard OAI.CirculantHadamard.CyclicRing
open scoped BigOperators

/-- Subtract the integer u from every coefficient of the projected indicator. -/
noncomputable def centeredProjection {v d : ℕ} [NeZero v] [NeZero d]
    (h : d ∣ v) (D : Finset (ZMod v)) (u : ℤ) : Elem ℤ d :=
  cyclicProjection ℤ h (dsIndicator D) - ofCoeffs (fun _ : ZMod d => u)

theorem centered_augmentation {v d k lam m : ℕ} [NeZero v] [NeZero d]
    (h : d ∣ v) {D : Finset (ZMod v)} (hD : IsCyclicDS v k lam D)
    {s u : ℤ} (hu : (k : ℤ) - s*m = d*u) :
    augmentation d (centeredProjection h D u) = s*m := by
  rw [centeredProjection, map_sub, augmentation_cyclicProjection, dsIndicator_augmentation hD]
  simp only [augmentation_apply, ofCoeffs_apply, Finset.sum_const, Finset.card_univ,
    ZMod.card, nsmul_eq_mul]
  linarith

/-- Evaluation kills a constant row at every nontrivial character. -/
theorem evaluate_constant_of_nontrivial {R A : Type*} [CommRing R] [CommRing A]
    [IsDomain A] {d : ℕ} [NeZero d] (φ : R →+* A)
    (χ : Multiplicative (ZMod d) →* A) (hχ : ∃ a, χ a ≠ 1) (c : R) :
    evaluate φ χ (ofCoeffs (fun _ : ZMod d => c)) = 0 := by
  have hsum : (∑ a : ZMod d, χ (Multiplicative.ofAdd a)) = 0 :=
    (Equiv.sum_comp (Multiplicative.ofAdd : ZMod d ≃ Multiplicative (ZMod d)) χ).trans
      (BinaryCharacterSum.character_sum_eq_zero χ hχ)
  rw [evaluate_ofCoeffs, ← Finset.mul_sum, hsum, mul_zero]

theorem evaluate_centered {A : Type*} [CommRing A] [IsDomain A]
    {v d : ℕ} [NeZero v] [NeZero d] (h : d ∣ v) (D : Finset (ZMod v)) (u : ℤ)
    (φ : ℤ →+* A) (χ : Multiplicative (ZMod d) →* A) (hχ : ∃ a, χ a ≠ 1) :
    evaluate φ χ (centeredProjection h D u) =
      evaluate φ χ (cyclicProjection ℤ h (dsIndicator D)) := by
  rw [centeredProjection, map_sub, evaluate_constant_of_nontrivial φ χ hχ u, sub_zero]

/-- Subtracting the same u in both rows changes all correlations by the same amount. -/
private theorem translate_correlation {d : ℕ} [NeZero d] (B : Elem ℤ d)
    (u k : ℤ) (hB : augmentation d B = k) (g : ZMod d) :
    let F := B - ofCoeffs (fun _ : ZMod d => u)
    (F * ringStar F).coeff g =
      (B * ringStar B).coeff g - 2*u*k + (d : ℤ)*u^2 := by
  classical
  dsimp only
  simp only [mul_ringStar_apply, AddMonoidAlgebra.coeff_sub, Finsupp.sub_apply,
    ofCoeffs_apply, star_trivial]
  have hsum : (∑ a, B.coeff a) = k := by simpa only [augmentation_apply] using hB
  have hshift : (∑ a, B.coeff (a-g)) = k :=
    (Equiv.sum_comp (Equiv.subRight g) (fun a => B.coeff a)).trans hsum
  calc
    _ = ∑ a : ZMod d, ((B.coeff a * B.coeff (a-g) - u*B.coeff a) -
        u*B.coeff (a-g) + u^2) := by
      apply Finset.sum_congr rfl
      intro a _
      ring
    _ = _ := by
      simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
        Finset.sum_const, Finset.card_univ, ZMod.card, nsmul_eq_mul, hsum, hshift]
      ring

/-- The choice of augmentation s*m makes the square norm scalar on any cyclic quotient. -/
theorem centered_norm {v d k lam m : ℕ} [NeZero v] [NeZero d]
    (h : d ∣ v) {D : Finset (ZMod v)} (hD : IsCyclicDS v k lam D)
    (ho : k = lam + m^2) {s u : ℤ} (hs : s = 1 ∨ s = -1)
    (hu : (k : ℤ) - s*m = d*u) :
    centeredProjection h D u * ringStar (centeredProjection h D u) =
      scalar d ((m : ℤ)^2) := by
  let w := v / d
  have hwd : v = d*w := (Nat.mul_div_cancel' h).symm
  have hwdZ : (v : ℤ) = (d : ℤ)*w := by exact_mod_cast hwd
  have hsign : ((k : ℤ) - d*u)^2 = (m : ℤ)^2 := by
    rw [show (k : ℤ) - d*u = s*m by linarith]
    rcases hs with rfl | rfl <;> ring
  have hcount := counting_identity hD
  have hoZ : (k : ℤ) = lam + (m : ℤ)^2 := by exact_mod_cast ho
  have hz : (lam : ℤ)*w - 2*u*k + (d : ℤ)*u^2 = 0 := by
    apply mul_left_cancel₀ (show (d : ℤ) ≠ 0 by exact_mod_cast NeZero.ne d)
    rw [mul_zero]
    linear_combination hsign + hcount.symm + hoZ.symm + (lam : ℤ)*hwdZ.symm
  let B := cyclicProjection ℤ h (dsIndicator D)
  have hB : augmentation d B = (k : ℤ) :=
    (augmentation_cyclicProjection h (dsIndicator D)).trans (dsIndicator_augmentation hD)
  apply AddMonoidAlgebra.coeff_injective
  apply Finsupp.ext
  intro g
  have hp := projected_correlation h hwd (dsIndicator D) (dsIndicator_norm hD ho) g
  rw [show (centeredProjection h D u * ringStar (centeredProjection h D u)).coeff g = _
      from translate_correlation B u k hB g, show (B * ringStar B).coeff g = _ from hp,
    scalar_apply]
  linarith only [hz]

/-- The full prime-power sign congruence supplies the paper's centering integer. -/
theorem centered_of_dvd {v d k lam m : ℕ} [NeZero v] [NeZero d]
    (h : d ∣ v) {D : Finset (ZMod v)} (hD : IsCyclicDS v k lam D)
    (ho : k = lam + m^2) {s : ℤ} (hs : s = 1 ∨ s = -1)
    (hdiv : (d : ℤ) ∣ (k : ℤ) - s*m) :
    let F := centeredProjection h D (((k : ℤ) - s*m) / d)
    F * ringStar F = scalar d ((m : ℤ)^2) ∧ augmentation d F = s*m := by
  have hq : (k : ℤ) - s*m = (d : ℤ)*(((k : ℤ) - s*m) / d) := by
    rw [mul_comm (d : ℤ), Int.ediv_mul_cancel hdiv]
  exact ⟨centered_norm h hD ho hs hq, centered_augmentation h hD hq⟩

end Ryser
