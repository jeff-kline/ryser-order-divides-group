# Ryser's conjecture when the order divides the group order

Jeffery Kline

**Status: version 0.3.0 admitted 7 December 2026.** It extends the sign comparison to groups with a cyclic quotient. Independent expert review is pending. [Tagged preprint](https://github.com/jeff-kline/ryser-order-divides-group/releases/tag/v0.3.0) · [Version DOI](https://doi.org/10.5281/zenodo.24916608) · [All versions](https://doi.org/10.5281/zenodo.24911933) · [Hexagon](https://hexagonmath.org/abs/2612.00705) · [Admission record](ADMISSION.md)

A $(v,k,\lambda)$ difference set in a cyclic group of order $v$ is a set of $k$ residues modulo $v$ such that every nonzero residue is a difference of exactly $\lambda$ ordered pairs from the set. Its order is $n=k-\lambda$. Ryser conjectured that $v$ and $n$ are coprime whenever $1<k<v-1$. We prove that $n$ does not divide $v$. The case $v=4n$ is the circulant Hadamard conjecture, which OpenAI proved in September 2026. The theorem also shows that no cyclic difference set has McFarland parameters $(m^2(m+2),m(m+1),m)$, for any $m\ge2$.

If $n$ divides $v$, then $n=m^2$ is a square. For odd $m$, each prime dividing $m$ carries a sign, according as $k\equiv m$ or $k\equiv -m$ modulo that prime's part of $v$. A product of character values forces the signs to agree, and they agree only for Menon and McFarland parameters, which are excluded separately. The same comparison excludes 60 cyclic parameter sets that Gordon's La Jolla Difference Set Repository lists as open. A Lean formalization proves Theorem 1 and the McFarland corollary.

The comparison needs only a cyclic quotient of the group, so it holds in every finite group with a large enough cyclic quotient. If $n$ divides $v$ in a finite group whose Sylow 2-subgroup is cyclic, then $m$ is odd; if moreover the group has a cyclic quotient of order $m^2$, the parameters are Menon or McFarland up to complements. With Giraudin's theorem on Menon parameters, this proves the conclusion of Lander's conjecture for abelian groups with $n\mid v$ whose Sylow subgroups at the primes of $n$ are cyclic. In Gordon's repository the comparison also excludes 417 open cases in noncyclic abelian groups, for 80 parameter sets.

## What is new

Turyn's self-conjugacy method of 1965 excludes many parameter sets with $\gcd(v,n)>1$. Leung, Ma and Schmidt proved Ryser's conjecture, in the stronger form due to Lander, when $n$ is a power of a prime $p>3$. Schmidt's field descent excludes many further parameter sets, one set or one family at a time. In September 2026 OpenAI proved the circulant Hadamard conjecture, the case $v=4n$, by comparing character values on each odd cyclic Sylow subgroup.

1. **Orders dividing the group order (principal result, Theorem 1).** No cyclic difference set with $1<k<v-1$ has order $n$ dividing $v$. This contains the circulant Hadamard theorem, which the proof uses at one endpoint.
2. **McFarland parameters (Corollary 1.1).** For every $m\ge2$ there is no cyclic difference set with parameters $(m^2(m+2),m(m+1),m)$. For $m\le 3000$, 264 values of $m$, none a prime power, pass both of Turyn's tests and the Leung–Schmidt field-descent bound; the corollary excludes them. Gordon's repository lists $m=33$, $35$ and $57$ as open.
3. **The sign comparison (Theorem 2).** Let $D$ be a cyclic difference set of order $n=m^2>1$, and let $S$ be a set of odd primes dividing $v$, each carrying a sign. If every prime of $m$ outside $S$ has a power congruent to $-1$ modulo the product of the primes in $S$, then the primes in $S$ all carry the same sign. When $S$ contains every prime of $m$ this hypothesis is empty.
4. **Parameter sets in Gordon's repository (Section 8).** The two-prime form of Theorem 2 excludes 60 cyclic parameter sets listed as open, 34 of them with $\gcd(v,n)>1$. In 25 of the 60, one of the two primes divides $m$; these use the new comparison. The other 35 follow from self-conjugacy alone. The smallest new exclusions with $\gcd(v,n)>1$ are $(31977,2856,255)$ and $(38115,5016,660)$.
5. **The parameters with $n\mid v$ (Proposition 3.2, elementary).** Every parameter set with $n\mid v$ has the following shape; this is a condition on parameters, not an existence statement. Such parameters are $v=(h+2)m^2$, $\lambda=Am$, $k=m(m+A)$, up to complements, where $(A,m)$ are consecutive terms of $U_{j+1}=hU_j-U_{j-1}$, $U_0=0$, $U_1=1$, with $h\ge2$.
6. **Groups with a cyclic quotient (Theorem 3, new in version 0.3.0).** Theorem 2 holds for a difference set in any finite group that has a cyclic quotient of order $\prod_{r\in S}r^{\max(1,2\nu_r(m))}$. The exponent $2\nu_r(m)$ cannot be lowered to $\nu_r(m)$: McFarland difference sets $(45,12,3)$ exist in $C_3\times C_{15}$, where the primes $3$ and $5$ carry opposite signs.
7. **Orders dividing the group order in other groups (Theorem 4 and Corollary 1.2, new in version 0.3.0).** Let $n$ divide $v$. If the Sylow 2-subgroup is cyclic, then $m$ is odd. For odd $m$, a cyclic quotient of order $m^2$ leaves only Menon and McFarland parameters, and McFarland parameters are excluded once the quotient also covers one prime of $m+2$. For an abelian group in which the Sylow $p$-subgroup has exponent at least $p^{\nu_p(n)}$ for every odd prime $p$ dividing $n$, and the Sylow 2-subgroup is cyclic if $n$ is even, no difference set has $n\mid v$. This includes every abelian group whose Sylow subgroups at the primes of $n$ are cyclic.
8. **Abelian groups in Gordon's repository (Section 8, new in version 0.3.0).** Theorem 3 excludes 417 pairs of a parameter set and a noncyclic abelian group listed as open, for 80 parameter sets, and none of the 1116 pairs, cyclic or not, listed as known to exist. In 148 of the 417, every applicable set of primes contains a prime of $m$. Eighteen pairs, for six parameter sets, have $n\mid v$. For 53 of the 417 the exclusion also follows from Leung–Ma–Schmidt or from Turyn's self-conjugacy bound in a cyclic quotient. [Full list](evidence/group-exclusions.tsv)

The comparison lemma, the alternating product and the use of Kronecker's theorem are OpenAI's; what is added is a sign at each prime, the centring that produces it, and the choice of primes. Passing to the image in a cyclic quotient is classical, and Giraudin used it with the same comparison for Menon parameters; his Corollary 3, that $C_2\times C_2\times C_{u^2}$ has no Menon difference set, supplies the Menon endpoint of Corollary 1.2. His note has not been refereed; we checked the proof of that corollary. The parity argument for even $m$ is Turyn's, reproved in the paper's notation; Lemma 6.2 extends it to groups with a cyclic Sylow 2-subgroup through Burnside's normal complement theorem, where Turyn stated it with characters for abelian groups. The reduction of $n\mid v$ to $n=m^2$ and $\lambda=Am$ is elementary. The search through 7 December 2026 found no earlier statement of Theorems 1 to 4 or Corollaries 1.1 and 1.2. We are aware of the following sources but were unable to access them: Lander's *Symmetric Designs*, Chapter 4; Beth, Jungnickel and Lenz's *Design Theory*, Section VI.14; the difference-set chapter of the *Handbook of Combinatorial Designs*; and Baumert's *Cyclic Difference Sets* (1971). [Prior-art search](audit/p1/search-log.md)

## Earlier work and scope

Baumert and Gordon tabulated the open cyclic parameter sets with $k\le300$, listing those with $\gcd(v,n)>1$ separately because of Ryser's conjecture. Gordon's repository records the current status of these and many more. McFarland constructed difference sets with his parameters in noncyclic groups when $m$ is a prime power.

Ryser's conjecture remains open when $n$ and $v$ share a prime but $n$ does not divide $v$. Theorem 2 needs two odd primes of $v$ with signs that can be compared. It says nothing when all signs are equal, as at Menon parameters, or when $v$ has only one such prime. In other groups the method sees only cyclic quotients, so it says nothing about a prime whose Sylow subgroup has no large cyclic quotient. Lander's conjecture needs a cyclic Sylow subgroup at only one prime of $\gcd(v,n)$; Corollary 1.2 needs a large cyclic quotient of the Sylow subgroup at every prime of $n$. Section 9 of the paper gives an example showing that the self-conjugacy hypothesis cannot simply be dropped.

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
| Section 7 table, McFarland parameters $m\le3000$ | Certified computation |
| Section 8, 60 cyclic parameter sets | Proved on paper (Corollary 4.2), with a certified computation |
| Theorem 3, sign comparison with a cyclic quotient | Proved on paper; uses OpenAI's Lemma 3.1 |
| Lemma 6.2, Turyn's parity argument with a cyclic Sylow 2-subgroup | Proved on paper |
| Theorem 4, orders dividing the group order in other groups | Proved on paper |
| Corollary 1.2, abelian groups | Proved on paper; uses OpenAI's Theorem 1.1 and Giraudin's Corollary 3 (unrefereed; proof checked) at the Menon endpoint |
| Section 8, 417 abelian groups | Proved on paper (Theorem 3), with a certified computation |

The directory [`lean/`](lean/) proves Theorem 1 and Corollary 1.1 in Lean 4 with Mathlib, together with Lemma 3.1, Lemma 5.1, the complement and Theorem 2 in the case Theorem 1 uses. The self-conjugate form of Theorem 2, Section 6 and the table exclusions are not formalized. At the Menon endpoint the formal proof uses OpenAI's Lean proof of the circulant Hadamard theorem from [openai/math](https://github.com/openai/math/tree/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/lean/OAI/LinearAlgebra/CirculantHadamard), whose files are included unmodified under their Apache-2.0 license. Every formal theorem depends only on Lean's standard axioms. [Lean README](lean/README.md) · [Statement review](audit/lean-fidelity.md)

Run `make paper` to rebuild the paper. Run `sh code/fetch_data.sh` once to download the pinned copy of Gordon's data, then `make verify PY=/path/to/python` to rerun every script listed in `code/checks.tsv` and compare it byte for byte with `evidence/`. AI assisted the derivations, checks and exposition under the author's direction. The checks are process-separated AI reviews, not peer review.

The repository is licensed under GPL-3.0-only. The preprint on Hexagon is also available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

## Citation

Jeffery Kline. *Ryser's conjecture when the order divides the group order*. Version 0.3.0, 7 December 2026. [DOI 10.5281/zenodo.24916608](https://doi.org/10.5281/zenodo.24916608)

Use the Zenodo version DOI above when citing the Hexagon copy.

[Citation metadata](CITATION.cff) · [Corrections and version history](CORRECTIONS.md)
