# Cold check: no cyclic (v,k,λ) difference set with n = k−λ > 1 dividing v

Examiner: cold, Opus. 2026-12-06. Stage 1 was written before opening any lane-4 or coordinator file.
Read in Stage 1: OpenAI text §2 (Lemma 2.1, Prop 2.2 descent) and §3.1 (Lemma 3.1); I also saw
Lemma 3.3 (Kronecker, §3.2) on the same page. Turyn 1965 was not needed.

## Stage 1 verdict: NOT BROKEN; independent proof found (conditional on OpenAI (a), Lemma 2.1, Prop 2.2's descent step, Lemma 3.1)

**Data.** Gordon ds.json parsed as JSON (scratch script `<scratch>/coldndv/count.py`):
753920 cyclic keys `DS(v,k,λ,[v])` (All 142, Yes 30387, No 693291, Open 30100). With n>1, n | v:
**0** All/Yes, 536 No, 4 Open: (38115,1122,33), (45325,1260,35), (191691,3306,57) are McFarland
m = 33, 35, 57 (odd m); (108900,54285,27060) is Menon m = 165. All four are covered by the proof below.

**Parameter loopholes.** From k² = n + λv, writing v = nw, one gets n·λ | λ² + n² − n. At p | n with
α = ν_p(n), β = ν_p(λ): λ | n(n−1) forces β ≤ α; if 2β > α the left side ν_p is α+β > α = ν_p(RHS);
2β < α contradicts n | λ². So **n = m² is forced by n | v alone** (no Schützenberger/BRC needed), λ = mA with
gcd(A,m) = 1, and the condition is exactly mA | A²+m²−1 ⇔ (A | m²−1 and m | A²−1); v = m((m+A)²−1)/A,
k = m(m+A). Complementation is A ↔ (m²−1)/A, so WLOG 1 ≤ A ≤ m−1; A = 1 is McFarland (m²(m+2), m(m+1), m),
A = m−1 is Menon. λ = 0 forces A = 0, impossible; λ = 1 forces m = A = 1, n = 1. Interior A exist,
e.g. m = 8, A = 3: (320,88,24), the Davis–Jedwab parameters (abelian examples exist in other groups).
Brute force v ≤ 6000 over all (v,k) (scratch `brute.py`): 112 sets with n | v, every one square-n and of
the (m,A) form; no exceptions. No loophole found.

**My route.** (i) *m even, t = ν₂(m) ≥ 1.* A is odd, so m+A±1 are consecutive evens and
e := ν₂(v) = t + ν₂(m+A−1) + ν₂(m+A+1) ≥ t+3. Choose s = ±1 with m+A+s ≡ 2 mod 4; then
ν₂(k−sm) = e−1 and c' = (k−sm)/2^{e−1} is odd. With F the image of D in Z[C_{2^e}] and T its group sum,
E = 2F − c'T has odd coefficients and EE* = 2^{2(t+1)}u², u = m/2^t odd (the T-coefficient is
(4/2^e)(λv − 2γk + γ²) = 0 for γ = k−sm). This is exactly OpenAI (2.4) with t' = t+1 ≥ 2. Apply the
§2.2 halving step t times: 2^{e−t} odd coefficients with square-sum 4u² ≡ 4 mod 8, but e−t ≥ 3 makes it
0 mod 8. Contradiction. This covers every even m, Menon included, without (a).
(ii) *m odd, sign at an odd p | v with p^{2a} | p^e, a = ν_p(m) ≥ 0.* If a ≥ 1, n | v forces exactly one
s_p = ±1 with p^e | k − s_p m, and then A ≡ s_p mod p^a. Centered E = F − ((k−s_p m)/p^e)T ∈ Z[C_{p^e}]
has EE* = m², E(1) = s_p m; project to C_{p^{2a}} and Lemma 3.1 (A = Z_(p)) gives x_p/(s_p m) ≡ 1.
For S ≠ ∅ not containing p, Lemma 3.1 with ψ = χ_S on the p′-part (ψ(G) = 0, so FF* = m²) gives
x_{S∪p}/x_S ≡ 1. For odd q | v with q ∤ m, every x_S is a q-unit and x_{S∪q} ≡ x_S mod (ρ_q−1); the
empty edge gives residue k/m = m+A, which is ≡ s_q := −1 when q | m+A+1 (q | m+A−1 gives +1).
Δ = ∏_S x_S^{(−1)^{|S|}} with x_∅ := m over a set I of odd primes: unit at every prime (pairing in
each direction), |σΔ| = 1 under every embedding, so Δ = ε·ζ with ζ of odd order (Kronecker, Lemma 3.3).
At 𝔭 | p the residue is s_p; by Lemma 3.3(ii) ε s_p ζ^{(p′)} = 1, so ζ^{(p′)} = 1 and s_p = ε.
Hence all defined odd signs equal ε; a contradiction needs two odd primes with opposite signs.
Odd m, 1 < A < m−1: m is not a prime power (else A ≡ ±1 mod m), so CRT gives two primes of m with
opposite signs. A = 1: s_p = +1 for p | m, and m+2 ≥ 5 odd, coprime to m, has an odd prime q with
s_q = −1. A = m−1: excluded by (a). **Conclusion: the theorem holds**, given (a), Lemma 2.1/Prop 2.2's
step, and Lemma 3.1. Turyn's self-conjugacy is not needed in my route; the dyadic case is OpenAI §2.2.

