module

public import DyadicTrace
public import Mathlib.LinearAlgebra.Dual.Lemmas

@[expose] public section
noncomputable section
namespace DyadicTrace
/-!
# External complex parameters on the dyadic monoid

For each polynomial equality, only finitely many rational coordinates of
the coefficients can occur. Every monomial on the powers of two is an
integer. Clearing the finitely many rational denominators in one coordinate
reduces its zero test to the parameter-free binary carry argument.
-/

open OMA.S_mo_484017 FirstOrder

variable {ι κ : Type} {f g : (ι → D) → ℂ}

variable {A : Type} {S : (A → ℂ) → Prop}

/-- A finite complex linear combination of differences of sums of monomials. -/
inductive Combination : ((ι → D) → ℂ) → Prop
  | term (c : ℂ) {u} : Diff u → Combination (fun v => c * u v)
  | add {u w} : Combination u → Combination w → Combination (fun v => u v + w v)

lemma Diff.integer (p : Diff f) (v : ι → D) : ∃ n : ℤ, f v = (n : ℂ) :=
  match p with
  | ⟨_, _, ⟨_, s, x, eg⟩, ⟨_, t, y, eh⟩, e⟩ =>
    ⟨(total s x v : ℤ) - (total t y v : ℤ),
      (e v).trans ((congrArg₂ (· - ·) (eg v) (eh v)).trans
        ((Int.cast_sub _ _).trans
          (congrArg₂ (· - ·) (Int.cast_natCast _) (Int.cast_natCast _))).symm)⟩

lemma Diff.map_scaled (p : Diff f) (c : ℂ) (v : ι → D) (l : ℂ →ₗ[ℚ] ℚ) :
    (l (c * f v) : ℂ) = l c * f v := by
  obtain ⟨n, hn⟩ := p.integer v
  rw [hn, mul_comm c, ← zsmul_eq_mul, map_zsmul, zsmul_eq_mul, Rat.cast_mul, Rat.cast_intCast, mul_comm]

lemma Diff.map_vanish (p : Diff f) {c : ℂ} {l : ℂ →ₗ[ℚ] ℚ} (hl : l c = 0) (v : ι → D) :
    l (c * f v) = 0 := by
  simpa only [hl, Rat.cast_zero, zero_mul, Rat.cast_eq_zero] using p.map_scaled c v l

variable {β : Type}

open scoped Classical in
lemma Combination.finiteSupport (p : Combination f) (b : Module.Basis β ℚ ℂ) :
    ∃ s : Finset β, ∀ i, i ∉ s → ∀ v, b.coord i (f v) = 0 :=
  Combination.rec
    (motive := fun u _ => ∃ s : Finset β, ∀ i, i ∉ s → ∀ v, b.coord i (u v) = 0)
    (fun c {_} h =>
      ⟨(b.repr c).support, fun i hi =>
        h.map_vanish ((b.coord_apply i c).trans (Finsupp.notMem_support_iff.mp hi))⟩)
    (fun _ _ ⟨s, hs⟩ ⟨t, ht⟩ =>
      ⟨s ∪ t, fun i hi v => (map_add (b.coord i) _ _).trans
        ((congrArg₂ (· + ·)
          (hs i (fun h => hi (Finset.mem_union_left t h)) v)
          (ht i (fun h => hi (Finset.mem_union_right s h)) v)).trans (zero_add _))⟩) p

lemma Diff.congr (p : Diff f) (h : ∀ v, f v = g v) : Diff g := funext h ▸ p

lemma Diff.natural : ∀ n : ℕ, Diff (fun _ : ι → D => (n : ℂ))
  | 0 => Pack.zero.diff.congr fun _ => Nat.cast_zero.symm
  | n+1 => ((Diff.natural n).add Pack.one.diff).congr fun _ => (Nat.cast_succ _).symm

