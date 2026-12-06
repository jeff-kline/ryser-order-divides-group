# Prior-art report: cyclic McFarland d=1 parameters, non-prime-power m (2026-12-06)

Candidate: m>1, odd p | m, odd q | m+2, every other prime of m self-conjugate mod pq => no cyclic (m^2(m+2), m(m+1), m) DS.
Scope note: I verified only what is listed below. Web-search summaries came from a small model and were not independently checked unless marked "opened".

## Sources
- Searched 2026-12-06: WebSearch "McFarland difference set parameters q^2(q+2) ... non-prime-power nonexistence conjecture" (hits: Pott/Schmidt survey, Arasu-Burkett-Linger abstract, Ma-Schmidt, Jedwab et al; no non-prime-power statement).
- Searched: WebSearch "Arasu Burkett Linger nonexistence of McFarland ... all but finitely many" (abstract only, corescholar.libraries.wright.edu/math/556; full text NOT read).
- Searched: WebSearch "Lander Symmetric Designs Theorem 4.20 ..." (statement of Thm 4.20 NOT found).
- Searched: arXiv export API, all:McFarland AND all:"difference set" (5 hits, none on cyclic non-prime-power; the Schmidt "4p^2" hit carries an implausible id 2610.37417 and was summarized by a fetch model: treat as UNVERIFIED, and it is about Hadamard order 4p^2, not this family).
- Searched: arXiv export API, all:Ryser AND all:cyclic AND all:"difference set": returned 0 results (query/endpoint may be faulty; NOT a "no hits" result).
- Searched: hexagonmath.org/search?q=McFarland (only an unrelated vertex-minor paper); q=difference+set (4 items; hexagon:2611.00102v1 "Hadamard difference sets in groups with a cyclic odd quotient", D. Niedbala Giraudin, 2026-11-05, mentions Lander/Menon/circulant Hadamard; abstract only via fetch, NOT read in full).
- Opened (text read via pdftotext): Pott/Schmidt-style survey https://personal.ntu.edu.sg/bernhard/Publications/pub/update1.pdf (Sec. 2.3, 3, 4.1); Ma-Schmidt JCTA 70 (1995) 313-322 (https://personal.ntu.edu.sg/bernhard/Publications/pub/McFarland.pdf, abstract/intro only).
- Opened: github.com/dmgordo/difference-sets README (does not define the status labels). Parsed locally: <scratch>/dsdata/ds.json.
- NOT PERFORMED: aiXiv search; Google Scholar; GitHub code search; Hexagon searches for "Turyn", "self-conjugate", "Ryser"; reading the full Arasu-Burkett-Linger, Arasu-Davis-Jedwab-Ma-McFarland (exponent bounds), Arasu-Ma, Leung-Ma-Schmidt, Schmidt field descent texts; Gordon's ds_code.py / paper, which would define "Turyn", "Lander Thm 4.20", "BJL VI.14.19".

## Q1. McFarland parameters with non-prime-power q: NOT FOUND in stated scope
- In every source opened, a "McFarland difference set" has q = p^f a prime power by definition (survey Sec. 2.3: v = q^{d+1}[1+(q^{d+1}-1)/(q-1)], k = q^d(q^{d+1}-1)/(q-1), lambda = q^d(q^d-1)/(q-1)). d=1 gives (q^2(q+2), q(q+1), q). Ma-Schmidt 1995 abstract uses the same definition ("q = p^f, p a prime").
- No source I read states a "McFarland conjecture" about non-prime-power q. The survey's "McFarland's conjecture" (Sec. 4.1) is different: up to one exception (4000,775,150), abelian DS with multiplier -1 are Hadamard (survey notes Cao claimed a proof; status in 2026 not checked).
- Theorems found (all with q prime power): Ma-Schmidt Thm (survey Thm 2.9): abelian G, p self-conjugate mod exp(G): p odd => Sylow p-subgroup elementary abelian; p=2, f>=2 => exp(P) <= 4. Survey Thm 2.10 (Ma-Schmidt 1997): f=1 => D is one of McFarland's constructions. Arasu-Ma (in preparation at survey time): (891,90,9) abelian DS forces exp(G)=33. Arasu-Burkett-Linger (abstract): all but finitely many McFarland-family sets excluded (family with prime power q; exact exceptions not read). Arasu-Davis-Jedwab-Ma-McFarland 1996: exponent bounds for d=1 improving Turyn 1965.
- Relevance: these results presuppose q a prime power, so they say nothing directly about m non-prime-power. Related cyclic fact: Ma-Schmidt p-part results need a prime p dividing m with self-conjugacy, the same flavor as the candidate hypothesis. UNRESOLVED whether the ADJMM paper treats non-prime-power parameters; owner should obtain it (Arasu, Davis, Jedwab, Ma, McFarland, "Exponent bounds for a family of abelian difference sets", 1996).

