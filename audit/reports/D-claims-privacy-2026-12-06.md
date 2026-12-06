# Audit D: claims, rendering, privacy (6 December 2026)

Read-only. Scratch: <scratch>/auditD/ (readme.html, p1-1.png). Tracked set: 34 files (`git add -A -n .`).

## 1. Claims consistency: PASS with 4 findings

Verified consistent across README, abstract/intro, CITATION.cff, ADMISSION.md, search-log, code/README.md: 60 = 35 + 25; 34 with gcd(v,n)>1; 41 controls; 264 (and 466+2533 = 2999 values of m in 2..3000; 405+61, 1919+614); 86/74/12; 540/536/4; 291; 33/35/57; Menon m=165. Theorem numbering in the compiled PDF matches the README: Theorem 1, Corollary 1.1, Theorem 2, Corollary 4.2, Proposition 3.2, Lemma 5.1, Lemma 2.1 (OpenAI 3.1), Sections 6, 7, 8, 9. Three principal results (Theorem 1, Corollary 1.1, Theorem 2) are stated the same way everywhere. Credit statements agree (OpenAI lemma/product/Kronecker; Giraudin; Turyn parity; LMS; Leung-Schmidt; McFarland). Each "What is new" bullet states hypotheses and conclusion, except as noted below.

Findings:
- F1 CORRECTIONS.md:5-7. Stale copy from the predecessor (circulant-butson): says "Version 0.1.0 was released, archived and admitted", links the predecessor's DOI 10.5281/zenodo.24901975, tag and site entry. Contradicts ADMISSION.md ("NOT YET ADMITTED") and README line 5. Fix: replace the dated entry with "No corrections yet. Version 0.1.0 is a release candidate."; the predecessor DOI must not appear as this paper's.
- F2 README.md:17 (Theorem 2 bullet). Drops the hypothesis that each r in S is a prime dividing v with a sign (2 nu_r(m) <= e), and "cyclic difference set". Paper Theorem 2 has both. Fix: "Let D be a cyclic difference set of order n=m^2, and S a set of odd primes dividing v, each with a sign. If every prime of m outside S is self-conjugate modulo the product of S, then the signs in S are equal."
- F3 README.md:21 vs ADMISSION.md:7 and search-log:18-23. README names only Lander Ch. 4 and BJL VI.14 as inaccessible; ADMISSION and search-log also list the Handbook chapter and Baumert 1971 (beyond chapter titles). README does say plainly "unable to access them" (adequate for the two named sources) but is shorter than the record. Fix: add "and the Handbook of Combinatorial Designs chapter on difference sets and Baumert's Cyclic Difference Sets (1971)", and say these could contain the parameter reduction of Lemma 3.1 but not the full Theorem 1.
- F4 README.md:18 (Proposition 3.2 bullet) sits under "What is new" but line 21 calls the reduction elementary; the bullet also omits m>1, j>=1 and that these are only necessary shapes (no existence claim). Fix: append "These are the shapes that satisfy the divisibility conditions; the proposition says nothing about existence." Or label the bullet "Supporting classification".
- Minor: README.md:16 "pass both of Turyn's tests" and :9 "Menon", "self-conjugate" are used before being defined in the README (the paper defines/cites them). Fix: one clause each. Search-log:16 says Gordon "No" entries to m<=88, paper says marked "with m<=90": compatible, but state "no entry for 89 or 90" or use one bound.

## 2. Reader-facing prose: FAIL (minor, 3 items)

