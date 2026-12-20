# Lean proofs for the powers of two

To use the results, import [PowersOfTwo](PowersOfTwo.lean). For the list of statements compared in this release, see [Solution](Solution.lean) in the namespace `PowersOfTwoClaim`.

1. [PowersSpec](PowersSpec.lean) defines the two relational languages, the catalogue assertion, the inductive representation of bounded predicates and the maps on exponent coordinates.
2. [DyadicTrace](DyadicTrace.lean) eliminates unrestricted quantifiers using countability and finite root sets. It proves the parameter-free case by binary carries.
3. [ComplexParameters](ComplexParameters.lean) proves parameter elimination by taking rational coordinates of the finitely many coefficients. The finite support bound works for every input. It yields the stronger trace theorem.
4. [ExponentExamples](ExponentExamples.lean) covers the two-power equation and the quotient calculation in Example 7.6, including the exact index and the nonexistence of an automorphism lift.

[Challenge](Challenge.lean) is an independent specification with eight placeholders. It imports Mathlib alone. The proof modules do not import the specification. Keep the two environments separate. [Audit](Audit.lean) prints axiom reports for the eight comparisons and 33 further declarations. The [comparison configuration](comparator.json) records the allowed axioms.

## Dependency order

| Module | Direct imports |
| --- | --- |
| [Challenge](Challenge.lean) | `Mathlib.ModelTheory.Semantics`, `Mathlib.Basic.Complex.Basic`, `Mathlib.Data.Set.Card`, `Mathlib.Data.Nat.Factorial.Basic`, `Mathlib.Data.ZMod.Units`, `Mathlib.GroupTheory.Index`, `Mathlib.Algebra.Order.Field.Basic` |
| [PowersSpec](PowersSpec.lean) | `Mathlib.ModelTheory.Semantics`, `Mathlib.Basic.Complex.Basic`, `Mathlib.Data.Set.Card`, `Mathlib.Data.Nat.Factorial.Basic`, `Mathlib.Data.ZMod.Units`, `Mathlib.GroupTheory.Index`, `Mathlib.Algebra.Order.Field.Basic` |
| [DyadicTrace](DyadicTrace.lean) | `PowersSpec`, `Mathlib.Analysis.Complex.Polynomial.Basic`, `Mathlib.Analysis.Complex.Cardinality`, `Mathlib.Data.Set.Card`, `Mathlib.ModelTheory.Definability`, `Mathlib.Tactic.Push`, `Mathlib.Tactic.FinCases`, `Mathlib.Tactic.ByContra`, `Mathlib.Tactic.Contrapose`, `Mathlib.Tactic.Tauto`, `Mathlib.Tactic.Choose`, `Mathlib.Tactic.Ring`, `Mathlib.Tactic.NormNum`, `Mathlib.Tactic.Linarith`, `Mathlib.Combinatorics.Colex` |
| [ExponentExamples](ExponentExamples.lean) | `PowersSpec` |
| [ComplexParameters](ComplexParameters.lean) | `DyadicTrace`, `Mathlib.LinearAlgebra.Dual.Lemmas` |
| [PowersOfTwo](PowersOfTwo.lean) | `ComplexParameters`, `ExponentExamples` |
| [Solution](Solution.lean) | `PowersOfTwo` |
| [Audit](Audit.lean) | `Solution` |

[Theorem map](../docs/theorem-map.md) · [Reproduction](../docs/reproducibility.md) · [Upstream notice](UPSTREAM-NOTICE.txt)
