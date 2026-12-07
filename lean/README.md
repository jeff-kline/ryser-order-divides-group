# Lean formalization

This directory proves Theorem 1 and Corollary 1.1 of the paper in Lean 4 with Mathlib: no nontrivial cyclic difference set has order dividing the group order, and no cyclic difference set has McFarland parameters $(m^2(m+2),m(m+1),m)$ for any $m\ge2$. [Theorem statements](Ryser/Statements.lean) · [Axiom audit](Ryser/Audit.lean) · [Statement review](../audit/lean-fidelity.md)

| Lean declaration | Paper | Status |
|---|---|---|
| `IsCyclicDS` | Introduction, definition by ordered differences in $\mathbb Z/v\mathbb Z$ | definition |
| `lam_lt_k` | Introduction, $\lambda<k$ for nontrivial sets | proved |
| `not_dvd` | Theorem 1 | proved |
| `not_mcfarland` | Corollary 1.1 | proved |
| `parameters` | Lemma 3.1, items 1–4 | proved |
| `complement` | Complement of a cyclic difference set | proved |
| `turyn_parity` | Lemma 5.1 | proved |
| `signs_eq` | Theorem 2, in the case used in Section 5 | proved |
| `menon_bridge` | Section 5, Menon endpoint | proved |

**Scope.** `signs_eq` takes $S$ to be the primes of an odd $m$, possibly with one further odd prime of $v$ not dividing $m$. This is the case the proof of Theorem 1 uses; there the self-conjugacy hypothesis of Theorem 2 is empty. The self-conjugate form of Theorem 2 and the table exclusions of Sections 6 and 7 are not formalized.

**Departures from the paper.**
- `turyn_parity` assumes $\nu_2(\lambda)=t$ as well. The paper derives it from $\lambda=k-m^2$, and the proof of `not_dvd` supplies it.
- The proof of Lemma 5.1 centres twice the dyadic projection and applies OpenAI's halving and mod-eight lemmas, instead of following Turyn's descent.
- At the Menon endpoint, `menon_bridge` turns a cyclic $(4u^2,2u^2-u,u^2-u)$ difference set into a real circulant Hadamard matrix with entries $1-2\cdot1_D$. OpenAI's theorem `exists_iff_order_one_or_four` then rules out $u>1$.

**Axioms.** `lake build Ryser` prints, for each declaration in the table and for the supporting lemmas in `Ryser/ProjectionAudit.lean`, exactly `propext`, `Classical.choice` and `Quot.sound`. The check includes the vendored OpenAI files. The workflow also fails if `sorry`, `admit` or `native_decide` appears in `Ryser/`.

**Build.** GitHub Actions runs `lake build Ryser` in this directory; see `.github/workflows/lean.yml` at the repository root. Lean v4.34.1 and Mathlib commit `d13f23b723b8a846827a245b89c10fc7d3f11612` are pinned.

**Provenance and license.** The files under `OAI/` are OpenAI's formalization of the circulant Hadamard theorem, from [openai/math](https://github.com/openai/math) at commit `fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb`. They are unmodified and keep their Apache-2.0 license; see [NOTICE](NOTICE) and [LICENSES](LICENSES/). The new files are GPL-3.0-only. AI assisted the formalization under the author's direction. The Lean kernel checks the formal proofs; a process-separated AI review compared the formal statements with the paper before the proofs were written.
