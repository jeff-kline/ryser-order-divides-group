"""Shared exact routines: square-order sign tests,
Turyn T6/T8, Leung-Schmidt field-descent bound, and the control assertions."""
import argparse
import csv
import hashlib
import itertools
import json
import math
import os
import subprocess
import sys
import tempfile
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent


def sieve(limit):
    flags = bytearray([1]) * (limit + 1)
    for p in range(2, math.isqrt(limit) + 1):
        if flags[p]:
            flags[p*p::p] = bytes((limit - p*p) // p + 1)
    return [p for p in range(2, limit + 1) if flags[p]]


SMALL = sieve(14000)


@lru_cache(50000)
def factor(n):
    if n < 1:
        raise ValueError(n)
    f = {}
    for p in SMALL:
        if p * p > n:
            break
        if n % p == 0:
            e = 0
            while n % p == 0:
                e += 1
                n //= p
            f[p] = e
    else:
        if n > SMALL[-1] ** 2:
            raise ValueError("increase trial-prime range")
    if n > 1:
        f[n] = 1
    return f


def divisors(f):
    ds = [1]
    for p, e in f.items():
        ds = [d * p**i for d in ds for i in range(e + 1)]
    return ds


def val(n, p):
    assert n > 0
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


@lru_cache(120000)
def order_two_part(ell, r):
    """v2(ord_r(ell)) at odd prime r. The odd r-power lift preserves it."""
    z = r-1
    while z % 2 == 0:
        z //= 2
    y = pow(ell, z, r)
    s = 0
    while y != 1:
        y = y * y % r
        s += 1
    return s


def sc(ell, parts):
    common = None
    for r, power in parts:
        if r == ell or power == 2:
            continue
        if r == 2:
            if ell % power != power-1:
                return False
            s = 1
        else:
            s = order_two_part(ell, r)
        if s == 0 or (common is not None and s != common):
            return False
        common = s
    return True


def subsets(seq):
    for size in range(len(seq) + 1):
        yield from itertools.combinations(seq, size)


def parameters(m, lam):
    k = m*m + lam
    v, remainder = divmod((k-m)*(k+m), lam)
    assert remainder == 0 and 1 < k < v-1
    # Factor the contracted factors, so factoring v itself is unnecessary.
    g = math.gcd(k-m, k+m)
    fv = Counter(factor((k-m)//g))
    fv.update(factor((k+m)//g))
    fv.update({r: 2*e for r, e in factor(g).items()})
    fv.subtract(factor(lam))
    assert min(fv.values()) >= 0
    fv = dict(+fv)
    assert math.prod(p**e for p, e in fv.items()) == v
    return v, k, fv


def local_signs(m, k, fv):
    fm = factor(m)
    signs = {-1: [], 1: []}
    auxiliaries = []
    for r, e in fv.items():
        a = fm.get(r, 0)
        if 2*a > e:
            continue
        if a and r != 2:
            auxiliaries.append(r)  # Theorem 2: S consists of odd primes
        if r != 2:
            for s in (-1, 1):
                if (k-s*m) % r**e == 0:
                    signs[s].append(r)
    return signs, auxiliaries


def sign_witness(m, k, fv, pair_only=False):
    fm = factor(m)
    signs, auxiliaries = local_signs(m,k,fv)
    for p, q in itertools.product(signs[1], signs[-1]):
        extra = [] if pair_only else sorted(set(auxiliaries) - {p, q})
        for add in subsets(extra):
            S = (p,q) + add
            if all(ell in S or sc(ell, [(r,r) for r in S]) for ell in fm):
                return S
    return ()


def classical(v, k, m, fv):
    """Dyadic Turyn, then the self-conjugacy divisor bound, incl. coprime case."""
    fm = factor(m)
    if 2 in fm and fv.get(2, 0) >= fm[2] and val(k, 2) == fm[2]:
        return 'T8'
    # h = v/w. A violation has h < m. Generate only these indices.
    def indices(items, idx, h, parts):
        if idx == len(items):
            yield h, parts
            return
        r,e = items[idx]
        power = r**e
        for _ in range(e+1):
            if h >= m:
                break
            yield from indices(items, idx+1, h, parts + ([(r,power)] if power > 1 else []))
            h *= r
            power //= r
    for h, parts in indices(tuple(fv.items()), 0, 1, []):
        if not parts:
            continue
        t, overlaps = 1, 0
        for ell, a in fm.items():
            if sc(ell, parts):
                t *= ell**a
                overlaps += any(r == ell for r, power in parts)
        if t > h * 2**max(0, overlaps-1):
            return f'T6[{v//h},{t}]'
    return ''


@lru_cache(50000)
def order_at_prime(q,r):
    order = r-1
    for p in factor(order):
        while order % p == 0 and pow(q, order//p, r) == 1:
            order //= p
    return order


def field_divisor(fv, fm):
    """Leung–Schmidt (2005), Definition 2.6, evaluated component by component."""
    orders = {}
    for q in fm:
        order = 2 if 2 in fv and q % 4 == 3 else 1
        for r in fv:
            if r != 2 and r != q:
                order = math.lcm(order,order_at_prime(q,r))
        orders[q] = order
    result = {}
    for r,c in fv.items():
        for b in range(1,c+1):
            if b == c or all((r == q and (r,b) != (2,1)) or
                             (r != q and pow(q,j,r**(b+1)) != 1)
                             for q,j in orders.items()):
                result[r] = b
                break
    return result


def field_bound(fv,m):
    """Smallest Thm 4.3 upper bound on n over all coprime direct factors."""
    fm = factor(m)
    assert set(fm) & set(fv)
    ff = field_divisor(fv,fm)
    bound = Fraction(1,4)
    for r,c in fv.items():
        b = ff[r]
        contribution = Fraction(r**(b+1),r-1)
        if r not in fm:
            contribution = min(contribution,r**c)
        bound *= contribution
    return bound


def polychoices():
    out = []
    for i,j,h in itertools.product(range(3),range(2),range(2)):
        def poly(x, i=i, j=j, h=h):
            return x**i * (x-1)**j * (x+1)**h
        def co(x):
            return x**(2-i) * (x-1)**(1-j) * (x+1)**(1-h)
        d1 = math.gcd(*(poly(x) for x in range(2,7)))
        d2 = math.gcd(*(co(x) for x in range(2,7)))
        for u in divisors(factor(d2)):
            for d in divisors(factor(d1)):
                if math.gcd(u,d) != 1:
                    continue
                key = (i,j,h,Fraction(u,d))
                partner = (2-i,1-j,1-h,Fraction(d,u))
                if key < partner:
                    out.append(key)
    return sorted(out)


def polylabel(spec):
    i,j,h,c = spec
    terms = (['m' if i == 1 else 'm²'] if i else []) + (['(m−1)'] if j else []) + (['(m+1)'] if h else [])
    prefix = str(c.numerator) if c.numerator != 1 or not terms else ''
    suffix = '/' + str(c.denominator) if c.denominator != 1 else ''
    return prefix + ''.join(terms) + suffix


def polyvalue(m,spec):
    i,j,h,c = spec
    n,rem = divmod(c.numerator*m**i*(m-1)**j*(m+1)**h,c.denominator)
    assert not rem
    return n


def table(headers, rows):
    def line(items):
        print('| ' + ' | '.join(map(str, items)) + ' |')
    line(headers)
    line(['---']*len(headers))
    for row in rows:
        line(row)


def load_database(path):
    raw = path.read_bytes()
    digest = hashlib.sha256(raw).hexdigest()
    if digest != '94324d16db357e77c1fda82d2ecccaf458373f1350ac163d8aa3b36a53feb062':
        raise ValueError('Gordon database does not match the pinned revision')
    return json.loads(raw)


def lookup(data, v, k, m):
    k0 = min(k,v-k)
    return data.get(f'DS({v},{k0},{k0-m*m},[{v}])', {})



def controls():
    assert field_divisor(factor(165**2),factor(165)) == {3:1,5:2,11:2}
    for ell in (2,3,5,7,11,13,17):
        for w in range(2,151):
            w0 = w
            while w0 % ell == 0:
                w0 //= ell
            brute = w0<=2 or any(pow(ell,j,w0)==w0-1 for j in range(1,w0+1))
            assert brute == sc(ell,[(p,p**e) for p,e in factor(w).items()])
    # Known Singer planes of square order and points/hyperplanes in PG(3,q).
    for b in (2,3,4,5,7,8,9,11,13,16,17,19,23,25,31):
        for lam in (1,b+1):
            v,k,fv = parameters(b,lam)
            assert not sign_witness(b,k,fv) and not classical(v,k,b,fv)
    for m,lam,side,primes in ((15,210,-1,{3,5}),(31,32,1,{13,37})):
        v,k,fv = parameters(m,lam)
        signs,_ = local_signs(m,k,fv)
        assert set(signs[side])==primes and not signs[-side]
        assert all(ell in primes or sc(ell,[(r,r) for r in primes]) for ell in factor(m))
    # Independent modular-power and direct-factor computation for the three
    # database-open McFarland keys (small odd conductors).
    for m in (33,35,57):
        v,k,fv = parameters(m,m)
        fm = factor(m)
        f = 1
        for r,c in fv.items():
            good = []
            for b in range(1,c+1):
                satisfies = True
                for q in fm:
                    w = math.prod(p for p in fv if p!=q)
                    d = next(j for j in range(1,w+1) if pow(q,j,w)==1)
                    satisfies &= r==q or b==c or pow(q,d,r**(b+1))!=1
                if satisfies:
                    good.append(b)
            f *= r**min(good)
        bounds = []
        for h in divisors(fv):
            if math.gcd(h,v//h)==math.gcd(h,m)==1:
                g = math.gcd(f,v//h)
                phi = sum(math.gcd(i,g)==1 for i in range(1,g+1))
                bounds.append(Fraction(h*g*g,4*phi))
        assert min(bounds)==field_bound(fv,m) and min(bounds)>=m*m
    return "controls passed"
