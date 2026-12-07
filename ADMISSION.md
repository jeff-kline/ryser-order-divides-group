# Admission record

Current verdict: ADMITTED for version 0.1.0. Version 0.2.0 is a release candidate and is not yet admitted.

## Version 0.2.0 candidate

Version 0.2.0 adds a Lean formalization of Theorem 1 and Corollary 1.1 in `lean/`. No theorem, lemma or proof of version 0.1.0 changed. The intended DOI route is the GitHub–Zenodo integration used for version 0.1.0.

| Gate | Candidate status |
|---|---|
| P1 · Prior work and credit | Pass. Version 0.2.0 makes no new priority claim; a rescan on 7 December 2026 found no new relevant work. [Prior-art search](audit/p1/search-log.md) OpenAI's Lean files are credited in the paper and in `lean/NOTICE`. |
| A1 · Claims and proof | Pass. The author approved the new sentences on 7 December 2026. The theorem statements of version 0.1.0 are unchanged. The coordinator compared every Lean statement with the paper before the proofs were written; the eight statements did not change afterwards. [Lean statement review](audit/lean-fidelity.md) |
| R1 · Reproducibility and archive | Candidate pass; archive pending. This repository's Lean workflow built `lean/` at its last change, commit e7dfeda ([run 47744005688](https://github.com/jeff-kline/ryser-order-divides-group/actions/runs/47744005688)); the axiom report is in `evidence/lean.txt`. `make paper` is byte-reproducible and `make verify` prints ALL MATCH. [Verification](VERIFICATION.md) |

## Version 0.1.0

Version 0.1.0 was released, archived and admitted on 7 December 2026 under the project's [public research standard](https://jeff-kline.github.io/posts/research-program/index.html). Admission records the release checks below. Independent expert peer review and external certification of correctness remain outstanding.

| Gate | Decision and evidence |
|---|---|
| P1 · Prior work and credit | Pass. The closest work is credited in the paper: OpenAI's comparison lemma and circulant Hadamard theorem, Giraudin's Menon analogue, Turyn, Leung–Ma–Schmidt, Leung–Schmidt and McFarland. Searches of GitHub (repositories and code), Hexagon, aiXiv, arXiv, Gordon's repository and open surveys through 7 December 2026, including the rescan before the repository was made public, found no earlier statement of Theorem 1, Corollary 1.1 or Theorem 2. We are aware of four sources but were unable to access them: Lander's *Symmetric Designs*, Chapter 4; Beth–Jungnickel–Lenz, Section VI.14; the *Handbook of Combinatorial Designs* chapter on difference sets; and Baumert's *Cyclic Difference Sets* (1971). The author decided on 6 December 2026 to proceed without them. [Prior-art search](audit/p1/search-log.md) |
| A1 · Claims and proof | Pass. The author approved the abstract and the README introduction on 6 December 2026. Before drafting, a separate Claude reviewer proved Theorem 1 from the statement alone and then checked the original proof step by step; a second reviewer checked Theorem 2. Four fresh Claude agents then audited the candidate in parallel, read-only: proofs; computations and reproducibility, including an independent recomputation; citations and prior work; claims, rendering and privacy. None found an error in Theorems 1 or 2 or Corollary 1.1. The root agent corrected one false side remark, closed three small gaps and added one missing hypothesis, all recorded in the [audit summary](audit/reports/round1-summary-2026-12-06.md). These are same-platform AI checks, not peer review. [Audit](audit/README.md) |
| R1 · Reproducibility and archive | Pass. `make paper` rebuilds the reading copy with byte-identical output, and `make verify` replays all five checks against their pinned outputs (ALL MATCH), using Gordon's data at a pinned revision and hash. The Zenodo file is byte-identical to GitHub's archive of the tag. The deployed Public Work entry links the canonical repository and the version DOI. [Verification](VERIFICATION.md) · [Site entry](https://jeff-kline.github.io/#project-ryser-order-divides-group) |

| Item | Verified value |
|---|---|
| Release | [v0.1.0](https://github.com/jeff-kline/ryser-order-divides-group/releases/tag/v0.1.0) at [60374e795c9fddb4f571286b2460c73d270f1b81](https://github.com/jeff-kline/ryser-order-divides-group/commit/60374e795c9fddb4f571286b2460c73d270f1b81) |
| Version DOI | [10.5281/zenodo.24911934](https://doi.org/10.5281/zenodo.24911934) |
| All-versions DOI | [10.5281/zenodo.24911933](https://doi.org/10.5281/zenodo.24911933) |
| Zenodo file | `jeff-kline/ryser-order-divides-group-v0.1.0.zip`, 605712 bytes. [Public record](https://zenodo.org/records/24911934) |
| SHA-256 | `b270cc5da27769df346ef6d0ce4549bc1c06ba93182798b406c3e6a72f66e179` |
| Provider MD5 | `f4c0f471c5bfbfc6e36eda8f237973e8` |
| GitHub tag archive | Two downloads of the API zipball for `v0.1.0` were byte-identical to the Zenodo file. Its 42 files match `git archive v0.1.0`. |
| Public Work listing | [Site commit 9290718](https://github.com/jeff-kline/jeff-kline.github.io/commit/9290718fdf7fbb28039559868c7c7cf3b28edf93) · [Successful Pages deployment](https://github.com/jeff-kline/jeff-kline.github.io/actions/runs/47730794423) |

Zenodo lists Jeffery Kline as the creator and GPL-3.0 as the licence, and classifies the repository snapshot as software, dated 7 December 2026. The tagged files retain their candidate wording. The default branch gives the active version DOI. [Version history](CORRECTIONS.md)

A Lean 4 formalization is in progress in a separate private repository. It is not part of this version and did not gate it.
