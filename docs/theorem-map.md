# Theorem map

[Manuscript](../output/pdf/PowersOfTwo.pdf) · [Lean project](../lean/README.md) · [Machine-readable map](../formalization.yaml)

Lemma 2.1, Theorem 2.2 and the criteria and examples in Section 8 are formalized in the graph language. Theorem 1.1 is checked with the finite-ratio or Mann hypothesis explicit. The Lean proofs also cover the exponent calculations in Example 7.6 and the ordered-field unit equation. Challenge states the comparison targets independently and is outside the solution dependency graph.

The catalogue asks whether an additional parameter-free trace exists. The proof negates that existence statement and establishes the stronger version allowing any finite tuple of complex parameters in the ambient formula. Theorem 1.2 on compatible pairs is proved in the paper. For finite units the Lean proof of the automorphism criterion uses explicit arithmetic hypotheses. The finite monoid case, the sequence criterion and the boundary examples need no unit equation input.

## From the question to the two formal statements

[Schweber](https://mathoverflow.net/questions/484017) asks whether the field expanded by the powers of two defines an additional relation on those powers. His [clarification](https://mathoverflow.net/questions/484017#comment1261024_484017) specifies the **graphs** of addition and multiplication. Each is a ternary relation, and equality is logical equality. Both structures use those graphs. The field also names the set of powers. Membership in that predicate includes 1.

The question does not specify a convention for parameters. The [catalogue statement](https://github.com/lefttosolve2/open-math-agents/blob/a432b9431d54cbdfc8fdb692590c8ec09f206f13/statements/mo-484017.lean) quantifies over a natural arity n and a parameter-free field formula. It asserts that no parameter-free internal formula in n variables agrees on every tuple. In [PowersSpec](../lean/PowersSpec.lean) this assertion is called `Target`. The solution proves its **negation**.

Theorem 2.2 also treats formulas with m additional variables assigned arbitrary complex numbers. Its output is a formula of the smaller language with only the n original variables. In `conservative`, relabel the n variables by the left inclusion, take m = 0 and use the unique empty assignment. The realization rule for relabelling gives the catalogue conclusion even for n = 0. The independent proof `OMA.disproof` reaches the same conclusion via the parameter-free construction.

The boundedness result uses the inductive predicate `DyadicTrace.BD` for formulas constructed from polynomial zero tests, negation, conjunction and an existential over the chosen set. This is a semantic representation. Free variables can range over the whole field. In Theorem 2.2 the output is an actual first-order formula.

## Independently stated results

[Challenge](../lean/Challenge.lean) uses Mathlib alone. [Solution](../lean/Solution.lean) imports the proof development. [Comparator](../lean/comparator.json) compares their environments for these 29 statements. Each link below points to the proof declaration.

| Manuscript and scope | Proof |
|---|---|
| MO 484017 and Theorem 2.2. Negation of the parameter-free existence assertion via the empty parameter tuple | [`PowersOfTwoClaim.conservative`](../lean/Solution.lean#L17) |
| Theorem 2.2. Eliminate an arbitrary finite complex parameter tuple for every finite arity | [`PowersOfTwoClaim.withParameters`](../lean/Solution.lean#L11) |
| Lemma 2.1. Bounded semantics in the graph language for any countable subset of the complex field | [`PowersOfTwoClaim.countablePredicate`](../lean/Solution.lean#L23) |
| Example 7.6. Inverse image of the positive cone under reduction modulo five | [`PowersOfTwoClaim.quotientMonoid`](../lean/Solution.lean#L32) |
| Example 7.6. The quotient action is a bijective additive map preserving the cone and fixing the first axis | [`PowersOfTwoClaim.quotientAction`](../lean/Solution.lean#L37) |
| Example 7.6. No additive automorphism of the integer plane induces that action | [`PowersOfTwoClaim.obstruction`](../lean/Solution.lean#L43) |
| Example 7.6. For every n an embedding induces that action, respects membership and has index prime to n! | [`PowersOfTwoClaim.finiteLifts`](../lean/Solution.lean#L48) |
| Examples 7.4 to 7.6. For x at least two in an ordered field, x^a + x^b = 1 exactly for x = 2 and a = b = −1 | [`PowersOfTwoClaim.unitEquation`](../lean/Solution.lean#L59) |
| Proposition 8.1. For any countable complex submonoid, the parameter-free trace property is equivalent to internal definability of every finite sum equality, including empty sums. | [`MonoidTrace.trace_iff_sums`](../lean/TraceCriterion.lean#L60) |
| Corollary 8.4, forward implication. For any complex submonoid with the trace property, each graph automorphism has a unique extension to the generated field. This implication needs no finiteness assumption. | [`MonoidTrace.extends_uniquely`](../lean/FieldExtension.lean#L44) |
| Corollary 8.4, orbit argument. With zero excluded, finite generation and finitely many units, every finite tuple has a parameter-free definable orbit under graph automorphisms. | [`MonoidTrace.generators_orbit`](../lean/OrbitFormula.lean#L60) |
| Proposition 8.1. For a countable complex submonoid the trace property is equivalent to having an internal cover between the minimal and all signed zero sums for each nonempty finite support. | [`MonoidTrace.trace_iff_minimal_cover`](../lean/FiniteCriterion.lean#L44) |
| Theorem 1.1 and Corollary 8.4. For a finitely generated complex submonoid excluding zero, with finitely many units and finite ratios, the trace property is equivalent to extendibility of all graph automorphisms. | [`MonoidTrace.finite_unit_criterion`](../lean/FiniteCriterion.lean#L56) |
| Corollary 8.4. For a finite complex submonoid excluding zero the automorphism criterion holds unconditionally. | [`MonoidTrace.finite_criterion`](../lean/FiniteCriterion.lean#L61) |
| Theorem 8.2. For countable D the trace property is equivalent to coordinate-preserving isomorphism of the subfields generated by any two internally indistinguishable finite tuples along any ultrafilter. | [`MonoidTrace.trace_iff_ultra`](../lean/UltraCriterion.lean#L54) |
| Theorem 8.2. For countable D it suffices to test pairs of sequences of finite tuples along one fixed nonprincipal ultrafilter on the natural numbers. | [`MonoidTrace.trace_iff_sequences`](../lean/SequenceTest.lean#L70) |
| Proposition 8.1. For countable D elimination of ambient complex parameters is equivalent to the parameter-free trace property together with the internal definability of each singleton. | [`MonoidTrace.parameters_iff`](../lean/ParameterCriterion.lean#L106) |
| Corollary 8.4. With zero excluded, finite generation and finitely many units, rigidity of the graph structure is equivalent to internal definability of every singleton. | [`MonoidTrace.rigid_iff_pointwise`](../lean/RigidCriterion.lean#L32) |
| Corollary 8.4. For a finitely generated complex submonoid excluding zero with finitely many units and finite ratios, elimination of ambient parameters is equivalent to rigidity. | [`MonoidTrace.parameters_iff_rigid`](../lean/RigidCriterion.lean#L43) |
| After Corollary 8.4. For countable D excluding zero and with finite ratios, elimination of ambient parameters is equivalent to individual definability of every element. | [`MonoidTrace.parameters_iff_pointwise`](../lean/RigidCriterion.lean#L61) |
| Corollary 8.4. For finitely generated D excluding zero with finitely many units, the Mann hypothesis implies both the automorphism and rigidity criteria. | [`MonoidTrace.mann_finite_units`](../lean/RigidCriterion.lean#L67) |
| Section 8, ratios and finite orbits. The Mann property of the fraction group gives finite normalized lists of minimal signed relations for any complex submonoid excluding zero. | [`MonoidTrace.Mann.finite_ratios`](../lean/UnitEquation.lean#L55) |
| Proposition 8.3. For countable D excluding zero with finite ratios, the trace property is equivalent to projective algebraicity of minimal relations and field matching on projective types of projectively algebraic tuples. | [`MonoidTrace.projective_criterion`](../lean/ProjectiveCriterion.lean#L54) |
| Proposition 8.3 with the Mann hypothesis in place of the finite-ratio hypothesis, for countable complex submonoids excluding zero. | [`MonoidTrace.mann_criterion`](../lean/ProjectiveCriterion.lean#L65) |
| Theorem 8.5, carry argument. Every countable complex submonoid containing 2 with injective finite subset sums has the parameter-free trace property. | [`MonoidTrace.binary_criterion`](../lean/BinaryCriterion.lean#L81) |
| Theorem 8.5, independent directions. A countable complex submonoid containing 2 and contained in the union of the dyadic integer-power multiples of a rationally linearly independent family has the trace property. | [`MonoidTrace.independent_directions`](../lean/IndependentDirections.lean#L72) |
| Theorem 8.5. Every submonoid of the integer powers of 2 that contains 2 eliminates ambient complex parameters. | [`MonoidTrace.dyadic_all`](../lean/DyadicPowers.lean#L59) |
| Theorem 8.5. For t transcendental over the rationals, every submonoid of the group generated by 2 and t that contains 2 has the parameter-free trace property. | [`MonoidTrace.laurent_submonoid`](../lean/LaurentMonoids.lean#L28) |
| Theorem 8.5. For each transcendental t and every additive subgroup J of the integers, the boundary monoid has the parameter-free trace property but fails to eliminate all ambient parameters. | [`MonoidTrace.boundary_separation`](../lean/BoundaryTwist.lean#L87) |

## Manuscript steps outside the comparison

- **Theorem 1.1 and Corollary 8.4, arithmetic input**. The formal result for finite units assumes finite normalized ratio lists or the Mann property. Applying the external unit equation theorem to all finitely generated fraction groups is a paper step. Finite monoids are unconditional.
- **Theorem 1.2 and Section 6**. The classification by compatible pairs, the independence of the chosen lifts and the proof of the unweighted coset condition are manuscript arguments. The projective and sequence criteria in Section 8 are separate theorems.
- **Sections 3 and 4**. The full fraction-group interpretation, the general coefficient lists in (3.1) and the joint orbit of the generating tuples of two groups are treated on paper. The formal orbit argument deals with the finite-unit case.
- **Section 5**. The embedding lemma and the description of the algebraic part of the fraction group for infinitely many units are paper proofs. Theorem 8.2 uses a different argument.
- **Examples 7.1 to 7.4**. The individual applications of the classification and the quadratic conjugation calculation are on paper. The ordered-field equation in Examples 7.4 to 7.6 is checked separately.
- **Examples 7.5 and 7.6**. Theorem 8.5 covers the trace calculation directly. The identification of the exponent coordinates with the generators in Example 7.6 and the use of the ultrapower embedding lemma remain paper arguments. The exponent maps themselves are checked.

## Further declarations

The [audit](../lean/audit.json) lists 271 supporting declarations checked for axiom dependencies and kernel replay. The groups below follow the import order.

### TraceGraphs

Proposition 8.1, formulas and finite sums.

[`MonoidTrace.Defined.congr`](../lean/TraceGraphs.lean#L31), [`MonoidTrace.Defined.neg`](../lean/TraceGraphs.lean#L34), [`MonoidTrace.Defined.conj`](../lean/TraceGraphs.lean#L38), [`MonoidTrace.Defined.allOf`](../lean/TraceGraphs.lean#L43), [`MonoidTrace.Defined.disj`](../lean/TraceGraphs.lean#L53), [`MonoidTrace.Defined.anyOf`](../lean/TraceGraphs.lean#L59), [`MonoidTrace.Defined.trivial`](../lean/TraceGraphs.lean#L64), [`MonoidTrace.Defined.bind`](../lean/TraceGraphs.lean#L67), [`MonoidTrace.Defined.pull`](../lean/TraceGraphs.lean#L72), [`MonoidTrace.Defined.diag`](../lean/TraceGraphs.lean#L77), [`MonoidTrace.Graph.var`](../lean/TraceGraphs.lean#L80), [`MonoidTrace.Graph.pull`](../lean/TraceGraphs.lean#L83), [`MonoidTrace.Defined.substitute`](../lean/TraceGraphs.lean#L88), [`MonoidTrace.Graph.combine`](../lean/TraceGraphs.lean#L104), [`MonoidTrace.Graph.equal`](../lean/TraceGraphs.lean#L122), [`MonoidTrace.Defined.symmetry`](../lean/TraceGraphs.lean#L130).

### MonoidLanguage

Proposition 8.1, formulas and finite sums.

[`MonoidTrace.internal_mul`](../lean/MonoidLanguage.lean#L21), [`MonoidTrace.monomial_one`](../lean/MonoidLanguage.lean#L29), [`MonoidTrace.monomial_mul`](../lean/MonoidLanguage.lean#L41), [`MonoidTrace.Conservative.finite`](../lean/MonoidLanguage.lean#L46).

### FiniteSums

Proposition 8.1, formulas and finite sums.

[`MonoidTrace.field_add`](../lean/FiniteSums.lean#L25), [`MonoidTrace.field_zero`](../lean/FiniteSums.lean#L31), [`MonoidTrace.field_sum`](../lean/FiniteSums.lean#L39), [`MonoidTrace.Conservative.sums`](../lean/FiniteSums.lean#L51), [`MonoidTrace.Sums.compare`](../lean/FiniteSums.lean#L59).

### MonomialSums

Proposition 8.1, formulas and finite sums.

[`MonoidTrace.PositiveSum.zero`](../lean/MonomialSums.lean#L30), [`MonoidTrace.PositiveSum.single`](../lean/MonomialSums.lean#L34), [`MonoidTrace.PositiveSum.one`](../lean/MonomialSums.lean#L39), [`MonoidTrace.PositiveSum.add`](../lean/MonomialSums.lean#L42), [`MonoidTrace.PositiveSum.mul`](../lean/MonomialSums.lean#L50), [`MonoidTrace.PositiveSum.equal`](../lean/MonomialSums.lean#L59), [`MonoidTrace.PositiveSum.pull`](../lean/MonomialSums.lean#L65), [`MonoidTrace.PositiveSum.diff`](../lean/MonomialSums.lean#L70), [`MonoidTrace.Diff.var`](../lean/MonomialSums.lean#L73), [`MonoidTrace.Diff.pull`](../lean/MonomialSums.lean#L76), [`MonoidTrace.Diff.add`](../lean/MonomialSums.lean#L80), [`MonoidTrace.Diff.neg`](../lean/MonomialSums.lean#L85), [`MonoidTrace.Diff.mul`](../lean/MonomialSums.lean#L89), [`MonoidTrace.Diff.isZero`](../lean/MonomialSums.lean#L94).

### DyadicTrace

Lemma 2.1 and Theorem 2.2, polynomial and graph formulas.

[`DyadicTrace.Expr.congr`](../lean/DyadicTrace.lean#L57), [`DyadicTrace.Expr.sub`](../lean/DyadicTrace.lean#L59), [`DyadicTrace.Expr.pow`](../lean/DyadicTrace.lean#L63), [`DyadicTrace.Expr.sum`](../lean/DyadicTrace.lean#L68), [`DyadicTrace.Expr.pull`](../lean/DyadicTrace.lean#L77), [`DyadicTrace.Expr.fst`](../lean/DyadicTrace.lean#L87), [`DyadicTrace.Expr.snd`](../lean/DyadicTrace.lean#L91), [`DyadicTrace.BD.congr`](../lean/DyadicTrace.lean#L94), [`DyadicTrace.BD.tru`](../lean/DyadicTrace.lean#L97), [`DyadicTrace.BD.fls`](../lean/DyadicTrace.lean#L99), [`DyadicTrace.BD.disj`](../lean/DyadicTrace.lean#L101), [`DyadicTrace.BD.allD`](../lean/DyadicTrace.lean#L104), [`DyadicTrace.BD.iAll`](../lean/DyadicTrace.lean#L108), [`DyadicTrace.BD.iEx`](../lean/DyadicTrace.lean#L118), [`DyadicTrace.BD.pull`](../lean/DyadicTrace.lean#L122), [`DyadicTrace.BD.fst`](../lean/DyadicTrace.lean#L134), [`DyadicTrace.PF.congr`](../lean/DyadicTrace.lean#L150), [`DyadicTrace.PF.pull`](../lean/DyadicTrace.lean#L152), [`DyadicTrace.PF.fst`](../lean/DyadicTrace.lean#L157), [`DyadicTrace.PF.const`](../lean/DyadicTrace.lean#L160), [`DyadicTrace.PF.var`](../lean/DyadicTrace.lean#L168), [`DyadicTrace.PF.add`](../lean/DyadicTrace.lean#L176), [`DyadicTrace.PF.neg`](../lean/DyadicTrace.lean#L184), [`DyadicTrace.PF.sub`](../lean/DyadicTrace.lean#L191), [`DyadicTrace.PF.mul`](../lean/DyadicTrace.lean#L194), [`DyadicTrace.PF.one`](../lean/DyadicTrace.lean#L203), [`DyadicTrace.PF.pow`](../lean/DyadicTrace.lean#L205), [`DyadicTrace.PF.isZero`](../lean/DyadicTrace.lean#L210), [`DyadicTrace.PF.less`](../lean/DyadicTrace.lean#L225), [`DyadicTrace.PF.degree`](../lean/DyadicTrace.lean#L243), [`DyadicTrace.Expr.poly`](../lean/DyadicTrace.lean#L246), [`DyadicTrace.Expr.num`](../lean/DyadicTrace.lean#L273), [`DyadicTrace.PF.deriv`](../lean/DyadicTrace.lean#L278), [`DyadicTrace.cancel_degree`](../lean/DyadicTrace.lean#L290), [`DyadicTrace.cancel_dvd`](../lean/DyadicTrace.lean#L307), [`DyadicTrace.PF.divide`](../lean/DyadicTrace.lean#L318), [`DyadicTrace.PF.hits`](../lean/DyadicTrace.lean#L361), [`DyadicTrace.pivotTest`](../lean/DyadicTrace.lean#L387), [`DyadicTrace.projectRoots`](../lean/DyadicTrace.lean#L437), [`DyadicTrace.Patch.nonempty`](../lean/DyadicTrace.lean#L481), [`DyadicTrace.Patch.pull`](../lean/DyadicTrace.lean#L485), [`DyadicTrace.Patch.fst`](../lean/DyadicTrace.lean#L492), [`DyadicTrace.Patch.roots`](../lean/DyadicTrace.lean#L495), [`DyadicTrace.Patch.yes`](../lean/DyadicTrace.lean#L498), [`DyadicTrace.Patch.no`](../lean/DyadicTrace.lean#L509), [`DyadicTrace.BD.view`](../lean/DyadicTrace.lean#L528), [`DyadicTrace.BD.distinguish`](../lean/DyadicTrace.lean#L545), [`DyadicTrace.Scan.neg`](../lean/DyadicTrace.lean#L568), [`DyadicTrace.Scan.conj`](../lean/DyadicTrace.lean#L575), [`DyadicTrace.Scan.someD`](../lean/DyadicTrace.lean#L595), [`DyadicTrace.View.scan`](../lean/DyadicTrace.lean#L611), [`DyadicTrace.View.pull`](../lean/DyadicTrace.lean#L636), [`DyadicTrace.Few.shrink`](../lean/DyadicTrace.lean#L651), [`DyadicTrace.few_roots`](../lean/DyadicTrace.lean#L659), [`DyadicTrace.View.cell`](../lean/DyadicTrace.lean#L671), [`DyadicTrace.Survey.neg`](../lean/DyadicTrace.lean#L732), [`DyadicTrace.Survey.conj`](../lean/DyadicTrace.lean#L740), [`DyadicTrace.Survey.someD`](../lean/DyadicTrace.lean#L757), [`DyadicTrace.View.survey`](../lean/DyadicTrace.lean#L777), [`DyadicTrace.View.project`](../lean/DyadicTrace.lean#L808), [`DyadicTrace.BD.someC`](../lean/DyadicTrace.lean#L827), [`DyadicTrace.BD.eq`](../lean/DyadicTrace.lean#L839), [`DyadicTrace.BD.imp`](../lean/DyadicTrace.lean#L843), [`DyadicTrace.BD.allC`](../lean/DyadicTrace.lean#L847), [`DyadicTrace.BD.membership`](../lean/DyadicTrace.lean#L851), [`DyadicTrace.ambientTerm`](../lean/DyadicTrace.lean#L862), [`DyadicTrace.ambientRel`](../lean/DyadicTrace.lean#L869), [`DyadicTrace.termsOnSum`](../lean/DyadicTrace.lean#L879), [`DyadicTrace.ambient`](../lean/DyadicTrace.lean#L888), [`DyadicTrace.bounded`](../lean/DyadicTrace.lean#L910), [`DyadicTrace.traceBounded`](../lean/DyadicTrace.lean#L929).

### TraceCriterion

Proposition 8.1, formulas and finite sums.

[`MonoidTrace.polynomial`](../lean/TraceCriterion.lean#L24), [`MonoidTrace.Sums.translate`](../lean/TraceCriterion.lean#L34), [`MonoidTrace.Sums.internalize`](../lean/TraceCriterion.lean#L51).

### BinaryCarry

Theorem 8.5, binary carries, Laurent monomials and the boundary action.

[`MonoidTrace.Binary.double_value`](../lean/BinaryCarry.lean#L27), [`MonoidTrace.Binary.double_graph`](../lean/BinaryCarry.lean#L30), [`MonoidTrace.Binary.supportSubset`](../lean/BinaryCarry.lean#L53), [`MonoidTrace.Binary.supportEq`](../lean/BinaryCarry.lean#L71), [`MonoidTrace.Binary.carry_total`](../lean/BinaryCarry.lean#L79).

### BinaryCriterion

Theorem 8.5, binary carries, Laurent monomials and the boundary action.

[`MonoidTrace.Binary.reduce`](../lean/BinaryCriterion.lean#L25), [`MonoidTrace.Binary.totalEq`](../lean/BinaryCriterion.lean#L64), [`MonoidTrace.Dissociated.sums`](../lean/BinaryCriterion.lean#L75).

### IntegerBinary

Theorem 8.5, binary carries, Laurent monomials and the boundary action.

[`MonoidTrace.Binary.shift`](../lean/IntegerBinary.lean#L24), [`MonoidTrace.Binary.lift_inj`](../lean/IntegerBinary.lean#L38), [`MonoidTrace.Binary.lifted_value`](../lean/IntegerBinary.lean#L46), [`MonoidTrace.Binary.unique_binary`](../lean/IntegerBinary.lean#L54).

### IndependentDirections

Theorem 8.5, binary carries, Laurent monomials and the boundary action.

[`MonoidTrace.Binary.coordinate`](../lean/IndependentDirections.lean#L32), [`MonoidTrace.Binary.decode`](../lean/IndependentDirections.lean#L41), [`MonoidTrace.Binary.recover`](../lean/IndependentDirections.lean#L49), [`MonoidTrace.Binary.dissociated`](../lean/IndependentDirections.lean#L60).

### AgreedFractions

Corollary 8.4, field extension and finite generating orbits.

[`MonoidTrace.Agreement.ratio`](../lean/AgreedFractions.lean#L60), [`MonoidTrace.Ratio.neg`](../lean/AgreedFractions.lean#L63), [`MonoidTrace.Ratio.add`](../lean/AgreedFractions.lean#L67), [`MonoidTrace.Ratio.mul`](../lean/AgreedFractions.lean#L73), [`MonoidTrace.Ratio.inv`](../lean/AgreedFractions.lean#L79), [`MonoidTrace.Ratio.vanish`](../lean/AgreedFractions.lean#L86), [`MonoidTrace.Ratio.unique`](../lean/AgreedFractions.lean#L90).

### FieldCorrespondence

Corollary 8.4, field extension and finite generating orbits.

[`MonoidTrace.Agreement.extend`](../lean/FieldCorrespondence.lean#L51), [`MonoidTrace.on_generators`](../lean/FieldCorrespondence.lean#L79), [`MonoidTrace.Agreement.onRange`](../lean/FieldCorrespondence.lean#L99).

### FieldExtension

Corollary 8.4, field extension and finite generating orbits.

[`MonoidTrace.Sums.extend`](../lean/FieldExtension.lean#L28), [`MonoidTrace.Extends.unique`](../lean/FieldExtension.lean#L39).

### NamedElements

Proposition 8.1 and Corollary 8.4, individual definitions and parameters.

[`MonoidTrace.Pointwise.graph`](../lean/NamedElements.lean#L21), [`MonoidTrace.Diff.congr`](../lean/NamedElements.lean#L27), [`MonoidTrace.IntegralConstant.frac`](../lean/NamedElements.lean#L35), [`MonoidTrace.Pointwise.frac`](../lean/NamedElements.lean#L38), [`MonoidTrace.Cleared.congr`](../lean/NamedElements.lean#L68), [`MonoidTrace.Cleared.add`](../lean/NamedElements.lean#L70), [`MonoidTrace.Diff.scaled`](../lean/NamedElements.lean#L77), [`MonoidTrace.Cleared.test`](../lean/NamedElements.lean#L82).

### CoefficientBasis

Proposition 8.1 and Corollary 8.4, individual definitions and parameters.

[`MonoidTrace.PositiveSum.member`](../lean/CoefficientBasis.lean#L29), [`MonoidTrace.Diff.member`](../lean/CoefficientBasis.lean#L34), [`MonoidTrace.Diff.map_scaled`](../lean/CoefficientBasis.lean#L39), [`MonoidTrace.Diff.map_vanish`](../lean/CoefficientBasis.lean#L46), [`MonoidTrace.Combination.finiteSupport`](../lean/CoefficientBasis.lean#L55), [`MonoidTrace.Combination.cleared`](../lean/CoefficientBasis.lean#L68), [`MonoidTrace.Combination.component`](../lean/CoefficientBasis.lean#L74), [`MonoidTrace.Combination.isZero`](../lean/CoefficientBasis.lean#L80).

### ParameterCriterion

Proposition 8.1 and Corollary 8.4, individual definitions and parameters.

[`MonoidTrace.Combination.congr`](../lean/ParameterCriterion.lean#L23), [`MonoidTrace.Combination.const`](../lean/ParameterCriterion.lean#L26), [`MonoidTrace.Combination.var`](../lean/ParameterCriterion.lean#L29), [`MonoidTrace.Combination.pull`](../lean/ParameterCriterion.lean#L32), [`MonoidTrace.Combination.mul_term`](../lean/ParameterCriterion.lean#L37), [`MonoidTrace.Combination.mul`](../lean/ParameterCriterion.lean#L43), [`MonoidTrace.Combination.neg`](../lean/ParameterCriterion.lean#L49), [`MonoidTrace.paramPolynomial`](../lean/ParameterCriterion.lean#L54), [`MonoidTrace.Sums.withCoefficients`](../lean/ParameterCriterion.lean#L64), [`MonoidTrace.Sums.parameters`](../lean/ParameterCriterion.lean#L81), [`MonoidTrace.Parameters.plain`](../lean/ParameterCriterion.lean#L91), [`MonoidTrace.Parameters.named`](../lean/ParameterCriterion.lean#L97).

### DyadicPowers

Theorem 8.5, binary carries, Laurent monomials and the boundary action.

[`MonoidTrace.power_graph`](../lean/DyadicPowers.lean#L22), [`MonoidTrace.dyadic_pointwise`](../lean/DyadicPowers.lean#L30).

### ComplexParameters

Lemma 2.1 and Theorem 2.2, polynomial and graph formulas.

[`DyadicTrace.dyadic_parameters`](../lean/ComplexParameters.lean#L27), [`DyadicTrace.internalize`](../lean/ComplexParameters.lean#L33), [`DyadicTrace.with_parameters`](../lean/ComplexParameters.lean#L37), [`OMA.disproof`](../lean/ComplexParameters.lean#L44).

### ExponentExamples

Examples 7.4 to 7.6, ordered-field equation and lattice arithmetic.

[`ExponentPlane.project_iff`](../lean/ExponentExamples.lean#L10), [`ExponentPlane.liftScalar`](../lean/ExponentExamples.lean#L15), [`ExponentPlane.noLift`](../lean/ExponentExamples.lean#L27), [`ExponentPlane.left_inverse`](../lean/ExponentExamples.lean#L46), [`ExponentPlane.right_inverse`](../lean/ExponentExamples.lean#L50), [`ExponentPlane.beta_positive`](../lean/ExponentExamples.lean#L54), [`ExponentPlane.quotientSymmetry`](../lean/ExponentExamples.lean#L61), [`ExponentPlane.scale_projects`](../lean/ExponentExamples.lean#L68), [`ExponentPlane.nonzero`](../lean/ExponentExamples.lean#L72), [`ExponentPlane.scale_injective`](../lean/ExponentExamples.lean#L76), [`ExponentPlane.scale_image`](../lean/ExponentExamples.lean#L83), [`ExponentPlane.scale_index`](../lean/ExponentExamples.lean#L94), [`ExponentPlane.approximants`](../lean/ExponentExamples.lean#L108), [`ExponentPlane.twoPowers`](../lean/ExponentExamples.lean#L144).

### LaurentDirections

Theorem 8.5, binary carries, Laurent monomials and the boundary action.

[`MonoidTrace.laurent_independent`](../lean/LaurentDirections.lean#L25).

### LaurentMonoids

Theorem 8.5, binary carries, Laurent monomials and the boundary action.

[`MonoidTrace.laurent_dissociated`](../lean/LaurentMonoids.lean#L22), [`MonoidTrace.boundary_two`](../lean/LaurentMonoids.lean#L32), [`MonoidTrace.boundary_subset`](../lean/LaurentMonoids.lean#L36), [`MonoidTrace.boundary_conservative`](../lean/LaurentMonoids.lean#L41).

### SignedRelations

Proposition 8.3, normalized types and the Mann input.

[`MonoidTrace.balance_zero`](../lean/SignedRelations.lean#L22), [`MonoidTrace.AutomorphismsExtend.preserve`](../lean/SignedRelations.lean#L36), [`MonoidTrace.val_ne`](../lean/SignedRelations.lean#L45), [`MonoidTrace.proportional.transfer`](../lean/SignedRelations.lean#L47), [`MonoidTrace.proportional.of_ratios`](../lean/SignedRelations.lean#L62).

### FiniteGenerators

Corollary 8.4, field extension and finite generating orbits.

[`MonoidTrace.factor_left`](../lean/FiniteGenerators.lean#L26), [`MonoidTrace.generator_associate`](../lean/FiniteGenerators.lean#L32), [`MonoidTrace.atoms_finite`](../lean/FiniteGenerators.lean#L44), [`MonoidTrace.atoms_generate`](../lean/FiniteGenerators.lean#L73).

### GeneratorTests

Corollary 8.4, field extension and finite generating orbits.

[`MonoidTrace.unit_test`](../lean/GeneratorTests.lean#L21), [`MonoidTrace.atom_test`](../lean/GeneratorTests.lean#L33), [`MonoidTrace.SameType.apply`](../lean/GeneratorTests.lean#L54), [`MonoidTrace.finite_test`](../lean/GeneratorTests.lean#L59).

### GeneratorOrbit

Corollary 8.4, field extension and finite generating orbits.

[`MonoidTrace.same_listing_defined`](../lean/GeneratorOrbit.lean#L22), [`MonoidTrace.atom_word`](../lean/GeneratorOrbit.lean#L31), [`MonoidTrace.relation_defined`](../lean/GeneratorOrbit.lean#L42), [`MonoidTrace.listing_orbit`](../lean/GeneratorOrbit.lean#L50).

### OrbitFormula

Corollary 8.4, field extension and finite generating orbits.

[`MonoidTrace.Graph.transport`](../lean/OrbitFormula.lean#L20), [`MonoidTrace.orbit_formula`](../lean/OrbitFormula.lean#L27), [`MonoidTrace.nonzero_cancel`](../lean/OrbitFormula.lean#L55), [`MonoidTrace.countable_of_fg`](../lean/OrbitFormula.lean#L66).

### OrbitBlocks

Corollary 8.4, field extension and finite generating orbits.

[`MonoidTrace.projective_of_orbit`](../lean/OrbitBlocks.lean#L28), [`MonoidTrace.projective_of_fg`](../lean/OrbitBlocks.lean#L52), [`MonoidTrace.block.vanish`](../lean/OrbitBlocks.lean#L56).

### MinimalCover

Proposition 8.1, formulas and finite sums.

[`MonoidTrace.cover_by_classes`](../lean/MinimalCover.lean#L20), [`MonoidTrace.finite_cover`](../lean/MinimalCover.lean#L44), [`MonoidTrace.balance_split`](../lean/MinimalCover.lean#L50), [`MonoidTrace.sdiff_lt`](../lean/MinimalCover.lean#L55), [`MonoidTrace.MinimalCover.define`](../lean/MinimalCover.lean#L61), [`MonoidTrace.MinimalCover.sums`](../lean/MinimalCover.lean#L92).

### FiniteCriterion

Corollary 8.4, field extension and finite generating orbits.

[`MonoidTrace.balance_diff`](../lean/FiniteCriterion.lean#L20), [`MonoidTrace.Sums.minimal_test`](../lean/FiniteCriterion.lean#L32), [`MonoidTrace.trace_iff_extensions`](../lean/FiniteCriterion.lean#L50).

### UnitEquation

Proposition 8.3, normalized types and the Mann input.

[`MonoidTrace.sign_ne`](../lean/UnitEquation.lean#L23), [`MonoidTrace.scaled_sum`](../lean/UnitEquation.lean#L31), [`MonoidTrace.minimal.unit_equation`](../lean/UnitEquation.lean#L40).

### RigidCriterion

Proposition 8.1 and Corollary 8.4, individual definitions and parameters.

[`MonoidTrace.Pointwise.rigid`](../lean/RigidCriterion.lean#L22), [`MonoidTrace.Rigid.extend`](../lean/RigidCriterion.lean#L26), [`MonoidTrace.Pointwise.orbits`](../lean/RigidCriterion.lean#L50).

### BinarySymmetry

Theorem 8.5, binary carries, Laurent monomials and the boundary action.

[`MonoidTrace.Dissociated.addition`](../lean/BinarySymmetry.lean#L21), [`MonoidTrace.binary_involution`](../lean/BinarySymmetry.lean#L37).

### BoundaryTwist

Theorem 8.5, binary carries, Laurent monomials and the boundary action.

[`MonoidTrace.Laurent.coordinates`](../lean/BoundaryTwist.lean#L24), [`MonoidTrace.Laurent.reverse`](../lean/BoundaryTwist.lean#L40), [`MonoidTrace.Laurent.nonrigid`](../lean/BoundaryTwist.lean#L52).

### FiniteSeparation

Theorem 8.2, ultrafilters and field matching.

[`MonoidTrace.defined_of_separates`](../lean/FiniteSeparation.lean#L27), [`MonoidTrace.SameAlong.transfer`](../lean/FiniteSeparation.lean#L52), [`MonoidTrace.defined_of_transfer`](../lean/FiniteSeparation.lean#L58).

### GermAgreement

Theorem 8.2, ultrafilters and field matching.

[`MonoidTrace.evalAlong_eq`](../lean/GermAgreement.lean#L33), [`MonoidTrace.evalAlong_zero`](../lean/GermAgreement.lean#L37), [`MonoidTrace.Sums.ultra_extend`](../lean/GermAgreement.lean#L49).

### UltraCriterion

Theorem 8.2, ultrafilters and field matching.

[`MonoidTrace.Conservative.ultra`](../lean/UltraCriterion.lean#L23), [`MonoidTrace.sum_germ`](../lean/UltraCriterion.lean#L28), [`MonoidTrace.sum_test`](../lean/UltraCriterion.lean#L38), [`MonoidTrace.UltraCriterion.sums`](../lean/UltraCriterion.lean#L45).

### SequenceTest

Theorem 8.2, ultrafilters and field matching.

[`MonoidTrace.symbols_countable`](../lean/SequenceTest.lean#L24), [`MonoidTrace.defined_of_sequences`](../lean/SequenceTest.lean#L36), [`MonoidTrace.SequenceTest.sums`](../lean/SequenceTest.lean#L60).

### ProjectiveTypes

Proposition 8.3, normalized types and the Mann input.

[`MonoidTrace.proportional.symm`](../lean/ProjectiveTypes.lean#L24), [`MonoidTrace.proportional.restrict`](../lean/ProjectiveTypes.lean#L28), [`MonoidTrace.proportional.normalize_eq`](../lean/ProjectiveTypes.lean#L32), [`MonoidTrace.minimal_transport`](../lean/ProjectiveTypes.lean#L39), [`MonoidTrace.Sums.algebraic`](../lean/ProjectiveTypes.lean#L43), [`MonoidTrace.ProjectiveType.refl`](../lean/ProjectiveTypes.lean#L49), [`MonoidTrace.ProjectiveType.trans`](../lean/ProjectiveTypes.lean#L52), [`MonoidTrace.proportional.sameType`](../lean/ProjectiveTypes.lean#L56).

### ProjectiveField

Proposition 8.3, normalized types and the Mann input.

[`MonoidTrace.constant_homogeneous`](../lean/ProjectiveField.lean#L27), [`MonoidTrace.ratio_homogeneous`](../lean/ProjectiveField.lean#L31), [`MonoidTrace.Homogeneous.neg`](../lean/ProjectiveField.lean#L36), [`MonoidTrace.Homogeneous.add`](../lean/ProjectiveField.lean#L41), [`MonoidTrace.Homogeneous.mul`](../lean/ProjectiveField.lean#L51), [`MonoidTrace.Homogeneous.vanish`](../lean/ProjectiveField.lean#L61), [`MonoidTrace.Sums.match_ratios`](../lean/ProjectiveField.lean#L73).

### TypeIsolation

Proposition 8.3, normalized types and the Mann input.

[`MonoidTrace.separate_class`](../lean/TypeIsolation.lean#L23), [`MonoidTrace.AlgebraicClass.isolate`](../lean/TypeIsolation.lean#L31), [`MonoidTrace.cover_by_types`](../lean/TypeIsolation.lean#L58).

### ProjectiveCriterion

Proposition 8.3, normalized types and the Mann input.

[`MonoidTrace.normalized_zero`](../lean/ProjectiveCriterion.lean#L26), [`MonoidTrace.Matched.transfer`](../lean/ProjectiveCriterion.lean#L48).
