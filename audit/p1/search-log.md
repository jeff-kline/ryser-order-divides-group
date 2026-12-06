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

## Rescan before tagging
To be recorded here, within 7 days before the tag.
