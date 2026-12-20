# Theorem map

[Manuscript](../output/pdf/PowersOfTwo.pdf) · [Lean project](../lean/README.md) · [Machine-readable map](../formalization.yaml)

In the graph language, Lean proves boundedness for an arbitrary countable predicate (Lemma 2.1) and the full parameter version of the trace theorem for nonnegative powers of two (Theorem 2.2). It also proves the arithmetic of the two-power equation and the maps of the exponent group in Example 7.6.

## Independently stated results

[Challenge.lean](../lean/Challenge.lean) imports Mathlib only. [Solution.lean](../lean/Solution.lean) gives the proofs in a separate environment. The [configuration](../lean/comparator.json) compares the types and referenced definitions of these 8 results.

| Statement or proof step | Lean module | Declaration |
| --- | --- | --- |
| MO 484017 and Theorem 2.2. Negation of the parameter-free existence assertion via the empty parameter tuple | [Solution](../lean/Solution.lean) | `PowersOfTwoClaim.conservative` |
| Theorem 2.2. Eliminate an arbitrary finite complex parameter tuple for every finite arity | [Solution](../lean/Solution.lean) | `PowersOfTwoClaim.withParameters` |
| Lemma 2.1. Bounded semantics in the graph language for any countable subset of the complex field | [Solution](../lean/Solution.lean) | `PowersOfTwoClaim.countablePredicate` |
| Example 7.6. Inverse image of the positive cone under reduction modulo five | [Solution](../lean/Solution.lean) | `PowersOfTwoClaim.quotientMonoid` |
| Example 7.6. The quotient action is a bijective additive map preserving the cone and fixing the first axis | [Solution](../lean/Solution.lean) | `PowersOfTwoClaim.quotientAction` |
| Example 7.6. No additive automorphism of the integer plane induces that action | [Solution](../lean/Solution.lean) | `PowersOfTwoClaim.obstruction` |
| Example 7.6. For every n an embedding induces that action, respects membership and has index prime to n! | [Solution](../lean/Solution.lean) | `PowersOfTwoClaim.finiteLifts` |
| Examples 7.4 to 7.6. For x at least two in an ordered field, x^a + x^b = 1 exactly for x = 2 and a = b = −1 | [Solution](../lean/Solution.lean) | `PowersOfTwoClaim.unitEquation` |

## Further declarations

The [audit](../lean/audit.json) also checks the axioms and replays the dependencies of the following 33 results. They have no separate specification in the comparison file.

