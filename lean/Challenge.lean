module

public import Mathlib.ModelTheory.Semantics
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Nat.Factorial.Basic
public import Mathlib.Data.ZMod.Units
public import Mathlib.GroupTheory.Index
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Algebra.Field.Subfield.Basic
public import Mathlib.Algebra.Group.Submonoid.Basic
public import Mathlib.GroupTheory.Finiteness
public import Mathlib.Order.Filter.FilterProduct
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.RingTheory.Algebraic.Basic

@[expose] public section
/-!
# Definability on the natural powers of two in the complex field

MathOverflow question by Noah Schweber. <https://mathoverflow.net/questions/484017>

The two operation symbols are ternary relation symbols for the graphs of addition
and multiplication. The existence assertion of the catalogue is named Target.
Equality is built into first-order logic. The induced structure
restricts both graphs to triples of nonnegative integer powers of two. The ambient
structure has one additional unary relation for that set. The original Target uses a
parameter-free first-order formula of finite arity. The ambient formula is evaluated
on tuples of powers of two, with quantifiers over the complex numbers. In the induced
structure, both free variables and quantified variables range over the powers of two.
-/

namespace OMA.S_mo_484017

open FirstOrder
/-- Two ternary symbols for the operation graphs. -/
inductive ArithmeticRelation : ℕ → Type
  | add : ArithmeticRelation 3
  | mul : ArithmeticRelation 3
/-- Ambient graph symbols together with the distinguished predicate. -/
inductive ExpandedRelation : ℕ → Type
  | arithmetic {n : ℕ} : ArithmeticRelation n → ExpandedRelation n
  | powers : ExpandedRelation 1
/-- Internal language, with no function symbols or named elements. -/
def arithmeticLanguage : Language := ⟨fun _ => Empty, ArithmeticRelation⟩
/-- Ambient language, with no function symbols or named elements. -/
def expandedLanguage : Language := ⟨fun _ => Empty, ExpandedRelation⟩
/-- The powers indexed by all natural numbers, including zero. -/
def powersOfTwo : Set ℂ := Set.range fun n : ℕ => (2 : ℂ) ^ n
/-- Interpret the two ternary symbols on the field. -/
def arithmeticGraph : {n : ℕ} → ArithmeticRelation n → (Fin n → ℂ) → Prop
  | _, .add, v => v 0 + v 1 = v 2
  | _, .mul, v => v 0 * v 1 = v 2

instance : arithmeticLanguage.Structure powersOfTwo where
  funMap f := nomatch f
  RelMap r v := arithmeticGraph r fun i => (v i : ℂ)
/-- Ambient field graphs with a specified unary predicate. -/
@[instance_reducible] def ambientModel (E₀ : Set ℂ) : expandedLanguage.Structure ℂ where
  funMap f := nomatch f
  RelMap
    | .arithmetic r, v => arithmeticGraph r v
    | .powers, v => v 0 ∈ E₀

instance : expandedLanguage.Structure ℂ := ambientModel powersOfTwo
/-- Does the expanded field induce a new parameter-free relation on the powers? -/
def Target : Prop :=
    ∃ (n : ℕ) (φ : expandedLanguage.Formula (Fin n)),
      ¬ ∃ ψ : arithmeticLanguage.Formula (Fin n),
        ∀ v : Fin n → powersOfTwo,
          φ.Realize (fun i => (v i : ℂ)) ↔ ψ.Realize v

end OMA.S_mo_484017

namespace DyadicTrace

variable {A E : Type}
/-- Ring expressions on a parameter space with the indicated generators. -/
inductive Expr (S : (A → ℂ) → Prop) : (A → ℂ) → Prop
  | gen {f} : S f → Expr S f
  | zero : Expr S (fun _ => 0)
  | one : Expr S (fun _ => 1)
  | add {f g} : Expr S f → Expr S g → Expr S (fun a => f a + g a)
  | neg {f} : Expr S f → Expr S (fun a => -f a)
  | mul {f g} : Expr S f → Expr S g → Expr S (fun a => f a * g a)
