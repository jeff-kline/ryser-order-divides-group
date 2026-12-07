# Verification

**Paper.** Run `make paper` in the repository root; it needs GNU make and pdfLaTeX. The build runs two TeX passes with a fixed timestamp. It fails on any LaTeX warning, overfull box or unresolved reference. It is byte-reproducible: two consecutive builds gave the same PDF.
- Source SHA-256 in the tagged release `v0.1.0`: `22dfc388a528e2a0931d703e3d0f8e1bc67e41cc6b5edd9c20f4203354ad473c`.
- PDF SHA-256 in the tagged release `v0.1.0`: `04cff7dcb40e9ad79cae7dbbbcbe3b8dc22c732dc3d7746963a7094ffe315a34`.
- After admission the default branch adds the version DOI to the title page and changes nothing else in the source. Default-branch source SHA-256: `42d67672d74f0886e307bfb735cb038c4b366c76aa631954c8dbb56f8bd977cd`. Default-branch PDF SHA-256: `8292a6a006147ad115bcb3d31e16ff0811e0b3224c54eb7ebc56d05f53ccf5e4`.
- The PDF has 7 pages, and every embedded font is Type 1.
- The reference build used pdfTeX 1.40.22 (TeX Live 2021, MacPorts 2021.58693_2) and GNU Make 3.81.

**Data.** Gordon's La Jolla Difference Set Repository, `ds.json`.
- Revision `e936aaba9374a96feb02fb2c1e8e5b68b135c421` of github.com/dmgordo/difference-sets.
- SHA-256 `94324d16db357e77c1fda82d2ecccaf458373f1350ac163d8aa3b36a53feb062`, 93216974 bytes.
- `sh code/fetch_data.sh` downloads it to `data/`, which is not tracked, and checks the hash. Every script checks the hash again before reading.

**Computations.** `make verify PY=/path/to/python` reruns the five checks listed in `code/checks.tsv`, each under `python -I`. It compares each output byte for byte with its pinned file in `evidence/`. On the candidate tree it printed `ALL MATCH`.
- The reference run used Python 3.9.6 with NumPy 2.0.2, SymPy 1.14.0 and mpmath 1.3.0. It ran on one core in about 40 seconds.
- The theorems do not depend on any computation. The computations support the counts in Sections 6, 7 and 9 and the table of 60 parameter sets. `mcfarland.py` asserts that Theorem 2 excludes every odd McFarland $m$ with $3\le m\le3000$, and that Turyn's tests exclude every even one.

**Audit.** The four lanes of round 1 examined the manuscript on 6 December 2026. The [audit summary](audit/reports/round1-summary-2026-12-06.md) lists every finding and its disposition.

**Manifest.** `MANIFEST.sha256` lists the SHA-256 of every tracked file except itself.