lemma Diff.intCast : ∀ n : ℤ, Diff (fun _ : ι → D => (n : ℂ))
  | .ofNat n => (Diff.natural n).congr fun _ => (Int.cast_natCast n).symm
  | .negSucc n => (Diff.natural (n+1)).neg.congr fun _ => (Int.cast_negSucc _).symm

/-- A common positive denominator for all evaluations of one rational coordinate. -/
def Cleared (f : (ι → D) → ℂ) : Prop :=
  ∃ n : ℕ, n ≠ 0 ∧ Diff (fun v => (n : ℂ) * f v)

lemma Cleared.add (u : Cleared f) (w : Cleared g) :
    Cleared (fun v => f v + g v) :=
  match u, w with
  | ⟨m, hm, p⟩, ⟨n, hn, q⟩ =>
    ⟨m*n, mul_ne_zero hm hn,
      (((Diff.natural n).mul p).add ((Diff.natural m).mul q)).congr
        (fun v => by simp only [Nat.cast_mul, mul_add, ← mul_assoc, mul_comm (n : ℂ) (m : ℂ)])⟩

lemma Diff.rat_mul (p : Diff f) (q : ℚ) : Cleared (fun v => (q : ℂ) * f v) :=
  ⟨q.den, q.den_ne_zero, ((Diff.intCast q.num).mul p).congr
    (fun v => by rw [← mul_assoc, ← Rat.cast_natCast, ← Rat.cast_mul,
      Rat.den_mul_eq_num, Rat.cast_intCast])⟩

lemma Cleared.congr (p : Cleared f) (h : ∀ v, f v = g v) : Cleared g := funext h ▸ p

lemma Combination.cleared (p : Combination f) (l : ℂ →ₗ[ℚ] ℚ) :
    Cleared (fun v => (l (f v) : ℂ)) :=
  Combination.rec (motive := fun u _ => Cleared (fun v => (l (u v) : ℂ)))
    (fun c {_} h => (h.rat_mul (l c)).congr fun v => (h.map_scaled c v l).symm)
    (fun _ _ ih jh => (ih.add jh).congr fun _ =>
      ((congrArg Rat.cast (map_add l _ _)).trans (Rat.cast_add _ _)).symm) p

lemma Combination.component (p : Combination f) (l : ℂ →ₗ[ℚ] ℚ) :
    Ar (fun v => l (f v) = 0) :=
  match p.cleared l with
  | ⟨n, hn, h⟩ => h.isZero.congr fun _ => by simp [hn]

/-- Finitely many rational coordinate tests suffice on a fixed expression. -/
lemma Combination.isZero (p : Combination f) : Ar (fun v => f v = 0) := by
  let b := Module.Free.chooseBasis ℚ ℂ
  obtain ⟨s, hs⟩ := p.finiteSupport b
  exact (Ar.iAll (fun i : s => p.component (b.coord i))).congr fun v =>
    ⟨fun h => b.repr.injective
      ((Finsupp.ext fun i => (b.coord_apply i (f v)).symm.trans
        (Classical.byCases (fun hi : i ∈ s => h ⟨i, hi⟩)
          (fun hi => hs i hi v))).trans (map_zero b.repr).symm),
     fun h i => h.symm ▸ map_zero (b.coord i)⟩

lemma Combination.congr (p : Combination f) (h : ∀ v, f v = g v) : Combination g :=
  funext h ▸ p

lemma Combination.const (c : ℂ) : Combination (fun _ : ι → D => c) :=
  (term c Pack.one.diff).congr fun _ => mul_one _

lemma Combination.var (i : ι) : Combination (fun v : ι → D => dv (v i)) :=
  (term 1 (Diff.var i)).congr fun _ => one_mul _

lemma Combination.pull (p : Combination f) (m : ι → κ) :
    Combination (fun v : κ → D => f (v ∘ m)) :=
  Combination.rec (motive := fun u _ => Combination (fun v : κ → D => u (v ∘ m)))
    (fun c {_} h => term c (h.pull m)) (fun _ _ ih jh => ih.add jh) p

