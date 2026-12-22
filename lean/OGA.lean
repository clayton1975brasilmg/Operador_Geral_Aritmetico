/-
OGA.lean -- the General Arithmetic Operator M(b,n)
Author: Clayton Ramos Pereira

This file compiles with Lean 4.15.0 alone (no Mathlib):  lean OGA.lean
It declares no axioms of its own and contains no `sorry`.

What is proved is abstract: the exponential `b^x` and the logarithm `log_b x`
enter only through the hypotheses collected in the structure `ExpLog`.
The instance for the real numbers needs Mathlib. It is written as a comment at
the end of the file and has NOT been compiled.

Correspondence with the article:
  Theorem 1.1      no_common_operation
  Proposition 1.2  marta_log_of_sum
  Definition 2.1   IsFamily
  Theorem 2.4      M_isFamily, family_unique, family_functional
  Proposition 2.5  level_neg_one, level_one, level_two
-/
namespace OGA.LogCore
universe u
variable {X : Type u}

/-! ## Iteration of a function -/

def iter (f : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => f (iter f n x)

theorem iter_add (f : X → X) (m n : Nat) (x : X) :
    iter f (m+n) x = iter f m (iter f n x) := by
  induction m with
  | zero => simp [iter]
  | succ m ih =>
    rw [Nat.succ_add]
    change f (iter f (m+n) x) = f (iter f m (iter f n x))
    rw [ih]

theorem iter_injective (f : X → X)
    (hf : ∀ {x y : X}, f x = f y → x = y) (n : Nat) :
    ∀ {x y : X}, iter f n x = iter f n y → x = y := by
  induction n with
  | zero => intro x y h; exact h
  | succ n ih =>
    intro x y h
    exact ih (hf h)

def Domain (f : X → X) (n : Nat) (x : X) : Prop :=
  ∃ y, iter f n y = x

def Forward (f : X → X) (n : Nat) (x y : X) : Prop := iter f n x = y

def Backward (f : X → X) (n : Nat) (x y : X) : Prop := iter f n y = x

theorem domain_nested (f : X → X) (n : Nat) (x : X) :
    Domain f (n+1) x → Domain f n x := by
  intro h
  obtain ⟨y, hy⟩ := h
  exact ⟨iter f 1 y, (iter_add f n 1 y).symm.trans hy⟩

theorem domain_strict_witness (f : X → X)
    (hf : ∀ {x y : X}, f x = f y → x = y)
    (a : X) (ha : ∀ y, f y ≠ a) (n : Nat) :
    Domain f n (iter f n a) ∧ ¬ Domain f (n+1) (iter f n a) := by
  constructor
  · exact ⟨a, rfl⟩
  · intro h
    obtain ⟨y, hy⟩ := h
    have he : iter f n (iter f 1 y) = iter f n a :=
      (iter_add f n 1 y).symm.trans hy
    exact ha y (iter_injective f hf n he)

theorem backward_unique (f : X → X)
    (hf : ∀ {x y : X}, f x = f y → x = y)
    (n : Nat) (x y z : X) :
    Backward f n x y → Backward f n x z → y = z := by
  intro hy hz
  exact iter_injective f hf n (hy.trans hz.symm)

theorem cancel_forward_backward (f : X → X)
    (hf : ∀ {x y : X}, f x = f y → x = y)
    (n : Nat) (x z : X) :
    (∃ y, Forward f n x y ∧ Backward f n y z) ↔ x = z := by
  constructor
  · intro h
    obtain ⟨y, hxy, hyz⟩ := h
    exact iter_injective f hf n (hxy.trans hyz.symm)
  · intro h
    subst z
    exact ⟨iter f n x, rfl, rfl⟩

theorem cancel_backward_forward (f : X → X) (n : Nat) (x z : X) :
    (∃ y, Backward f n x y ∧ Forward f n y z) ↔
      Domain f n x ∧ x = z := by
  constructor
  · intro h
    obtain ⟨y, hy, hz⟩ := h
    exact ⟨⟨y, hy⟩, hy.symm.trans hz⟩
  · intro h
    obtain ⟨⟨y, hy⟩, hxz⟩ := h
    exact ⟨y, hy, hy.trans hxz⟩

/-! ## Compositions of integer orders -/

/-- Normal form: `f^p` after the partial inverse of `f^q`. -/
def Normal (f : X → X) (p q : Nat) (x z : X) : Prop :=
  ∃ u, iter f q u = x ∧ iter f p u = z

theorem normal_domain (f : X → X) (p q : Nat) (x : X) :
    (∃ z, Normal f p q x z) ↔ Domain f q x := by
  constructor
  · rintro ⟨z, u, hu, _⟩
    exact ⟨u, hu⟩
  · rintro ⟨u, hu⟩
    exact ⟨iter f p u, u, hu, rfl⟩

theorem normal_comp_le (f : X → X)
    (hf : ∀ {x y : X}, f x = f y → x = y)
    (p q r k : Nat) (x z : X) :
    (∃ y, Normal f (q+k) r x y ∧ Normal f p q y z) ↔
      Normal f (p+k) r x z := by
  constructor
  · rintro ⟨y, ⟨u, hru, hy⟩, v, hqv, hz⟩
    have h : iter f q (iter f k u) = iter f q v := by
      rw [← iter_add, hy, hqv]
    have hv : iter f k u = v := iter_injective f hf q h
    exact ⟨u, hru, by rw [iter_add, hv, hz]⟩
  · rintro ⟨u, hu, hz⟩
    exact ⟨iter f (q+k) u, ⟨u, hu, rfl⟩,
      ⟨iter f k u, (iter_add f q k u).symm,
        (iter_add f p k u).symm.trans hz⟩⟩

theorem normal_comp_ge (f : X → X)
    (hf : ∀ {x y : X}, f x = f y → x = y)
    (p q r k : Nat) (x z : X) :
    (∃ y, Normal f q r x y ∧ Normal f p (q+k) y z) ↔
      Normal f p (r+k) x z := by
  constructor
  · rintro ⟨y, ⟨u, hu, hy⟩, v, hv, hz⟩
    have h : iter f q u = iter f q (iter f k v) := by
      rw [← iter_add, hy, hv]
    have huv : u = iter f k v := iter_injective f hf q h
    exact ⟨v, by rw [iter_add, ← huv, hu], hz⟩
  · rintro ⟨v, hv, hz⟩
    exact ⟨iter f (q+k) v,
      ⟨iter f k v, (iter_add f r k v).symm.trans hv,
        (iter_add f q k v).symm⟩, ⟨v, rfl, hz⟩⟩

/-- An integer index `k` acts as follows: `k ≥ 0` undoes `f` k times
(iterated logarithm), `k < 0` applies `f` |k| times (iterated exponential). -/
def Step (f : X → X) : Int → X → X → Prop
  | Int.ofNat n, x, y => iter f n y = x
  | Int.negSucc n, x, y => iter f (n+1) x = y

/-- Indices applied in order, the first of the list first. -/
def Path (f : X → X) : List Int → X → X → Prop
  | [], x, z => x = z
  | k :: l, x, z => ∃ y, Step f k x y ∧ Path f l y z

/-- Largest partial sum, the empty sum 0 included. -/
def height : List Int → Nat
  | [] => 0
  | k :: l => (k + height l).toNat

def total : List Int → Int
  | [] => 0
  | k :: l => k + total l

theorem total_le_height (l : List Int) : total l ≤ height l := by
  induction l with
  | nil => simp [total, height]
  | cons k l ih => simp only [total, height]; omega

/-- Normal form of an arbitrary composition. -/
theorem path_iff_normal (f : X → X)
    (hf : ∀ {x y : X}, f x = f y → x = y) (l : List Int) :
    ∀ x z : X, Path f l x z ↔
      Normal f ((height l : Int) - total l).toNat (height l) x z := by
  induction l with
  | nil =>
    intro x z
    constructor
    · intro h; exact ⟨x, rfl, h⟩
    · rintro ⟨u, h1, h2⟩; exact h1.symm.trans h2
  | cons k l ih =>
    intro x z
    have hle := total_le_height l
    cases k with
    | ofNat n =>
      have e1 : height (Int.ofNat n :: l) = n + height l := by
        simp only [height, Int.ofNat_eq_coe]; omega
      have e2 : ((height (Int.ofNat n :: l) : Int) - total (Int.ofNat n :: l)).toNat
          = ((height l : Int) - total l).toNat := by
        rw [e1]; simp only [total, Int.ofNat_eq_coe]; omega
      rw [e2, e1]
      constructor
      · rintro ⟨y, hy, hp⟩
        obtain ⟨u, hu, hz⟩ := (ih y z).1 hp
        have hy' : iter f n y = x := hy
        exact ⟨u, by rw [iter_add, hu, hy'], hz⟩
      · rintro ⟨u, hu, hz⟩
        exact ⟨iter f (height l) u, (iter_add f n (height l) u).symm.trans hu,
          (ih _ z).2 ⟨u, rfl, hz⟩⟩
    | negSucc n =>
      have hk : Int.negSucc n = -((n : Int) + 1) := Int.negSucc_eq n
      have hh : height (Int.negSucc n :: l) = height l - (n + 1) := by
        show (Int.negSucc n + (height l : Int)).toNat = _
        rw [hk]; omega
      have ht : total (Int.negSucc n :: l) = -((n : Int) + 1) + total l := by
        show Int.negSucc n + total l = _
        rw [hk]
      by_cases h : n + 1 ≤ height l
      · have e1 : height l = (n+1) + height (Int.negSucc n :: l) := by
          omega
        have e2 : ((height (Int.negSucc n :: l) : Int) - total (Int.negSucc n :: l)).toNat
            = ((height l : Int) - total l).toNat := by
          rw [ht]; omega
        rw [e2]
        constructor
        · rintro ⟨y, hy, hp⟩
          obtain ⟨u, hu, hz⟩ := (ih y z).1 hp
          have hy' : iter f (n+1) x = y := hy
          rw [e1, iter_add, ← hy'] at hu
          exact ⟨u, iter_injective f hf (n+1) hu, hz⟩
        · rintro ⟨u, hu, hz⟩
          refine ⟨iter f (n+1) x, rfl, (ih _ z).2 ⟨u, ?_, hz⟩⟩
          rw [← hu, ← iter_add, ← e1]
      · have e1 : height (Int.negSucc n :: l) = 0 := by
          omega
        have e3 : n + 1 = height l + (n + 1 - height l) := by omega
        have e2 : ((height (Int.negSucc n :: l) : Int) - total (Int.negSucc n :: l)).toNat
            = ((height l : Int) - total l).toNat + (n + 1 - height l) := by
          rw [e1, ht]; omega
        rw [e2, e1]
        constructor
        · rintro ⟨y, hy, hp⟩
          obtain ⟨u, hu, hz⟩ := (ih y z).1 hp
          have hy' : iter f (n+1) x = y := hy
          rw [e3, iter_add, ← hu] at hy'
          have hxu := iter_injective f hf _ hy'
          exact ⟨x, rfl, by rw [iter_add, hxu, hz]⟩
        · rintro ⟨u, hu, hz⟩
          have hu' : u = x := hu
          subst hu'
          refine ⟨iter f (n+1) u, rfl, (ih _ z).2
            ⟨iter f (n + 1 - height l) u, ?_, (iter_add f _ _ u).symm.trans hz⟩⟩
          rw [← iter_add, ← e3]

/-- Exact domain: the composition exists at `x` if and only if `x` lies in the
domain of the largest partial sum. -/
theorem path_domain (f : X → X)
    (hf : ∀ {x y : X}, f x = f y → x = y) (l : List Int) (x : X) :
    (∃ z, Path f l x z) ↔ Domain f (height l) x := by
  constructor
  · rintro ⟨z, h⟩
    exact (normal_domain f _ _ x).1 ⟨z, (path_iff_normal f hf l x z).1 h⟩
  · intro h
    obtain ⟨z, hz⟩ := (normal_domain f _ _ x).2 h
    exact ⟨z, (path_iff_normal f hf l x z).2 hz⟩

/-! ## Iterated logarithm L(b,n) and iterated exponential P(b,n)

`ExpLog` collects what the proofs use of `b^x` and `log_b x`. These are
hypotheses of a structure, not axioms. -/

structure ExpLog (X : Type u) where
  Pos : X → Prop
  exp : X → X
  log : X → X
  exp_pos : ∀ x, Pos (exp x)
  log_exp : ∀ x, log (exp x) = x
  exp_log : ∀ x, Pos x → exp (log x) = x

namespace ExpLog

theorem exp_inj (B : ExpLog X) {x y : X} (h : B.exp x = B.exp y) : x = y := by
  rw [← B.log_exp x, h, B.log_exp]

/-- Iterated exponential of order `n ≥ 0`. -/
def P (B : ExpLog X) : Nat → X → X := iter B.exp

/-- Iterated logarithm of order `n ≥ 0`, as a relation:
`L n x y` says that `L(b,n)(x)` exists and equals `y`. -/
def L (B : ExpLog X) : Nat → X → X → Prop
  | 0, x, y => x = y
  | n+1, x, y => ∃ t, L B n x t ∧ B.Pos t ∧ B.log t = y

/-- The iterated logarithm is the inverse of the iterated exponential. -/
theorem L_iff_P (B : ExpLog X) (n : Nat) :
    ∀ x y : X, B.L n x y ↔ B.P n y = x := by
  induction n with
  | zero => intro x y; exact ⟨fun h => h.symm, fun h => h.symm⟩
  | succ n ih =>
    intro x y
    have hs : B.P (n+1) y = B.P n (B.exp y) := iter_add B.exp n 1 y
    constructor
    · rintro ⟨t, hL, hp, ht⟩
      rw [hs, ← ht, B.exp_log t hp]
      exact (ih x t).1 hL
    · intro h
      exact ⟨B.exp y, (ih x _).2 (hs.symm.trans h), B.exp_pos y, B.log_exp y⟩

/-- `L(b,n)(x)` exists if and only if `x` lies in `D(b,n)`. -/
theorem L_domain (B : ExpLog X) (n : Nat) (x : X) :
    (∃ y, B.L n x y) ↔ Domain B.exp n x :=
  ⟨fun ⟨y, h⟩ => ⟨y, (B.L_iff_P n x y).1 h⟩,
   fun ⟨y, h⟩ => ⟨y, (B.L_iff_P n x y).2 h⟩⟩

/-- Iterated exponential of integer index: `P(b,-n) = L(b,n)`. -/
def PInt (B : ExpLog X) : Int → X → X → Prop
  | Int.ofNat n, x, y => B.P n x = y
  | Int.negSucc n, x, y => B.L (n+1) x y

/-- Iterated logarithm of integer index: `L(b,n) = P(b,-n)`. -/
def LInt (B : ExpLog X) (n : Int) (x y : X) : Prop := B.PInt (-n) x y

theorem LInt_eq_step (B : ExpLog X) (n : Int) (x y : X) :
    B.LInt n x y ↔ Step B.exp n x y := by
  match n with
  | Int.ofNat 0 => exact ⟨fun h => h.symm, fun h => h.symm⟩
  | Int.ofNat (n+1) => exact B.L_iff_P (n+1) x y
  | Int.negSucc n => exact Iff.rfl

/-- For every integer `n`, `P(b,n)` and `P(b,-n)` are mutually inverse. -/
theorem PInt_neg (B : ExpLog X) (n : Int) (x y : X) :
    B.PInt n x y ↔ B.PInt (-n) y x := by
  match n with
  | Int.ofNat 0 => exact ⟨fun h => h.symm, fun h => h.symm⟩
  | Int.ofNat (n+1) => exact (B.L_iff_P (n+1) y x).symm
  | Int.negSucc n => exact B.L_iff_P (n+1) x y

/-! ## The operator M(b,n)

A partial binary operation is a relation: `R n x y z` says that
`x M(b,n) y` exists and equals `z`. `add` is the operation of level 0. -/

/-- Definition 2.1 of the article. -/
structure IsFamily (B : ExpLog X) (add : X → X → X)
    (R : Int → X → X → X → Prop) : Prop where
  /-- (i) level 0 is the addition -/
  zero : ∀ x y z, R 0 x y z ↔ add x y = z
  /-- (ii) the recurrence, together with the condition of existence -/
  recurrence : ∀ n x y z,
    R (n-1) x y z ↔ ∃ w, R n (B.exp x) (B.exp y) w ∧ B.Pos w ∧ B.log w = z
  /-- (iii) positive operands and results from level 1 on -/
  pos : ∀ n x y z, 1 ≤ n → R n x y z → B.Pos x ∧ B.Pos y ∧ B.Pos z

/-- The operator, by one formula for all integer levels:
`z = x M(b,n) y` when `L(b,n)(z) = L(b,n)(x) + L(b,n)(y)`. -/
def M (B : ExpLog X) (add : X → X → X) (n : Int) (x y z : X) : Prop :=
  ∃ u v, B.LInt n x u ∧ B.LInt n y v ∧ B.LInt n z (add u v)

/-- `L(b,n)(b^x) = L(b,n-1)(x)`, for every integer `n`. -/
theorem LInt_exp (B : ExpLog X) (n : Int) (x u : X) :
    B.LInt n (B.exp x) u ↔ B.LInt (n-1) x u := by
  rw [LInt_eq_step, LInt_eq_step]
  match n with
  | Int.ofNat 0 =>
    show u = B.exp x ↔ B.exp x = u
    exact ⟨Eq.symm, Eq.symm⟩
  | Int.ofNat (k+1) =>
    have h : (Int.ofNat (k+1) - 1) = Int.ofNat k := by
      simp only [Int.ofNat_eq_coe]; omega
    rw [h]
    show B.exp (iter B.exp k u) = B.exp x ↔ iter B.exp k u = x
    exact ⟨B.exp_inj, fun h => by rw [h]⟩
  | Int.negSucc k =>
    have h : (Int.negSucc k - 1) = Int.negSucc (k+1) := rfl
    rw [h]
    show iter B.exp (k+1) (B.exp x) = u ↔ iter B.exp (k+1+1) x = u
    have e : iter B.exp (k+1+1) x = iter B.exp (k+1) (B.exp x) :=
      iter_add B.exp (k+1) 1 x
    rw [e]

theorem LInt_pos (B : ExpLog X) (n : Int) (hn : 1 ≤ n) (x u : X)
    (h : B.LInt n x u) : B.Pos x := by
  rw [LInt_eq_step] at h
  match n, hn, h with
  | Int.ofNat (k+1), _, h =>
    have h' : B.exp (iter B.exp k u) = x := h
    rw [← h']; exact B.exp_pos _
  | Int.ofNat 0, hn, _ => exact absurd hn (by decide)
  | Int.negSucc k, hn, _ => exact absurd hn (by rw [Int.negSucc_eq]; omega)

/-- Theorem 2.4, existence. -/
theorem M_isFamily (B : ExpLog X) (add : X → X → X) :
    IsFamily B add (B.M add) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x y z
    constructor
    · rintro ⟨u, v, hu, hv, hz⟩
      have hu' : x = u := hu
      have hv' : y = v := hv
      have hz' : z = add u v := hz
      rw [hu', hv', hz']
    · intro h
      exact ⟨x, y, rfl, rfl, h.symm⟩
  · intro n x y z
    constructor
    · rintro ⟨u, v, hu, hv, hz⟩
      exact ⟨B.exp z, ⟨u, v, (B.LInt_exp n x u).2 hu, (B.LInt_exp n y v).2 hv,
        (B.LInt_exp n z _).2 hz⟩, B.exp_pos z, B.log_exp z⟩
    · rintro ⟨w, ⟨u, v, hu, hv, hw⟩, hp, hl⟩
      have e : w = B.exp z := by rw [← hl, B.exp_log w hp]
      rw [e] at hw
      exact ⟨u, v, (B.LInt_exp n x u).1 hu, (B.LInt_exp n y v).1 hv,
        (B.LInt_exp n z _).1 hw⟩
  · rintro n x y z hn ⟨u, v, hu, hv, hz⟩
    exact ⟨B.LInt_pos n hn x u hu, B.LInt_pos n hn y v hv, B.LInt_pos n hn z _ hz⟩

/-- Ascending form of the recurrence. -/
theorem ascend {B : ExpLog X} {add : X → X → X} {R : Int → X → X → X → Prop}
    (h : IsFamily B add R) (n : Int) (hn : 1 ≤ n) (x y z : X) :
    R n x y z ↔ B.Pos x ∧ B.Pos y ∧ B.Pos z ∧
      R (n-1) (B.log x) (B.log y) (B.log z) := by
  constructor
  · intro hr
    obtain ⟨hx, hy, hz⟩ := h.pos n x y z hn hr
    refine ⟨hx, hy, hz, (h.recurrence n _ _ _).2 ⟨z, ?_, hz, rfl⟩⟩
    rw [B.exp_log x hx, B.exp_log y hy]; exact hr
  · rintro ⟨hx, hy, hz, hr⟩
    obtain ⟨w, hw, hp, hl⟩ := (h.recurrence n _ _ _).1 hr
    rw [B.exp_log x hx, B.exp_log y hy] at hw
    have e : w = z := by rw [← B.exp_log w hp, hl, B.exp_log z hz]
    rw [← e]; exact hw

/-- Theorem 2.4, uniqueness: two families agree at every integer level. -/
theorem family_unique {B : ExpLog X} {add : X → X → X}
    {R S : Int → X → X → X → Prop}
    (hR : IsFamily B add R) (hS : IsFamily B add S) :
    ∀ n x y z, R n x y z ↔ S n x y z := by
  have up : ∀ (k : Nat) x y z, R (k : Int) x y z ↔ S (k : Int) x y z := by
    intro k
    induction k with
    | zero => intro x y z; exact (hR.zero x y z).trans (hS.zero x y z).symm
    | succ k ih =>
      intro x y z
      have e : ((k+1 : Nat) : Int) - 1 = (k : Int) := by omega
      rw [ascend hR _ (by omega), ascend hS _ (by omega), e, ih]
  have down : ∀ (k : Nat) x y z, R (-(k : Int)) x y z ↔ S (-(k : Int)) x y z := by
    intro k
    induction k with
    | zero => intro x y z; exact up 0 x y z
    | succ k ih =>
      intro x y z
      have e : -((k+1 : Nat) : Int) = -(k : Int) - 1 := by omega
      rw [e, hR.recurrence, hS.recurrence]
      constructor
      · rintro ⟨w, hw, hp, hl⟩; exact ⟨w, (ih _ _ _).1 hw, hp, hl⟩
      · rintro ⟨w, hw, hp, hl⟩; exact ⟨w, (ih _ _ _).2 hw, hp, hl⟩
  intro n x y z
  match n with
  | Int.ofNat k => exact up k x y z
  | Int.negSucc k =>
    have e : Int.negSucc k = -((k+1 : Nat) : Int) := rfl
    rw [e]; exact down (k+1) x y z

theorem LInt_functional (B : ExpLog X) (n : Int) {x u v : X}
    (hu : B.LInt n x u) (hv : B.LInt n x v) : u = v := by
  rw [LInt_eq_step] at hu hv
  match n with
  | Int.ofNat k => exact iter_injective B.exp B.exp_inj k (Eq.trans hu (Eq.symm hv))
  | Int.negSucc k => exact Eq.trans (Eq.symm hu) hv

theorem LInt_injective (B : ExpLog X) (n : Int) {x y u : X}
    (hx : B.LInt n x u) (hy : B.LInt n y u) : x = y := by
  rw [LInt_eq_step] at hx hy
  match n with
  | Int.ofNat k => exact Eq.trans (Eq.symm hx) hy
  | Int.negSucc k =>
    exact iter_injective B.exp B.exp_inj (k+1) (Eq.trans hx (Eq.symm hy))

/-- `x M(b,n) y` has at most one value. -/
theorem M_functional (B : ExpLog X) (add : X → X → X) (n : Int) {x y z z' : X}
    (h : B.M add n x y z) (h' : B.M add n x y z') : z = z' := by
  obtain ⟨u, v, hu, hv, hz⟩ := h
  obtain ⟨u', v', hu', hv', hz'⟩ := h'
  have e1 := B.LInt_functional n hu hu'
  have e2 := B.LInt_functional n hv hv'
  subst e1; subst e2
  exact B.LInt_injective n hz hz'

/-- Every family satisfying Definition 2.1 is single-valued. -/
theorem family_functional {B : ExpLog X} {add : X → X → X}
    {R : Int → X → X → X → Prop} (h : IsFamily B add R)
    (n : Int) {x y z z' : X} (hz : R n x y z) (hz' : R n x y z') : z = z' :=
  B.M_functional add n
    ((family_unique h (B.M_isFamily add) n x y z).1 hz)
    ((family_unique h (B.M_isFamily add) n x y z').1 hz')

/-! ### The first levels -/

/-- Level -1 (the Marta operation): `x M(b,-1) y = log_b (b^x + b^y)`. -/
theorem level_neg_one (B : ExpLog X) (add : X → X → X) (x y z : X) :
    B.M add (-1) x y z ↔
      B.Pos (add (B.exp x) (B.exp y)) ∧ B.log (add (B.exp x) (B.exp y)) = z := by
  have h := (B.M_isFamily add).recurrence 0 x y z
  have e : (0 : Int) - 1 = -1 := by decide
  rw [e] at h
  rw [h]
  constructor
  · rintro ⟨w, hw, hp, hl⟩
    have hw' := ((B.M_isFamily add).zero _ _ _).1 hw
    rw [hw']; exact ⟨hp, hl⟩
  · rintro ⟨hp, hl⟩
    exact ⟨_, ((B.M_isFamily add).zero _ _ _).2 rfl, hp, hl⟩

/-- Proposition 1.2: `log_b (x+y) = log_b x M(b,-1) log_b y`. -/
theorem marta_log_of_sum (B : ExpLog X) (add : X → X → X) (x y : X)
    (hx : B.Pos x) (hy : B.Pos y) (hxy : B.Pos (add x y)) :
    B.M add (-1) (B.log x) (B.log y) (B.log (add x y)) := by
  rw [level_neg_one, B.exp_log x hx, B.exp_log y hy]
  exact ⟨hxy, rfl⟩

/-- Level 1 is the multiplication, deduced from `b^(s+t) = b^s * b^t`. -/
theorem level_one (B : ExpLog X) (add mul : X → X → X)
    (hmul : ∀ s t, B.exp (add s t) = mul (B.exp s) (B.exp t)) (x y z : X) :
    B.M add 1 x y z ↔ B.Pos x ∧ B.Pos y ∧ mul x y = z := by
  have hF := B.M_isFamily add
  rw [ascend hF 1 (by decide)]
  have e : (1 : Int) - 1 = 0 := by decide
  rw [e, hF.zero]
  constructor
  · rintro ⟨hx, hy, hz, h⟩
    refine ⟨hx, hy, ?_⟩
    rw [← B.exp_log z hz, ← h, hmul, B.exp_log x hx, B.exp_log y hy]
  · rintro ⟨hx, hy, h⟩
    have h' : B.exp (add (B.log x) (B.log y)) = z := by
      rw [hmul, B.exp_log x hx, B.exp_log y hy, h]
    refine ⟨hx, hy, ?_, ?_⟩
    · rw [← h']; exact B.exp_pos _
    · rw [← h', B.log_exp]

/-- Level 2: `x M(b,2) y = b^(log_b x * log_b y)`. -/
theorem level_two (B : ExpLog X) (add mul : X → X → X)
    (hmul : ∀ s t, B.exp (add s t) = mul (B.exp s) (B.exp t)) (x y z : X) :
    B.M add 2 x y z ↔ B.Pos x ∧ B.Pos y ∧ B.Pos (B.log x) ∧ B.Pos (B.log y) ∧
      B.exp (mul (B.log x) (B.log y)) = z := by
  have hF := B.M_isFamily add
  rw [ascend hF 2 (by decide)]
  have e : (2 : Int) - 1 = 1 := by decide
  rw [e, level_one B add mul hmul]
  constructor
  · rintro ⟨hx, hy, hz, hlx, hly, h⟩
    exact ⟨hx, hy, hlx, hly, by rw [h, B.exp_log z hz]⟩
  · rintro ⟨hx, hy, hlx, hly, h⟩
    refine ⟨hx, hy, ?_, hlx, hly, ?_⟩
    · rw [← h]; exact B.exp_pos _
    · rw [← h, B.log_exp]

/-- Theorem 1.1. If two bases `B` and `C` give the same logarithm to `one`
but different logarithms to `one + one`, no operation `star` turns the
logarithm of a sum into `star` of the logarithms in both bases. -/
theorem no_common_operation (B C : ExpLog X) (add : X → X → X) (one : X)
    (h1 : B.log one = C.log one)
    (h2 : B.log (add one one) ≠ C.log (add one one)) :
    ¬ ∃ star : X → X → X,
      B.log (add one one) = star (B.log one) (B.log one) ∧
      C.log (add one one) = star (C.log one) (C.log one) := by
  rintro ⟨star, hB, hC⟩
  exact h2 (by rw [hB, hC, h1])

end ExpLog

/-! ## Extension with turns

`Obj` keeps a radius and a complete angle; `Num` is the number (a, c). -/

structure Turns (Num Obj : Type u) where
  log : Int → Obj → Num
  exp : Int → Num → Obj
  val : Obj → Num
  polar : Num → Option Obj
  val_polar : ∀ z w, polar z = some w → val w = z
  exp_log : ∀ m w, exp (-m) (log m w) = w
  val_exp : ∀ m z, val (exp m z) = val (exp 0 z)

namespace Turns
variable {Num Obj : Type u}

/-- `L(b,n|m₁,...,mₙ)(w)`, with `n ≥ 1` and `m₁` in the first application. -/
def L (T : Turns Num Obj) : Int → List Int → Obj → Option Num
  | m, [], w => some (T.log m w)
  | m, m' :: l, w => (T.polar (T.log m w)).bind (L T m' l)

/-- `P(b,k+1|m)(z)`: `k` exponentials without index, the last one with `m`. -/
def P (T : Turns Num Obj) (k : Nat) (m : Int) (z : Num) : Obj :=
  T.exp m (iter (fun u => T.val (T.exp 0 u)) k z)

/-- `P(b,n|-m₁)` undoes `L(b,n|m₁,...,mₙ)`, turns included. -/
theorem P_L (T : Turns Num Obj) (l : List Int) :
    ∀ (m : Int) (w : Obj) (z : Num),
      T.L m l w = some z → T.P l.length (-m) z = w := by
  induction l with
  | nil =>
    intro m w z h
    have h' : T.log m w = z := Option.some.inj h
    show T.exp (-m) z = w
    rw [← h', T.exp_log]
  | cons m' l ih =>
    intro m w z h
    cases hp : T.polar (T.log m w) with
    | none => simp [L, hp] at h
    | some w' =>
      have h' : T.L m' l w' = some z := by simpa [L, hp] using h
      have e := ih m' w' z h'
      have e2 : T.val (T.exp 0 (iter (fun u => T.val (T.exp 0 u)) l.length z))
          = T.log m w := by
        rw [← T.val_exp (-m')]
        exact (congrArg T.val e).trans (T.val_polar _ _ hp)
      show T.exp (-m) (T.val (T.exp 0 (iter (fun u => T.val (T.exp 0 u)) l.length z))) = w
      rw [e2, T.exp_log]

end Turns

/-! ## The real case (NOT compiled: it needs Mathlib)

noncomputable def realBase (b : ℝ) (hb : 0 < b) (h1 : b ≠ 1) :
    ExpLog ℝ where
  Pos x := 0 < x
  exp x := b ^ x
  log x := Real.logb b x
  exp_pos x := Real.rpow_pos_of_pos hb x
  log_exp x := Real.logb_rpow hb h1
  exp_log x hx := Real.rpow_logb hb h1 hx
-/
end OGA.LogCore
