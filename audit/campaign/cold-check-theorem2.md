# Cold check: local-sign agreement claim (s_p = s_q)

Examiner: Claude (cold), 2026-12-06. Stage 1 was written before opening lane-3 or coordinator files.
Scratch scripts (not part of the record): <scratch>/stage1.py, stage1b.py.

## Stage 1 verdict (isolated attack): NOT BROKEN

Parameter-level consistency.
- Case (ii), r ∤ m: k² − λv = n = m² gives (k−m)(k+m) = λv. Since r is odd and r ∤ m, r divides at most
  one of k±m (their difference is 2m), and r | v forces it to divide one. So the residue rule always yields
  exactly one sign, and that sign also satisfies r^{e_r} | k − s_r m (all of v_r(λv) ≥ e_r sits in one factor).
  The mod-r and mod-r^{e_r} definitions agree; the script asserts this on every tested pair.
- Case (i), r | m: r | n and r | v give r | k and r | λ. Both signs would need r^{e_r} | 2m, impossible
  when 2v_r(m) ≤ e_r; "no sign" is possible and is excluded by hypothesis. No inconsistency found.

Independent proof sketch (mine, from Lemmas 2.1/3.1 only). Let χ_p, χ_q be characters of order p, q and put
a = D(χ_q), b = D(χ_p), c = D(χ_pχ_q), z = mc/(ab) ∈ Q(ζ_pq). Each of a, b, c has every conjugate of
absolute value m.
- Primes above p: push D forward by χ_q on the prime-to-p part, giving F ∈ A[C_{p^e}], A = Z[ζ_q] localized
  at a prime above p (p ∤ q, so Lemma 2.1 applies), with FF* = m². Push x = D − ((k−s_p m)/v)G forward by the
  trivial character, giving F_0 ∈ Z_(p)[C_{p^e}] (p-integral exactly because p^e | k − s_p m), F_0F_0* = m²,
  F_0(1) = s_p m. Lemma 3.1 needs scalar exponent = group exponent; with f = v_p(m²) < e, first project
  C_{p^e} → C_{p^f} (a scalar stays a scalar), and evaluations at 1 and ρ_p factor through it. If f = 0 the
  residue-1 claim is immediate (F(ρ) ≡ F(1) mod ρ−1, F(1) a unit). Result: c/a and b/(s_p m) are units with
  residue 1, so z is a unit with z ≡ s_p above p. Symmetrically z ≡ s_q above q.
- Primes above ℓ | m, ℓ ∉ {p,q}: self-conjugacy mod pq makes conjugation fix every prime above ℓ in Q(ζ_pq),
  so v_P(a) = v_P(b) = v_P(c) = v_P(m) and v_P(z) = 0. Other primes: a, b, c are units.
- Kronecker: z is an algebraic integer with all conjugates of modulus 1, so a root of unity in Q(ζ_pq).
  s_p z has residue 1 above p, so its order is a power of p; s_q z likewise a power of q. If s_p ≠ s_q then
  s_q z = −(s_p z) has even order, contradiction. So s_p = s_q (and z = s_p).
This sketch never uses "p | m or q | m"; the hypothesis looks removable (see observation below).

Tests against known cyclic difference sets (parameter level; signs and self-conjugacy depend only on v,k,λ,m).
- Every Singer set with square n = 4^j (and generally Singer, GMW, twin-prime, (133,33,8)) has
  gcd(v, m) = 1, so the CLAIM's hypothesis "p | m or q | m" never holds there. Menon (36,15,6) has only one
  odd prime. So no known cyclic DS tests the CLAIM as stated; the tests below test the stronger,
  hypothesis-free form.
- Named cases: (585,73,9) signs {3:−,5:+,13:+}, 2 self-conjugate only mod 65, where s_5 = s_13.
  (1023,511,255) {3:+,11:+,31:−}, self-conjugate only mod 33, where s_3 = s_11.
  (1365,341,85) {3:−,5:+,7:−,13:+}, self-conjugate only mod 65, where s_5 = s_13.
  (133,33,8) {7:+,19:−}: 5 has odd order 9 mod 19, not self-conjugate, so no prediction is made.