/-- Adjoin a coordinate of the given sort. -/
def more (S : (A → ℂ) → Prop) (v : E → ℂ) : (A × E → ℂ) → Prop :=
  fun t => t = (fun a => v a.2) ∨ ∃ f, S f ∧ t = (fun a => f a.1)
/-- Regard a witness to the restricted quantifier as a complex number. -/
def point (E₀ : Set ℂ) (u : E₀) : ℂ := u.val
/-- A polynomial test, Boolean operations, and quantification over E₀. -/
inductive BD (E₀ : Set ℂ) : {A : Type} → ((A → ℂ) → Prop) → (A → Prop) → Prop
  | atom {A : Type} {S : (A → ℂ) → Prop} {f} :
      Expr S f → BD E₀ S (fun a => f a = 0)
  | neg {A : Type} {S : (A → ℂ) → Prop} {P} :
      BD E₀ S P → BD E₀ S (fun a => ¬ P a)
  | conj {A : Type} {S : (A → ℂ) → Prop} {P Q} :
      BD E₀ S P → BD E₀ S Q → BD E₀ S (fun a => P a ∧ Q a)
  | someD {A : Type} {S : (A → ℂ) → Prop} {P} :
      BD E₀ (more S (point E₀)) P → BD E₀ S (fun a => ∃ u : ↥E₀, P (a,u))

end DyadicTrace

/-! # General multiplicative monoids

The internal language has two ternary relation symbols. Complex parameters
are allowed only in the ambient formula in Parameters. The finite-ratio
and Mann properties are explicit hypotheses, with no axioms added.
-/

noncomputable section
namespace MonoidTrace
open FirstOrder FirstOrder.Language OMA.S_mo_484017 Filter
set_option autoImplicit false
variable {ι κ K : Type} [Field K] {D : Submonoid ℂ}
/-- Parameter-free definability for an arbitrary first-order language. -/
def Defined (L : Language.{0,0}) {M : Type} [L.Structure M]
    (P : (ι → M) → Prop) : Prop :=
  ∃ φ : L.Formula ι, ∀ v, φ.Realize v ↔ P v
/-- Both graphs are restricted to triples of elements of the monoid. -/
instance graphModel (D : Submonoid ℂ) : arithmeticLanguage.Structure D where
  funMap f := nomatch f
  RelMap r v := arithmeticGraph r fun i => (v i : ℂ)
/-- The trace property of the manuscript, including arity zero. -/
def Conservative (D : Submonoid ℂ) : Prop :=
  ∀ (n : ℕ) (φ : expandedLanguage.Formula (Fin n)),
    ∃ ψ : arithmeticLanguage.Formula (Fin n), ∀ v : Fin n → D,
      @Formula.Realize expandedLanguage ℂ (ambientModel D) _ φ (fun i => (v i : ℂ)) ↔
        ψ.Realize v
/-- A point of a set, viewed inside the subfield generated by that set. -/
def embed (A : Set K) (a : A) : Subfield.closure A :=
  ⟨a,Subfield.subset_closure a.property⟩
/-- The smallest subfield of the complex numbers containing the monoid. -/
def generated (D : Submonoid ℂ) : Subfield ℂ := Subfield.closure (D : Set ℂ)
/-- The natural inclusion of the monoid into its generated field. -/
def includeD (D : Submonoid ℂ) (u : D) : generated D :=
  ⟨u,Subfield.subset_closure u.property⟩
/-- Agreement with the given graph automorphism on all monoid elements. -/
def Extends (e : D ≃[arithmeticLanguage] D) (F : generated D ≃+* generated D) : Prop :=
  ∀ x : D, F (includeD D x) = includeD D (e x)
/-- Signed sum on the indicated finite set, with true denoting a positive sign. -/
def balance (s : Finset ι) (c : ι → Bool) (v : ι → D) : ℂ :=
  ∑ i ∈ s, if c i then (v i : ℂ) else -(v i : ℂ)
