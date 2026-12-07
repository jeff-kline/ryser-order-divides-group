"""Theorem 3 (sign comparison in groups with a cyclic quotient) and Lemma 6.2 (Turyn's parity
lemma with a cyclic Sylow 2-subgroup) applied to every noncyclic abelian key of Gordon's ds.json.

Usage: python -I code/group_table.py [path/to/ds.json] [--tsv path]   (default data/ds.json)

An abelian group is given by its invariant factors.  For an odd prime r, x_r is the largest
r-adic valuation among them, so that G has a cyclic quotient of order r^x_r and of no larger
r-power order.  A key with n = m^2 > 1 is excluded by Theorem 3 if some set S of odd primes
of v, with 2 <= |S| <= 6, satisfies:
  x_r >= max(1, 2 nu_r(m)) and r^nu_r(v) | k - s_r m for each r in S (the sign s_r);
  the signs are not all equal;
  every prime of m outside S, including 2, has a power congruent to -1 modulo prod(S).
The witness is "classical" if some such S contains no prime of m, and "new" otherwise.
Lemma 6.2 excludes a key if t = nu_2(m) >= 1, nu_2(k) = t or nu_2(v-k) = t, and the Sylow
2-subgroup is cyclic (exactly one even invariant factor).
Tags, for comparison only: LMS = n is a power of a prime p > 3 with a cyclic Sylow p-subgroup
(Leung-Ma-Schmidt 2004); T6 = Turyn's self-conjugacy bound (as in ryser_lib.classical) fails
in some cyclic quotient C_w, w | exp(G).
"""
import collections
import hashlib
import itertools
import json
import math
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from ryser_lib import factor, sc  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
PIN = "94324d16db357e77c1fda82d2ecccaf458373f1350ac163d8aa3b36a53feb062"
KEY = re.compile(r"DS\((\d+),(\d+),(\d+),\[([\d,]+)\]\)")
MAXS = 6


def nu(x, p):
    e = 0
    while x and x % p == 0:
        x //= p
        e += 1
    return e