- Role of AI paragraph: present in paper/main.tex:238-239, byte-identical to the required text (grep count 1). PASS.
- Paper: no process-history phrases found (grep lane/agent/round/Codex/cold check). The macro `\review` (main.tex:22) is defined and unused; harmless, may be deleted.
- README.md: no "lane/agent/Codex/round". Line 45 "AI assisted the derivations, checks and exposition ... The checks are process-separated AI reviews" is a shortened variant of the paper paragraph; fix: use the paper's exact wording, including "no independent human expert has examined the proofs".
- code/README.md:37-38: "port of census.py from the research workspace ... asserted a nice level ... read the data through a launcher" is process history and refers to files not in the repo. Fix: delete the bullet or write "Shared exact routines for the scripts below." Also the table header "(one core, nice 19)" and line 28 runtime note are fine but "nice 19" is operator detail; optional.
- ADMISSION.md:8 "independent Claude cold check" and PLAN.md:6-7 "Root agent", "Audit lanes" appear in top-level files. ADMISSION may describe process, but "cold check" is jargon; fix: "an AI review that received only the statement of Theorem 1 and was asked to prove it, then to check the proof". PLAN.md is internal; consider excluding it from the tracked set or removing "Root agent/lanes".
- audit/README.md "four read-only lanes", "round 1": acceptable in audit/, but link `reports/` is empty (see section 3).
- Quantifiers: README.md:16 "the corollary excludes them" fine. README.md:9 "they agree only for Menon and McFarland parameters" is accurate for n|v (matches abstract). README.md:23 "when all signs are equal, as at Menon parameters" matches paper.

## 3. GitHub rendering: PASS with 1 risk and 2 link defects

- `gh api markdown` succeeded. 73 `js-inline-math` elements = 146 `$` / 2 source spans; 0 display math (source has 0 ```math blocks). 0 `pre lang="math"`. No leftover `$` outside math spans. No backslash-punctuation inside inline math (checked `\\[^a-zA-Z]`).
- Risk R1 (unverifiable without a browser): spans containing `<` or `>` render in the API HTML as `$1&amp;lt;k&amp;lt;v-1$` (README lines 7, 9, 16, 22, and `p>3` at 13; also `\gcd(v,n)>1` on 16, 22). The double escape may display literally. Fix: use `\lt` and `\gt` in those spans (e.g. `1\lt k\lt v-1`, `\gcd(v,n)\gt 1`, `p\gt 3`), then re-run the API and check.
- L1 README.md:31 links VERIFICATION.md, which is not tracked and does not exist (PLAN.md item 6 still open). Fix: create it before tagging or drop the link.
- L2 audit/README.md `reports/` points to an empty directory (not in the tracked set until this report is added; resolves once reports are committed). `campaign/` directory link resolves.
- All other relative links in README.md, ADMISSION.md, audit/README.md resolve to tracked files.

## 4. Privacy: PASS (one nit)

- the local username: 0 hits in tracked files and in PDF strings. /Users/, /private/tmp, /home/: 0 hits. Email addresses: none in tracked files (only `@` hits are Makefile `@` prefixes, a LaTeX `@@input`, and a Python decorator). Tokens/keys: none (the "token" regex hit is a third-party repo description in audit/p1/github-root-searches.txt:362, harmless). Hostnames: only public URLs (github.com, raw.githubusercontent.com, personal.ntu.edu.sg, doi.org, jeff-kline.github.io). No `<workspace>`/`<scratch>` placeholders needed.
- audit/p1/github-root-searches.txt lists third-party GitHub repo names and descriptions from search output; public data, no personal data about the author. Nit: it contains an unrelated laundry-business repo row; consider trimming to the relevant hits.
- PDF metadata (pdfinfo): Title and Author "Jeffery Kline"; Creator "LaTeX with hyperref"; no path, email or username. Dates 5 Dec 2026 (fixed by the Makefile).
- git config (repo-local): user.email 2778446+jeff-kline@users.noreply.github.com, user.name "Jeffery Kline". PASS. (The global config holds a personal gmail address; it is not tracked and the repo-local identity overrides it, but any commit made with `-c` or in another clone must be checked. No commits exist yet.)

## 5. Title block: PASS

paper/main.pdf page 1 (png at <scratch>/auditD/p1-1.png): two title lines "Ryser's conjecture when the order / divides the group order" are centred and balanced; author line centred; version line "Version 0.1.0 (release candidate), December 2026" is correct and matches CITATION.cff version 0.1.0 and README status. The 7-page PDF has the correct title/author metadata.

## Verdicts
1. Claims: PASS after F1 (blocking: CORRECTIONS.md contradicts the admission status), F2-F4 (recommended).
2. Prose: minor fixes (README line 45 wording, code/README.md:37-38, ADMISSION "cold check", PLAN.md).
3. Rendering: PASS; check R1 (`<`/`>` in math) and create VERIFICATION.md (L1).
4. Privacy: PASS.
5. Title block: PASS.
