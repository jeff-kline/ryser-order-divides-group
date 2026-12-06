"""Sign-comparison criterion (Corollary 4.2 of the paper) applied to every cyclic key of Gordon's ds.json.

Usage: python -I code/sign_table.py [path/to/ds.json]   (default data/ds.json)
Ported from coordinator/sign_criterion.py, sign_criterion_lib.py and control_count.py.
"""
import collections
import hashlib
import json
import math
import re
import sys
from pathlib import Path

from sympy import factorint

ROOT = Path(__file__).resolve().parent.parent
PIN = "94324d16db357e77c1fda82d2ecccaf458373f1350ac163d8aa3b36a53feb062"


def vp(x, p):
    c = 0
    while x and x % p == 0:
        x //= p
        c += 1
    return c


def selfconj(l, w):
    x = 1
    for _ in range(w):
        x = x * l % w
        if x == w - 1:
            return True
        if x == 1:
            return False
    return False


def signs(v, k, m, r):
    e = vp(v, r)
    if m % r == 0:
        if vp(m * m, r) > e:
            return None
        return {s for s in (1, -1) if (k - s * m) % (r ** e) == 0}
    return {s for s in (1, -1) if (k - s * m) % r == 0}


def excluded(v, k, lam):
    n = k - lam
    m = math.isqrt(n)
    if m * m != n or m < 2:
        return None
    pr = [r for r in sorted(factorint(v)) if r > 2]
    mp = sorted(factorint(m))
    for i, p in enumerate(pr):
        for q in pr[i + 1:]:
            kind = "classical" if (m % p and m % q) else "new"
            sp, sq = signs(v, k, m, p), signs(v, k, m, q)
            if not sp or not sq or len(sp) != 1 or len(sq) != 1:
                continue
            if not all(selfconj(l, p * q) for l in mp if l not in (p, q)):
                continue
            if sp != sq:
                return (p, q, kind, next(iter(sp)), next(iter(sq)))
    return None


def is_singer(v, k):
    """(v,k) or its complement is ((q^(d+1)-1)/(q-1), (q^d-1)/(q-1)), q a prime power, d>=2."""
    for kk in (k, v - k):
        for d in range(2, 60):
            q = round(v ** (1.0 / d))
            for qq in range(max(2, q - 2), q + 3):
                if (qq ** (d + 1) - 1) // (qq - 1) == v and (qq ** d - 1) // (qq - 1) == kk:
                    f = factorint(qq)
                    if len(f) == 1:
                        return True
    return False


def main():
    path = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "data" / "ds.json"
    raw = path.read_bytes()
    if hashlib.sha256(raw).hexdigest() != PIN:
        raise SystemExit("ds.json does not match the pinned SHA-256")
    d = json.loads(raw)
    tally = collections.Counter()
    bad, rows = [], []
    ctl = collections.Counter()
    ctl_rows = []
    for key, val in d.items():
        mm = re.fullmatch(r"DS\((\d+),(\d+),(\d+),\[(\d+)\]\)", key)
        if not mm:
            continue
        v, k, lam, g = map(int, mm.groups())
        if g != v:
            continue
        st = val.get("status")
        ex = excluded(v, k, lam)
        tally[(st, bool(ex))] += 1
        if ex and st not in ("No", "Open"):
            bad.append((v, k, lam, st, ex))
        if ex and st == "Open":
            rows.append((v, k, lam, ex))
        # control: known cyclic DS (status All/Yes) with square order and an applicable pair
        if st in ("All", "Yes"):
            n = k - lam
            m = math.isqrt(n)
            if m * m != n or m < 2:
                ctl["nonsquare"] += 1
                continue
            pr = [r for r in sorted(factorint(v)) if r > 2]
            mp = sorted(factorint(m))
            app = 0
            for i, p in enumerate(pr):
                for q in pr[i + 1:]:
                    sp, sq = signs(v, k, m, p), signs(v, k, m, q)
                    if sp and sq and len(sp) == 1 and len(sq) == 1 and all(
                            selfconj(l, p * q) for l in mp if l not in (p, q)):
                        app += 1
            if app:
                ctl["applicable"] += 1
                ctl_rows.append((v, k, lam, math.gcd(v, n), is_singer(v, k)))
            else:
                ctl["square-not-applicable"] += 1

    print("ds.json sha256", PIN)
    print("(status, excluded-by-criterion):",
          {f"{s}/{b}": c for (s, b), c in sorted(tally.items(), key=lambda t: (str(t[0][0]), t[0][1]))})
    print()
    print("Excluded parameter sets listed Open in Gordon's repository")
    print("v\tk\tlambda\tn\tm\tgcd(v,n)\tp\tq\ts_p\ts_q\toutside primes of m (self-conjugate mod pq)\tkind")
    for v, k, lam, (p, q, kind, sp, sq) in sorted(rows):
        n = k - lam
        m = math.isqrt(n)
        out = ",".join(f"{l}:{'sc' if selfconj(l, p * q) else 'nsc'}" for l in sorted(factorint(m)) if l not in (p, q))
        print(f"{v}\t{k}\t{lam}\t{n}\t{m}\t{math.gcd(v, n)}\t{p}\t{q}\t{sp:+d}\t{sq:+d}\t{out or '-'}\t{kind}")
    print()
    c = collections.Counter(r[3][2] for r in rows)
    print("Excluded Open rows:", len(rows))
    print("by kind: classical", c["classical"], "new", c["new"])
    print("with gcd(v,n)>1:", sum(math.gcd(r[0], r[1] - r[2]) > 1 for r in rows))
    print("excluded rows with status No:", tally[("No", True)])
    print("CONTROL VIOLATIONS (known DS excluded):", len(bad))
    print()
    print("Control: known cyclic difference sets (status All or Yes) with square order")
    print("  applicable pair:", ctl["applicable"], " square, no applicable pair:", ctl["square-not-applicable"],
          " nonsquare order:", ctl["nonsquare"])
    print("  applicable with gcd(v,n)=1:", sum(r[3] == 1 for r in ctl_rows),
          " with Singer parameters:", sum(r[4] for r in ctl_rows))
    print("  violations among them:", len(bad))
    print("  smallest and largest v among the applicable:", min(r[0] for r in ctl_rows), max(r[0] for r in ctl_rows))


if __name__ == "__main__":
    main()