- Sweep: Singer q ≤ 39 (d = 3,5,7, v ≤ 10^7), twin primes q < 400, (133,33,8), plus complements:
  50 pairs meet every hypothesis except "one divides m"; 0 violations. 0 pairs meet the full CLAIM.
Observation: every pair with opposite signs in this sweep fails self-conjugacy, consistent with the claim
and its stronger form. The CLAIM has no non-vacuous known-DS control; its only checks are by proof.

## Stage 2 audit

Files read: lane-3-multi-prime/REPORT.md §1, §3; coordinator/REVIEW-lane3.md "Extension";
coordinator/sign_criterion.py. The lane-3 proof matches my Stage-1 sketch step for step. The one difference
is how it reaches scalar exponent = group exponent: it rescales instead of projecting.

### 1. Lane-3 base theorem (both p, q | m): VERIFIED
- Untwisted edge. D_pD_p* = m²[0] + (λv/t)J on C_t, t = p^{e_p} (projection of n + λG). Expanding
  (D_p − uJ)(D_p − uJ)* gives m² + (λv/t − 2ku + tu²)J, which equals the displayed ((k−tu)² − m²)/t form
  via k² − m² = λv. It vanishes since k − tu = s_p m. Integrality of u is exactly the definition of s_p.
  F(1) = s_p m; F(ρ_p) = a because χ_p factors through C_v → C_{p^e} and J(ρ_p) = 0. A = Z_(p) (L = 1).
- Twisted edge. φ = (χ_q on the q-part, trivial elsewhere, identity on the p-part) is a ring map
  Z[C_v] → Z[ζ_q][C_{p^e}] that commutes with * (χ_q(g⁻¹) = conj χ_q(g)) and kills G. So GG* = m².
  A = Z[ζ_q] localized above p. Lemma 2.1 needs p ∤ L = q: true. G* has coefficients in A.
- Rescaling. Lemma 3.1 is stated only for scalar exponent = group exponent. The lane applies it to
  F and K' = p^{e−f}F*: FK' = p^e·(m²/p^f), and m²/p^f is a unit of A (the other primes of m are invertible
  at p). This is a legitimate instance; it avoids Remark 3.2's failure, which needs f > e. It also works
  for f = 0. The residue-1 unit of A[ρ_p] stays a residue-1 unit at every prime of Z[ζ_pq] above p:
  the extension is totally ramified at p, and A[ρ_p] is local with maximal ideal (ρ_p − 1).
- So z = (c/b)/(a/m) ≡ s_p above p. Since a/(s_p m) ≡ 1, a/m ≡ s_p. Symmetric at q.
- Other primes ℓ | m. ℓ ∤ pq and ℓ^j ≡ −1 mod pq put conjugation in the decomposition group, so
  conjugation fixes each prime P above ℓ in Q(ζ_pq), hence also in Q(ζ_p) and Q(ζ_q). Then
  v_P(x) = v_P(m) for x = a, b, c, and v_P(z) = v_P(m)·(1 + 1 − 1 − 1) = 0. Primes not over pqm: units.
- Kronecker. z is integral everywhere, so it lies in Z[ζ_pq]. Every embedding sends a, b, c to values of
  nontrivial characters, of modulus m. Lemma 3.3(i) applies.
- z² = 1. z² ≡ 1 above p and above q, so its order is a power of p and a power of q, hence 1. Then z = ±1,
  and +1 ≢ −1 at odd residue characteristic, so s_p = z = s_q. The lane's proof that a residue-1 root of unity
  has p-power order (via 1 + ξ + … + ξ^{d−1} = 0) is correct.
- Arithmetic for (38115,5016,660) re-checked by script: s_3 = +1 (9 | 4950), s_11 = −1 (121 | 5082),
  v_3(66²) = 2 = e_3, v_11(66²) = 2 = e_11, 2^5 ≡ −1 mod 33. The exclusion stands.

