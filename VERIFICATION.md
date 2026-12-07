# Verification

**Paper.** Run `make paper` in the repository root; it needs GNU make and pdfLaTeX. The build runs two TeX passes with a fixed timestamp. It fails on any LaTeX warning, overfull box or unresolved reference. It is byte-reproducible: two consecutive builds gave the same PDF.
- Source SHA-256 in the tagged release `v0.1.0`: `22dfc388a528e2a0931d703e3d0f8e1bc67e41cc6b5edd9c20f4203354ad473c`.
- PDF SHA-256 in the tagged release `v0.1.0`: `04cff7dcb40e9ad79cae7dbbbcbe3b8dc22c732dc3d7746963a7094ffe315a34`.
- After admission of version 0.1.0 the default branch added the version DOI to the title page and changed nothing else in the source. Default-branch source SHA-256 then: `42d67672d74f0886e307bfb735cb038c4b366c76aa631954c8dbb56f8bd977cd`. Default-branch PDF SHA-256: `8292a6a006147ad115bcb3d31e16ff0811e0b3224c54eb7ebc56d05f53ccf5e4`.
- Version 0.2.0, tagged release `v0.2.0`: source SHA-256 `d156ad126496dc38fdc319adf1d99f1b837e11a9b8fa35d836f5b5e7e4b8822e`, PDF SHA-256 `84a4b9219c91065f0a3c5b2dc2e01f21bacb6c3f09fdf5221e538c7df787650a`. Two consecutive builds gave the same PDF. It adds Section 9 on the Lean formalization; nothing else in the proofs changed. The release asset is this PDF.
- After admission of version 0.2.0 the default branch replaced the title-page DOI with the version 0.2.0 DOI and changed nothing else in the source. Default-branch source SHA-256 then: `dcb62fa4798496dbfafb26a3442850ec2847f3c2441e62ee5c409b004441d1c7`. Default-branch PDF SHA-256: `21a0050c160259d584bac5a573349c71efb2cbda8a54fd03580fc2fc9984f296`; two consecutive builds gave the same PDF.
- Version 0.3.0, tagged release `v0.3.0`: source SHA-256 `e4dd6956a4cda17b954b5f58e1a281ab3f95c96715bb58329e5a1b87e815dd37`, PDF SHA-256 `8acc0b9dd8b322c01eb6223aae42ea377d2e7c3618814603595bf9f83d58c3af`. Two consecutive builds gave the same PDF. It adds Section 6 on groups with a cyclic quotient, Corollary 1.2 and the abelian table in Section 8, and rewrites the abstract; no earlier proof changed. The release asset is this PDF.
- After admission of version 0.3.0 the default branch adds the version 0.3.0 DOI to the title page and changes nothing else in the source. Default-branch source SHA-256: `7996aecd06e1a48fb077f976a7530812e21ac1a26a997a30e684330b6c711bbe`. Default-branch PDF SHA-256: `ee28b6edfb8a4dbcb4ad8c5889c4a439b959ce5e6b183cfc47ae1d22f4b2266e`; two consecutive builds gave the same PDF.
- The version 0.3.0 PDF has 10 pages, and every embedded font is Type 1.
- The reference build used pdfTeX 1.40.22 (TeX Live 2021, MacPorts 2021.58693_2) and GNU Make 3.81.

**Lean.** The directory `lean/` builds with `lake build Ryser` (Lean v4.34.1, Mathlib `d13f23b`) in the workflow `.github/workflows/lean.yml`, which also fails on any `sorry`, `admit` or `native_decide` in `lean/Ryser`. The axiom report is in `evidence/lean.txt`: every audited declaration depends only on `propext`, `Classical.choice` and `Quot.sound`. On commit e7dfeda, the last commit that changes `lean/`, [run 47744005688](https://github.com/jeff-kline/ryser-order-divides-group/actions/runs/47744005688) built it in about 4 minutes, printed this report and found no placeholders. An earlier run on 26923fa printed the same report. [Lean README](lean/README.md) · [Statement review](audit/lean-fidelity.md)

**Data.** Gordon's La Jolla Difference Set Repository, `ds.json`.
- Revision `e936aaba9374a96feb02fb2c1e8e5b68b135c421` of github.com/dmgordo/difference-sets.
- SHA-256 `94324d16db357e77c1fda82d2ecccaf458373f1350ac163d8aa3b36a53feb062`, 93216974 bytes.
- `sh code/fetch_data.sh` downloads it to `data/`, which is not tracked, and checks the hash. Every script checks the hash again before reading.

**Computations.** `make verify PY=/path/to/python` reruns the six checks listed in `code/checks.tsv`, each under `python -I`. It compares each output byte for byte with its pinned file in `evidence/`. On the candidate tree it printed `ALL MATCH`.
- The reference run used Python 3.9.6 with NumPy 2.0.2, SymPy 1.14.0 and mpmath 1.3.0. It ran on one core in about 40 seconds.
- The theorems do not depend on any computation. The computations support the counts in Sections 7, 8 and 11, the table of 60 parameter sets and the abelian counts of Section 8. `group_table.py` applies Theorem 3 and Lemma 6.2 to every abelian group in Gordon's data; its 417 exclusions agree key for key with an independent implementation written for the audit. `mcfarland.py` asserts that Theorem 2 excludes every odd McFarland $m$ with $3\le m\le3000$, and that Turyn's tests exclude every even one.

**Audit.** The four lanes of round 1 examined the manuscript on 6 December 2026. The [audit summary](audit/reports/round1-summary-2026-12-06.md) lists every finding and its disposition. For version 0.3.0, [round 2](audit/reports/round2-v030-2026-12-07.md) records the cold exam before drafting, the audit of Section 6, an independent check of Giraudin's Corollary 3, and the claims, rendering and privacy audit.

**Manifest.** `MANIFEST.sha256` lists the SHA-256 of every tracked file except itself.
