-- SPDX-License-Identifier: GPL-3.0-only
import Ryser.Basic
import OAI.LinearAlgebra.CirculantHadamard.MatrixBridge

open scoped BigOperators

namespace Ryser

open OAI.CirculantHadamard

private def signRow {v : ℕ} (D : Finset (ZMod v)) (x : ZMod v) : ℤ :=
  1 - 2 * mark D x

/-- Expansion of the periodic autocorrelation of the sign row. -/
private theorem signRow_correlation {v k lam : ℕ} [NeZero v] {D : Finset (ZMod v)}
    (hD : IsCyclicDS v k lam D) (g : ZMod v) :
    ∑ x, signRow D (x + g) * signRow D x =
      (v : ℤ) - 4 * k + 4 * (if g = 0 then (k : ℤ) else (lam : ℤ)) := by
  have hsum : (∑ x, mark D x) = (k : ℤ) := by rw [sum_mark D, hD.1]
  have hshift : (∑ x, mark D (x + g)) = (k : ℤ) :=
    (Equiv.sum_comp (Equiv.addRight g) (mark D)).trans hsum
  calc
    _ = ∑ x : ZMod v, (1 - 2 * mark D (x + g) - 2 * mark D x +
        4 * (mark D (x + g) * mark D x)) := by
      apply Finset.sum_congr rfl
      intro x _
      dsimp [signRow]
      ring
    _ = _ := by
      simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
        Finset.sum_const, Finset.card_univ, ZMod.card, nsmul_eq_mul, mul_one,
        hshift, hsum, sum_mark_shift hD g]
      ring

private theorem exists_hadamard_of_four_order {v k lam : ℕ} [NeZero v]
    {D : Finset (ZMod v)} (hD : IsCyclicDS v k lam D)
    (hv : (v : ℤ) = 4 * ((k : ℤ) - lam)) : ExistsRealCirculantHadamard v := by
  let e := ZMod.finEquiv v
  refine existsReal_iff_integer_autocorrelation.mpr ⟨fun j => signRow D (e j), ?_, ?_⟩
  · intro j
    by_cases hj : e j ∈ D
    · right
      norm_num [signRow, mark, hj]
    · left
      simp [signRow, mark, hj]
  · intro a
    calc
      _ = ∑ x : ZMod v, signRow D (x + -(e a)) * signRow D x := by
        apply Fintype.sum_equiv e.toEquiv
        intro j
        change signRow D (e j) * signRow D (e (j - a)) =
          signRow D (e j + -(e a)) * signRow D (e j)
        rw [map_sub, sub_eq_add_neg, mul_comm]
      _ = _ := by
        rw [signRow_correlation hD]
        by_cases ha : a = 0
        · subst a
          simp
        · have he : e a ≠ 0 := fun h => ha (e.injective (h.trans (map_zero e).symm))
          simp only [neg_eq_zero, ite_eq_right he, ite_eq_right ha]
          linarith only [hv]

/-- The Menon difference set gives the integer sign row with entries 1 − 2·1_D,
whose real circulant matrix has Gram matrix 4u² times the identity. -/
theorem menon_bridge_proof (u : ℕ) (hu : 0 < u) (D : Finset (ZMod (4*u^2)))
    (hD : IsCyclicDS (4*u^2) (2*u^2-u) (u^2-u) D) :
    OAI.CirculantHadamard.ExistsRealCirculantHadamard (4*u^2) := by
  have : NeZero (4*u^2) := ⟨by positivity⟩
  have h₁ : u ≤ u^2 := by simpa [pow_two] using Nat.le_mul_self u
  have h₂ : u ≤ 2*u^2 := by omega
  apply exists_hadamard_of_four_order hD
  push_cast [Nat.cast_sub h₁, Nat.cast_sub h₂]
  ring

end Ryser
