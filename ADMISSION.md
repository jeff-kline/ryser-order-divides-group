# Admission record

Current verdict: ADMITTED

Version 0.3.0 was released, archived and admitted on 7 December 2026 under the project's [public research standard](https://jeff-kline.github.io/posts/research-program/index.html). Admission records the release checks below. Independent expert peer review and external certification of correctness remain outstanding.

## Version 0.3.0

Version 0.3.0 adds Section 6 on groups with a cyclic quotient: Theorem 3, Lemma 6.2, Theorem 4 and Corollary 1.2, with a table of abelian groups in Gordon's repository. The abstract was rewritten and shortened. No theorem, lemma or proof of version 0.2.0 changed, and `lean/` is unchanged.

| Gate | Decision and evidence |
|---|---|
| P1 · Prior work and credit | Pass. A rescan on 7 December 2026 found no earlier statement of Theorems 3 and 4 or Corollary 1.2. Giraudin's use of OpenAI's lemma for Menon parameters in other groups, and Turyn's character form of Lemma 6.2, are credited in the paper. The four inaccessible books listed for version 0.1.0 were again not consulted. [Prior-art search](audit/p1/search-log.md) |
| A1 · Claims and proof | Pass. The author approved the new abstract, introduction and README text on 7 December 2026. Before drafting, a cold examiner on another platform verified the seventeen statements behind Section 6 (no error, four errata in supporting text). After drafting, a read-only audit of Section 6 found no mathematical error, and an independent check of Giraudin's Corollary 3, which Corollary 1.2 uses at the Menon endpoint, found no gap. Wording findings were applied. These are AI checks, not peer review; Giraudin's note is unrefereed. [Audit, round 2](audit/reports/round2-v030-2026-12-07.md) |
| R1 · Reproducibility and archive | Pass. `make paper` is byte-reproducible and `make verify` prints ALL MATCH for all six checks. `code/group_table.py` reproduces the abelian counts, which agree key for key with an independent implementation. `lean/` is unchanged since its last CI run. The Zenodo file is byte-identical to GitHub's archive of the tag. The deployed Public Work entry links the canonical repository and the version DOI. [Verification](VERIFICATION.md) · [Site entry](https://jeff-kline.github.io/#project-ryser-order-divides-group) |

