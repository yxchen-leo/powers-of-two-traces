"""Elementary checks illustrating the carry proof and the non-lift example."""
from itertools import combinations_with_replacement, product
from math import factorial, gcd


def normalize(start):
    # Positions are exponents. Each move is one use of the graph A(t,t,2t).
    xs = sorted(start)
    steps = 0
    while True:
        pos = next((k for k in range(len(xs)-1) if xs[k] == xs[k+1]), None)
        if pos is None:
            break
        xs[pos:pos+2] = [xs[pos] + 1]
        xs.sort()
        steps += 1
    assert steps <= max(0, len(start)-1)
    return tuple(xs)


def carry():
    count = 0
    for size in range(10):
        for xs in combinations_with_replacement(range(8), size):
            total = sum(1 << a for a in xs)
            expected = tuple(k for k in range(total.bit_length()) if (total >> k) & 1)
            assert normalize(xs) == expected
            count += 1
    assert normalize([0, 0, 1]) == (2,) and normalize([]) == ()
    print(f"Binary carry checks {count}, including the empty list")


def example():
    # The quotient P = Z x (Z/5) in the last example. The second
    # coordinate of a lift has multiplier k congruent to 2 mod 5.
    assert all(k % 5 != 2 for k in (-1, 1))
    for n in range(1, 101):
        a = factorial(n)
        while a % 5 == 0:
            a //= 5
        k = 1 + a * pow(a, -1, 5)
        assert k % 5 == 2 and gcd(k, factorial(n)) == 1 and k > 1
        for x, y in product(range(-4, 5), repeat=2):
            in_d = lambda i, j: i > 0 or (i == 0 and j % 5 == 0)
            assert in_d(x, y) == in_d(x, k * y)
            assert (x, k*y % 5) == (x, 2*y % 5)
    print("100 integer lifts with coprime index, 8100 sample quotient and monoid checks")


def splitting():
    # A single witness must pass all tests. Test all atomic truth tables for
    # 3 witnesses and a two-element bounded universe with two quantifiers.
    def test(E, atoms):
        if not E:
            return False
        for A in atoms:
            left, right = E & A, E - A
            if left and right:
                return test(left, atoms) or test(right, atoms)
        return all(any(E & atoms[2*i+j] for j in range(2)) for i in range(2))
    E = set(range(3))
    for bits in range(2**12):
        raw = [{z for z in E if (bits >> (4*z+t)) & 1} for t in range(4)]
        direct = any(all(any(z in raw[2*i+j] for j in range(2)) for i in range(2)) for z in E)
        assert test(E, raw) == direct
    print("Finite splitting matched direct evaluation on all 4096 truth tables")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with Python assertions enabled")
    carry()
    example()
    splitting()
