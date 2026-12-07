# Prior-art search

Scope of novelty: the searches below, through 6 December 2026. A source that could not be read counts as not searched, never as negative evidence.

## Summary

No earlier statement was found of Theorem 1 (no cyclic difference set has order $n>1$ dividing $v$), Corollary 1.1 (cyclic McFarland parameters, every $m\ge2$) or Theorem 2 (the sign comparison).

The closest work, credited in the paper:
- **OpenAI (September 2026).** The comparison lemma, the alternating product and the circulant Hadamard theorem. The paper uses all three.
- **Giraudin (Hexagon 2611.00102, November 2026).** The same comparison for Menon parameters in groups with a cyclic odd quotient. It has no sign statement, because $k$ is fixed by $u$ there.
- **Turyn (1965).** Self-conjugacy, and the parity argument reproved as Lemma 5.1. Read in full (open access).
- **Leung, Ma and Schmidt (2004).** Lander's conjecture for prime-power orders $p^a$ with $p>3$.
- **Leung and Schmidt (2005).** The field-descent bound, used in the comparison table.
- **McFarland (1973).** The construction in noncyclic groups.
- **Gordon's repository** at revision `e936aaba`. Every cyclic McFarland "No" entry ($m\le88$) is attributed to Turyn's tests or to Lander 4.20; $m=33,35,57$ are listed as open; none has data for $m\ge91$.

## Sources we are aware of but were unable to access
The author decided on 6 December 2026 to proceed without them:
- Lander, *Symmetric Designs* (1983), Chapter 4, including Theorem 4.20;
- Beth, Jungnickel and Lenz, *Design Theory*, Section VI.14;
- the difference-set chapter of the *Handbook of Combinatorial Designs*;
- Baumert, *Cyclic Difference Sets* (1971), beyond chapter titles.

The parameter reduction of Lemma 3.1, or a self-conjugacy special case, could appear in these sources. The full statement of Theorem 1 cannot: it contains the circulant Hadamard conjecture, which was open until 2026.

## Searches
- [GitHub code and repository searches by the root agent](github-root-searches.txt), 6 December 2026, 23:29–23:31 UTC.
  - The positive control `gh search repos butson` listed `acprk/butson-hadamard-prime-once`.
  - Relevant hits:
    - `openai/math` `OAI/Combinatorics/Ryser`: Ryser's hypergraph covering conjecture. Unrelated.
    - OpenAI circulant Hadamard sources and mirrors (`plasma-ai/erdos`, `VladimirReshetnikov/ProveIt`, `google-deepmind/formal-conjectures`): the Menon case only.
    - `zacherywalter/difference-sets`: a small search program. Unrelated.
- Hexagon RSS feed (`rss/all`, 50 newest items through 6 December 2026, 23:16 UTC): no difference-set paper.
- [Search for the sign theorem](search-sign-theorem.md): Hexagon, aiXiv, arXiv, GitHub, Gordon's repository and the open surveys.
- [Search on McFarland parameters](search-mcfarland.md): Gordon's data, Leung–Schmidt and the McFarland-family literature.
- [Search for the statement "n divides v"](search-n-divides-v.md):
  - opened: Jungnickel–Schmidt "Difference sets: an update", Osifodunrin (2012), Gallardo (2021), Wikipedia, the Hexagon term searches and the `openai/math` preprint list;
  - aiXiv search pages returned only a script shell on that day: NOT PERFORMED then. The release rescan below reached aiXiv.

## Release rescan, 6 December 2026
[Report C](../reports/C-citations-prior-art-2026-12-06.md), Part 2, gives the full log. Verdict: CLEAN.
- **OpenAlex citing works since 2024:** Leung–Ma–Schmidt (2 works) and Turyn (23 works). OpenAlex has no record of the OpenAI preprint; full-text searches since 23 September 2026 were used instead.
- **Semantic Scholar:** rate-limited (HTTP 429), NOT PERFORMED.
- **Hexagon:** seven terms and the RSS feed.
- **aiXiv:** rendered pages.
  - There is no problem page for Ryser's difference-set conjecture.
  - The circulant Hadamard problem is resolved by OpenAI.
  - Lander's conjecture is open, with Giraudin listed as partial progress.
- **arXiv:** export API since 1 September 2026.
- **GitHub:** the positive control passed; code and repository searches, plus the formal-conjectures and formal-papers collections. These hold only Menon statements.
- **Zenodo.**
- **Nearest works, none a priority conflict:**
  - Giraudin (Menon);
  - Schmidt, arXiv 2610.37417 (Menon, order $4p^2$);
  - Johnson, Zenodo 24769057 (signed difference sets);
  - Osele, Zenodo 18812696 (Menon).

## Rescan before public visibility, 7 December 2026, 01:19–01:24 UTC
Verdict: CLEAN. The root agent ran this rescan itself while the repository was private.

- **Hexagon.**
  - Searches for Ryser, Lander, McFarland, "difference set", "cyclic difference" and Turyn returned 15 identifiers; all titles were checked.
  - Relevant: only Giraudin (2611.00102) and Banica's survey "Circulant Hadamard matrices, old and new" (2612.00493). We opened the survey's PDF. Its difference-set section treats two-valued circulant matrices ($N\le4n$), with no statement about general cyclic parameters. The rest are unrelated (Lander as a surname, representation theory, permanents, Golay pairs, difference matrices).
  - RSS feed: 50 newest items through 7 December 2026, 01:16 UTC. No difference-set paper.
