-- SPDX-License-Identifier: GPL-3.0-only
import Mathlib

open scoped Finset BigOperators

namespace Ryser

/-- The ordered differences of elements of D represent each nonzero residue lam times. -/
def IsCyclicDS (v k lam : ℕ) (D : Finset (ZMod v)) : Prop :=
  D.card = k ∧ ∀ g : ZMod v, g ≠ 0 →
    ((D ×ˢ D).filter (fun p => p.1 - p.2 = g)).card = lam

variable {v k lam : ℕ}

/-- The integral indicator of the difference set. -/
def mark (D : Finset (ZMod v)) (x : ZMod v) : ℤ := if x ∈ D then 1 else 0

theorem sum_mark [NeZero v] (D : Finset (ZMod v)) : (∑ x, mark D x) = (D.card : ℤ) := by
  classical
  simp [mark]

/-- Index the ordered pairs of difference g by their second entry. -/
theorem difference_count [NeZero v] (D : Finset (ZMod v)) (g : ZMod v) :
    (((D ×ˢ D).filter (fun p => p.1 - p.2 = g)).card : ℤ) =
      ∑ x, mark D (x + g) * mark D x := by
  classical
  let T := Finset.univ.filter (fun x : ZMod v => x + g ∈ D ∧ x ∈ D)
  have hcard : ((D ×ˢ D).filter (fun p => p.1 - p.2 = g)).card = T.card := by
    apply Finset.card_bij (fun p _ => p.2)
    · intro p hp
      obtain ⟨⟨hx, hy⟩, he⟩ := (by simpa only [Finset.mem_filter, Finset.mem_product] using hp :
        (p.1 ∈ D ∧ p.2 ∈ D) ∧ p.1 - p.2 = g)
      have hxy : p.2 + g = p.1 := by rw [← he]; abel
      simpa [T, hxy] using And.intro hx hy
    · intro p hp q hq he
      apply Prod.ext ?_ he
      have hp' := (Finset.mem_filter.mp hp).2
      have hq' := (Finset.mem_filter.mp hq).2
      calc p.1 = (p.1 - p.2) + p.2 := by abel
           _ = (q.1 - q.2) + q.2 := by rw [hp'.trans hq'.symm, he]
           _ = q.1 := by abel
    · intro x hx
      have h := (Finset.mem_filter.mp hx).2
      exact ⟨(x+g,x), by simp [h.1, h.2, add_sub_cancel_left], rfl⟩
  rw [hcard]
  dsimp only [T]
  rw [Finset.card_filter]
  push_cast
  apply Finset.sum_congr rfl
  intro x _
  by_cases hx : x ∈ D <;> by_cases hy : x + g ∈ D <;> simp [mark, hx, hy]

theorem sum_mark_shift [NeZero v] {D : Finset (ZMod v)} (hD : IsCyclicDS v k lam D)
    (g : ZMod v) : (∑ x, mark D (x + g) * mark D x) =
      if g = 0 then (k : ℤ) else (lam : ℤ) := by
  classical
  by_cases hg : g = 0
  · subst g
    simp only [add_zero]
    rw [← hD.1, ← sum_mark D]
    apply Finset.sum_congr rfl
    intro x _
    by_cases hx : x ∈ D <;> simp [mark, hx]
  · rw [← difference_count, hD.2 g hg, ite_eq_right hg]

/-- Counting all ordered pairs, including the diagonal, gives the parameter equation. -/
theorem counting_identity [NeZero v] {D : Finset (ZMod v)} (hD : IsCyclicDS v k lam D) :
    (k : ℤ)^2 = ((k : ℤ) - lam) + (lam : ℤ) * v := by
  classical
  have shift (x : ZMod v) : (∑ g : ZMod v, mark D (x + g)) = (k : ℤ) :=
    (Equiv.sum_comp (Equiv.addLeft x) (mark D)).trans ((sum_mark D).trans (by rw [hD.1]))
  calc
    (k : ℤ)^2 = ∑ x, (∑ g : ZMod v, mark D (x + g)) * mark D x := by
      simp_rw [shift]
      rw [← Finset.mul_sum, sum_mark, hD.1, pow_two]
    _ = ∑ g, ∑ x, mark D (x + g) * mark D x := by
      simp_rw [Finset.sum_mul]
      rw [Finset.sum_comm]
    _ = ∑ g : ZMod v, ((if g = 0 then (k : ℤ) - lam else 0) + lam) := by
      apply Finset.sum_congr rfl
      intro g _
      rw [sum_mark_shift hD]
      by_cases hg : g = 0 <;> simp [hg]
    _ = _ := by simp [Finset.sum_add_distrib, ZMod.card, mul_comm]

/-- Strict cardinal bounds force order at least two. -/
theorem one_lt_order {D : Finset (ZMod v)} (hD : IsCyclicDS v k lam D)
    (hk1 : 1 < k) (hkv : k + 1 < v) : 1 < k - lam := by
  have : NeZero v := ⟨by omega⟩
  have hc := counting_identity hD
  by_contra! h
  have hmul := mul_le_mul_of_nonneg_right (show (k : ℤ) - 1 ≤ lam by omega)
    (show (0 : ℤ) ≤ v - 1 by omega)
  have hpos := mul_pos (show (0 : ℤ) < k - 1 by omega) (show (0 : ℤ) < v - 1 - k by omega)
  nlinarith only [hc, hmul, hpos]

theorem complement_proof (v k lam : ℕ) [NeZero v] (D : Finset (ZMod v))
    (hD : IsCyclicDS v k lam D) : IsCyclicDS v (v - k) (v + lam - 2*k) Dᶜ := by
  classical
  refine ⟨by simp [Finset.card_compl, ZMod.card, hD.1], ?_⟩
  intro g hg
  have hc (x : ZMod v) : mark Dᶜ x = 1 - mark D x := by
    by_cases hx : x ∈ D <;> simp [mark, hx]
  have hs : (∑ x : ZMod v, mark D (x + g)) = (k : ℤ) := by
    simpa [sum_mark, hD.1] using Equiv.sum_comp (Equiv.addRight g) (mark D)
  have card_int := difference_count Dᶜ g
  simp_rw [hc] at card_int
  have expand (a b : ℤ) : (1-a)*(1-b) = 1-a-b+a*b := by ring
  simp_rw [expand] at card_int
  rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_sub_distrib, hs,
    sum_mark, hD.1, sum_mark_shift hD, ite_eq_right hg] at card_int
  simp only [Finset.sum_const, Finset.card_univ, ZMod.card, nsmul_eq_mul, mul_one] at card_int
  omega

end Ryser