| Statement or proof step | Lean module | Declaration |
| --- | --- | --- |
| MO 484017. Independent parameter-free argument using internalize | [DyadicTrace](../lean/DyadicTrace.lean) | `OMA.disproof` |
| Theorem 2.2 without parameters. A defining formula in the restricted graphs | [DyadicTrace](../lean/DyadicTrace.lean) | `DyadicTrace.internalize` |
| Theorem 2.2. Traces of formulas on two families of free variables | [ComplexParameters](../lean/ComplexParameters.lean) | `DyadicTrace.with_parameters` |
| Lemma 2.1 with free variables in the ambient field | [DyadicTrace](../lean/DyadicTrace.lean) | `DyadicTrace.bounded` |
| Lemma 2.1. Induction on first-order syntax with a countable predicate | [DyadicTrace](../lean/DyadicTrace.lean) | `DyadicTrace.ambient` |
| Lemma 2.1. A common root avoiding the excluded polynomial | [DyadicTrace](../lean/DyadicTrace.lean) | `DyadicTrace.projectRoots` |
| Lemma 2.1. One witness for the full bounded formula in a finite fibre | [DyadicTrace](../lean/DyadicTrace.lean) | `DyadicTrace.View.cell` |
| Lemma 2.1. The generic value and the possible exceptional roots | [DyadicTrace](../lean/DyadicTrace.lean) | `DyadicTrace.View.survey` |
| Lemma 2.1. Eliminate one unrestricted existential quantifier | [DyadicTrace](../lean/DyadicTrace.lean) | `DyadicTrace.View.project` |
| From a complex formula to bounded semantics on powers of two | [DyadicTrace](../lean/DyadicTrace.lean) | `DyadicTrace.traceBounded` |
| Theorem 2.2. Binary carries to distinct powers | [DyadicTrace](../lean/DyadicTrace.lean) | `DyadicTrace.normalize` |
| Theorem 2.2. Compare the sums of two lists of monomial values | [DyadicTrace](../lean/DyadicTrace.lean) | `DyadicTrace.totalEq` |
| Theorem 2.2. Test equality to zero for a difference of sums | [DyadicTrace](../lean/DyadicTrace.lean) | `DyadicTrace.Diff.isZero` |
| Equality to zero via simultaneous tests on rational coordinates | [ComplexParameters](../lean/ComplexParameters.lean) | `DyadicTrace.Combination.isZero` |
| A fixed finite set of coordinates suffices for all inputs | [ComplexParameters](../lean/ComplexParameters.lean) | `DyadicTrace.Combination.finiteSupport` |
| Clear the denominators for a rational linear functional | [ComplexParameters](../lean/ComplexParameters.lean) | `DyadicTrace.Combination.cleared` |
| Internal definition of a single coordinate test | [ComplexParameters](../lean/ComplexParameters.lean) | `DyadicTrace.Combination.component` |
| Interpret a ring expression with parameters as a combination | [ComplexParameters](../lean/ComplexParameters.lean) | `DyadicTrace.Expr.parameters` |
| Pass the interpretation through Boolean operations and restricted quantifiers | [ComplexParameters](../lean/ComplexParameters.lean) | `DyadicTrace.BD.parameters` |
| Exact inverse image of the cone | [ExponentExamples](../lean/ExponentExamples.lean) | `ExponentPlane.project_iff` |
| A multiplier congruent to 2 modulo 5 and coprime to a prescribed factorial | [ExponentExamples](../lean/ExponentExamples.lean) | `ExponentPlane.liftScalar` |
| Surjectivity would require a multiplier equal to 1 or −1 | [ExponentExamples](../lean/ExponentExamples.lean) | `ExponentPlane.noLift` |
| Multiplication by 3 inverts multiplication by 2 on the residue coordinate | [ExponentExamples](../lean/ExponentExamples.lean) | `ExponentPlane.left_inverse` |
| The inverse also works in the other order | [ExponentExamples](../lean/ExponentExamples.lean) | `ExponentPlane.right_inverse` |
| Preservation and reflection of membership in the quotient cone | [ExponentExamples](../lean/ExponentExamples.lean) | `ExponentPlane.beta_positive` |
| Additivity, bijectivity, cone invariance and fixed first axis | [ExponentExamples](../lean/ExponentExamples.lean) | `ExponentPlane.quotientSymmetry` |
| The scaling map induces the chosen action on the quotient | [ExponentExamples](../lean/ExponentExamples.lean) | `ExponentPlane.scale_projects` |
| Injectivity from the residue condition | [ExponentExamples](../lean/ExponentExamples.lean) | `ExponentPlane.scale_injective` |
| Nonvanishing of a multiplier congruent to 2 modulo 5 | [ExponentExamples](../lean/ExponentExamples.lean) | `ExponentPlane.nonzero` |
| The image consists of pairs whose second coordinate is divisible by the multiplier | [ExponentExamples](../lean/ExponentExamples.lean) | `ExponentPlane.scale_image` |
| The image has index k for any nonzero natural multiplier k | [ExponentExamples](../lean/ExponentExamples.lean) | `ExponentPlane.scale_index` |
| Assemble the embeddings for arbitrary n and compute their indices | [ExponentExamples](../lean/ExponentExamples.lean) | `ExponentPlane.approximants` |
| The two-power equation for integer exponents in any linearly ordered field | [ExponentExamples](../lean/ExponentExamples.lean) | `ExponentPlane.twoPowers` |