def odd_order_mod(a, r):
    o = r - 1
    for p in factor(o):
        while o % p == 0 and pow(a, o // p, r) == 1:
            o //= p
    return o


def minus_one_power(ell, S):
    """Some power of ell is -1 modulo prod(S), for distinct odd primes S not dividing ell."""
    z0 = None
    for r in S:
        o = odd_order_mod(ell % r, r)
        if o % 2:
            return False
        z = nu(o, 2)
        if z0 is None:
            z0 = z
        elif z != z0:
            return False
    return True


def signs(v, k, m, inv):
    fv = factor(v)
    out = {}
    for r in fv:
        if r == 2:
            continue
        x = max(nu(i, r) for i in inv)
        if x < max(1, 2 * nu(m, r)):
            continue
        for s in (1, -1):
            if (k - s * m) % (r ** fv[r]) == 0:
                out[r] = s
    return out


def witnesses(v, k, m, inv):
    sg = signs(v, k, m, inv)
    fm = factor(m)
    prim = sorted(sg)
    found = []
    for size in range(2, MAXS + 1):
        for S in itertools.combinations(prim, size):
            if len({sg[r] for r in S}) < 2:
                continue
            if all(ell in S or minus_one_power(ell, S) for ell in fm):
                found.append((S, tuple(sg[r] for r in S)))
    return found


def lemma_turyn(v, k, m, inv):
    t = nu(m, 2)
    if t < 1 or nu(v, 2) < t:
        return False
    if sum(1 for i in inv if i % 2 == 0) != 1:
        return False
    return nu(k, 2) == t or nu(v - k, 2) == t


def divisors(n):
    ds = [1]
    for p, e in factor(n).items():
        ds = [d * p ** i for d in ds for i in range(e + 1)]
    return sorted(ds)


def t6_quotient(v, m, inv):
    ex = 1
    for i in inv:
        ex = math.lcm(ex, i)
    fm = factor(m)
    for w in divisors(ex):
        if w == 1:
            continue
        parts = [(r, r ** e) for r, e in factor(w).items()]
        t, ov = 1, 0
        for ell, a in fm.items():
            if sc(ell, parts):
                t *= ell ** a
                ov += any(r == ell for r, _ in parts)
        if t > (v // w) * 2 ** max(0, ov - 1):
            return True
    return False


def lms(v, m, inv):
    f = factor(m)
    if len(f) != 1:
        return False
    p = next(iter(f))
    return p > 3 and v % p == 0 and sum(1 for i in inv if i % p == 0) == 1


def main():
    args = sys.argv[1:]
    tsv = None
    if "--tsv" in args:
        i = args.index("--tsv")
        tsv = Path(args[i + 1])
        del args[i:i + 2]
    path = Path(args[0]) if args else ROOT / "data" / "ds.json"
    raw = path.read_bytes()
    if hashlib.sha256(raw).hexdigest() != PIN:
        raise SystemExit("ds.json does not match the pinned SHA-256")
    d = json.loads(raw)

    tally = collections.Counter()
    turyn = collections.Counter()
    violations = []
    excl = []
    open_by_set = collections.Counter()
    for key, rec in d.items():
        v, k, lam, inv = KEY.fullmatch(key).groups()
        v, k, lam = int(v), int(k), int(lam)
        inv = tuple(int(x) for x in inv.split(","))
        n = k - lam
        m = math.isqrt(n)
        if m * m != n or m < 2:
            continue
        st = rec["status"]
        cyc = len(inv) == 1
        if st == "Open" and not cyc:
            open_by_set[(v, k, lam)] += 1
        W = witnesses(v, k, m, inv)
        T = lemma_turyn(v, k, m, inv)
        tally[(st, "cyclic" if cyc else "noncyclic", bool(W))] += 1
        turyn[(st, "cyclic" if cyc else "noncyclic", T)] += 1
        if (W or T) and st in ("Yes", "All"):
            violations.append(key)
        if W and st == "Open" and not cyc:
            fm = factor(m)
            classical = [w for w in W if not any(r in fm for r in w[0])]
            S, sg = (classical or W)[0]
            excl.append(dict(key=key, v=v, k=k, lam=lam, m=m, inv=inv, nv=v % n == 0, S=S, sg=sg,
                             kind="classical" if classical else "new",
                             lms=lms(v, m, inv), t6=t6_quotient(v, m, inv)))

    print("ds.json sha256", PIN)
    print("keys with square order n>1, by (status, group, excluded by Theorem 3):")
    for kk in sorted(tally):
        print(" ", kk, tally[kk])
    print("keys excluded by Lemma 6.2 (cyclic Sylow 2-subgroup), by (status, group):")
    for kk in sorted(turyn):
        if kk[2]:
            print(" ", kk[:2], turyn[kk])
    print("CONTROL: existing difference sets (Yes or All) excluded:", len(violations), violations[:5])
    print()
    sets = collections.defaultdict(list)
    for e in excl:
        sets[(e["v"], e["k"], e["lam"])].append(e)
    print("Theorem 3 excludes", len(excl), "noncyclic abelian keys listed Open, in", len(sets), "parameter sets")
    print("  with n | v:", sum(e["nv"] for e in excl), "keys in", sum(1 for s in sets.values() if s[0]["nv"]), "sets")
    print("  kind: classical", sum(e["kind"] == "classical" for e in excl), " new", sum(e["kind"] == "new" for e in excl))
    print("  sets with every excluded key new:", sum(all(e["kind"] == "new" for e in s) for s in sets.values()))
    print("  also excluded by LMS:", sum(e["lms"] for e in excl), " by T6 in a cyclic quotient:", sum(e["t6"] for e in excl),
          " by either:", sum(e["lms"] or e["t6"] for e in excl))
    print("  excluded by neither:", sum(not (e["lms"] or e["t6"]) for e in excl),
          " of them new:", sum(not (e["lms"] or e["t6"]) and e["kind"] == "new" for e in excl))
    print("  parameter sets with every Open noncyclic key excluded:",
          sum(len(s) == open_by_set[ks] for ks, s in sets.items()))
    print()
    print("n | v keys:")
    for e in excl:
        if e["nv"]:
            print(" ", e["key"], "m", e["m"], "S", e["S"], "signs", e["sg"], e["kind"],
                  "LMS" if e["lms"] else "", "T6" if e["t6"] else "")
    lines = ["v\tk\tlambda\tm\tn|v\topen_noncyclic_keys\texcluded_keys\tS\tsigns\tkind\tLMS_or_T6_keys\texcluded_invariant_factors"]
    for (v, k, lam), s in sorted(sets.items()):
        e0 = s[0]
        kind = "new" if all(e["kind"] == "new" for e in s) else ("classical" if all(e["kind"] == "classical" for e in s) else "mixed")
        lines.append("\t".join(map(str, [
            v, k, lam, e0["m"], "yes" if e0["nv"] else "no", open_by_set[(v, k, lam)], len(s),
            ",".join(map(str, e0["S"])), ",".join(f"{x:+d}" for x in e0["sg"]), kind,
            sum(e["lms"] or e["t6"] for e in s),
            " ".join("[" + ",".join(map(str, e["inv"])) + "]" for e in s)])))
    if tsv:
        tsv.write_text("\n".join(lines) + "\n")
    else:
        print("\n".join(lines))


if __name__ == "__main__":
    main()
