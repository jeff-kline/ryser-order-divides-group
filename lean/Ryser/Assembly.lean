-- SPDX-License-Identifier: GPL-3.0-only
import Ryser.AssemblyArithmetic
import Ryser.Parameters
import Ryser.Menon
import Ryser.Turyn
import OAI.LinearAlgebra.CirculantHadamard.Main

namespace Ryser

/-- The precise sign-comparison input to the arithmetic assembly. -/
abbrev SignAgreement : Prop :=
  ∀ (v k lam m : ℕ) (D : Finset (ZMod v)), IsCyclicDS v k lam D →
    0 < v → 1 < m → k = lam + m^2 →
    ∀ (S : Finset ℕ) (sign : ℕ → ℤ),
    (S = m.primeFactors ∨ ∃ q : ℕ, ¬ q ∣ m ∧ S = insert q m.primeFactors) →
    (∀ r ∈ S, r.Prime ∧ Odd r ∧ r ∣ v ∧ 2 * m.factorization r ≤ v.factorization r) →
    (∀ r ∈ S, (sign r = 1 ∨ sign r = -1) ∧
      (r : ℤ) ^ (v.factorization r) ∣ (k : ℤ) - sign r * (m : ℤ)) →
    ∀ p ∈ S, ∀ q ∈ S, sign p = sign q

namespace Assembly

