# Lean proofs for the powers of two

Import [PowersOfTwo](PowersOfTwo.lean) for the mathematics of Section 8, or [Solution](Solution.lean) for the full collection including the statement of the catalogue problem. The namespaces are `MonoidTrace` and `PowersOfTwoClaim`.

- [PowersSpec](PowersSpec.lean) sets up the languages and all definitions. [Challenge](Challenge.lean) has its own copy of the definitions and 29 deliberate placeholders. The proof modules never import it.
- [DyadicTrace](DyadicTrace.lean) and [ComplexParameters](ComplexParameters.lean) handle the countable predicate and powers of two.
- [TraceCriterion](TraceCriterion.lean), [ParameterCriterion](ParameterCriterion.lean) and [SequenceTest](SequenceTest.lean) give the countable-monoid tests. [FiniteCriterion](FiniteCriterion.lean), [RigidCriterion](RigidCriterion.lean) and [ProjectiveCriterion](ProjectiveCriterion.lean) make the finiteness inputs explicit. See [UnitEquation](UnitEquation.lean) for the implication from the Mann hypothesis.
- [LaurentMonoids](LaurentMonoids.lean) and [BoundaryTwist](BoundaryTwist.lean) give the trace and separation theorems. [ExponentExamples](ExponentExamples.lean) contains the arithmetic of the examples.
- [Audit](Audit.lean) reports dependencies of the 29 comparisons and 271 supporting declarations. [Comparator](comparator.json) lists the three allowed axioms.

## Dependency order

