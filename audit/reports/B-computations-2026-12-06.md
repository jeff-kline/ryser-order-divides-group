# Audit B: computations and reproducibility, 2026-12-06

Scratch scripts: <scratch>/auditB/{recompute,census,t6}.py (own code, not repository code).

## 1. Build and verify: PASS
- `make verify PY=~/.venvs/claude/bin/python`: MATCH on all four scripts and the TSV byte comparison; "ALL MATCH".
- `make paper` run three times (plus the pre-existing PDF): sha256 identical every time,
  4fdf1df7c3ea41501bc99c750ebfb2ce81f7fdd4e7599d754c89b9a053313aa2. The committed paper/main.pdf equals the rebuild.
- `pdffonts`: 31 fonts, all Type 1, all embedded and subset, no Type 3.
- `pdftotext`: "Jeffery Kline", "difference" (24 hits), Menon, McFarland extract correctly. pdfinfo author and title set; 7 pages.

## 2. Fidelity of code to paper: PASS, with three minor findings
- sign_table.py implements Cor. 4.2: sign by Lemma 4.1 (r^e | k-sm, with 2nu_r(m) <= e checked when r | m; mod r when r does not divide m,
  equivalent by Lemma 4.1); odd primes only; every prime l of m outside {p,q}, including 2, must be self-conjugate mod pq
  (selfconj searches for a power -1 mod pq); "new" iff p|m or q|m. Matches the paper.
- ryser_lib.sc: tests that the 2-adic valuation of ord_r(l) is the same nonzero value for all odd prime powers, and l = -1 mod 2^a
  when 2^a, a>=2, divides w. I checked that equals "some power is -1" for l <= 17, w <= 150 (the repo's own control does the same).
  This is correct.
- T8 (`classical`): code checks nu2(v) >= nu2(m) and nu2(k) = nu2(m); it does not check nu2(lambda) = t as Lemma 5.1 states.
  Harmless here, since lambda = m for McFarland. It is a latent gap if `classical` is reused elsewhere.
- T6: the code also applies the bound when gcd(w,t) = 1 (overlaps = 0, bound t <= h). Paper section 6 states it only for gcd(w,t) > 1.
  I re-ran m = 2..3000 with overlaps >= 1 required: 0 values of m change, so the table is unaffected. The description differs
  from the code, though.
- Leung-Schmidt: field_divisor and field_bound reproduce Example 2.7 (F(165^2,165) = {3:1,5:2,11:2}) and a second independent
  computation for m = 33, 35, 57 (the `controls` function). I did not have the Leung-Schmidt paper to check Def. 2.6 and Thm 4.3 directly.
- Stale comments: sign_table.py docstring says "Corollary 3.3", but the paper's number is 4.2. divides_census.py says "Lemma 3.1", which is correct.
- Paper section 6 says "each of the 12 [McFarland keys not reproduced by Turyn] also has a pair of primes with opposite signs".
  True for signs, but only 7 of the 12 (m = 7, 9, 17, 31, 41, 79, 81) have a pair-only Cor. 4.2 witness. The other five
  (m = 15, 21, 55, 63, 65) need a third prime in S (Theorem 2, not Cor. 4.2). The sentence is correct; a reader may assume Cor. 4.2.

## 3. Independent recomputation: PASS
- Own script over all 753920 cyclic keys of data/ds.json (hash confirmed): 60 Open keys excluded (35 classical, 25 new, 34 with gcd(v,n) > 1).
  The set and every field (m, p, q, signs, kind) are identical to evidence/sign_table.log.
- Rows checked by hand-style output: (31977,2856,255): m=51, p,q=3,11, signs -1,+1, new, 17 self-conjugate mod 33.
  (38115,5016,660): m=66, 3,11, signs +1,-1, new, 2 self-conjugate mod 33 (2^5 = 32 = -1). Also (13923,6961,3480), (46284,8959,1734),
  (111555,55777,27888), (141505,68608,33264), (146965,36741,9185) classical; (105336,42135,16854), (134355,8866,585), (208075,34680,5780) new.
  All agree with the log, including the pair, signs and self-conjugacy of every outside prime.
- Census, v <= 20000, brute force over all v and all k with lambda = k(k-1)/(v-1) integral: 200 triples (100 with k <= v/2: Menon 69,
  McFarland 24, interior 7). All have n = m^2, lambda = mA, A | m^2-1, m | A^2-1, v = (h+2)m^2 with (A_reduced, m) = (U_j, U_{j+1}) for
  h = (m^2+A^2-1)/(Am). Conversely all 100 recurrence pairs with v <= 20000 appear. 0 violations. This matches the repo's 100.
  (My first run showed 24 false violations from truncating U_j at 60 terms. That was my bug and I fixed it. See scratch census.py.)
- Gordon counts: 540 cyclic keys with n > 1 and n | v; status All/Yes 0, No 536, Open 4. Matches the paper and evidence/divides_census.log.

## 4. fetch_data.sh and environment: PASS, minor notes
- URL is pinned to the full commit e936aaba9374a96feb02fb2c1e8e5b68b135c421 (the paper's short form is e936aaba); `set -eu`, `curl -fsSL`
  (HTTP error aborts), download to ds.json.part, sha256 compared with the pinned value, exit 1 on mismatch, `mv` only after the match.
  Not run (as instructed). Notes: the .part file is left behind on mismatch; `shasum` is assumed present (macOS; usually on Linux via perl).
  The local data/ds.json has the pinned hash, 93216974 bytes, as code/README states.
- requirements.txt (numpy 2.0.2, sympy 1.14.0, mpmath 1.3.0) equals the versions in ~/.venvs/claude exactly.
- code/README.md commands: verify ran as written. The three redirects write the same file names as checks.tsv. Run directly,
  mcfarland.py overwrites the TSV (documented). Not re-run individually; verify.py covers them byte for byte.

## 5. Numbers vs pinned logs: PASS for the paper; FAIL for one README link
- Table 1 (466/405/61/0, 2533/1919/614/264), the 86/74/12 split, the 14 calibration rows, Open m = 33, 35, 57 (m = 165 Menon),
  60/35/25/34, 41 known sets (all Singer, gcd 1, 0 violations), 291 up to complements for v <= 200000, 540 = 536 + 4:
  all agree with evidence/*.log. The README numbers match too (264, 60, 34, 25, 35, section and result numbers: Prop. 3.2, Cor. 1.1, Lemma 5.1).
- FAIL (documentation): README.md links `VERIFICATION.md`, which does not exist in the repository (ls confirms; also named in PLAN.md).
  Create it or remove the link.
- Note: README and ADMISSION.md still say "release candidate / DOI pending", consistent with the paper's date line.

## Verdict summary
1 PASS; 2 PASS (3 minor wording and comment findings); 3 PASS; 4 PASS; 5 PASS except the dead VERIFICATION.md link (FAIL, trivial).
