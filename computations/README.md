# Three finite checks

Run `python scripts/check_computations.py` in the repository root. It compares the output of [check.py](check.py) with [expected.txt](expected.txt).

* Carrying. For every multiset of up to nine exponents from 0 through 7, merge pairs of equal terms until none remain. Compare the resulting exponents with the one-bits of the integer sum. The 24,310 inputs include the empty multiset.
* The quotient in Example 7.6. For each n from 1 through 100, remove all factors of 5 from n! to obtain a. If b is the inverse of a modulo 5, then k = 1 + ab is 2 modulo 5 and prime to n!. Check preservation of membership and the quotient action at all 81 points of the square from −4 to 4 for each k.
* Finite splitting. Let one witness range over three points, followed by two quantifiers over a two-point set. Compare direct evaluation with recursive splitting on each of the 4,096 truth tables. Each evaluation must keep a single witness through both quantifiers.

The general proofs of boundedness, carrying and the exponent maps are in [Lean](../lean/). See the [theorem map](../docs/theorem-map.md) for the distinction between the powers-of-two theorem and the classification for general monoids.