*Correction to my Stage-1 route, found while auditing §1 in Stage 2 (Stage-1 text above left unchanged):*
I wrote Δ over "a set I" of two primes. Δ is integral at a prime ℓ | m only if ℓ ∈ I (else the x_T
need not share ℓ-valuations). I must be **all** primes of m, plus q in the McFarland case. With that
choice every step above goes through; the lane makes exactly this choice.

## Stage 2 audit of lane 4 (§§1–3, §6 T8) and coordinator REVIEW-lane4.md

### §1 sign theorem: VERIFIED (in the form used: S ⊇ all primes of m)
- **Sign existence.** For odd r with f_r = 2a ≤ e_r: ν_r(k−m)+ν_r(k+m) = ν_r(λ)+e_r and the two differ by
  2m. Cases ν_r(λ) < a, > a (but < 2a), ≥ 2a each force e_r < 2a; so ν_r(λ) = a, one of k±m has
  valuation a and the other e_r. For r ∤ m only one of k±m is divisible by r. So s_r exists and is unique. (§4
  holds this proof; I re-derived it instead of reading §4.)
- **Nonempty edges.** ψ = ∏_{q∈T} χ_q on the r′-part has conductor ∏T, prime to r (2 ∈ T is harmless
  for odd r). A = Z[ζ_L] localized at a prime over r meets Lemma 2.1. ψ(G) = 0 because ψ is nontrivial on
  the r′-part, so F·F* = m². F* has coefficients in Z[ζ_L] ⊂ A, so the fact that conjugation can move primes does not matter.
  Rescaling: F·(r^{e−f}F*) = r^{e}·(m²/r^{f}), with a unit cofactor and scalar exponent equal to the group
  exponent, so Remark 3.2 does not apply. Lemma 3.1 gives residue 1 in A[ρ]. A[ρ] is local and totally ramified
  over A, so its maximal ideal lies under each prime of K = Q(ζ_{∏S}) above 𝔓, and the residue
  passes to K. Projection to C_{r^f} (my variant) is equivalent.
- **Empty-edge centering.** u = (k − s_r m)/r^{e} ∈ Z. The J-coefficient of (B−uJ)(B−uJ)* is
  (λv − 2kγ + γ²)/r^e with γ = k − s_r m, and this equals ((k−γ)² − m²)/r^e = 0, using k² = m² + λv. The
  augmentation is s_r m. Lemma 3.1 with A = Z_(r) gives x_{r}/(s_r m) ≡ 1. Checked.
