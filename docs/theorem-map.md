# Paper and Lean correspondence

[Paper](../output/pdf/PowersOfTwo.pdf) · [Solution](../lean/Solution.lean) · [Axiom audit](../lean/Audit.lean) · [Rebuild log](../verification/lean.log)

## Reading the statement

[PowersSpec.lean](../lean/PowersSpec.lean) fixes an ambient language with three relations and an internal one with only the two restricted arithmetic graphs. Equality is part of first-order logic. The powers are indexed by natural numbers, including zero, so the element one is present. Formula arity can also be zero.

`Target` asserts that some parameter-free ambient formula has no internal equivalent. Its negation answers the conservative embedding question affirmatively. There are no constants for complex parameters in that formal statement.

## Audited declarations

The first row gives the public interface. The remaining rows identify declarations used to check the argument and examples.

| Paper or role | Module | Lean declaration |
|---|---|---|
| Theorem 2.2, no additional parameter-free relation on the nonnegative powers of two | [Solution](../lean/Solution.lean) | `PowersOfTwoClaim.conservative` |
| Theorem 2.2, internalization without ambient parameters | [DyadicTrace](../lean/DyadicTrace.lean) | `DyadicTrace.internalize` |
| Negation of existence of an additional relation | [DyadicTrace](../lean/DyadicTrace.lean) | `OMA.disproof` |

## Boundary of the formalization

The formal statement asks if an additional relation exists. Its negation is the positive conservative embedding result. The arbitrary-parameter extension and the general monoid classification are proved on paper.

[Challenge.lean](../lean/Challenge.lean) is a specification with 1 intentional placeholder. The proof imports no such file. The type comparison reads the two compiled environments independently. See [reproduction instructions](reproducibility.md) for how to repeat it.