## From the question to the two formal statements

[Schweber](https://mathoverflow.net/questions/484017) asks whether the field expanded by the powers of two defines an additional relation on those powers. His [clarification](https://mathoverflow.net/questions/484017#comment1261024_484017) specifies the **graphs** of addition and multiplication. Each is a ternary relation, and equality is logical equality. Both structures use those graphs. The field also names the set of powers. Membership in that predicate includes 1.

The question does not specify a convention for parameters. The [catalogue statement](https://github.com/lefttosolve2/open-math-agents/blob/a432b9431d54cbdfc8fdb692590c8ec09f206f13/statements/mo-484017.lean) quantifies over a natural arity n and a parameter-free field formula. It asserts that no parameter-free internal formula in n variables agrees on every tuple. In [PowersSpec](../lean/PowersSpec.lean) this assertion is called `Target`. The solution proves its **negation**.

Theorem 2.2 also treats formulas with m additional variables assigned arbitrary complex numbers. Its output is a formula of the smaller language with only the n original variables. In `conservative`, relabel the n variables by the left inclusion, take m = 0 and use the unique empty assignment. The realization rule for relabelling gives the catalogue conclusion even for n = 0. The independent proof `OMA.disproof` reaches the same conclusion via the parameter-free construction.

The boundedness result uses the inductive predicate `DyadicTrace.BD` for formulas constructed from polynomial zero tests, negation, conjunction and an existential over the chosen set. This is a semantic representation. Free variables can range over the whole field. In Theorem 2.2 the output is an actual first-order formula.

## Remaining manuscript proofs

| Passage | Evidence and limits |
| --- | --- |
| Theorem 1.1 and the free-monoid test | Paper proof from Theorem 1.2 with finite units. Preserving both graphs alone need not preserve the ideal of rational polynomial relations. |
| Theorem 1.2 and (1.1), (1.2) | Paper proof in Section 6, including independence of choices, the two conditions on lifts and compatible actions, their necessity and sufficiency, and finiteness of the set of pairs. |
| Section 3, Lemma 3.1 and (3.1) | Paper proof of the fraction interpretation, the reduction to complete lists of tuples and definability with internal parameters. The finite-rank unit equation theorem is an external input here. |
| Section 4, Lemma 4.1 | Paper proof for indecomposables in the unit quotient, the joint orbit of enumerations and removal of invariant lists of constants. |
| Section 5, Lemma 5.1 | Paper proof by the witness criterion for elementary substructures, including the rational lines in the ultrapower. |
| Proposition 5.2 and (5.1) | Paper proof of the finite-set and type assertions and the general lifting construction. The explicit two-dimensional maps in Example 7.6 have separate proofs in Lean. |
| Section 6 and (6.1) | Paper proof of the finite-unit case of Proposition 5.2, its type converse and the common-coset condition on the unweighted group entries. |
| Examples 7.1, 7.2 and 7.3 | Paper arguments for one generator, the pairs 2 and 3 or 3 and 5, and algebraically independent generators. |
| Examples 7.4 and 7.5 | The arithmetic equation is checked for all bases at least two. The quadratic conjugation and nondefinability argument, Laurent reduction, and applications of Theorem 1.2 are on paper. |
| Example 7.6 beyond the exponent maps | The identification with the complex monoid, computation of its units and fraction group, and use of the ultrapower lemma are on paper. |

Section 8 summarizes these boundaries. The [three finite experiments](../computations/README.md) illustrate constructions and are independent of the formal proof. The references in Section 1 and the theorem of Evertse, Schlickewei and Schmidt in Section 3 are background or cited inputs. The Lean proof of the trace theorem does not depend on that unit equation theorem.

[Verification record](../verification/README.md) · [Reproduction guide](reproducibility.md)