/-- A vanishing signed sum with no nonempty proper vanishing subsum. -/
def minimal (s : Finset ι) (c : ι → Bool) (v : ι → D) : Prop :=
  balance s c v = 0 ∧ ∀ t : Finset ι, t ⊂ s → t.Nonempty → balance t c v ≠ 0
/-- Equality of all ratios on the support, expressed by cross multiplication. -/
def proportional (s : Finset ι) (u v : ι → D) : Prop :=
  ∀ i : ↥s, ∀ j : ↥s, u i * v j = u j * v i
/-- Every automorphism of the two graphs extends to the generated field. -/
def AutomorphismsExtend (D : Submonoid ℂ) : Prop :=
  ∀ e : D ≃[arithmeticLanguage] D, ∃ F : generated D ≃+* generated D, Extends e F
/-- Each parameter-free formula agrees on a large set, possibly depending on the formula. -/
def SameAlong (L : Language.{0,0}) {M : Type} [L.Structure M] (u : Ultrafilter κ)
    (x y : κ → ι → M) : Prop :=
  ∀ φ : L.Formula ι, ∀ᶠ k in (u : Filter κ), φ.Realize (x k) ↔ φ.Realize (y k)
/-- The ambient ultrapower field. -/
abbrev Ultra (u : Ultrafilter κ) := Germ (u : Filter κ) ℂ
/-- One coordinate of a tuple in the ultrapower of the complex field. -/
def coord (u : Ultrafilter κ) (x : κ → ι → D) (i : ι) : Ultra u :=
  (fun k => (x k i:ℂ) : κ → ℂ)
/-- The subfield generated by the indicated coordinates in the ultrapower. -/
def tupleField (u : Ultrafilter κ) (x : κ → ι → D) : Subfield (Ultra u) :=
  Subfield.closure (Set.range (coord u x))
/-- The specified coordinate regarded as an element of its generated field. -/
def generator (u : Ultrafilter κ) (x : κ → ι → D) (i : ι) : tupleField u x :=
  embed _ ⟨coord u x i,i,rfl⟩
/-- Internally indistinguishable sequences generate uniquely matched coordinate fields. -/
def SequenceTest (D : Submonoid ℂ) (u : Ultrafilter ℕ) : Prop :=
  ∀ (ι : Type) [Finite ι] (x y : ℕ → ι → D), SameAlong arithmeticLanguage u x y →
    ∃! F : tupleField u x ≃+* tupleField u y, ∀ i, F (generator u x i) = generator u y i
/-- Every singleton is internally definable without parameters. -/
def Pointwise (D : Submonoid ℂ) : Prop :=
  ∀ a : D, Defined arithmeticLanguage (fun v : Unit → D => a = v ())
/-- All ambient traces with complex parameters have parameter-free internal definitions. -/
def Parameters (D : Submonoid ℂ) : Prop :=
  ∀ (ι κ : Type) (φ : expandedLanguage.Formula (ι ⊕ κ)) (z : κ → ℂ),
    Defined arithmeticLanguage (fun v : ι → D =>
      @Formula.Realize expandedLanguage ℂ (ambientModel D) _ φ
        (Sum.elim (fun i => (v i : ℂ)) z))
/-- Every graph automorphism fixes every monoid element. -/
def Rigid (D : Submonoid ℂ) : Prop :=
  ∀ (e : D ≃[arithmeticLanguage] D) (x : D), e x = x
/-- Quotients of monoid elements. We use this set with zero excluded from D. -/
def fractions (D : Submonoid ℂ) : Set ℂ :=
  {z | ∃ a b : D, z = (a:ℂ) / (b:ℂ)}
/-- A solution of a unit equation on a finite support with no vanishing nonempty subsum. -/
def nondegenerate (D : Submonoid ℂ) (s : Finset ι) (a x : ι → ℂ) : Prop :=
  (∀ i ∈ s, x i ∈ fractions D) ∧
  (∑ i ∈ s, a i * x i) = 1 ∧
  ∀ t : Finset ι, t ⊆ s → t.Nonempty → (∑ i ∈ t, a i * x i) ≠ 0
