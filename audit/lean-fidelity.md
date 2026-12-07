# Lean statement review

The formalization in `lean/` was developed in a private repository and copied here unchanged. Before any proof was written, the eight theorem statements in `lean/Ryser/Statements.lean` were fixed and compared with the paper (version 0.1.0). They were approved on 7 December 2026, and they did not change afterwards. This record gives that comparison.

| Lean declaration | Paper | Translation |
|---|---|---|
| `IsCyclicDS v k lam D` | §1: every nonidentity element is $xy^{-1}$ for exactly $\lambda$ pairs $x,y\in D$, and $\lvert D\rvert=k$ | `D` is a finite subset of `ZMod v` (the cyclic group of order $v$, written additively). It has `k` elements, and for every nonzero `g` exactly `lam` ordered pairs in `D × D` have difference `g`. |
| `lam_lt_k` | §1: if $1<k<v-1$ then $n>1$ | `k + 1 < v` is the paper's $k<v-1$. The lemma gives $\lambda<k$, so the natural-number subtraction `k - lam` is the order $n$. |
| `not_dvd` | Theorem 1 | Hypotheses $1<k$ and `k + 1 < v`; conclusion `¬ (k - lam) ∣ v`. Every cyclic group of order $v$ is isomorphic to `ZMod v`. |
| `not_mcfarland` | Corollary 1.1 | For every natural $m\ge2$: no `IsCyclicDS (m^2*(m+2)) (m*(m+1)) m D`. |
| `parameters` | Lemma 3.1, items 1–4 | Stated over the integers, with $v$ multiplied out: $Av=m((m+A)^2-1)$. Item 4, "exactly one of $A,A'$ lies in $[1,m-1]$", is stated as an equivalence: $A$ lies in the interval exactly when $A'$ does not. |
| `complement` | §3: the complement of a cyclic difference set is a cyclic difference set with parameters $(v,v-k,v-2k+\lambda)$ | The multiplicity is written `v + lam - 2*k`. Adding before subtracting avoids natural-number truncation when $2k>v$. |
| `turyn_parity` | Lemma 5.1 | It also assumes $\nu_2(\lambda)=t$, which the paper derives from $\lambda=k-m^2$. The assumption is harmless: the proof of `not_dvd` supplies it. |
| `signs_eq` | Theorem 2 | Restricted to the case used in §5: $S$ is the set of primes of $m$, possibly with one further prime $q\nmid m$. Every member is an odd prime dividing $v$ with $2\nu_r(m)\le\nu_r(v)$, and its sign satisfies the full prime-power divisibility. The conclusion is that any two signs are equal. The self-conjugate form is not formalized. |
| `menon_bridge` | §5, the Menon endpoint | A cyclic $(4u^2,2u^2-u,u^2-u)$ difference set gives a real circulant Hadamard matrix of order $4u^2$, in OpenAI's sense. OpenAI's theorem then rules out $u>1$. |

## Checks after the proofs were completed

- All eight theorem types and the definition in the final files are character-for-character the approved ones.
- `lake build Ryser` printed exactly `propext`, `Classical.choice` and `Quot.sound` for each of them and for nine supporting lemmas. The check is transitive, so it includes the vendored OpenAI files.
- The new files contain no `sorry`, `admit` or `native_decide`.
- The vendored files under `lean/OAI/` are byte-identical to the copy shipped with the circulant Butson Hadamard paper, taken from the same `openai/math` commit `fd4aeeb`.

The statement review and these checks were made by a process-separated AI reviewer, not by the process that wrote the proofs. They are AI checks, not independent expert review.