## Q2. Is the cyclic case for non-prime-power m already settled? PARTLY, by Gordon's table; general theorem NOT FOUND
- I reproduced the candidate class computationally (self-conjugacy: some power of r is -1 mod pq; other primes include 2): 729 values of m in [2,3000], first ten 22,36,45,50,51,58,69,75,76,77. Matches the owner's count.
- Ryser/Lander general results: Lander's conjecture is proved only for prime-power order (Leung-Ma-Schmidt 2004, Trans. AMS 356) per search summary; m^2 here is not a prime power in the candidate class, so it does not apply. Ryser's conjecture is open generally (survey Sec. 3 calls it "very dubious" in context of Lander). I did not find a theorem excluding the candidate class in general.
- Per-m: the classical tests Gordon applied do exclude the small cases (Q3). I did NOT independently re-derive Turyn/Mann/Lander-4.20 exclusions for m=22,36,45,50; Gordon's labels are my only evidence (the labels' definitions were not located).
- Consequence: for m <= 88 the candidate theorem gives nothing new in the cyclic case. For the 729 candidates, 14 have Gordon entries (m <= 88), all "No". The other 715 (m >= 91) have no entry (v beyond the database); whether Turyn/Mann/field-descent already excludes them is UNRESOLVED and could be tested once the exact Turyn theorem is obtained (Turyn 1965 "Character sums and difference sets"; Lander book Ch. 4; BJL = Beth-Jungnickel-Lenz Thm VI.14.19).

## Q3. Gordon ds.json (parsed with python -I, JSON only)
Cyclic keys DS(v,k,m,[v]):
- m=22 (11616,506,22): No, "Turyn". m=36 (49248,1332,36): No, "Turyn". m=45 (95175,2070,45): No, "Turyn". m=50 (130000,2550,50): No, "Turyn". m=51 (137853,2652,51): No, "Turyn". m=58 (201840,3422,58): No, "Lander, Theorem 4.20".
- All 14 candidate m with entries (m<=88): all "No" (Turyn 9, BJL Thm VI.14.19 3, Lander Thm 4.20 2). First candidate without an entry: m=91.
- Non-cyclic groups: every listed group for these six m is "No": m=22: 14 groups (Turyn for [11,1056],[2,4,1452],[2,2,2,1452],[2,2,2,2,726]; BJL VI.14.19 for the rest); m=36: 35 groups (Turyn or Lander 4.20); m=45: 10 groups (Turyn / Lander 4.20); m=50: 25 groups (Turyn / Lander 4.20); m=51: 4 groups (Turyn / Lander 4.20); m=58: 10 groups (Lander 4.20, one Turyn). So Gordon lists these parameters as fully excluded for all abelian groups.
- Side observation: some non-candidate non-prime-power m are cyclic "Open" in Gordon (m=33, 35): the candidate theorem does not cover them (m=33: p=3 needs q|35, q=5 or 7, but 11 is not self-conjugate mod 15 or 21).
- Caveat: README says v < 100000, yet entries exist up to v=201840; the table is not complete beyond that.

## Verdicts
1. NOT FOUND in stated scope (no non-prime-power McFarland literature or conjecture located; prime-power definition is universal).
2. UNRESOLVED in general; settled for m<=88 via Gordon (so no novelty there). Obtain: Turyn 1965; Lander 1983 Thm 4.20 text; ADJMM 1996; Arasu-Burkett-Linger full text; Gordon's paper/ds_code.py; Hexagon 2611.00102 full text; aiXiv and GitHub code search still to do.
3. FOUND (data above).