private theorem even_impossible {v m A c : ℕ} {D : Finset (ZMod v)}
    (hD : IsCyclicDS v (m*(m+A)) (m*A) D) (hv : 0 < v) (hm : 1 < m) (hA : 0 < A)
    (he : Even m) (hd : m^2 ∣ v) (hrel : (m+A)^2 = 1 + m*A*c) : False := by
  have hsum : Odd (m+A) := (Nat.odd_pow_iff (by decide : 2 ≠ 0)).mp
    (by rw [hrel]; exact ((he.mul_right A).mul_right c).one_add)
  have hAo : Odd A := (Nat.odd_add'.mp hsum).mpr he
  have hfactor {x : ℕ} (hx : 0 < x) (ho : Odd x) :
      (m*x).factorization 2 = m.factorization 2 := by
    rw [Nat.factorization_mul (by omega) hx.ne', Finsupp.add_apply,
      Nat.factorization_eq_zero_of_not_dvd ho.not_two_dvd_nat, add_zero]
  have hmv : m ∣ v := (dvd_pow_self m (by decide : 2 ≠ 0)).trans hd
  exact turyn_parity_proof v _ _ m _ _ D hv (by ring)
    ((Nat.prime_two.dvd_iff_one_le_factorization (by omega : m ≠ 0)).mp he.two_dvd)
    (hfactor (by omega) hsum) rfl (hfactor hA hAo) rfl
    ((Nat.factorization_le_iff_dvd (by omega) hv.ne').mpr hmv 2) hD

private theorem menon_impossible {v m A c : ℕ} {D : Finset (ZMod v)}
    (hD : IsCyclicDS v (m*(m+A)) (m*A) D) (hm : 1 < m) (hA : 0 < A)
    (hvc : v = m^2*c) (hrel : ((m : ℤ)+A)^2 = 1+(m : ℤ)*A*c)
    (hend : A+1 = m) : False := by
  have hmpos : 0 < m := by omega
  have hcoef : (m : ℤ)*A*c = (m : ℤ)*A*4 := by
    have hmA : (m : ℤ) = A+1 := by omega
    rw [hmA] at hrel ⊢
    linear_combination -hrel
  have hcInt := mul_left_cancel₀ (show (m : ℤ)*A ≠ 0 by positivity) hcoef
  have hc : c = 4 := by exact_mod_cast hcInt
  have hv4 : v = 4*m^2 := by rw [hvc, hc]; ring
  have hksum : m*(m+A) + m = 2*m^2 := by rw [← hend]; ring
  have hlsum : m*A + m = m^2 := by rw [← hend]; ring
  have hk : m*(m+A) = 2*m^2-m := by omega
  have hl : m*A = m^2-m := by omega
  have hex : ∃ E : Finset (ZMod (4*m^2)), IsCyclicDS (4*m^2) (2*m^2-m) (m^2-m) E := by
    rw [← hv4, ← hk, ← hl]
    exact ⟨D, hD⟩
  obtain ⟨E, hE⟩ := hex
  have hH := menon_bridge_proof m (by omega) E hE
  have hsmall := (OAI.CirculantHadamard.exists_iff_order_one_or_four _ (by positivity)).mp hH
  have hlarge : 1 < m^2 := by nlinarith [Nat.mul_self_le_mul_self (show 2 ≤ m by omega)]
  omega

private theorem normalized_impossible (agree : SignAgreement) {v m A : ℕ} {D : Finset (ZMod v)}
    (hD : IsCyclicDS v (m*(m+A)) (m*A) D) (hv : 0 < v) (hm : 1 < m)
    (hA : 1 ≤ A) (hAm : A < m) (hd : m^2 ∣ v) : False := by
  classical
  letI : NeZero v := ⟨hv.ne'⟩
  have hmpos : 0 < m := by omega
  obtain ⟨c, hvc⟩ := hd
  have hd : m^2 ∣ v := ⟨c, hvc⟩
  have hrel : ((m : ℤ)+A)^2 = 1+(m : ℤ)*A*c := by
    apply mul_left_cancel₀ (show (m : ℤ)^2 ≠ 0 by positivity)
    have hcount := counting_identity hD
    rw [hvc] at hcount
    push_cast at hcount
    linear_combination hcount
  by_cases he : Even m
  · exact even_impossible hD hv hm hA he hd (by exact_mod_cast hrel)
  have ho : Odd m := Nat.not_even_iff_odd.mp he
  have eligibleM {p : ℕ} (hp : p ∈ m.primeFactors) :
      p.Prime ∧ Odd p ∧ p ∣ v ∧ 2*m.factorization p ≤ v.factorization p :=
    eligible (by omega) hv.ne' ho hd hp
  have compareSigns (S : Finset ℕ)
      (hS : S = m.primeFactors ∨ ∃ q : ℕ, ¬ q ∣ m ∧ S = insert q m.primeFactors)
      (helig : ∀ p ∈ S, p.Prime ∧ Odd p ∧ p ∣ v ∧ 2*m.factorization p ≤ v.factorization p) :
      ∀ p ∈ S, ∀ q ∈ S, localSign m A p = localSign m A q := by
    apply agree v _ _ m D hD hv hm (by ring) S _ hS helig
    intro p hp
    have data := helig p hp
    refine ⟨localSign_cases m A p, ?_⟩
    simpa only [Nat.cast_mul, Nat.cast_add] using
      (lift_localSign data.1 data.2.1 hvc hrel).2
  obtain ⟨p, hp⟩ := Nat.nonempty_primeFactors.mpr hm
  have hsame := compareSigns m.primeFactors (Or.inl rfl) (fun _ h => eligibleM h)
  have hres : (m : ℤ) ∣ (A : ℤ) - localSign m A p := by
    apply dvd_of_primeParts (by omega)
    intro r hr
    rw [← hsame r hr p hp]
    exact (lift_localSign (eligibleM hr).1 (eligibleM hr).2.1 hvc hrel).1
  have hends : A = 1 ∨ A+1 = m := by
    rcases localSign_cases m A p with hs | hs <;> rw [hs] at hres
    · left
      have := Int.eq_zero_of_dvd_of_nonneg_of_lt (by omega) (by omega) hres
      omega
    · right
      by_contra hne
      have := Int.eq_zero_of_dvd_of_nonneg_of_lt (by omega) (by omega) hres
      omega
  obtain hOne | hMenon := hends
  · subst A
    have hcoef : (m : ℤ)*c = (m : ℤ)*(m+2) := by
      push_cast at hrel
      linear_combination -hrel
    have hceqInt := mul_left_cancel₀ (show (m : ℤ) ≠ 0 by positivity) hcoef
    have hceq : c = m+2 := by exact_mod_cast hceqInt
    obtain ⟨q, hq, hqd⟩ := Nat.exists_prime_and_dvd (show m+2 ≠ 1 by omega)
    have hqo : Odd q := (ho.add_even (show Even (2 : ℕ) by decide)).of_dvd_nat hqd
    have hqm : ¬ q ∣ m := by
      intro h
      have hdq := Nat.dvd_sub hqd h
      have h2 : q ∣ 2 := by simpa using hdq
      apply odd_prime_not_dvd_two hq hqo
      exact_mod_cast h2
    have hqv : q ∣ v := by
      rw [hvc, hceq]
      exact hqd.mul_left _
    let S := insert q m.primeFactors
    have hext (r : ℕ) (hr : r ∈ S) :
        r.Prime ∧ Odd r ∧ r ∣ v ∧ 2*m.factorization r ≤ v.factorization r := by
      rcases Finset.mem_insert.mp hr with rfl | h
      · exact ⟨hq, hqo, hqv, by simp [Nat.factorization_eq_zero_of_not_dvd hqm]⟩
      · exact eligibleM h
    have hconf := compareSigns S (Or.inr ⟨q, hqm, rfl⟩) hext p (Finset.mem_insert_of_mem hp)
      q (Finset.mem_insert_self ..)
    have hpInt : (p : ℤ) ∣ (m : ℤ) := by exact_mod_cast Nat.dvd_of_mem_primeFactors hp
    have hqInt : ¬ (q : ℤ) ∣ (m : ℤ) := by exact_mod_cast hqm
    simp [localSign, hpInt, hqInt] at hconf
  · exact menon_impossible hD hm hA hvc hrel hMenon

end Assembly

/-- The nontrivial difference set or its complement has the normalized A parameter. -/
theorem not_dvd_proof (agree : SignAgreement) (v k lam : ℕ) (D : Finset (ZMod v))
    (hD : IsCyclicDS v k lam D) (hk1 : 1 < k) (hkv : k+1 < v) : ¬ (k-lam) ∣ v := by
  classical
  intro hd
  letI : NeZero v := ⟨by omega⟩
  have hn := one_lt_order hD hk1 hkv
  have hsub : ((k-lam : ℕ) : ℤ) = (k : ℤ)-lam := Nat.cast_sub (by omega)
  have hdI : (k : ℤ)-lam ∣ (v : ℤ) := by rw [← hsub]; exact_mod_cast hd
  have hc := counting_identity hD
  obtain ⟨m, u, A, Ap, hm, hmsq, _, _, hlam, _, hA, _, _, _, _, hk, _, hlp,
    hkp, hAp, _, hone⟩ := parameters_proof v k lam (by omega) (by omega)
      (by linear_combination -hc) (by omega) hdI
  lift m to ℕ using (by omega)
  lift A to ℕ using (by omega)
  lift Ap to ℕ using (by omega)
  have hsqI := hsub.trans hmsq
  have hsq : k - lam = m^2 := by exact_mod_cast hsqI
  have hdv : m^2 ∣ v := hsq ▸ hd
  by_cases hsmall : (A : ℤ) ≤ m-1
  · have hkN : k = m*(m+A) := by exact_mod_cast hk
    have hlamN : lam = m*A := by exact_mod_cast hlam
    rw [hkN, hlamN] at hD
    exact Assembly.normalized_impossible agree hD (by omega) (by omega) (by omega) (by omega) hdv
  · have hsmall' : (Ap : ℤ) ≤ m-1 := by by_contra h; exact hsmall ((hone.mpr (by omega)).2)
    have hD' := complement_proof v k lam D hD
    have hkI : ((v-k : ℕ) : ℤ) = (m : ℤ)*(m+Ap) := by rw [Nat.cast_sub (by omega)]; exact hkp
    have hp0 : 0 ≤ (m : ℤ)*Ap := by positivity
    have hbound : 2*k ≤ v+lam := by omega
    have hlI : ((v+lam-2*k : ℕ) : ℤ) = (m : ℤ)*Ap := by
      rw [Nat.cast_sub hbound]
      push_cast
      linarith only [hlp]
    have hkN : v-k = m*(m+Ap) := by exact_mod_cast hkI
    have hlN : v+lam-2*k = m*Ap := by exact_mod_cast hlI
    rw [hkN, hlN] at hD'
    exact Assembly.normalized_impossible agree hD' (by omega) (by omega) (by omega) (by omega) hdv

theorem not_mcfarland_proof (agree : SignAgreement) (m : ℕ) (hm : 2 ≤ m)
    (D : Finset (ZMod (m^2*(m+2)))) : ¬ IsCyclicDS (m^2*(m+2)) (m*(m+1)) m D := by
  intro hD
  have hk1 : 1 < m*(m+1) := by nlinarith [Nat.le_mul_self m]
  have hkv : m*(m+1)+1 < m^2*(m+2) := by
    nlinarith [Nat.le_mul_self m, Nat.le_mul_self (m*m), Nat.mul_le_mul_left (m*m) hm]
  apply not_dvd_proof agree _ _ _ D hD hk1 hkv
  have hsub : m*(m+1)-m = m^2 := by rw [mul_add, mul_one, Nat.add_sub_cancel, pow_two]
  rw [hsub]
  exact dvd_mul_right _ _

end Ryser