| Item | Verified value |
|---|---|
| Release | [v0.3.0](https://github.com/jeff-kline/ryser-order-divides-group/releases/tag/v0.3.0) at [f7c4e2c15d3a43431da23e6b2d664c9192d5cd2f](https://github.com/jeff-kline/ryser-order-divides-group/commit/f7c4e2c15d3a43431da23e6b2d664c9192d5cd2f) |
| Version DOI | [10.5281/zenodo.24916608](https://doi.org/10.5281/zenodo.24916608) |
| Hexagon deposit | [hexagon:2612.00705v1](https://hexagonmath.org/2612.00705v1), published 7 December 2026 under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The published PDF text matches the DOI-bearing reading copy after removing whitespace and the Hexagon stamp. |
| All-versions DOI | [10.5281/zenodo.24911933](https://doi.org/10.5281/zenodo.24911933) |
| Zenodo file | `jeff-kline/ryser-order-divides-group-v0.3.0.zip`, 863060 bytes. [Public record](https://zenodo.org/records/24916608) |
| SHA-256 | `cd882a0595e0f2e96a22a3678db631ceba79e6aa86e11587918d51dbfd1be564` |
| Provider MD5 | `73800775b0074079e9e1ef25232ba992` |
| GitHub tag archive | Two downloads of the API zipball for `v0.3.0` were byte-identical to the Zenodo file. Its 148 files match `git archive v0.3.0`. |
| Public Work listing | [Site commit 17ceae4](https://github.com/jeff-kline/jeff-kline.github.io/commit/17ceae4e86224dbbb1f63dbeca8c80ed1d5e4d4a) · [Successful Pages deployment](https://github.com/jeff-kline/jeff-kline.github.io/actions/runs/47757832442) |

Zenodo lists Jeffery Kline as the creator and GPL-3.0 as the licence, and classifies the repository snapshot as software, dated 7 December 2026. The tagged files retain their candidate wording. The default branch gives the active version DOI. [Version history](CORRECTIONS.md)


## Version 0.2.0

Version 0.2.0 was released, archived and admitted on 7 December 2026. It adds a Lean formalization of Theorem 1 and Corollary 1.1 in `lean/`; the theorems, lemmas and proofs of version 0.1.0 are unchanged.

| Gate | Decision and evidence |
|---|---|
| P1 · Prior work and credit | Pass. Version 0.2.0 makes no new priority claim; a rescan on 7 December 2026 found no new relevant work. OpenAI's Lean files are credited in the paper and in `lean/NOTICE`. [Prior-art search](audit/p1/search-log.md) |
| A1 · Claims and proof | Pass. The author approved the new sentences on 7 December 2026. The theorem statements of version 0.1.0 are unchanged. The coordinator compared every Lean statement with the paper before the proofs were written; the eight statements did not change afterwards. [Lean statement review](audit/lean-fidelity.md) |
| R1 · Reproducibility and archive | Pass. This repository's Lean workflow built `lean/` at its last change, commit e7dfeda ([run 47744005688](https://github.com/jeff-kline/ryser-order-divides-group/actions/runs/47744005688)); the axiom report is in `evidence/lean.txt`. `make paper` is byte-reproducible and `make verify` prints ALL MATCH. The Zenodo file is byte-identical to GitHub's archive of the tag. The deployed Public Work entry links the canonical repository and the version DOI. [Verification](VERIFICATION.md) · [Site entry](https://jeff-kline.github.io/#project-ryser-order-divides-group) |

| Item | Verified value |
|---|---|
| Release | [v0.2.0](https://github.com/jeff-kline/ryser-order-divides-group/releases/tag/v0.2.0) at [c8286709f7cb49f573b2de267cb224891eca4a96](https://github.com/jeff-kline/ryser-order-divides-group/commit/c8286709f7cb49f573b2de267cb224891eca4a96) |
| Version DOI | [10.5281/zenodo.24915578](https://doi.org/10.5281/zenodo.24915578) |
| All-versions DOI | [10.5281/zenodo.24911933](https://doi.org/10.5281/zenodo.24911933) |
| Zenodo file | `jeff-kline/ryser-order-divides-group-v0.2.0.zip`, 820512 bytes. [Public record](https://zenodo.org/records/24915578) |
| SHA-256 | `16fc9bbbbadde3291c1c7f7720b23e3b2a5d355f368d6fd46945519645d29eee` |
| Provider MD5 | `fbd848fdcda6ae5cbcf4c940fea680d0` |
| GitHub tag archive | Two downloads of the API zipball for `v0.2.0` were byte-identical to the Zenodo file. Its 144 files match `git archive v0.2.0`. |
| Public Work listing | [Site commit 3c02950](https://github.com/jeff-kline/jeff-kline.github.io/commit/3c02950853912ad80e74dd1764efab3b48b28587) · [Successful Pages deployment](https://github.com/jeff-kline/jeff-kline.github.io/actions/runs/47753169830) |

Zenodo lists Jeffery Kline as the creator and GPL-3.0 as the licence, and classifies the repository snapshot as software, dated 7 December 2026. The tagged files retain their candidate wording. The default branch gives the active version DOI. The vendored OpenAI files under `lean/OAI/` keep their Apache-2.0 license within the GPL-3.0-only distribution. [Version history](CORRECTIONS.md)

## Version 0.1.0

Version 0.1.0 was released, archived and admitted on 7 December 2026.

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

Version 0.1.0 had no formalization; the Lean work did not gate it.
