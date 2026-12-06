# Audit round 1: summary and disposition (6 December 2026)

There were four read-only lanes, each a fresh Claude agent with no shared context. They examined the candidate tree on 6 December 2026. Lane A ran on Claude Opus 5.5 and lanes B–D on Claude Sonnet 5.5. These are same-platform AI checks, not peer review.

| Lane | Verdict | Report |
|---|---|---|
| A, proofs (§§1–5, §8, the statements of §§6–7) | No error in Theorems 1 and 2 or Corollary 1.1. One false side remark; three gaps; documentation items. | [A](A-proofs-2026-12-06.md) |
| B, computations and reproducibility | PASS. Byte-reproducible PDF; ALL MATCH; an independent recomputation agrees. | [B](B-computations-2026-12-06.md) |
| C, citations and prior-art rescan | Bibliography: five minor findings. Prior art: CLEAN. | [C](C-citations-prior-art-2026-12-06.md) |
| D, claims, rendering and privacy | PASS after one blocking fix (a stale CORRECTIONS.md). | [D](D-claims-privacy-2026-12-06.md) |

## Dispositions
Each finding is labelled error, gap, missing hypothesis, sharpening or documentation.

- **A-F1, error, fixed.** §5 said the sign comparison alone excludes every McFarland $m$ for which neither $m$ nor $m+2$ is a power of 2. This is false for even $m$ under Theorem 2 as stated, where $S$ consists of odd primes. It now reads: Theorem 2 excludes every odd $m\ge3$, and Lemma 5.1 every even $m$. The code had implemented a version that allows the prime 2 in $S$. It now matches Theorem 2 and asserts both halves. Every number cited in the paper is unchanged; evidence/mcfarland.log and evidence/mcfarland-m3000.tsv were regenerated.
- **A-F2, missing hypothesis, fixed.** Lemma 4.1 now assumes $r\mid v$.
- **A-F3, gap, fixed.** The step from "residue 1 in $A[\rho]$" to "residue at $\mathfrak P$" now cites OpenAI's Lemma 2.1: $A[\rho]$ is local with maximal ideal $(\rho-1)$.
- **A-F8, gap, fixed.** The converse of Proposition 3.2 is now written out.
- **A-F9, gap, fixed.** Lemma 3.1(4) now rules out $A'=m$ as well as $A=m$. Also "hence divides $\lambda$".
- **A-F5, F6, F10, F11, F12, F13, F14, documentation, fixed:**
  - F5: $n=1$ forces $k\in\{1,v-1\}$.
  - F6: $e\ge1$ in Corollary 2.2.
  - F10: the step from a Menon difference set to a circulant Hadamard matrix, citing OpenAI §1.
  - F11: a separate, commit-pinned citation for OpenAI's Lean files.
  - F12: one definition of the "new" cases.
  - F13: the redundant hypothesis in Lemma 5.1 is noted.
  - F14: the √−35 example is reworded.
- **B, documentation, fixed:**
  - §6 now says that five of the 12 McFarland sets missed by Turyn's tests need three primes, not a pair.
  - A docstring cited the wrong corollary.
  - code/README.md documents the scope of Turyn's tests in the code: the 2-adic condition on $\lambda$ holds automatically, and the extra coprime bound changes no entry.
- **B, accepted:** fetch_data.sh leaves a `.part` file on a hash mismatch and assumes `shasum`.
- **C-1, documentation, fixed.** Giraudin's name is now D. Niedbala Giraudin.
- **C-2, documentation, fixed.** The Lean wording is hedged ("OpenAI's repository also contains…") and pinned to commit fd4aeeb, where the vendored copy contains no `sorry`.
- **C-3, documentation, fixed.** Ryser 1963 was not checked first-hand. The conjecture is now cited in the form stated by Baumert and Gordon, and the Ryser bibitem is dropped.
- **C-4, accepted.** Leung–Schmidt theorem and definition numbers were checked in the author-hosted preprint.
- **C-5, fixed.** The aiXiv line in the search log is corrected, and the rescan is recorded.
- **D-F1, blocking, fixed.** CORRECTIONS.md was a stale copy; it now says "No corrections yet".
- **D-F2, F3, F4, fixed:**
  - F2: the full hypotheses of Theorem 2 in the README;
  - F3: all four inaccessible sources are named;
  - F4: Proposition 3.2 is labelled as elementary and as a condition on parameters.
- **D, process wording, fixed** in code/README.md and ADMISSION.md.
- **D, rendering, accepted.** GitHub's API escapes `<` and `>` inside math; the predecessor README uses the same form and displays correctly.
- **D and B, link, fixed.** VERIFICATION.md is created.

No theorem statement changed in substance. Lemma 4.1 gained the hypothesis $r\mid v$, which every use already satisfied.
