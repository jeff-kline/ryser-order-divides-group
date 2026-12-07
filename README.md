# Ryser's conjecture when the order divides the group order

Jeffery Kline

**Status: version 0.2.0 release candidate, 7 December 2026.** It adds a Lean formalization to version 0.1.0, which was admitted on 7 December 2026. Independent expert review is pending. [Version 0.1.0](https://github.com/jeff-kline/ryser-order-divides-group/releases/tag/v0.1.0) · [Version 0.1.0 DOI](https://doi.org/10.5281/zenodo.24911934) · [All versions](https://doi.org/10.5281/zenodo.24911933) · [Admission record](ADMISSION.md)

A $(v,k,\lambda)$ difference set in a cyclic group of order $v$ is a set of $k$ residues modulo $v$ such that every nonzero residue is a difference of exactly $\lambda$ ordered pairs from the set. Its order is $n=k-\lambda$. Ryser conjectured that $v$ and $n$ are coprime whenever $1<k<v-1$. We prove that $n$ does not divide $v$. The case $v=4n$ is the circulant Hadamard conjecture, which OpenAI proved in September 2026. The theorem also shows that no cyclic difference set has McFarland parameters $(m^2(m+2),m(m+1),m)$, for any $m\ge2$.

If $n$ divides $v$, then $n=m^2$ is a square. For odd $m$, each prime dividing $m$ carries a sign, according as $k\equiv m$ or $k\equiv -m$ modulo that prime's part of $v$. A product of character values forces the signs to agree, and they agree only for Menon and McFarland parameters, which are excluded separately. The same comparison excludes 60 cyclic parameter sets that Gordon's La Jolla Difference Set Repository lists as open. A Lean formalization proves Theorem 1 and the McFarland corollary.

## What is new

Turyn's self-conjugacy method of 1965 excludes many parameter sets with $\gcd(v,n)>1$. Leung, Ma and Schmidt proved Ryser's conjecture, in the stronger form due to Lander, when $n$ is a power of a prime $p>3$. Schmidt's field descent excludes many further parameter sets, one set or one family at a time. In September 2026 OpenAI proved the circulant Hadamard conjecture, the case $v=4n$, by comparing character values on each odd cyclic Sylow subgroup.

1. **Orders dividing the group order (principal result, Theorem 1).** No cyclic difference set with $1<k<v-1$ has order $n$ dividing $v$. This contains the circulant Hadamard theorem, which the proof uses at one endpoint.
2. **McFarland parameters (Corollary 1.1).** For every $m\ge2$ there is no cyclic difference set with parameters $(m^2(m+2),m(m+1),m)$. For $m\le 3000$, 264 values of $m$, none a prime power, pass both of Turyn's tests and the Leung–Schmidt field-descent bound; the corollary excludes them. Gordon's repository lists $m=33$, $35$ and $57$ as open.
3. **The sign comparison (Theorem 2).** Let $D$ be a cyclic difference set of order $n=m^2>1$, and let $S$ be a set of odd primes dividing $v$, each carrying a sign. If every prime of $m$ outside $S$ has a power congruent to $-1$ modulo the product of the primes in $S$, then the primes in $S$ all carry the same sign. When $S$ contains every prime of $m$ this hypothesis is empty.
4. **Parameter sets in Gordon's repository (Section 7).** The two-prime form of Theorem 2 excludes 60 cyclic parameter sets listed as open, 34 of them with $\gcd(v,n)>1$. In 25 of the 60, one of the two primes divides $m$; these use the new comparison. The other 35 follow from self-conjugacy alone. The smallest new exclusions with $\gcd(v,n)>1$ are $(31977,2856,255)$ and $(38115,5016,660)$.
5. **The parameters with $n\mid v$ (Proposition 3.2, elementary).** Every parameter set with $n\mid v$ has the following shape; this is a condition on parameters, not an existence statement. Such parameters are $v=(h+2)m^2$, $\lambda=Am$, $k=m(m+A)$, up to complements, where $(A,m)$ are consecutive terms of $U_{j+1}=hU_j-U_{j-1}$, $U_0=0$, $U_1=1$, with $h\ge2$.

The comparison lemma, the alternating product and the use of Kronecker's theorem are OpenAI's; what is added is a sign at each prime, the centring that produces it, and the choice of primes. Giraudin used the same comparison for Menon parameters in other groups. The parity argument for even $m$ is Turyn's, reproved in the paper's notation. The reduction of $n\mid v$ to $n=m^2$ and $\lambda=Am$ is elementary. The search through 6 December 2026 found no earlier statement of Theorem 1, Corollary 1.1 or Theorem 2. We are aware of the following sources but were unable to access them: Lander's *Symmetric Designs*, Chapter 4; Beth, Jungnickel and Lenz's *Design Theory*, Section VI.14; the difference-set chapter of the *Handbook of Combinatorial Designs*; and Baumert's *Cyclic Difference Sets* (1971). [Prior-art search](audit/p1/search-log.md)

## Earlier work and scope

Baumert and Gordon tabulated the open cyclic parameter sets with $k\le300$, listing those with $\gcd(v,n)>1$ separately because of Ryser's conjecture. Gordon's repository records the current status of these and many more. McFarland constructed difference sets with his parameters in noncyclic groups when $m$ is a prime power.

Ryser's conjecture remains open when $n$ and $v$ share a prime but $n$ does not divide $v$. Theorem 2 needs two odd primes of $v$ with signs that can be compared. It says nothing when all signs are equal, as at Menon parameters, or when $v$ has only one such prime. Section 8 of the paper gives an example showing that the self-conjugacy hypothesis cannot simply be dropped.

## Paper and verification

[Paper](paper/main.pdf) · [LaTeX source](paper/main.tex) · [Computations](code/checks.tsv) · [Verification](VERIFICATION.md) · [Audit](audit/README.md)

| Claim | Status |
|---|---|
| Theorem 1, $n$ does not divide $v$ | Proved on paper and in Lean; uses OpenAI's Theorem 1.1 at the Menon endpoint and OpenAI's Lemma 3.1 |
| Corollary 1.1, McFarland parameters | Proved on paper and in Lean; uses OpenAI's Lemma 3.1 |
| Theorem 2, sign comparison | Proved on paper; in Lean for the case Theorem 1 uses (the primes of an odd $m$, possibly with one further odd prime) |
| Lemma 3.1, the parameters | Proved on paper and in Lean |
| Proposition 3.2, the recurrence | Proved on paper |
| Lemma 5.1, Turyn's parity argument | Proved on paper, following Turyn; in Lean by centring and OpenAI's halving and mod-eight lemmas |
| Section 6 table, McFarland parameters $m\le3000$ | Certified computation |
| Section 7, 60 parameter sets | Proved on paper (Corollary 4.2), with a certified computation |

The directory [`lean/`](lean/) proves Theorem 1 and Corollary 1.1 in Lean 4 with Mathlib, together with Lemma 3.1, Lemma 5.1, the complement and Theorem 2 in the case Theorem 1 uses. The self-conjugate form of Theorem 2 and the table exclusions are not formalized. At the Menon endpoint the formal proof uses OpenAI's Lean proof of the circulant Hadamard theorem from [openai/math](https://github.com/openai/math/tree/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/lean/OAI/LinearAlgebra/CirculantHadamard), whose files are included unmodified under their Apache-2.0 license. Every formal theorem depends only on Lean's standard axioms. [Lean README](lean/README.md) · [Statement review](audit/lean-fidelity.md)

Run `make paper` to rebuild the paper. Run `sh code/fetch_data.sh` once to download the pinned copy of Gordon's data, then `make verify PY=/path/to/python` to rerun every script listed in `code/checks.tsv` and compare it byte for byte with `evidence/`. AI assisted the derivations, checks and exposition under the author's direction. The checks are process-separated AI reviews, not peer review.

The repository is licensed under GPL-3.0-only.

## Citation

Jeffery Kline. *Ryser's conjecture when the order divides the group order*. Version 0.1.0, 7 December 2026. [DOI 10.5281/zenodo.24911934](https://doi.org/10.5281/zenodo.24911934)

[Citation metadata](CITATION.cff) · [Corrections and version history](CORRECTIONS.md)
