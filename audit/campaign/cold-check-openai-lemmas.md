# Lane 1 cold check: Claims A, B, C (OpenAI circulant Hadamard, Lemma 2.1 / 3.1 / Remark 3.2)

Scripts: checkA.py (exact Fraction arithmetic, run with ~/.venvs/claude/bin/python), searchC.py (random lift search, found nothing; not used as evidence).

## Claim A: VERIFIED (algebra + exact numerics)
Algebra. DD* = n + lambda*v*C_v in Z[C_v]. The projection sends C_v to (v/p^e) C, so D'D'* = n + (lambda v/p^e) C. For F = D' - cC: D'C = kC and C^2 = p^e C, so
FF* = D'D'* - 2ck C + c^2 p^e C = n + [lambda v/p^e - 2ck + c^2 p^e] C.
Use lambda v = k^2 - n (from lambda(v-1) = k(k-1)). With c p^e = k +- m and n = m^2, the bracket is (1/p^e)[k^2 - m^2 - 2k(k+-m) + (k+-m)^2] = 0. Both signs work. c may be non-integral; the identity holds in Q[C_{p^e}].
Numerics (checkA.py, exact):
- Singer (13,4,1) and Paley (11,5,2), p^e = v: D'D'* = n + (lambda v/p^e) C holds. n = 3 is a non-square, so only the first identity applies there. Checked k^2 - n = lambda v.
- Menon (16,6,2) in Z4xZ4, found by brute force: {(0,0),(0,1),(0,2),(1,0),(2,1),(3,2)}. Projected to Z4 it is (3,1,1,1), and D'D'* = (12,8,8,8) = n + 8C as predicted. With c = 2 (+) or c = 1 (-), FF* = 4 exactly.
- (15,7,3), n = 4, projected to Z3 and Z5, with c in {3, 5/3} and {9/5, 1}: FF* = 4 exactly in all four cases.
Note: the identity needs no gcd or p-valuation hypothesis. F lies in Z[C] only when c is an integer.

## Claim B: VERIFIED, with two hypotheses made explicit
Hypotheses of Lemma 3.1 (source lines 371-376): A as in Lemma 2.1; e >= 1; F, K in A[C_{p^e}]; FK = p^e b with b in A^x.
- Ring. Take A = Z_(p), the localization of Z at the prime p. This is Lemma 2.1 with L = 1 (the case the source allows), A0 = Z and the maximal ideal (p). Z[1/N] is NOT valid: it is not local, so Lemma 2.1 (which needs a localization at a maximal ideal) does not apply. Z[eta]_m also works if more roots of unity are wanted.
- b = n/p^e is a unit of Z_(p) iff v_p(n) = e. This forces e = 2 v_p(m), so e is even.
- F in A[C_{p^e}] needs c in Z_(p), i.e. v_p(k +- m) >= e. This is an extra hypothesis. It is not implied by p^e || v and v_p(n) = e. The task states it ("c p-integral"); it must stay in any theorem.
- K = F* is in A[C_{p^e}] and FF* = n = p^e b by Claim A.
- Then F(1) = k - c p^e = -+m. F(rho) = D'(rho), because C(rho) = 0. So the lemma's conclusion says: chi(D)/(-+m) is a unit with residue 1 at rho - 1.
Menon check, p = 2, e = 2, A = Z_(2), rho = -1: F(1) = -2 (c = 2) or +2 (c = 1), F(-1) = D'(-1) = 3 - 1 + 1 - 1 = 2. The ratios are -1 and +1, both = 1 mod 2 in Z_(2). Consistent.
The lemma's proof was re-read for the case b != 1. The scalar b is a unit, so cancelling p in A[C_{p^{e-1}}] is valid (the group ring is A-free). The ratios are unchanged because evaluating at 1 and at rho factors through q and the common factor 1/p cancels. No gap found.

## Claim C: VERIFIED for 1 <= f <= e, but the argument as proposed has a GAP; a corrected argument closes it
Statement: FK = p^f b, b a unit, F,K in A[C_{p^e}], 1 <= f <= e. Conclusion: F(rho)/F(1) and K(rho)/K(1) are units with residue 1.

Gap in the proposal ("descend f times"). At a descent step with group C_{p^j} and remaining scalar valuation f', the lemma needs one of F(xi), K(xi) in pA[xi], i.e. valuation >= 1. These valuations lie in (1/phi(p^j))Z and sum to f'.
- If f' >= 2, then max >= f'/2 >= 1, so the step works.
- If f' = 1 and j >= 2, the pair can be (1/2, 1/2) or any (s, 1-s) with 0 < s < 1, as far as the valuation constraint alone shows. Then neither factor is in pA[xi] and the step is not justified. This is exactly the last of the f descents when f < e, since the group still has exponent e-f+1 >= 2 there. When f = e the last step has j = 1, where the lemma evaluates at 1 instead of at xi. So the proposal's last step is not covered by the lemma's proof.

Corrected argument (complete).
1. Descend f-1 times. Each step has f' >= 2, so one factor has valuation >= 1 at xi. By Lemma 2.1 (2.3) its coefficients lie in pA, and q(Phi_{p^j}) = p gives q(F) in pA[C_{p^{j-1}}]. Set F' = q(F)/p and K' = q(K). Then F'K' = p^{f'-1} b, and the ratios at 1 and rho are unchanged. This is the source's own step.
2. After f-1 steps we have FK = p b in A[C_{p^{e-f+1}}]. Evaluate at 1: v(F(1)) + v(K(1)) = 1 with both integers, since A is a DVR with uniformizer p. So one of them, say F(1), is a unit.
3. F(rho) = F(1) mod (rho-1), because X -> rho and X -> 1 differ by multiples of rho - 1. So F(rho)/F(1) is a unit with residue 1.
4. F(rho)K(rho) = pb = F(1)K(1) in A[rho], so K(rho)/K(1) = F(1)/F(rho), which is also a unit with residue 1.
This is exactly the lemma's e = 1 base case. The argument uses f <= e only to ensure the group exponent j = e - f' + ... stays >= 1 throughout. For f > e the descent runs out of group at f' >= 2, consistent with Remark 3.2.
Even simpler: for f = 1 and any e, steps 2-4 apply directly (no descent).

Counterexample search for f < e. None exists, by the proof above.
Structural probe: F = p^j - 2J_H, with J_H the sum over the subgroup H of order p^j. Then F F* = p^{2j}, so f = 2j. The ratio at rho flips sign only if rho is nontrivial on H, which forces H = whole group, so j = e and f = 2e > e. This reproduces Remark 3.2 and shows the failure needs f > e. For f < e the family gives ratio 1: e.g. p = 3, C_27, H = <X^9>, F = 3 - 2J_H, F(1) = F(rho) = -3, ratio 1.
Random lift search (searchC.py, p=3, e=3, f=2, 60 trials) found no valid pair; this is weak evidence only (valid pairs are rare) and the verdict rests on the proof, not the search.

## Verdicts
- A: VERIFIED.
- B: VERIFIED with A = Z_(p) (not Z[1/N]); needs v_p(n) = e (so e even) and v_p(k +- m) >= e as stated hypotheses.
- C: VERIFIED for 1 <= f <= e by the corrected argument (descend f-1 times, then use F(1)K(1) = p b at the top). The "descend f times" version has a GAP at the last step when f < e (valuations fractional, possibly both < 1). Remark 3.2's failure is genuinely about f > e; no analogue for f < e.
Not checked: the rest of the source paper (Sections 4+), and a machine-checked proof; this is a hand audit plus exact arithmetic.