- **aiXiv.**
  - Searches for Ryser, Lander, "difference set" and McFarland. Every December 2026 hit and the November difference-set hits were opened by identifier (29 pages).
  - Relevant: only Giraudin (2611.00632).
  - Two identifiers (2612.02969, 2612.05709) returned the site's generic page: title NOT CHECKED.
- **GitHub** ([log](github-prepublic-rescan.txt)).
  - The positive control `gh search repos butson` listed `acprk/butson-hadamard-prime-once`.
  - Code searches: "Ryser difference conjecture", "McFarland difference cyclic", "Lander conjecture difference". Repository searches: "difference set" and "ryser", by update date.
  - `lefttosolve2/open-math-agents` contains a Lean statement of Lander's conjecture, with no proof.
  - `vibemathing/problem-wikipedia-6281ba2e10cc65af` is a problem template for "Ryser's conjecture", created and last updated on 16 September 2026, with no results.
  - The rest are unrelated: signed difference sets, Singer quadruples, Butson matrices, Ryser's hypergraph and permanent problems.
- **arXiv** (export API, newest first): Ryser AND difference; Lander AND difference; McFarland AND difference; title "difference sets".
  - Nearest: Schmidt's Hadamard difference sets of order $4p^2$ (27 October 2026, Menon parameters), already listed.

## Rescan for version 0.2.0, 7 December 2026, 03:34 UTC
Verdict: CLEAN. Version 0.2.0 makes no new priority claim, so this is a short rescan for work that appeared after the previous one (01:24 UTC).

- **Hexagon.** Searches for Ryser, Lander, McFarland, "difference set" and Turyn returned the same 16 identifiers as before. The RSS feed's 15 newest items include no difference-set paper.
- **aiXiv.** Searches for Ryser, Lander, "difference set" and McFarland returned no identifier missing from the previous rescan.
- **GitHub.** The positive control passed: `gh search repos butson` lists `acprk/butson-hadamard-prime-once`.
  - Repositories updated since 2 December that match "ryser" or "difference set" are unrelated. Among them: a project on Ryser's hypergraph conjecture, `hapybeing/ryser-5-2-projection-barrier`; a Paley-construction implementation, `damarcu27/difference-set-hadamard-matrix`; and the signed-difference-set repositories already seen.
  - Code searches found only items seen before.
- **arXiv** (export API, newest first): Ryser AND difference; Lander AND difference; title "difference sets". Nothing after 29 October 2026 is relevant.

## Rescan for version 0.3.0, 7 December 2026
Verdict: CLEAN. The search looked for earlier statements of Theorems 3 and 4 and Corollary 1.2, and for new versions of the credited work. Before drafting, a separate prior-art lane had read the classical literature on difference sets in groups with a cyclic quotient. It found the image-in-a-quotient principle explicit for nonabelian groups (Turyn, Iiams, Wan, AbuGhneim–Smith, Dillon). It found Giraudin's use of OpenAI's lemma for Menon parameters, but no general form of the sign comparison.

- **GitHub.** The positive control passed (`gh search repos butson`). A code search for `CirculantHadamard` in `openai` returned OpenAI's Lean files, so code search was working.
  - Repository searches: ryser conjecture, difference set, circulant hadamard, mcfarland difference set, lander conjecture, menon difference set. Nothing relevant beyond the credited `teobanica/040` and this repository.
  - Code searches for Lander, Ryser, McFarland and Giraudin terms returned nothing.
- **Hexagon.** The positive control passed: "Hadamard difference" returns 2611.00102. Searches for "difference set", Lander, Ryser, McFarland, Menon and circulant, and the titles of the 2612 listing (2612.00001 to 2612.00652), found no statement of the new results. Giraudin's note is still at version 1.
- **aiXiv API.** The control passed (Giraudin, 2611.00632). Searches for "difference set", Lander, Ryser, McFarland and Menon found only credited work.
- **arXiv.** The export API was rate-limited after one query, and the HTML search was used for the rest. The control passed for 2610.37417. New since the last rescan:
  - **2612.07668** (4 December 2026), "A new family of abelian difference sets disproving the multiplier conjecture". It constructs difference sets with parameters $(p^r(t+1)M,\,p^{r-1}tK,\,p^{r-1}(t-p^{r-1})K)$ in $\mathbb F_p^r	imes C_{(t+1)M}$. Its smallest member is $(765,192,48)$ in $C_3	imes C_{255}$, which Gordon's repository lists as open.
    - In that family a prime divides $n$ but not $v$, so Theorem 4 and Corollary 1.2 do not apply.
    - The coordinator applied Theorem 3 and Lemma 6.2 to 18 members of the family in their groups, and neither excludes any of them. $(765,192,48)$ in $C_3	imes C_{255}$ is not among the 417 exclusions.
  - 2611.39328 (circulant Butson matrices of order $p^2$): not about difference sets.
- **openai/math.** There is still only one circulant Hadamard preprint, and no sequel.

## Rescan before tagging
If the tag is more than 7 days after 7 December 2026, rescan again and record it here.
