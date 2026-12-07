# Computations for "Ryser's conjecture when the order divides the group order"

Every count in Sections 7, 8 and 11 of the paper is produced here. Run all commands from the repository root with the
interpreter of a virtual environment, always in isolated mode (`-I`). The pinned versions are in `requirements.txt`.
Below, `PY` stands for that interpreter, for example `~/.venvs/claude/bin/python`.

## Data

```sh
sh code/fetch_data.sh        # data/ds.json, about 93 MB, SHA-256 checked
```

`ds.json` is Gordon's La Jolla Difference Set Repository, github.com/dmgordo/difference-sets, revision
`e936aaba9374a96feb02fb2c1e8e5b68b135c421`, SHA-256 `94324d16db357e77c1fda82d2ecccaf458373f1350ac163d8aa3b36a53feb062`
(93216974 bytes). The file is data only; nothing in it is executed. `data/` is not tracked. Every script checks the
hash before reading. Each script takes the path to `ds.json` as its first argument (default `data/ds.json`).

## Scripts

| script | produces | runtime (one core, nice 19) |
| --- | --- | --- |
| `sign_table.py` | the 60 parameter sets excluded from Gordon's Open list (35 classical, 25 new, 34 with gcd(v,n)>1) and the 41-set control with 0 violations | about 30 s |
| `mcfarland.py` | the table for 2 <= m <= 3000, the 14 calibration rows, the Open McFarland keys 33, 35, 57, Leung-Schmidt Example 2.7, and `evidence/mcfarland-m3000.tsv` | about 3 s |
| `divides_census.py` | the census of all (v,k,lambda) with n dividing v, v <= 200000, the direct cross-check for v <= 20000, Gordon's rows by status, the interior examples | about 8 s |
| `group_table.py` | Theorem 3 and Lemma 6.2 applied to every abelian key: 417 Open noncyclic keys in 80 parameter sets (148 new, 18 with n dividing v, 53 also excluded by Leung-Ma-Schmidt or Turyn T6 in a cyclic quotient), 0 of the 1116 existing keys excluded, and `evidence/group-exclusions.tsv` | about 8 s |
| `ryser_lib.py` | shared exact routines (sign witnesses, Turyn T6/T8, Leung-Schmidt bound) | n/a |
| `verify.py` | replays `checks.tsv` and compares each output with `evidence/`, including a byte comparison of the per-m TSV | about 40 s |

```sh
PY -I code/sign_table.py data/ds.json      > evidence/sign_table.log
PY -I code/mcfarland.py data/ds.json       > evidence/mcfarland.log    # also writes evidence/mcfarland-m3000.tsv
PY -I code/divides_census.py data/ds.json  > evidence/divides_census.log
PY -I code/group_table.py data/ds.json --tsv evidence/group-exclusions.tsv > evidence/group_table.log
PY -I code/verify.py data/ds.json          # prints MATCH per check, then ALL MATCH
```

## Notes

- `ryser_lib.py` holds the shared exact routines: the sign witnesses, Turyn's tests T6 and T8, the Leung-Schmidt bound
  and the control assertions.
- `sign_table.py` computes the sign test and the control. The Singer test for the
  41 controls is new: it checks the parameters against ((q^(d+1)-1)/(q-1), (q^d-1)/(q-1)) with q a prime power.
- `mcfarland.py` also reports how many of Gordon's 86 cyclic McFarland "No" keys are reproduced by Turyn T6/T8: 74.
  The other 12 are odd m that Gordon attributes to Schmidt, Schmidt2 or BJL VI.14.19; each has a sign witness.
- Run directly, `mcfarland.py` overwrites `evidence/mcfarland-m3000.tsv`; `verify.py` writes to a temporary file instead.
- Turyn's tests in `ryser_lib.py` are applied to McFarland parameters only. There $\lambda=m$, so the
  condition $\nu_2(\lambda)=\nu_2(m)$ of Lemma 5.1 holds automatically and is not rechecked. Besides the bound of §7
  (which needs $\gcd(w,t)>1$), the code also applies the elementary bound $t\le v/w$ when $\gcd(w,t)=1$. Removing it
  changes no entry of the table for $m\le3000$.
- `group_table.py` reads the largest cyclic quotients of an abelian group from its invariant factors. A key's witness
  is "classical" when some applicable set of primes contains no prime of $m$, and "new" otherwise. The tags LMS
  (n a power of a prime p>3 with a cyclic Sylow p-subgroup) and T6 (Turyn's bound in a cyclic quotient C_w, w dividing
  the exponent) are for comparison only; T6 reuses the arithmetic of `ryser_lib.classical`.