### 2. Coordinator extension (q ∤ m): VERIFIED
Coordinator labels: a = D(χ_q), b = D(χ_p), c = D(χ_pχ_q); work at a prime Q above q.
- a ≡ D(1) = k mod (ρ_q − 1): D has integer coefficients and χ_q(g) ≡ 1. Correct.
- c − b = Σ_{d∈D} χ_p(d)(χ_q(d) − 1) ∈ (ρ_q − 1). b·b̄ = m² with q ∤ m, so b is a Q-unit and c/b ≡ 1. Correct.
- Integrality at Q: a, b, c all have norm-square m², a Q-unit, so z is a Q-unit. No Lemma 3.1 needed at q.
- z ≡ m/k: k ≡ s_q m (mod q) with m a unit, so k is a Q-unit and z ≡ s_q at Q. q ∈ (ρ_q − 1), so a mod-q
  congruence is enough.
- Primes above p use the lane-3 argument unchanged. Other primes of I (and of m) are covered by the
  self-conjugacy hypothesis. Kronecker and z² = 1 go through as in §1.
- Where q ∤ m is used: (a) the residue rule is well defined (r ∤ 2m); (b) a, b, c are units at q. Nowhere
  else. Cross-check: the lane's own route also works. q^{e_q} | k − s_q m holds automatically (Stage 1),
  so the centering is integral, and the rescaled Lemma 3.1 with f = 0 gives the same residue.
- Scope remark. Neither the proof nor the extension uses "p | m or q | m". With p, q ∤ m the same argument
  gives s_p = s_q. There every ℓ | m is self-conjugate mod pq, so a, b, c are ±m times roots of unity by
  the classical self-conjugacy argument, and the sign comparison follows from first-order congruences
  without Lemma 3.1. The coordinator's label "classical" is therefore apt for the method. It says nothing
  about whether the result is published (not checked here).

### 3. sign_criterion.py fidelity: VERIFIED, one deliberate deviation
- signs(): case r | m returns None when v_r(m²) > e_r, else the set of s with r^{e_r} | k − s m. Case r ∤ m
  uses the residue mod r. excluded() requires |set| = 1 for both primes. This matches (i) and (ii) exactly.
- selfconj(l, w): iterates l^j mod w, returning True at w − 1 and False at 1. That is correct because
  gcd(l, w) = 1 is guaranteed (l prime, l ∉ {p,q}). The script applies it to every prime of m outside
  {p,q}, including 2. Probes: 2 is self-conjugate mod 33 and 65, not mod 93 or 21; 59 is self-conjugate
  mod 21; 5 is not self-conjugate mod 133.
- Odd primes only (r > 2); m ≥ 2; cyclic rows only (g == v).
- Deviation: the script does NOT require "p | m or q | m". It also excludes on pairs with neither, and
  tags them "classical". So it implements the hypothesis-free form, a superset of the CLAIM. By §2 that
  form is proved, so the 35 "classical" exclusions rest on a valid argument. Only the "new" ones are
  instances of the CLAIM as stated.
- Unchecked inputs: the script does not verify k(k−1) = λ(v−1) or 1 < k < v−1. It relies on the dataset.
- Independent re-implementation (my stage1.py) vs excluded() on all 555 admissible (v,k,λ) with square n,
  v ≤ 4000, k ≤ v/2: 0 disagreements (19 "new"-kind exclusions). Named rows: (38115,5016,660) →
  (3,11,new); (31977,2856,255) → (3,11,new); (13923,6961,3480) and (46284,8959,1734) → (3,7,classical);
  the two lane-3 control rows, (133,33,8), the three Singer rows, (36,15,6) and (35,17,8) → not excluded.
  The 93 MB dataset was not run.

## Verdicts
- Lane-3 base theorem: VERIFIED (every step re-derived; the rescaling instance of Lemma 3.1 is valid).
- Extension to q ∤ m: VERIFIED. The hypothesis "at least one of p, q divides m" is also unnecessary.
- Script fidelity: VERIFIED on the CLAIM's domain. It deliberately applies the proved hypothesis-free
  superset; the "classical" exclusions are not CLAIM instances.
- Caveats. (1) Lemma 3.1 / Lemma 2.1 were taken as cited dependencies; I read their proofs once and found
  nothing wrong, but did not audit them as a separate item. (2) No known cyclic DS satisfies the CLAIM's own
  hypothesis (all known applicable controls have gcd(v,m) = 1), so the "new" case has no empirical control;
  it rests on proof alone. (3) Priority/novelty not examined.