/-- The conclusion used from the unit equation theorem. Only coordinates
on the finite support count toward distinct solutions. -/
def Mann (D : Submonoid ℂ) : Prop :=
  ∀ (ι : Type) (s : Finset ι) (a : ι → ℂ), (∀ i ∈ s, a i ≠ 0) →
    (Set.range (fun v : {x : ι → ℂ // nondegenerate D s a x} => fun i : ↥s => v.val i)).Finite
/-- Ratios to coordinate j on a nonempty finite support. -/
def normalize (s : Finset ι) (j : ↥s) (v : ι → D) : ↥s → ℂ :=
  fun i => (v i : ℂ) / (v j : ℂ)
/-- A predicate depending only on the ratios on the indicated support. -/
def Invariant (s : Finset ι) (P : (ι → D) → Prop) : Prop :=
  ∀ v w, proportional s v w → (P v ↔ P w)
/-- Agreement on all internally definable invariant predicates. -/
def ProjectiveType (s : Finset ι) (x y : ι → D) : Prop :=
  ∀ P : (ι → D) → Prop, Defined arithmeticLanguage P → Invariant s P → (P x ↔ P y)
/-- Membership in a definable invariant set with finite normalized image. -/
def AlgebraicClass (s : Finset ι) (j : ↥s) (x : ι → D) : Prop :=
  ∃ P : (ι → D) → Prop, Defined arithmeticLanguage P ∧ Invariant s P ∧ P x ∧
    (Set.range (fun v : {v : ι → D // P v} => normalize s j v.val)).Finite
/-- All minimal signed relations lie in projectively algebraic classes. -/
def AlgebraicRelations (D : Submonoid ℂ) : Prop :=
  ∀ (ι : Type) [Finite ι] (s : Finset ι) (j : ↥s) (c : ι → Bool) (x : ι → D),
    minimal s c x → AlgebraicClass s j x
/-- The subfield generated by the normalized coordinates. -/
def ratioField (s : Finset ι) (j : ↥s) (v : ι → D) :=
  Subfield.closure (Set.range (normalize s j v))
/-- A ratio regarded as an element of the ratio field. -/
def normalized (s : Finset ι) (j : ↥s) (v : ι → D) (i : ↥s) : ratioField s j v :=
  embed _ ⟨normalize s j v i,i,rfl⟩
/-- A unique isomorphism of the two ratio fields matching each coordinate. -/
def Matched (s : Finset ι) (j : ↥s) (x y : ι → D) : Prop :=
  ∃! F : ratioField s j x ≃+* ratioField s j y,
    ∀ i, F (normalized s j x i) = normalized s j y i
/-- Projective type agreement on an algebraic class forces a match of ratio fields. -/
def AlgebraicMatches (D : Submonoid ℂ) : Prop :=
  ∀ (ι : Type) [Finite ι] (s : Finset ι) (j : ↥s) (x y : ι → D),
    AlgebraicClass s j x → ProjectiveType s x y → Matched s j x y
/-- Monomials 2^m t^i with natural m and integral i. At m = 0 we require i in H. -/
def boundaryMonoid (t : ℂ) (H : AddSubgroup ℤ) (ht : t ≠ 0) : Submonoid ℂ where
  carrier := {x | ∃ m : ℕ, ∃ i : ℤ, (0 < m ∨ i ∈ H) ∧ x = (2:ℂ)^m * t^i}
  one_mem' := ⟨0,0,.inr H.zero_mem,by simp⟩
  mul_mem' := by
    rintro _ _ ⟨m,i,h,rfl⟩ ⟨n,j,q,rfl⟩
    refine ⟨m+n,i+j,?_,?_⟩
    · rcases h with a|a
      · exact .inl (Nat.add_pos_left a n)
      rcases q with b|b
      · exact .inl (Nat.add_pos_right m b)
      exact .inr (H.add_mem a b)
    · rw [pow_add,zpow_add₀ ht,mul_mul_mul_comm]

end MonoidTrace
end

/- Specification only. Solution does not import this file. -/
namespace PowersOfTwoClaim
open OMA.S_mo_484017 FirstOrder
/-- Theorem 2.2. The ambient formula can use any finite tuple of complex parameters. -/
theorem withParameters (n m : ℕ) (φ : expandedLanguage.Formula (Fin n ⊕ Fin m)) (z : Fin m → ℂ) :
    ∃ ψ : arithmeticLanguage.Formula (Fin n), ∀ v : Fin n → powersOfTwo,
      φ.Realize (Sum.elim (fun i => (v i : ℂ)) z) ↔ ψ.Realize v := by
  sorry
/-- With no parameters, the proposed additional relation in MO484017 cannot exist. -/
theorem conservative : ¬ OMA.S_mo_484017.Target := by
  sorry
/-- Lemma 2.1 in the graph language, with all free variables still ranging over ℂ. -/
theorem countablePredicate {ι : Type} (E₀ : Set ℂ) (h : E₀.Countable)
    (φ : expandedLanguage.Formula ι) :
    DyadicTrace.BD E₀ (fun f => ∃ i, f = (fun v : ι → ℂ => v i))
      (fun v => @Language.Formula.Realize expandedLanguage ℂ (ambientModel E₀) ι φ v) := by
  sorry

end PowersOfTwoClaim

noncomputable section
namespace MonoidTrace
open FirstOrder FirstOrder.Language OMA.S_mo_484017 Filter
set_option autoImplicit false
variable {ι κ K : Type} [Field K] {D : Submonoid ℂ}
/-- Theorem 8.2. For countable D it suffices to test pairs of sequences of finite tuples along one fixed nonprincipal ultrafilter on the natural numbers. -/
theorem trace_iff_sequences (D : Submonoid ℂ) (hc : (D : Set ℂ).Countable)
    (u : Ultrafilter ℕ) (hu : (u : Filter ℕ) ≤ atTop) :
    Conservative D ↔ SequenceTest D u := by
  sorry
/-- Proposition 8.1. For countable D elimination of ambient complex parameters is equivalent to the parameter-free trace property together with the internal definability of each singleton. -/
theorem parameters_iff (D : Submonoid ℂ) (hc : (D : Set ℂ).Countable) :
    Parameters D ↔ Conservative D ∧ Pointwise D := by
  sorry
/-- Corollary 8.4. For finitely generated D excluding zero with finitely many units, the Mann hypothesis implies both the automorphism and rigidity criteria. -/
theorem mann_finite_units (D : Submonoid ℂ) (hz : (0:ℂ) ∉ D)
    (fg : Monoid.FG D) (hu : Finite (↥D)ˣ) (hm : Mann D) :
    (Conservative D ↔ AutomorphismsExtend D) ∧ (Parameters D ↔ Rigid D) := by
  sorry
/-- Proposition 8.3 with the Mann hypothesis in place of the finite-ratio hypothesis, for countable complex submonoids excluding zero. -/
theorem mann_criterion (D : Submonoid ℂ) (hz : (0:ℂ) ∉ D)
    (hc : (D : Set ℂ).Countable) (hm : Mann D) :
    Conservative D ↔ AlgebraicRelations D ∧ AlgebraicMatches D := by
  sorry
/-- Theorem 8.5. For each transcendental t and every additive subgroup J of the integers, the boundary monoid has the parameter-free trace property but fails to eliminate all ambient parameters. -/
theorem boundary_separation {t : ℂ} (ht : Transcendental ℚ t) (H : AddSubgroup ℤ) :
    Conservative (boundaryMonoid t H ht.ne_zero) ∧ ¬Parameters (boundaryMonoid t H ht.ne_zero) := by
  sorry

end MonoidTrace
end
