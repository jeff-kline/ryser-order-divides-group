"""Cyclic McFarland parameters (m^2(m+2), m(m+1), m): sign test, Turyn T6/T8, Leung-Schmidt bound, Gordon calibration.

Usage: python -I code/mcfarland.py [path/to/ds.json] [--tsv OUT]
  default ds.json: data/ds.json; default --tsv: evidence/mcfarland-m3000.tsv (per-m rows, not printed).
"""
import csv
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from ryser_lib import (Counter, classical, controls, factor, field_bound, field_divisor,  # noqa: E402
                       load_database, local_signs, lookup, parameters, sign_witness, table)

ROOT = HERE.parent
LIMIT = 3000


def main():
    argv = sys.argv[1:]
    tsv = ROOT / "evidence" / "mcfarland-m3000.tsv"
    if "--tsv" in argv:
        i = argv.index("--tsv")
        tsv = Path(argv[i + 1])
        del argv[i:i + 2]
    src = Path(argv[0]) if argv else ROOT / "data" / "ds.json"
    data = load_database(src)

    # 1. the table for 2 <= m <= 3000, plus the per-m TSV
    stats = {}
    with open(tsv, "w", newline="") as fh:
        w = csv.writer(fh, delimiter="\t", lineterminator="\n")
        w.writerow(("family", "m", "v", "k", "lambda", "plus", "minus", "sign_witness", "turyn",
                    "database", "comment", "LS_upper_bound"))
        for m in range(2, LIMIT + 1):
            v, k, fv = parameters(m, m)
            t = classical(v, k, m, fv)
            pair = bool(sign_witness(m, k, fv, True))
            witness = sign_witness(m, k, fv)
            multi = bool(witness)
            if m % 2:
                assert multi  # Theorem 2 excludes every odd m >= 3
            else:
                assert classical(v, k, m, fv)  # Lemma 5.1 (Turyn T8) excludes every even m
            nonpp = len(factor(m)) > 1
            bound = field_bound(fv, m)
            field_hit = bound < m * m
            row = stats.setdefault('non-prime-power' if nonpp else 'prime power', [0] * 8)
            for i, b in enumerate((1, pair, multi, bool(t), multi and not t, multi or bool(t), field_hit,
                                   multi and not (t or field_hit))):
                row[i] += b
            signs, _ = local_signs(m, k, fv)
            db = lookup(data, v, k, m)
            p = lambda seq: ','.join(map(str, seq))
            w.writerow(("McFarland", m, v, k, m, p(signs[1]), p(signs[-1]), p(witness), t,
                        db.get('status', ''), db.get('comment', ''), bound))
    print(f"Cyclic McFarland parameters (m^2(m+2), m(m+1), m), 2 <= m <= {LIMIT}")
    table(('m', 'Total', 'Two primes', 'Several primes', 'Turyn tests', 'Sign only vs Turyn', 'Union',
           'LS bound', 'Sign beyond both'), [(label, *row) for label, row in stats.items()])
    npp, pp = stats['non-prime-power'], stats['prime power']
    print()
    print(f"paper table: prime power total {pp[0]} Turyn excludes {pp[3]} Turyn misses {pp[0]-pp[3]} "
          f"Turyn and LS miss {pp[7]}")
    print(f"paper table: not a prime power total {npp[0]} Turyn excludes {npp[3]} Turyn misses {npp[0]-npp[3]} "
          f"Turyn and LS miss {npp[7]}")
    print("Theorem 2 (odd primes) excludes every odd m >= 3, and Turyn's tests exclude every even m (both asserted)")

    # 2. calibration against Gordon's cyclic McFarland keys with m <= 88
    keys = {}
    for m in range(2, LIMIT + 1):
        v, k, fv = parameters(m, m)
        row = lookup(data, v, k, m)
        if row:
            keys[m] = (v, k, fv, row)
    print()
    print(f"Gordon cyclic McFarland keys: {len(keys)} (all m <= {max(keys)}); status counts "
          f"{dict(sorted(Counter(r[3]['status'] for r in keys.values()).items()))}")
    cal = [(m, r[3]['comment'], classical(r[0], r[1], m, r[2]))
           for m, r in keys.items() if len(factor(m)) > 1 and sign_witness(m, r[1], r[2], True)]
    print(f"Calibration: {len(cal)} non-prime-power rows where a two-prime sign pair exists and Gordon has a key")
    table(('m', 'Gordon exclusion', 'Independent certificate'), cal)
    assert all(keys[m][3]['status'] == 'No' and c for m, _, c in cal)
    print(f"all {len(cal)} are status No and reproduced by Turyn T6 or T8")
    no = [m for m, r in keys.items() if r[3]['status'] == 'No']
    rep = [m for m in no if classical(keys[m][0], keys[m][1], m, keys[m][2])]
    print(f"All Gordon No keys: {len(no)}; reproduced by T6/T8: {len(rep)}; "
          f"not reproduced: {sorted(set(no) - set(rep))}")
    miss = sorted(set(no) - set(rep))
    print("Gordon No keys not reproduced by T6/T8 (m, Gordon attribution, sign witness):")
    for m in miss:
        print(f"  {m}\t{keys[m][3]['comment']}\t{','.join(map(str, sign_witness(m, keys[m][1], keys[m][2])))}")
    print("every such m has a several-prime sign witness:",
          all(sign_witness(m, keys[m][1], keys[m][2]) for m in miss))

    # 3. Open McFarland keys
    print()
    opn = []
    for m, (v, k, fv, row) in keys.items():
        if row['status'] == 'Open':
            opn.append((m, v, k, m, ', '.join(map(str, sign_witness(m, k, fv))), str(field_bound(fv, m))))
            assert not classical(v, k, m, fv) and not sign_witness(m, k, fv, True)
    print(f"Open McFarland keys: {len(opn)} (m = {[o[0] for o in opn]})")
    table(('m', 'v', 'k', 'lambda', 'S (first two are signed)', 'LS upper bound on m^2'), opn)

    # 4. Leung-Schmidt Example 2.7 and the other control assertions
    print()
    fd = field_divisor(factor(165 ** 2), factor(165))
    assert fd == {3: 1, 5: 2, 11: 2}
    print("Leung-Schmidt Example 2.7: F(165^2, 165) =", fd, "(matches the published example)")
    print(controls())


if __name__ == "__main__":
    main()
