# Computes the relative class numbers of cyclotomic fields
# h^-(Q(zeta_n)) for n <= NMAX (n!=2 mod 4) via Washington, Thm 4.17:
#   h^- = Q * w * prod_{chi odd} ( -B_{1,chi} / 2 ),  chi over odd primitive characters of conductor | n.
# Grouping by conductor f:  P(f) = prod_{chi odd, cond f} ( -S_chi / (2f) ),  S_chi = sum_a chi(a) a,
# hence  h^-(n) = Q(n) * w(n) * prod_{f | n, f != 2 mod 4} P(f).
# Each Galois orbit of characters of order d contributes the exact integer Res(Phi_d, S(x)),
# S(x) = sum_a a x^{L(a)} (the norm of S_chi); no floating-point rounding of the final result.
import numpy as np
from fractions import Fraction
from math import gcd

NMAX = 4096

try:
    from sage.all import ZZ, PolynomialRing, cyclotomic_polynomial, primitive_root, factor
    _R = PolynomialRing(ZZ, 'x'); _cyc = {}
    def res_cyc(d, coeffs):
        if d not in _cyc: _cyc[d] = _R(cyclotomic_polynomial(d))
        return int(_cyc[d].resultant(_R(coeffs)))
    def prim_root(q): return int(primitive_root(q))
    def fac(n): return [(int(p), int(e)) for p, e in factor(n)]
except ImportError:                      # plain-Python fallback (used only for testing)
    import sympy
    from sympy import symbols, Poly, cyclotomic_poly
    _x = symbols('x')
    def res_cyc(d, coeffs):
        g = Poly(list(reversed(coeffs)), _x)
        return int(sympy.resultant(Poly(cyclotomic_poly(d, _x), _x), g))
    def prim_root(q): return int(sympy.primitive_root(q))
    def fac(n): return [(int(p), int(e)) for p, e in sympy.factorint(n).items()]

def components(f):
    comps = []
    for p, e in fac(f):
        q = p**e
        if p % 2 == 1:
            g = prim_root(q); m = (p-1)*p**(e-1)
            tab = -np.ones(q, dtype=np.int64); x = 1
            for k in range(m): tab[x] = k; x = x*g % q
            comps.append(dict(q=q, m=m, kind='odd', p=p, tab=tab))
        elif e == 2:
            tab = -np.ones(4, dtype=np.int64); tab[1] = 0; tab[3] = 1
            comps.append(dict(q=4, m=2, kind='t2', p=2, tab=tab))
        elif e >= 3:                     # (Z/2^e)^* = <-1> x <5>
            m = 2**(e-2); tA = -np.ones(q, dtype=np.int64); tB = tA.copy()
            for s in (0, 1):
                x = 1 if s == 0 else q-1
                for t in range(m):
                    tA[x] = s; tB[x] = t; x = x*5 % q
            comps.append(dict(q=q, m=2, kind='tA', p=2, tab=tA))
            comps.append(dict(q=q, m=m, kind='tB', p=2, tab=tB))
    return comps

def P_factor(f):
    """prod over odd primitive characters of conductor f of (-B_{1,chi}/2), as a Fraction."""
    if f % 4 == 2 or f < 3: return Fraction(1)
    comps = components(f)
    ms = [c['m'] for c in comps]; r = len(ms)
    E = 1
    for m in ms: E = E*m//gcd(E, m)
    A = np.array([a for a in range(1, f+1) if gcd(a, f) == 1], dtype=np.int64)
    lg = np.array([c['tab'][A % c['q']] for c in comps])
    wgt = np.array([E//m for m in ms], dtype=np.int64)
    N = int(np.prod(ms))
    C = np.array(np.unravel_index(np.arange(N), tuple(ms)))
    L_m1 = (C * wgt[:, None] * lg[:, -1][:, None]).sum(axis=0) % E   # exponent of chi(-1)
    valid = (L_m1 == E//2) if E % 2 == 0 else np.zeros(N, bool)       # odd characters
    for i, c in enumerate(comps):                                     # primitive (conductor exactly f)
        if c['kind'] == 'odd':
            valid &= (C[i] != 0) if c['q'] == c['p'] else (C[i] % c['p'] != 0)
        elif c['kind'] == 't2': valid &= (C[i] == 1)
        elif c['kind'] == 'tB': valid &= (C[i] % 2 == 1)
    Nf = int(valid.sum())
    if Nf == 0: return Fraction(1)
    units = np.array([u for u in range(1, E+1) if gcd(u, E) == 1], dtype=np.int64)
    strides = np.array([int(np.prod(ms[i+1:])) for i in range(r)], dtype=np.int64)
    visited = np.zeros(N, bool); D = 1
    while True:                                                       # one representative per Galois orbit
        todo = np.flatnonzero(valid & ~visited)
        if len(todo) == 0: break
        c = C[:, todo[0]]
        idx = (((units[None, :]*c[:, None]) % np.array(ms)[:, None]) * strides[:, None]).sum(axis=0)
        visited[idx] = True
        h = E
        for i in range(r): h = gcd(h, int(c[i]*wgt[i]))
        d = E//h                                                      # order of chi
        Lp = ((c[:, None]*wgt[:, None]*lg).sum(axis=0) % E)//h % d
        s = np.bincount(Lp, weights=A.astype(float), minlength=d)
        s = [int(round(v)) for v in s]
        sp = [s[k]-s[k+d//2] for k in range(d//2)]                    # reduce modulo x^{d/2}+1
        while sp and sp[-1] == 0: sp.pop()
        D *= res_cyc(d, sp)                                           # = Norm(S_chi), exact integer
    return Fraction((-1)**Nf * D, (2*f)**Nf)

def minus_class_numbers(nmax=NMAX):
    classnumber = [0]*(nmax+1)
    P = {f: P_factor(f) for f in range(3, nmax+1) if f % 4 != 2}
    for n in range(1, nmax+1):
        if n % 4 == 2: continue                                       # value 0
        if n == 1: classnumber[n] = 1; continue
        Q = 1 if len(fac(n)) == 1 else 2
        w = n if n % 2 == 0 else 2*n
        val = Fraction(Q*w)
        for f in range(3, n+1):
            if n % f == 0 and f % 4 != 2: val *= P[f]
        assert val.denominator == 1
        classnumber[n] = int(val)
    return classnumber[1:]                                            # classnumber[n-1] <-> n

if __name__ == "__main__":
    classnumber = minus_class_numbers(NMAX)
    save(classnumber,"classnumbers-"+str(NMAX))                       # save classnumber array as file