| Module | Direct imports |
|---|---|
| [Challenge](Challenge.lean) | `Mathlib.ModelTheory.Semantics`, `Mathlib.Basic.Complex.Basic`, `Mathlib.Data.Set.Card`, `Mathlib.Data.Nat.Factorial.Basic`, `Mathlib.Data.ZMod.Units`, `Mathlib.GroupTheory.Index`, `Mathlib.Algebra.Order.Field.Basic`, `Mathlib.Analysis.Complex.Polynomial.Basic`, `Mathlib.Algebra.Field.Subfield.Basic`, `Mathlib.Algebra.Group.Submonoid.Basic`, `Mathlib.GroupTheory.Finiteness`, `Mathlib.Order.Filter.FilterProduct`, `Mathlib.LinearAlgebra.LinearIndependent.Lemmas`, `Mathlib.RingTheory.Algebraic.Basic` |
| [PowersSpec](PowersSpec.lean) | `Mathlib.ModelTheory.Semantics`, `Mathlib.Basic.Complex.Basic`, `Mathlib.Data.Set.Card`, `Mathlib.Data.Nat.Factorial.Basic`, `Mathlib.Data.ZMod.Units`, `Mathlib.GroupTheory.Index`, `Mathlib.Algebra.Order.Field.Basic`, `Mathlib.Analysis.Complex.Polynomial.Basic`, `Mathlib.Algebra.Field.Subfield.Basic`, `Mathlib.Algebra.Group.Submonoid.Basic`, `Mathlib.GroupTheory.Finiteness`, `Mathlib.Order.Filter.FilterProduct`, `Mathlib.LinearAlgebra.LinearIndependent.Lemmas`, `Mathlib.RingTheory.Algebraic.Basic` |
| [TraceGraphs](TraceGraphs.lean) | `PowersSpec`, `Mathlib.Algebra.Group.Submonoid.Basic`, `Mathlib.Algebra.Field.Subfield.Basic`, `Mathlib.Tactic.Ring`, `Mathlib.Tactic.Tauto` |
| [MonoidLanguage](MonoidLanguage.lean) | `TraceGraphs` |
| [FiniteSums](FiniteSums.lean) | `MonoidLanguage` |
| [MonomialSums](MonomialSums.lean) | `FiniteSums` |
| [DyadicTrace](DyadicTrace.lean) | `PowersSpec`, `Mathlib.Analysis.Complex.Polynomial.Basic`, `Mathlib.Analysis.Complex.Cardinality`, `Mathlib.Data.Set.Card`, `Mathlib.ModelTheory.Definability`, `Mathlib.Tactic.Push`, `Mathlib.Tactic.FinCases`, `Mathlib.Tactic.ByContra`, `Mathlib.Tactic.Contrapose`, `Mathlib.Tactic.Tauto`, `Mathlib.Tactic.Choose`, `Mathlib.Tactic.Ring`, `Mathlib.Tactic.NormNum`, `Mathlib.Tactic.Linarith` |
| [TraceCriterion](TraceCriterion.lean) | `MonomialSums`, `DyadicTrace` |
| [BinaryCarry](BinaryCarry.lean) | `TraceCriterion` |
| [BinaryCriterion](BinaryCriterion.lean) | `BinaryCarry` |
| [IntegerBinary](IntegerBinary.lean) | `BinaryCriterion`, `Mathlib.Data.Nat.BitIndices`, `Mathlib.Combinatorics.Colex` |
| [IndependentDirections](IndependentDirections.lean) | `IntegerBinary`, `Mathlib.LinearAlgebra.LinearIndependent.Lemmas` |
| [AgreedFractions](AgreedFractions.lean) | `TraceCriterion`, `Mathlib.Tactic.FieldSimp` |
| [FieldCorrespondence](FieldCorrespondence.lean) | `AgreedFractions` |
| [FieldExtension](FieldExtension.lean) | `FieldCorrespondence` |
| [NamedElements](NamedElements.lean) | `FieldExtension` |
| [CoefficientBasis](CoefficientBasis.lean) | `NamedElements`, `Mathlib.LinearAlgebra.Dual.Lemmas` |
| [ParameterCriterion](ParameterCriterion.lean) | `CoefficientBasis` |
| [DyadicPowers](DyadicPowers.lean) | `IndependentDirections`, `ParameterCriterion` |
| [ComplexParameters](ComplexParameters.lean) | `DyadicPowers` |
| [ExponentExamples](ExponentExamples.lean) | `PowersSpec` |
| [LaurentDirections](LaurentDirections.lean) | `IntegerBinary`, `Mathlib.RingTheory.Algebraic.Basic`, `Mathlib.LinearAlgebra.LinearIndependent.Lemmas`, `Mathlib.Algebra.Polynomial.Eval.Coeff` |
| [LaurentMonoids](LaurentMonoids.lean) | `LaurentDirections`, `IndependentDirections` |
| [SignedRelations](SignedRelations.lean) | `FieldExtension` |
| [FiniteGenerators](FiniteGenerators.lean) | `Mathlib.GroupTheory.Finiteness`, `Mathlib.Algebra.Group.Submonoid.Membership`, `Mathlib.Algebra.Group.Units.Basic`, `Mathlib.Data.Set.Finite.Lattice` |
| [GeneratorTests](GeneratorTests.lean) | `FiniteGenerators`, `MonoidLanguage` |
| [GeneratorOrbit](GeneratorOrbit.lean) | `GeneratorTests` |
| [OrbitFormula](OrbitFormula.lean) | `GeneratorOrbit` |
| [OrbitBlocks](OrbitBlocks.lean) | `SignedRelations`, `OrbitFormula` |
| [MinimalCover](MinimalCover.lean) | `OrbitBlocks` |
| [FiniteCriterion](FiniteCriterion.lean) | `MinimalCover` |
| [UnitEquation](UnitEquation.lean) | `SignedRelations` |
| [RigidCriterion](RigidCriterion.lean) | `ParameterCriterion`, `FiniteCriterion`, `UnitEquation` |
| [BinarySymmetry](BinarySymmetry.lean) | `LaurentMonoids`, `RigidCriterion` |
| [BoundaryTwist](BoundaryTwist.lean) | `BinarySymmetry` |
| [FiniteSeparation](FiniteSeparation.lean) | `TraceGraphs`, `Mathlib.Order.Filter.FilterProduct`, `Mathlib.Order.Filter.AtTopBot.Finset` |
| [GermAgreement](GermAgreement.lean) | `FieldCorrespondence`, `FiniteSeparation` |
| [UltraCriterion](UltraCriterion.lean) | `GermAgreement` |
| [SequenceTest](SequenceTest.lean) | `UltraCriterion`, `Mathlib.ModelTheory.Encoding` |
| [ProjectiveTypes](ProjectiveTypes.lean) | `FiniteCriterion` |
| [ProjectiveField](ProjectiveField.lean) | `ProjectiveTypes` |
| [TypeIsolation](TypeIsolation.lean) | `ProjectiveTypes` |
| [ProjectiveCriterion](ProjectiveCriterion.lean) | `ProjectiveField`, `TypeIsolation`, `UnitEquation` |
| [PowersOfTwo](PowersOfTwo.lean) | `ComplexParameters`, `ExponentExamples`, `BoundaryTwist`, `SequenceTest`, `ProjectiveCriterion` |
| [Solution](Solution.lean) | `PowersOfTwo` |
| [Audit](Audit.lean) | `Solution` |

[Theorem map](../docs/theorem-map.md) · [Reproduction](../docs/reproducibility.md) · [Upstream notice](UPSTREAM-NOTICE.txt)
