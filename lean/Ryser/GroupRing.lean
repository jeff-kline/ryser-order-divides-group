-- SPDX-License-Identifier: GPL-3.0-only
import Ryser.Basic
import OAI.LinearAlgebra.CirculantHadamard.CyclicRing

open scoped BigOperators

namespace Ryser

open OAI.CirculantHadamard.CyclicRing

noncomputable def dsIndicator {v : ℕ} [NeZero v] (D : Finset (ZMod v)) : Elem ℤ v :=
  ofCoeffs (mark D)

theorem dsIndicator_augmentation {v k lam : ℕ} [NeZero v] {D : Finset (ZMod v)}
    (hD : IsCyclicDS v k lam D) : augmentation v (dsIndicator D) = (k : ℤ) := by
  rw [augmentation_apply]
  simp only [dsIndicator, ofCoeffs_apply, sum_mark, hD.1]

theorem dsIndicator_norm {v k lam m : ℕ} [NeZero v] {D : Finset (ZMod v)}
    (hD : IsCyclicDS v k lam D) (ho : k = lam + m^2) :
    dsIndicator D * ringStar (dsIndicator D) =
      scalar v ((m : ℤ)^2) + ofCoeffs (fun _ : ZMod v => (lam : ℤ)) := by
  classical
  have horder : (k : ℤ) = lam + (m : ℤ)^2 := by exact_mod_cast ho
  ext g
  rw [mul_ringStar_apply]
  simp only [dsIndicator, ofCoeffs_apply, star_trivial]
  have hr : (∑ x, mark D x * mark D (x - g)) = if g = 0 then (k : ℤ) else lam := by
    calc
      _ = ∑ y, mark D (y + -g) * mark D y := by
        apply Finset.sum_congr rfl
        intro x _
        rw [sub_eq_add_neg, mul_comm]
      _ = _ := by simpa using sum_mark_shift hD (-g)
  rw [hr]
  simp only [AddMonoidAlgebra.coeff_add, Finsupp.add_apply,
    ofCoeffs_apply, scalar_apply]
  by_cases hg : g = 0 <;> simp [hg, horder, add_comm]

end Ryser
