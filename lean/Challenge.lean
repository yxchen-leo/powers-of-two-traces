module

public import Mathlib.ModelTheory.Semantics
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Nat.Factorial.Basic
public import Mathlib.Data.ZMod.Units
public import Mathlib.GroupTheory.Index
public import Mathlib.Algebra.Order.Field.Basic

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

namespace ExponentPlane

/-- Reduction of the second coordinate, the quotient by {0} × 5ℤ. -/
def project (v : ℤ × ℤ) : ℤ × ZMod 5 := (v.1, v.2)

/-- The image of the monoid of Example 7.6 in its quotient by units. -/
def positive (w : ℤ × ZMod 5) : Prop := 0 < w.1 ∨ w = 0

/-- The proposed symmetry of the quotient. -/
def beta (w : ℤ × ZMod 5) : ℤ × ZMod 5 := (w.1, 2 * w.2)

/-- The candidate lifts multiply only the second exponent. -/
def scale (k : ℕ) (v : ℤ × ℤ) : ℤ × ℤ := (v.1, k * v.2)

/-- The additive homomorphism on the exponent group with second multiplier k. -/
def scaleHom (k : ℕ) : (ℤ × ℤ) →+ (ℤ × ℤ) where
  toFun := scale k
  map_zero' := Prod.ext rfl (mul_zero _)
  map_add' _ _ := Prod.ext rfl (mul_add _ _ _)

end ExponentPlane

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

open ExponentPlane

/-- Example 7.6. Membership is the inverse image of the positive cone. -/
theorem quotientMonoid (v : ℤ × ℤ) :
    positive (project v) ↔ 0 < v.1 ∨ (v.1 = 0 ∧ (5 : ℤ) ∣ v.2) := by
  sorry

/-- The symmetry of the quotient fixes the first axis and respects the cone. -/
theorem quotientAction :
    Function.Bijective beta ∧ (∀ x y, beta (x + y) = beta x + beta y) ∧
    (∀ w, positive (beta w) ↔ positive w) ∧ ∀ m, beta (m, 0) = (m, 0) := by
  sorry

/-- The symmetry has no lift to an additive automorphism of the exponent group. -/
theorem obstruction :
    ¬ ∃ e : (ℤ × ℤ) ≃+ (ℤ × ℤ), ∀ v, project (e v) = beta (project v) := by
  sorry

/-- For each n the symmetry lifts to an embedding with index coprime to n!. -/
theorem finiteLifts (n : ℕ) :
    ∃ k : ℕ, (k : ZMod 5) = 2 ∧ k.Coprime n.factorial ∧
      (scaleHom k).range.index = k ∧ Function.Injective (scale k) ∧
      (∀ v w, scale k (v + w) = scale k v + scale k w) ∧
      (∀ m, scale k (m, 0) = (m, 0)) ∧
      (∀ v, project (scale k v) = beta (project v)) ∧
      (∀ v, positive (project (scale k v)) ↔ positive (project v)) ∧
      ∀ v, (∃ u, scale k u = v) ↔ (k : ℤ) ∣ v.2 := by
  sorry

/-- Two powers with integer exponents sum to one only in the dyadic case. -/
theorem unitEquation {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {x : K} (hx : 2 ≤ x) (a b : ℤ) :
    x ^ a + x ^ b = 1 ↔ x = 2 ∧ a = -1 ∧ b = -1 := by
  sorry

end PowersOfTwoClaim