lemma Combination.mul_term (p : Combination f) (c : ℂ) (q : Diff g) :
    Combination (fun v => f v * (c * g v)) :=
  Combination.rec (motive := fun u _ => Combination (fun v => u v * (c * g v)))
    (fun a {_} h => (term (a * c) (h.mul q)).congr fun _ => mul_mul_mul_comm _ _ _ _)
    (fun _ _ ih jh => (ih.add jh).congr fun _ => (add_mul _ _ _).symm) p

lemma Combination.mul (p : Combination f) (q : Combination g) :
    Combination (fun v => f v * g v) :=
  Combination.rec (motive := fun u _ => Combination (fun v => f v * u v))
    (fun c {_} h => p.mul_term c h)
    (fun _ _ ih jh => (ih.add jh).congr fun _ => (mul_add _ _ _).symm) q

lemma Combination.neg (p : Combination f) : Combination (fun v => -f v) :=
  ((Combination.const (-1)).mul p).congr fun _ => neg_one_mul _

lemma Expr.parameters {x : A → ℂ} (p : Expr S x) (m : (ι → D) → A)
    (h : ∀ f, S f → Combination (fun v => f (m v))) :
    Combination (fun v => x (m v)) :=
  Expr.rec (motive := fun y _ => Combination (fun v => y (m v)))
    (fun he => h _ he) (Combination.const 0) (Combination.const 1)
    (fun _ _ ih jh => ih.add jh) (fun _ ih => ih.neg)
    (fun _ _ ih jh => ih.mul jh) p

lemma BD.parameters {P : A → Prop} (p : BD powersOfTwo S P) (m : (ι → D) → A)
    (h : ∀ f, S f → Combination (fun v => f (m v))) : Ar (fun v => P (m v)) :=
  BD.rec (motive := fun {B} R Q _ => ∀ {ι : Type} (m : (ι → D) → B),
      (∀ f, R f → Combination (fun v => f (m v))) → Ar (fun v => Q (m v)))
    (fun {_ _ _} he {_} m h => (he.parameters m h).isZero)
    (fun {_ _ _} _ ih {_} m h => (ih m h).neg)
    (fun {_ _ _ _} _ _ ih jh {_} m h => (ih m h).conj (jh m h))
    (fun {_ _ _} _ ih {ι} m h =>
      (ih (ι := ι ⊕ Unit) (fun v => (m (v ∘ Sum.inl), v (.inr ())))
        (fun t he => match t, he with
          | _, Or.inl rfl => Combination.var (Sum.inr () : ι ⊕ Unit)
          | _, Or.inr ⟨f, hf, rfl⟩ => (h f hf).pull Sum.inl)).bind.congr
        (fun _ => ⟨fun ⟨w, hw⟩ => ⟨w (), hw⟩, fun ⟨u, hu⟩ => ⟨fun _ => u, hu⟩⟩))
    p m h

/-- Parameter elimination for traces on the dyadic monoid. -/
theorem with_parameters (φ : expandedLanguage.Formula (ι ⊕ κ)) (z : κ → ℂ) :
    Ar (fun v : ι → D => φ.Realize (Sum.elim (fun i => dv (v i)) z)) := by
  have hb := ambient (E₀ := powersOfTwo) (A := ι → D) (S := Combination) φ
    (fun v => Sum.elim (fun i => dv (v i)) z) (fun _ => default)
    (fun i => match i with
      | .inl j => Expr.gen (Combination.var j)
      | .inr k => Expr.gen (Combination.const (z k))) (fun j => Fin.elim0 j)
  exact (hb.parameters id (fun _ h => h)).congr fun _ =>
    iff_of_eq (congrArg (fun w => FirstOrder.Language.BoundedFormula.Realize φ _ w)
      (Subsingleton.elim _ _))

end DyadicTrace
end
