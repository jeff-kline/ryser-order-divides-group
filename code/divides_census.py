"""Census of difference-set parameters with n = k - lambda > 1 dividing v (paper Lemma 3.1).

Usage: python -I code/divides_census.py [path/to/ds.json]   (default data/ds.json)
 (a) all (v,k,lambda), v <= 200000, by brute force over n = m^2, lambda | m^2(m^2-1);
     shape check against Lemma 3.1; classification; cross-check by direct enumeration for v <= 20000.
 (b) Gordon's cyclic keys with n > 1 and n | v, by status.
 (c) the interior examples.
"""
import collections
import hashlib
import json
import math
import re
import sys
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parent.parent
PIN = "94324d16db357e77c1fda82d2ecccaf458373f1350ac163d8aa3b36a53feb062"
VMAX = 200000
VDIRECT = 20000


def divisors(n):
    out, d = [], 1
    while d * d <= n:
        if n % d == 0:
            out.append(d)
            if d * d != n:
                out.append(n // d)
        d += 1
    return sorted(out)


def classify(m, A):
    """Complement-reduce A (A <-> (m^2-1)/A) to [1, m-1]; return (class, reduced A)."""
    Ar = min(A, (m * m - 1) // A)
    if Ar == m - 1:
        return "Menon", Ar          # m = 2 (A = 1 = m-1) is counted as Menon
    if Ar == 1:
        return "McFarland", Ar
    return "interior", Ar


def main():
    path = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "data" / "ds.json"
    raw = path.read_bytes()
    if hashlib.sha256(raw).hexdigest() != PIN:
        raise SystemExit("ds.json does not match the pinned SHA-256")
    data = json.loads(raw)

    # (a) brute force over n = m^2
    found = {}
    for m in range(2, 400):
        n = m * m
        for lam in divisors(n * (n - 1)):
            v = 2 * n + lam + n * (n - 1) // lam
            k = n + lam
            if v > VMAX:
                continue
            assert lam * (v - 1) == k * (k - 1) and k - lam == n
            if v % n == 0 and 1 < k < v - 1:
                found[(v, k, lam)] = m
    # no m >= 400 can contribute: v >= 2n + 2 sqrt(n(n-1)) > 4m^2 - 2
    assert 4 * 400 * 400 - 2 > VMAX
    print(f"(a) brute force: n = m^2, lambda | m^2(m^2-1), v = 2m^2+lambda+m^2(m^2-1)/lambda, k = m^2+lambda")
    print(f"    parameter triples (v,k,lambda) with n | v, 1<k<v-1, v <= {VMAX}: {len(found)}")
    cnt = collections.Counter()
    reps = collections.Counter()
    ms = collections.defaultdict(set)
    for (v, k, lam), m in found.items():
        # Lemma 3.1 shape
        assert lam % m == 0
        A = lam // m
        assert (m * m - 1) % A == 0 and (A * A - 1) % m == 0 and math.gcd(A, m) == 1
        assert k == m * (m + A) and v == m * ((m + A) ** 2 - 1) // A
        cls, Ar = classify(m, A)
        par = "even" if m % 2 == 0 else "odd"
        cnt[(cls, par)] += 1
        if A == Ar:                 # one representative per complementary pair (A <= A')
            reps[(cls, par)] += 1
        ms[cls].add(m)
    print("    every triple has the shape lambda = mA, A | m^2-1, m | A^2-1, k = m(m+A), v = m((m+A)^2-1)/A")
    print("    class       parity  triples  complement-reduced (A <= m-1)")
    for cls in ("Menon", "McFarland", "interior"):
        for par in ("even", "odd"):
            print(f"    {cls:<10}  {par:<6}  {cnt[(cls, par)]:>7}  {reps[(cls, par)]:>7}")
    print(f"    total triples {sum(cnt.values())}, complement-reduced {sum(reps.values())}")
    print(f"    distinct m: Menon {len(ms['Menon'])}, McFarland {len(ms['McFarland'])}, interior {len(ms['interior'])}")
    print(f"    complement closure: {all((v, v - k, v - 2 * k + lam) in found for (v, k, lam) in found)}")

    # direct enumeration: all v <= 20000 and k <= v/2
    direct = set()
    for v in range(4, VDIRECT + 1):
        k = np.arange(2, v // 2 + 1, dtype=np.int64)
        kk = k * (k - 1)
        ok = (kk % (v - 1)) == 0
        for kv in k[ok]:
            kv = int(kv)
            lam = kv * (kv - 1) // (v - 1)
            n = kv - lam
            if n > 1 and v % n == 0 and 1 < kv < v - 1:
                direct.add((v, kv, lam))
    low = {t for t in found if t[0] <= VDIRECT and t[1] <= t[0] - t[1]}
    print(f"    direct enumeration, v <= {VDIRECT}, k <= v/2, lambda = k(k-1)/(v-1): {len(direct)} triples")
    print(f"    brute-force triples with v <= {VDIRECT}, k <= v/2: {len(low)}; identical sets: {direct == low}")
    assert direct == low

    # (b) Gordon's cyclic keys
    st = collections.Counter()
    rows = []
    for key, val in data.items():
        mm = re.fullmatch(r"DS\((\d+),(\d+),(\d+),\[(\d+)\]\)", key)
        if not mm:
            continue
        v, k, lam, g = map(int, mm.groups())
        if g != v:
            continue
        n = k - lam
        if n > 1 and v % n == 0:
            st[val.get("status")] += 1
            rows.append((v, k, lam, val.get("status")))
    print()
    print("(b) Gordon cyclic keys DS(v,k,lambda,[v]) with n > 1 and n | v: %d" % len(rows))
    print("    by status:", {s: st[s] for s in ("All", "Yes", "No", "Open")}, "other:",
          {s: c for s, c in st.items() if s not in ("All", "Yes", "No", "Open")})
    small = [r for r in rows if r[0] <= VMAX]
    inside = sum((v, k, lam) in found or (v, v - k, v - 2 * k + lam) in found for v, k, lam, _ in small)
    print(f"    keys with v <= {VMAX}: {len(small)}, all in the census of (a): {inside == len(small)} ({inside})")
    print(f"    largest v among the keys: {max(r[0] for r in rows)}")
    print("    class x status:")
    cs = collections.Counter()
    for v, k, lam, s in rows:
        t = found.get((v, k, lam))
        m = t if t else math.isqrt(k - lam)
        assert m * m == k - lam
        cs[(classify(m, lam // m)[0], s)] += 1
    for key in sorted(cs):
        print(f"      {key[0]:<10} {key[1]:<5} {cs[key]}")
    print("    Open keys:")
    for v, k, lam, s in sorted(rows):
        if s == "Open":
            m = math.isqrt(k - lam)
            print(f"      ({v},{k},{lam}) m={m} class={classify(m, lam // m)[0]}")

    # (c) interior examples
    print()
    print("(c) interior examples in the census:")
    for t in ((320, 88, 24), (1350, 285, 60)):
        m = found[t]
        A = t[2] // m
        print(f"    {t}: m={m}, A={A}, class={classify(m, A)[0]}, in census: {t in found}")
    inter = sorted((t for t in found if classify(found[t], t[2] // found[t])[0] == "interior"
                    and t[1] <= t[0] - t[1]))
    print(f"    interior triples with k <= v/2: {len(inter)}; smallest five: {inter[:5]}")


if __name__ == "__main__":
    main()
