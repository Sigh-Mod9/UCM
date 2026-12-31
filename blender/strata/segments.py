import math
import numpy as np

MASTER_CLOSE_PRIME = 1727987
PHI = (3.0 - math.sqrt(5.0)) / 2.0


def sieve(limit):
    s = np.ones(limit + 1, dtype=np.bool_)
    s[:2] = False
    for i in range(2, math.isqrt(limit) + 1):
        if s[i]:
            s[i * i::i] = False
    return np.flatnonzero(s)


def build_segments(inner, primes=None):
    if primes is None:
        primes = sieve(int(2.2e6 * (inner + 1)) + 1000)
    target = int(np.searchsorted(primes, MASTER_CLOSE_PRIME, side="right"))
    segs = []
    lz = 0
    start_idx = 0
    for j in range(inner + 1):
        if j == 0:
            best_idx = target - 1
            assert int(primes[best_idx]) == MASTER_CLOSE_PRIME
        else:
            ideal = start_idx + target - 1
            best_idx = None
            best_diff = 10 ** 9
            for d in range(0, 500):
                for cand in (ideal - d, ideal + d):
                    if start_idx <= cand < len(primes) and int(primes[cand]) % 12 == 11:
                        diff = abs((cand - start_idx + 1) - target)
                        if diff < best_diff:
                            best_diff = diff
                            best_idx = cand
                if best_idx is not None and d >= best_diff:
                    break
            assert best_idx is not None
        cp = int(primes[best_idx])
        ce = cp + 1
        rings = (ce - lz) // 12
        seg_primes = primes[start_idx:best_idx + 1]
        if j == 0:
            seg_primes = seg_primes[seg_primes >= 5]
        segs.append({
            "shell": j,
            "scale": (inner + 1 - j) / (inner + 1),
            "local_zero": lz,
            "closing_prime": cp,
            "closing_even": ce,
            "rings": rings,
            "prime_count": int(best_idx - start_idx + 1),
            "primes": seg_primes,
        })
        lz = ce
        start_idx = best_idx + 1
    return segs


def center_index(inner):
    return (inner + 1) // 2