- **Dyadic edge.** x_{2} = ±m ∈ Z, ratio ±1 ≡ 1 in characteristic 2. Nonempty edges at 2: Lemma 3.1 at
  p = 2 (Lemma 2.1 holds for every prime; f_2 ≤ e_2). 2 ∈ S removes the outside-prime clause for even m.
- **Integrality.** At primes over r ∈ S, pairing in direction r writes Δ as a product of edge units.
  At ℓ ∉ S we have ℓ ∤ m (because S ⊇ primes of m), so x_T·x̄_T = m² makes each x_T an ℓ-unit. Hence
  Δ ∈ Z[ζ_N]^×. The outside-prime clause (a power of ℓ ≡ −1 puts conjugation in the decomposition group)
  is correct but unused here.
- **Kronecker.** σ(x_T) = χ_T^t(D) is still nonprincipal with modulus m, σ(m) = m, and the exponents sum to 0.
  So |σΔ| = 1 under every embedding, and Lemma 3.3(i) applies.
- **Δ² = 1.** A root of unity with residue 1 at a prime over r has r-power order (Lemma 3.3(ii)). Δ²
  has residue s_r² = 1 at two distinct odd primes, so its order is 1. Then Δ = ±1 and Δ ≡ s_r at each odd
  r, which forces Δ = s_r. **Confirmed: the agreement statement has content only with ≥ 2 odd primes with
  defined signs.** With one odd prime, and 2 ∈ S, one still gets Δ = s_r, but nothing to contradict.

### §2 McFarland (m²(m+2), m(m+1), m): VERIFIED
- Odd p^a ∥ m: p ∤ m+2, so e_p = 2a = ν_p(k−m) = ν_p(m²) and s_p = +1, for every a ≥ 1.
- Odd q^b ∥ m+2: q ∤ m, so e_q = b = ν_q(m(m+2)) = ν_q(k+m) and s_q = −1. f_q = 0 ≤ e_q.
- For r = 2 | m, e_2 = 2t + ν₂(m+2) ≥ 2t+1, so 2 is eligible.
- Odd m > 1: m and m+2 ≥ 5 both have odd primes, giving opposite signs, so the case closes.
- Even m: T8 (below), with t = ν₂(m), λ = m, k = m(m+1), m+1 odd, e = 2t + ν₂(m+2) ≥ t.
- The miss set {2^a} ∪ {2^b − 2} and the count x+1−⌊log₂x⌋−⌊log₂(x+2)⌋ check out. These are side claims.

### §3 reduction: VERIFIED
- **n square.** Every p | n divides k² = n(1+cλ), so p | k and p | λ = k−n. So (n, 1+cλ) = 1 and
  ν_p(n) = 2ν_p(k). My route reaches the same result differently (Stage 1).
- **λ = mA, (A, m) = 1.** For p | m, ν_p(λ) ≥ min(ν_p(k), 2ν_p(m)) = ν_p(m), and ν_p(m+A) = ν_p(k) − ν_p(m) = 0.
- **A | m²−1 and the formula for v.** v = 1 + k(k−1)/λ = m((m+A)²−1)/A (algebra checked). v is an integer
  and (A, m) = 1, so A | (m+A)²−1, hence A | m²−1.
- **m² | v ⇔ m | A²−1.** v/m = ((m+A)²−1)/A, and m | (m+A)²−1 ⇔ m | A²−1. **On the scope question:**
  n | v already forces n = m², so n | v is literally m² | v, and m | A²−1 is necessary for every n | v. There
  is no gap here.
