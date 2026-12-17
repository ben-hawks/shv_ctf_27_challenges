"""My random-sampling helpers."""


def pick_subset(n, k, seed):
    """Deterministically pick k of range(n) (a cheap LCG, good enough for a sanity check)."""
    x, out = seed % 2147483647 or 1, []
    while len(out) < k:
        x = (48271 * x) % 2147483647
        i = x % n
        if i not in out:
            out.append(i)
    return sorted(out)
