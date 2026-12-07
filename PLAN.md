# Release plan

State: v0.1.0 ADMITTED 7 December 2026. v0.2.0 (Lean formalization in `lean/`) is a release candidate.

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

Gates: P1 (prior work), A1 (claims and proof), R1 (release and stewardship); see ADMISSION.md.
