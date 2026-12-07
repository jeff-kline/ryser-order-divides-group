# Release plan

State: v0.3.0 ADMITTED 7 December 2026 (groups with a cyclic quotient); v0.2.0 (Lean) and v0.1.0 ADMITTED the same day.

Owners:
- Root agent (Claude): edits, integration, dispositions.
- Audit lanes: read-only.
- Author: every external action (private repository push, public visibility, tag, GitHub Release, Zenodo, site).

1. [x] Release folder, noreply identity, license (GPL-3.0-only).
2. [x] Prose checkpoint: abstract and README introduction approved, 6 December 2026.
3. [x] code/ and evidence/: reproduce every count; `make verify` ALL MATCH (6 Dec).
4. [x] Appendix: the 60 exclusions, generated from evidence; Section 9 (computations).
5. [x] Audits done 6 Dec, in parallel and read-only: proofs; computations; citations and prior art; claims, rendering and privacy.
6. [x] Integrate the findings; VERIFICATION.md, MANIFEST.sha256, release_audit candidate.
7. [x] Candidate commit. Then the author's choice of stages: private GitHub repository, P1 rescan, public visibility, tag + GitHub Release (Zenodo).
8. [x] Verify the archive and DOI; site entry; living metadata; ADMITTED.

## Version 0.3.0: groups with a cyclic quotient

State: ADMITTED 7 December 2026. Source: the author's fast-follow lanes L1 to L4 (L2 cold exam: 17 VERIFIED, 0 BROKEN, 0 GAP).

1. [x] Paper Section 6 (Lemma 6.1, Theorem 3, Lemma 6.2, Theorem 4, proof of Corollary 1.2); abstract, introduction, tables, Lean and computations sections. `lean/` unchanged.
2. [x] `code/group_table.py` with `evidence/group_table.log` and `evidence/group-exclusions.tsv`; `make verify` ALL MATCH. Counts agree key for key with lane L4's independent implementation.
3. [x] Prose checkpoint: the author approves the new abstract, introduction and README sentences.
4. [x] Audits, read-only, after the prose freeze: Section 6 proofs against the text; an independent check of Giraudin's Corollary 3; computations and claims, rendering and privacy.
5. [x] P1 rescan for the new statements.
6. [x] Candidate records (README status, CITATION, ADMISSION, CORRECTIONS, VERIFICATION, MANIFEST); candidate commit and push on the author's approval.
7. [x] Tag, release, Zenodo, site DOI switch, admission, each on the author's approval.

Gates: P1 (prior work), A1 (claims and proof), R1 (release and stewardship); see ADMISSION.md.