- **Complementation.** λ' = v − k − m² = m(m²−1)/A, so A' = (m²−1)/A. AA' = m²−1 lies in ((m−1)², m²), so
  min(A, A') ≤ m−1.
- **Odd m, signs.** p^a | (A−1)(A+1) with p odd gives exactly one s with A ≡ s mod p^a. Then m+A+s ≡ 2s is a
  unit, so ν_p(k+sm) = a. Since (k−m)(k+m) = λv and ν_p(λ) = a, ν_p(k−sm) = e_p exactly.
- **CRT.** If all s_p are equal, A ≡ s mod m, so A ∈ {1, m−1}. Otherwise S = primes of m contains opposite
  signs. Every prime of m is eligible because n | v.
- **Endpoints.** A = 1 is §2. For A = m−1, h = 1 − 2·1_D has periodic autocorrelation v − 4n = 0, so h is a
  circulant Hadamard matrix of order 4m² > 4, excluded by OpenAI Thm 1.1 (needed only for odd m, since T8
  also covers even-m Menon).
- **Even m.** A is odd, so ν₂(k) = ν₂(m(m+A)) = t, ν₂(λ) = ν₂(mA) = t, and e ≥ 2t ≥ t. T8 applies.

### §6 T8 (dyadic): VERIFIED (self-contained proof; Turyn attribution not re-read)
- **Valuation step.** There is one prime over 2 in Q(ζ_{2^j}), fixed by conjugation, so χ(D) has valuation t.
  Lemma 2.1's coefficient statement then gives sibling differences B_j(i) − B_j(i+2^{j−1}) ≡ 0 mod 2^t.
- **Descent.** If the siblings are 2^a x, 2^a y with a < t, then x ≡ y mod 2^{t−a}, so x+y is even. Levels
  e, …, e−t+1 are all ≥ 1 because e ≥ t, so after t descents B_s = 2^t z with s = e−t ≥ 0.
- **Parity contradiction.** Σz = k/2^t is odd. The identity coefficient gives Σz² = (m/2^t)² +
  (λ/2^t)(v/2^e), a sum of two odd terms, which is even. But Σz² ≡ Σz (mod 2). Contradiction.
- **Hypotheses.** The header lists only ν₂(k) = ν₂(m) = t; ν₂(λ) = t follows, since λ = k − m² and 2t > t. So
  the omission is harmless. The hypotheses hold for every even m in §3 (shown above).
- Turyn pp. 334–336 not re-read: the citation is unchecked; the proof does not need it. My Stage-1
  route (odd-coefficient centering + OpenAI §2.2 halving + mod 8) independently proves the even case.

### Small cases (brute force v ≤ 6000, plus formula enumeration)
| m | A (1 ≤ A ≤ m−1) | (v,k,λ) | handled by |
| --- | --- | --- | --- |
| 2 | 1 (=m−1) | (16,6,2) | T8 (t=1, e=4); also (a) |
| 3 | 1; 2 | (45,12,3); (36,15,6) | signs: 3+, 5−; Menon → (a) (single sign −, no contradiction) |
| 4 | 1; 3 | (96,20,4); (64,28,12) | T8 (t=2, e=5); T8 (t=2, e=6) |
| 5 | 1; 4 | (175,30,5); (100,45,20) | signs: 5+, 7−; Menon → (a) |
| 6 | 1; 5 | (288,42,6); (144,66,30) | T8 (t=1, e=5); T8 (t=1, e=4). The sign test misses 288 (m+2=8), so T8 is needed |

The complements (A' = 3, 8, 15, 24, 35, 7) are the same sets up to complementation. The first interior A
is at m = 8 (A = 3, (320,88,24), T8). The first odd interior A is m = 15, A = 4, (1350,285,60), with signs 3+, 5−.

Coordinator notes agree with all of the above ("Δ² = 1 ⇒ odd signs agree" needs two odd primes).

## Verdicts
- **Theorem (no cyclic DS with 1 < n | v): VERIFIED.** Independent Stage-1 proof plus a full step-by-step
  audit; no counterexample in Gordon's data (0 All/Yes).
- **§1: VERIFIED. §2: VERIFIED. §3: VERIFIED. T8: VERIFIED.**
- **Depends on:** OpenAI Thm 1.1 (odd-m Menon endpoint only), Lemma 2.1 (coefficient statement), Lemma
  3.1, Lemma 3.3 (Kronecker; residue-1 roots have p-power order; classical). Turyn: attribution only.
- **Not checked:** Turyn citation; priority; §4–§5, U_j classification, census tables, T6/Leung–Schmidt
  code. Process note: lane 4 is Codex, but the coordinator and this examiner are both Claude.
