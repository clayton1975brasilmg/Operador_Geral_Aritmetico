/-
OGA.lean -- the General Arithmetic Operator M(b,n)
Author: Clayton Ramos Pereira

This file compiles with Lean 4.33.0 and Mathlib v4.33.0 (checked on
23 December 2026). In a project that depends on Mathlib:
  lake env lean OGA.lean
It declares no axioms of its own and contains no `sorry`.

The first theorems are abstract: the exponential `b^x` and the logarithm `log_b x`
enter only through the hypotheses collected in the structure `ExpLog`.
The definition `realBase`, at the end of the file, proves that the real
functions `b^x` and `log_b x`, with `b > 0` and `b ≠ 1`, satisfy them. The
theorems after it, with names `real_...`, are the statements for real numbers.
Only `realBase` and what follows it need Mathlib. Without them and the import
line, the rest compiles with Lean alone.

Correspondence with the article:
  Theorem 1.1      no_common_operation
  Proposition 1.2  marta_log_of_sum
  Definition 2.1   IsFamily
  Theorem 2.4      M_isFamily, family_unique, family_functional
  Proposition 2.5  level_neg_one, level_one, level_two
  Theorem 3.3      L_iff_P, L_domain
  Proposition 3.4  domain_succ, domain_nested, domain_strict_witness, domain_diff
  Theorem 3.14     path_domain (existence), path_value (value)
  Corollary 3.24   domInf_invariant, domInf_maximal
  Theorem 4.1      general_formula
  Corollary 4.3    product_form
  Theorem 4.6      descent
  Theorem 4.9      M_comm, M_assoc, M_cancel, M_idempotent
  Theorem 4.11     M_distrib
  Theorem 5.1      neutral, neutral_unique, neutral_succ, neutral_distinct
  Proposition 5.3  no_neutral_neg
  Theorem 5.5      inverse_operation (levels n >= 0)
  Proposition 5.10 no_absorbing
  Theorem 5.11     ext_extends, ext_absorbing
  Theorem 5.12     ext_distrib

The same results for the real numbers:
  Theorem 1.1      real_no_common_operation
  Proposition 1.2  real_log_of_sum
  Theorem 2.4      real_family
  Proposition 2.5  real_level_neg_two (with the two theorems on existence),
                   real_level_neg_one, real_level_one, real_level_two
  Theorem 4.9      real_comm, real_assoc, real_cancel, real_idempotent
  Theorem 4.11     real_distrib
  Section 2        real_level_three, second_domains, symmetric_power, not_total
  Section 3, domains and order
                   domains, order_of_I, reorder (with total_perm)
  Section 3, derivatives, limits and shape
                   Pr_deriv, cL_deriv, Pr_limits, Pr_speed, Pr_convex,
                   Pr_inflection, inflection_height
  Section 3, fixed points and the cycle of order two
                   fixed_points, cycle_iff, cycle_formulas, cycle_of_ratio,
                   cycle_ratio_anti, fixed_second
  Section 3, the iterates and D(b,infinity)
                   iterates_limits, slow_convergence, ends_limits, Dinf_table,
                   Dinf_invariant, uniform_iff, order_and_logstar
  Section 4        opM_spec, marta_everywhere, laws_monotone, group_structure,
                   no_common_group, neg_assoc, neg_distrib,
                   neg_distrib_one_side
  Section 5        inverse_all_levels, inverse_neg, opW_spec, opW_succ,
                   opW_laws, invV_laws, root_and_log, absorbing_iff,
                   field_structure, field_laws
  Theorem A        real_conversion_zero_one, real_conversion_two and
                   real_no_conversion (in terms of pairs: real_same_value_pairs)
  Section 6, what one base loses and two bases keep
                   keep_operand, keep_sum, keep_sum_pair, keep_sum_value,
                   level_three_formula, level_three_two_bases,
                   level_neg_one_scale, level_neg_one_two_bases,
                   level_four_two_bases_fail, level_neg_two_two_bases_fail
  Theorem B        real_four_levels (the common value 4 is in real_two_two)
  Theorem C        real_limit_large, real_limit_small (with
                   real_neg_exists_of_one_lt for the existence of the values and
                   exists_largest_fixed for the largest fixed point)
  Theorem D (i)    real_threshold
  Theorem D (ii)   real_same_pair (with fixed_exists_unique for p and
                   critical_exists_unique for c)
  Section 7, level -1
                   marta_laws, marta_reflection, increment, increment_lt_one,
                   inc_bounds, base_limits, integer_part_two, integer_part_many
  Section 7, several operands (NVal)
                   invariance_all_levels, invariance_iff,
                   invariance_three_levels, three_levels
  Section 7, the values at the levels -k
                   low_values_bound, low_values_range, Del_spec, Del_limits,
                   Del_bound, low_increment
  Section 7, the integer part at the levels -k
                   integer_part_low (with floor_rule_iff)
  Section 8, the bases with admissible pairs at level -k
                   admissible_iff, admissible_intervals, last_level
  Section 8, the first levels, and N operands
                   first_levels, threshold_many (with baseN)
  Section 8, the deep levels
                   forget_below for b < 1/16; for b = 1/16, sixteenth_example,
                   psiA_spec, psiB_spec, psi_deriv, psi_range (the functions
                   of Koenigs), deep_limit, deep_none, deep_above,
                   deep_critical, deep_odd
  Section 8, how fast the last level goes down
                   last_level_growth (with growth_upper, growth_lower)
  Section 11, complex bases and half iterates
                   cVal_one, complex_two_two, complex_two_bases,
                   no_half_iterate

The extended complex numbers (Section 9):
  Definitions      Point (the set), extAdd, extExp, extLog, extM (the operation),
                   ExtNeutral (neutral for the reals)
  Theorem E        ext_neutral_exists_of_one_lt, ext_neutral_exists_of_lt_one
  Table of all the neutral elements
                   ext_neutral_table_of_one_lt, ext_neutral_table_of_lt_one
  Agreement with the real operation
                   ext_extends_real, ext_real_value_iff
  Inversion        cP_of_LT, LT_cP_iff, exists_LT_cP (with LT, the iterated
                   logarithm with indices)
  Extended real line
                   line_neutral_of_one_lt, line_neutral_of_lt_one,
                   line_absorbing_of_one_lt, line_absorbing_of_lt_one
  The ladder       ladder_injective
  Neutral for which numbers
                   neutral_for_complex_iff
  Absorbing elements
                   four_absorbing
  Approximate neutral elements
                   approximate_neutral
  Opposites        opposite, opposite_level_one
  Complex values   complex_value_exists_iff, complex_value_real_iff,
                   complex_value_with_turns
  Complex operands complex_operands, complex_operands_exist
  What the principal logarithm loses
                   prin_comm, prin_one, prin_zpow, prin_not_assoc,
                   prin_not_distrib, self_level_neg_one

The Marta complex numbers (Section 10), for ordinary objects with real data:
  Definitions      Marta.Obj, Marta.logT, Marta.expT, Marta.mul1, Marta.mul2
  An object is determined by (r, φ, v), by (a, c, v), and in whole form by the
  radius and the complete angle
                   Marta.exists_unique_polar, Marta.exists_unique_val,
                   Marta.whole_ext
  Inversion with turns
                   Marta.expT_logT_val, Marta.expT_logT_iff,
                   Marta.inversion_with_turns
  Level 1          Marta.mul1_spec, Marta.mul1_val, Marta.neg_one_mul1
  The field of the levels 1 and 2
                   Marta.whole_field
  Which levels see the turns (levels 1 and 2)
                   Marta.mul1_congr, Marta.mul2_sees_turns
  No ring with 1 + (-1) = 0 and turns that add
                   Marta.no_ring_with_turn

The Marta complex numbers with zeros and absolute infinities, with real data. A
result with several possible values is the set of these values:
  Definitions      Marta.MC (the set), Marta.expM, Marta.logM, Marta.addM,
                   Marta.opM (levels -k), Marta.ExactNeutral
  Every point of the extended complex numbers is a rectangular form
                   Marta.rect_surjective
  The set of the angles of a sum is not empty
                   Marta.junction_nonempty
  Level 1, also with 0
                   Marta.lev1_value
  Exact neutral elements
                   Marta.exactNeutral_iff_zero, Marta.exactNeutral_iff,
                   Marta.exactNeutral_exists_of_one_lt,
                   Marta.exactNeutral_exists_of_lt_one
  Layered numbers  Marta.Lay, Marta.expL, Marta.logS, Marta.opL, Marta.opS,
                   Marta.iterExpL_iterLogS, Marta.layered_neutral
  The layered neutral elements
                   Marta.Istar, Marta.Istar_eq, Marta.Istar_neutral,
                   Marta.expL_Istar, Marta.Istar_idempotent,
                   Marta.Istar_layer_of_one_lt, Marta.Istar_layer_of_lt_one,
                   Marta.Istar_injective, Marta.Istar_absorbing
  Associativity    Marta.layered_assoc

The Marta complex numbers with hyperreal data (the ultrapower of the previous set):
  Definitions      Marta.Star (the ultrapower), Marta.hexp, Marta.hlog, Marta.hadd,
                   Marta.hop (levels -k), Marta.HExact, Marta.Infinitesimal,
                   Marta.HLT (the iterated logarithm with hyperinteger indices)
  The elements of the set
                   Marta.star_obj_unique, Marta.star_line_cases,
                   Marta.star_mc_cases
  Transfer         Marta.mem_hop, Marta.hexact_iff, Marta.HLT_transfer
  Exact neutral elements
                   Marta.hexact_table_of_one_lt, Marta.hexact_table_of_lt_one
  Infinitesimal neutral elements
                   Marta.infinitesimal_neutral, Marta.exists_infinitesimal
  The field of the levels 1 and 2
                   Marta.hwhole_field
  Inversion with turns
                   Marta.star_whole_iff, Marta.hexpT_hlogT_val,
                   Marta.hexpT_hlogT_iff, Marta.hinversion_with_turns
  Layered numbers (HLay, with finite layers)
                   Marta.iterhExpL_iterhLogS, Marta.hlayered_neutral,
                   Marta.hIstar_eq, Marta.hIstar_neutral, Marta.hIstar_ladder,
                   Marta.hIstar_idempotent, Marta.hIstar_absorbing,
                   Marta.hlayered_assoc, Marta.hopposite_layered

The other results of Section 10, with real data:
  Which levels see the turns (levels 0 and -k)
                   Marta.rect_addM_ord, Marta.opM_congr
  Logarithms of the common zero
                   Marta.iterLogM_zero_one, Marta.iterLogM_zero_of_one_lt,
                   Marta.iterLogM_zero_of_lt_one
  Opposites        Marta.opposite_results
  Values for all real operands
                   Marta.real_values_total, Marta.half_zero_zero
  No continuous angle for a sum
                   Marta.no_continuous_angle
  The set S        Marta.Grp (order and grouping), Marta.Grp.S_eq_of_perm,
                   Marta.Grp.S_nonempty, Marta.Grp.S_unique
  Layered numbers  Marta.logS_whole, Marta.layered_real_value,
                   Marta.opposite_layered
                   with hyperreal data: Marta.hlogS_whole,
                   Marta.hlayered_real_value

Levels below a level without admissible pairs (Section 8, 0 < b < 1)
                   none_below
-/
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Algebra.Field.TransferInstance
import Mathlib.Order.Filter.FilterProduct
import Mathlib.Analysis.Convex.SpecificFunctions.Pow
import Mathlib.Analysis.Asymptotics.SpecificAsymptotics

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

/-- Value of a composition: it depends only on the sum of the indices. -/
theorem path_value (f : X → X)
    (hf : ∀ {x y : X}, f x = f y → x = y) (l : List Int) (x z : X)
    (h : Path f l x z) : Step f (total l) x z := by
  obtain ⟨u, hx, hz⟩ := (path_iff_normal f hf l x z).1 h
  have hle := total_le_height l
  cases ht : total l with
  | ofNat s =>
    rw [ht] at hz hle
    have e : height l = s + ((height l : Int) - Int.ofNat s).toNat := by
      simp only [Int.ofNat_eq_coe] at hle ⊢; omega
    show iter f s z = x
    rw [← hz, ← iter_add, ← e, hx]
  | negSucc s =>
    rw [ht] at hz
    have hk : Int.negSucc s = -((s : Int) + 1) := Int.negSucc_eq s
    have e : ((height l : Int) - Int.negSucc s).toNat = (s + 1) + height l := by
      rw [hk]; omega
    show iter f (s+1) x = z
    rw [← hz, e, iter_add f (s+1) (height l) u, hx]

/-! ## The domain of all orders D(b,∞) -/

/-- `D(b,n+1) = E(D(b,n))`. -/
theorem domain_succ (f : X → X) (n : Nat) (x : X) :
    Domain f (n+1) x ↔ ∃ y, Domain f n y ∧ f y = x := by
  constructor
  · rintro ⟨u, hu⟩; exact ⟨iter f n u, ⟨u, rfl⟩, hu⟩
  · rintro ⟨y, ⟨u, hu⟩, hy⟩; exact ⟨u, by rw [← hy, ← hu]; rfl⟩

/-- The intersection of all the domains. -/
def DomInf (f : X → X) (x : X) : Prop := ∀ n, Domain f n x

/-- `E(D(b,∞)) = D(b,∞)`. -/
theorem domInf_invariant (f : X → X)
    (hf : ∀ {x y : X}, f x = f y → x = y) (x : X) :
    DomInf f x ↔ ∃ y, DomInf f y ∧ f y = x := by
  constructor
  · intro h
    obtain ⟨y, _, hy⟩ := (domain_succ f 0 x).1 (h 1)
    refine ⟨y, fun n => ?_, hy⟩
    obtain ⟨y', hd, hy'⟩ := (domain_succ f n x).1 (h (n+1))
    have e : y' = y := hf (hy'.trans hy.symm)
    rw [← e]; exact hd
  · rintro ⟨y, hd, hy⟩ n
    cases n with
    | zero => exact ⟨x, rfl⟩
    | succ n => exact (domain_succ f n x).2 ⟨y, hd n, hy⟩

/-- `D(b,∞)` contains every set `S` with `E(S) = S`. -/
theorem domInf_maximal (f : X → X) (S : X → Prop)
    (hS : ∀ x, S x ↔ ∃ y, S y ∧ f y = x) : ∀ x, S x → DomInf f x := by
  have h : ∀ n x, S x → Domain f n x := by
    intro n
    induction n with
    | zero => intro x _; exact ⟨x, rfl⟩
    | succ n ih =>
      intro x hx
      obtain ⟨y, hy, e⟩ := (hS x).1 hx
      exact (domain_succ f n x).2 ⟨y, ih y hy, e⟩
  exact fun x hx n => h n x hx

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

/-- What `D(b,n)` loses: the numbers whose `n`-th logarithm is not positive. -/
theorem domain_diff (B : ExpLog X) (n : Nat) (x : X) :
    (Domain B.exp n x ∧ ¬ Domain B.exp (n+1) x) ↔
      ∃ t, ¬ B.Pos t ∧ B.P n t = x := by
  constructor
  · rintro ⟨⟨t, ht⟩, hn⟩
    refine ⟨t, fun hp => hn ⟨B.log t, ?_⟩, ht⟩
    have e : iter B.exp (n+1) (B.log t) = iter B.exp n (B.exp (B.log t)) :=
      iter_add B.exp n 1 (B.log t)
    rw [e, B.exp_log t hp, ht]
  · rintro ⟨t, hp, ht⟩
    refine ⟨⟨t, ht⟩, ?_⟩
    rintro ⟨u, hu⟩
    have e : iter B.exp (n+1) u = iter B.exp n (B.exp u) := iter_add B.exp n 1 u
    have h : B.exp u = t :=
      iter_injective B.exp B.exp_inj n ((e.symm.trans hu).trans ht.symm)
    exact hp (h ▸ B.exp_pos u)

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

/-! ### Section 4: descent and algebraic laws -/

/-- For `n ≥ 0`, `L(b,n)(x) = u` means `x = P(b,n)(u)`. -/
theorem LInt_nat (B : ExpLog X) (n : Nat) (x u : X) :
    B.LInt (n : Int) x u ↔ iter B.exp n u = x := B.LInt_eq_step (Int.ofNat n) x u

/-- `L(b,n)(P(b,k)(x)) = L(b,n-k)(x)`, for every integer `n`. -/
theorem LInt_iter (B : ExpLog X) (k : Nat) : ∀ (n : Int) (x u : X),
    B.LInt n (iter B.exp k x) u ↔ B.LInt (n - (k : Int)) x u := by
  induction k with
  | zero =>
    intro n x u
    have e : n - ((0 : Nat) : Int) = n := by omega
    rw [e]; exact Iff.rfl
  | succ k ih =>
    intro n x u
    have e : n - ((k+1 : Nat) : Int) = n - 1 - (k : Int) := by omega
    rw [e]
    exact (B.LInt_exp n (iter B.exp k x) u).trans (ih (n-1) x u)

/-- Theorem 4.1: a family satisfying Definition 2.1 is given by one formula. -/
theorem general_formula {B : ExpLog X} {add : X → X → X}
    {R : Int → X → X → X → Prop} (h : IsFamily B add R) (n : Int) (x y z : X) :
    R n x y z ↔ ∃ u v, B.LInt n x u ∧ B.LInt n y v ∧ B.LInt n z (add u v) :=
  family_unique h (B.M_isFamily add) n x y z

/-- Theorem 4.6 (descent by `k` levels), with `x' = L(b,k)(x)`, `y' = L(b,k)(y)`. -/
theorem descent (B : ExpLog X) (add : X → X → X) (n : Int) (k : Nat)
    (x' y' z' : X) :
    B.M add (n - (k : Int)) x' y' z' ↔
      ∃ z, B.M add n (iter B.exp k x') (iter B.exp k y') z ∧ iter B.exp k z' = z := by
  constructor
  · rintro ⟨u, v, hu, hv, hz⟩
    exact ⟨_, ⟨u, v, (B.LInt_iter k n x' u).2 hu, (B.LInt_iter k n y' v).2 hv,
      (B.LInt_iter k n z' _).2 hz⟩, rfl⟩
  · rintro ⟨z, ⟨u, v, hu, hv, hz⟩, e⟩
    rw [← e] at hz
    exact ⟨u, v, (B.LInt_iter k n x' u).1 hu, (B.LInt_iter k n y' v).1 hv,
      (B.LInt_iter k n z' _).1 hz⟩

/-- Corollary 4.3 (product form): level `n+1` seen from level `n ≥ 0`. -/
theorem product_form (B : ExpLog X) (add mul : X → X → X)
    (hmul : ∀ s t, B.exp (add s t) = mul (B.exp s) (B.exp t))
    (n : Nat) (x y z : X) :
    B.M add ((n+1 : Nat) : Int) x y z ↔
      ∃ u v, iter B.exp n u = x ∧ iter B.exp n v = y ∧ B.Pos u ∧ B.Pos v ∧
        iter B.exp n (mul u v) = z := by
  have hs : ∀ w, iter B.exp (n+1) w = iter B.exp n (B.exp w) :=
    fun w => iter_add B.exp n 1 w
  constructor
  · rintro ⟨u, v, hu, hv, hz⟩
    rw [LInt_nat, hs] at hu hv hz
    exact ⟨B.exp u, B.exp v, hu, hv, B.exp_pos u, B.exp_pos v, by rw [← hmul]; exact hz⟩
  · rintro ⟨u, v, hu, hv, pu, pv, hz⟩
    refine ⟨B.log u, B.log v, ?_, ?_, ?_⟩
    · rw [LInt_nat, hs, B.exp_log u pu]; exact hu
    · rw [LInt_nat, hs, B.exp_log v pv]; exact hv
    · rw [LInt_nat, hs, hmul, B.exp_log u pu, B.exp_log v pv]; exact hz

/-- Theorem 4.9 (a): commutativity, at every integer level. -/
theorem M_comm (B : ExpLog X) (add : X → X → X)
    (hc : ∀ s t, add s t = add t s) (n : Int) (x y z : X) :
    B.M add n x y z ↔ B.M add n y x z := by
  constructor
  · rintro ⟨u, v, hu, hv, hz⟩; exact ⟨v, u, hv, hu, by rw [hc]; exact hz⟩
  · rintro ⟨u, v, hu, hv, hz⟩; exact ⟨v, u, hv, hu, by rw [hc]; exact hz⟩

/-- Theorem 4.9 (b): associativity, for the levels `n ≥ 0`. -/
theorem M_assoc (B : ExpLog X) (add : X → X → X)
    (ha : ∀ r s t, add (add r s) t = add r (add s t)) (n : Nat) (x y z t : X) :
    (∃ w, B.M add (n : Int) x y w ∧ B.M add (n : Int) w z t) ↔
      (∃ w, B.M add (n : Int) y z w ∧ B.M add (n : Int) x w t) := by
  constructor
  · rintro ⟨w, ⟨u, v, hu, hv, hw⟩, ⟨r, s, hr, hs, ht⟩⟩
    have e := B.LInt_functional (n : Int) hr hw
    subst e
    refine ⟨iter B.exp n (add v s), ⟨v, s, hv, hs, (B.LInt_nat n _ _).2 rfl⟩,
      ⟨u, add v s, hu, (B.LInt_nat n _ _).2 rfl, ?_⟩⟩
    rw [← ha]; exact ht
  · rintro ⟨w, ⟨v, s, hv, hs, hw⟩, ⟨u, r, hu, hr, ht⟩⟩
    have e := B.LInt_functional (n : Int) hr hw
    subst e
    refine ⟨iter B.exp n (add u v), ⟨u, v, hu, hv, (B.LInt_nat n _ _).2 rfl⟩,
      ⟨add u v, s, (B.LInt_nat n _ _).2 rfl, hs, ?_⟩⟩
    rw [ha]; exact ht

/-- Theorem 4.9 (c): cancellation, at every integer level. -/
theorem M_cancel (B : ExpLog X) (add : X → X → X)
    (hk : ∀ r s t, add r t = add s t → r = s) (n : Int) {x y z t : X}
    (h : B.M add n x z t) (h' : B.M add n y z t) : x = y := by
  obtain ⟨u, v, hu, hv, hz⟩ := h
  obtain ⟨u', v', hu', hv', hz'⟩ := h'
  have e1 := B.LInt_functional n hv hv'
  subst e1
  have e2 := hk _ _ _ (B.LInt_functional n hz hz')
  subst e2
  exact B.LInt_injective n hu hu'

/-- Theorem 4.9 (e): the only idempotent of level `n ≥ 0` is `P(b,n)(0)`. -/
theorem M_idempotent (B : ExpLog X) (add : X → X → X) (zero : X)
    (h0 : ∀ u, add u u = u ↔ u = zero) (n : Nat) (x : X) :
    B.M add (n : Int) x x x ↔ x = iter B.exp n zero := by
  constructor
  · rintro ⟨u, v, hu, hv, hz⟩
    have e1 := B.LInt_functional (n : Int) hu hv
    subst e1
    have e2 := (h0 u).1 (B.LInt_functional (n : Int) hz hu)
    rw [← e2]; exact ((B.LInt_nat n x u).1 hu).symm
  · intro h
    have hx : B.LInt (n : Int) x zero := (B.LInt_nat n x zero).2 h.symm
    exact ⟨zero, zero, hx, hx, by rw [(h0 zero).2 rfl]; exact hx⟩

/-- Theorem 4.11: level `n+1` distributes over level `n ≥ 0`. -/
theorem M_distrib (B : ExpLog X) (add mul : X → X → X)
    (hmul : ∀ s t, B.exp (add s t) = mul (B.exp s) (B.exp t))
    (hd : ∀ r s t, mul r (add s t) = add (mul r s) (mul r t))
    (n : Nat) {x y z s t p q : X}
    (h1 : B.M add (n : Int) y z s) (h2 : B.M add ((n+1 : Nat) : Int) x s t)
    (h3 : B.M add ((n+1 : Nat) : Int) x y p) (h4 : B.M add ((n+1 : Nat) : Int) x z q) :
    B.M add (n : Int) p q t := by
  obtain ⟨v, w, hv, hw, hs⟩ := h1
  rw [product_form B add mul hmul] at h2 h3 h4
  obtain ⟨u, r, hu, hr, _, _, ht⟩ := h2
  obtain ⟨u1, v1, hu1, hv1, _, _, hp⟩ := h3
  obtain ⟨u2, w2, hu2, hw2, _, _, hq⟩ := h4
  rw [LInt_nat] at hv hw hs
  have inj := fun {a c : X} => iter_injective B.exp B.exp_inj n (x := a) (y := c)
  have e1 : u1 = u := inj (hu1.trans hu.symm)
  have e2 : u2 = u := inj (hu2.trans hu.symm)
  have e3 : v1 = v := inj (hv1.trans hv.symm)
  have e4 : w2 = w := inj (hw2.trans hw.symm)
  have e5 : r = add v w := inj (hr.trans hs.symm)
  subst e1; subst e2; subst e3; subst e4; subst e5
  exact ⟨mul u2 v1, mul u2 w2, (B.LInt_nat n _ _).2 hp, (B.LInt_nat n _ _).2 hq,
    (B.LInt_nat n _ _).2 (by rw [← hd]; exact ht)⟩

/-! ### Section 5: neutral element, inverse operation, absorbing element -/

/-- Theorem 5.1 (a): `P(b,n)(0)` is neutral, exactly on `D(b,n)`. -/
theorem neutral (B : ExpLog X) (add : X → X → X) (zero : X)
    (h0 : ∀ u, add u zero = u) (n : Nat) (x : X) :
    B.M add (n : Int) x (iter B.exp n zero) x ↔ Domain B.exp n x := by
  constructor
  · rintro ⟨u, _, hu, _, _⟩; exact ⟨u, (B.LInt_nat n x u).1 hu⟩
  · rintro ⟨u, hu⟩
    have hx := (B.LInt_nat n x u).2 hu
    exact ⟨u, zero, hx, (B.LInt_nat n _ _).2 rfl, by rw [h0]; exact hx⟩

/-- Theorem 5.1 (a): there is no other neutral element. One operand is enough. -/
theorem neutral_unique (B : ExpLog X) (add : X → X → X) (zero : X)
    (h0 : ∀ u v, add u v = u → v = zero) (n : Nat) {x w : X}
    (h : B.M add (n : Int) x w x) : w = iter B.exp n zero := by
  obtain ⟨u, v, hu, hv, hz⟩ := h
  have e := h0 u v (B.LInt_functional (n : Int) hz hu)
  rw [← e]; exact ((B.LInt_nat n w v).1 hv).symm

/-- Theorem 5.1 (b): the ladder `I(b,n+1) = b^I(b,n)`. -/
theorem neutral_succ (B : ExpLog X) (zero : X) (n : Nat) :
    iter B.exp (n+1) zero = B.exp (iter B.exp n zero) := rfl

/-- Theorem 5.1 (c): different levels have different neutral elements. -/
theorem neutral_distinct (B : ExpLog X) (zero : X) (hz : ¬ B.Pos zero) (m d : Nat) :
    iter B.exp (m + (d+1)) zero ≠ iter B.exp m zero := by
  intro h
  rw [iter_add] at h
  have e : iter B.exp (d+1) zero = zero := iter_injective B.exp B.exp_inj m h
  apply hz
  rw [← e]; exact B.exp_pos _

/-- Proposition 5.3: at a negative level, `x M(b,-k) w` is never `x`. -/
theorem no_neutral_neg (B : ExpLog X) (add : X → X → X)
    (hp : ∀ u v, B.Pos v → add u v ≠ u) (k : Nat) (x w : X) :
    ¬ B.M add (Int.negSucc k) x w x := by
  rintro ⟨u, v, hu, hv, hz⟩
  have e := B.LInt_functional (Int.negSucc k) hz hu
  rw [LInt_eq_step] at hv
  have hv' : iter B.exp (k+1) w = v := hv
  exact hp u v (by rw [← hv']; exact B.exp_pos _) e

/-- Theorem 5.5, for `n ≥ 0`: the equation `z M(b,n) y = x` has exactly one solution. -/
theorem inverse_operation (B : ExpLog X) (add sub : X → X → X)
    (h1 : ∀ u v, add (sub u v) v = u) (h2 : ∀ r s t, add r t = add s t → r = s)
    (n : Nat) (u v z : X) :
    B.M add (n : Int) z (iter B.exp n v) (iter B.exp n u) ↔
      z = iter B.exp n (sub u v) := by
  have hu : B.LInt (n : Int) (iter B.exp n u) u := (B.LInt_nat n _ _).2 rfl
  have hv : B.LInt (n : Int) (iter B.exp n v) v := (B.LInt_nat n _ _).2 rfl
  constructor
  · intro h
    refine B.M_cancel add h2 (n : Int) h ⟨sub u v, v, (B.LInt_nat n _ _).2 rfl, hv, ?_⟩
    rw [h1]; exact hu
  · intro h
    exact ⟨sub u v, v, (B.LInt_nat n _ _).2 h.symm, hv, by rw [h1]; exact hu⟩

/-- Proposition 5.10: no absorbing element on the natural domain. -/
theorem no_absorbing (B : ExpLog X) (add : X → X → X) (zero one : X)
    (h0 : ∀ u v, add u v = v → u = zero) (h1 : one ≠ zero) (n : Nat) (a : X) :
    ¬ ∀ x, Domain B.exp n x → B.M add (n : Int) x a a := by
  intro h
  obtain ⟨u, v, hu, hv, hz⟩ := h (iter B.exp n one) ⟨one, rfl⟩
  have e1 := h0 u v (B.LInt_functional (n : Int) hz hv)
  have e2 := iter_injective B.exp B.exp_inj n ((B.LInt_nat n _ u).1 hu)
  exact h1 (e2.symm.trans e1)

/-- The extended operation of level `n+1`, on `D(b,n)`. -/
def Ext (B : ExpLog X) (mul : X → X → X) (n : Nat) (x y z : X) : Prop :=
  ∃ u v, iter B.exp n u = x ∧ iter B.exp n v = y ∧ iter B.exp n (mul u v) = z

/-- The extended operation extends `M(b,n+1)`. -/
theorem ext_extends (B : ExpLog X) (add mul : X → X → X)
    (hmul : ∀ s t, B.exp (add s t) = mul (B.exp s) (B.exp t)) (n : Nat) {x y z : X}
    (h : B.M add ((n+1 : Nat) : Int) x y z) : B.Ext mul n x y z := by
  obtain ⟨u, v, hu, hv, _, _, hz⟩ := (B.product_form add mul hmul n x y z).1 h
  exact ⟨u, v, hu, hv, hz⟩

/-- Theorem 5.11: the neutral element of level `n` is absorbing at level `n+1`. -/
theorem ext_absorbing (B : ExpLog X) (mul : X → X → X) (zero : X)
    (h0 : ∀ u, mul u zero = zero) (n : Nat) {x : X} (hx : Domain B.exp n x) :
    B.Ext mul n x (iter B.exp n zero) (iter B.exp n zero) := by
  obtain ⟨u, hu⟩ := hx
  exact ⟨u, zero, hu, rfl, by rw [h0]⟩

/-- Theorem 5.12: on `D(b,n)` the extended operation distributes over `M(b,n)`. -/
theorem ext_distrib (B : ExpLog X) (add mul : X → X → X)
    (hd : ∀ r s t, mul r (add s t) = add (mul r s) (mul r t))
    (n : Nat) {x y z s t p q : X}
    (h1 : B.M add (n : Int) y z s) (h2 : B.Ext mul n x s t)
    (h3 : B.Ext mul n x y p) (h4 : B.Ext mul n x z q) :
    B.M add (n : Int) p q t := by
  obtain ⟨v, w, hv, hw, hs⟩ := h1
  obtain ⟨u, r, hu, hr, ht⟩ := h2
  obtain ⟨u1, v1, hu1, hv1, hp⟩ := h3
  obtain ⟨u2, w2, hu2, hw2, hq⟩ := h4
  rw [LInt_nat] at hv hw hs
  have inj := fun {a c : X} => iter_injective B.exp B.exp_inj n (x := a) (y := c)
  have e1 : u1 = u := inj (hu1.trans hu.symm)
  have e2 : u2 = u := inj (hu2.trans hu.symm)
  have e3 : v1 = v := inj (hv1.trans hv.symm)
  have e4 : w2 = w := inj (hw2.trans hw.symm)
  have e5 : r = add v w := inj (hr.trans hs.symm)
  subst e1; subst e2; subst e3; subst e4; subst e5
  exact ⟨mul u2 v1, mul u2 w2, (B.LInt_nat n _ _).2 hp, (B.LInt_nat n _ _).2 hq,
    (B.LInt_nat n _ _).2 (by rw [← hd]; exact ht)⟩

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

/-! ## The real case (needs Mathlib) -/

/-- For `b > 0` and `b ≠ 1`, the real `b^x` and `log_b x` form an `ExpLog`. -/
noncomputable def realBase (b : ℝ) (hb : 0 < b) (h1 : b ≠ 1) :
    ExpLog ℝ where
  Pos x := 0 < x
  exp x := b ^ x
  log x := Real.logb b x
  exp_pos x := Real.rpow_pos_of_pos hb x
  log_exp x := Real.logb_rpow hb h1
  exp_log x hx := Real.rpow_logb hb h1 hx

/-! ### The operator on the real numbers

The abstract theorems, applied to the real addition and multiplication. -/

section Real
variable {b : ℝ} (hb : 0 < b) (h1 : b ≠ 1)

/-- `x M(b,n) y = z` for real numbers, with the real addition at level 0. -/
def RealM (n : Int) (x y z : ℝ) : Prop :=
  (realBase b hb h1).M (fun s t => s + t) n x y z

theorem real_exp_add (s t : ℝ) :
    (realBase b hb h1).exp (s + t) =
      (realBase b hb h1).exp s * (realBase b hb h1).exp t :=
  Real.rpow_add hb s t

/-- Theorem 2.4 for the real numbers: the operator exists and is unique. -/
theorem real_family (R : Int → ℝ → ℝ → ℝ → Prop) :
    ExpLog.IsFamily (realBase b hb h1) (fun s t => s + t) R ↔
      ∀ n x y z, R n x y z ↔ RealM hb h1 n x y z := by
  constructor
  · intro h
    exact ExpLog.family_unique h ((realBase b hb h1).M_isFamily _)
  · intro h
    have e : R = RealM hb h1 := by
      funext n x y z; exact propext (h n x y z)
    rw [e]; exact (realBase b hb h1).M_isFamily _

/-- Level 0 is the addition of real numbers. -/
theorem real_level_zero (x y z : ℝ) : RealM hb h1 0 x y z ↔ x + y = z :=
  ((realBase b hb h1).M_isFamily _).zero x y z

/-- Level 1 is the multiplication of positive real numbers. -/
theorem real_level_one (x y z : ℝ) :
    RealM hb h1 1 x y z ↔ 0 < x ∧ 0 < y ∧ x * y = z :=
  (realBase b hb h1).level_one _ (fun s t => s * t) (real_exp_add hb h1) x y z

/-- Level 2: `x M(b,2) y = b^(log_b x * log_b y)`. -/
theorem real_level_two (x y z : ℝ) :
    RealM hb h1 2 x y z ↔ 0 < x ∧ 0 < y ∧ 0 < Real.logb b x ∧ 0 < Real.logb b y ∧
      b ^ (Real.logb b x * Real.logb b y) = z :=
  (realBase b hb h1).level_two _ (fun s t => s * t) (real_exp_add hb h1) x y z

/-- Level -1 (the Marta operation) exists for all real `x`, `y`. -/
theorem real_level_neg_one (x y z : ℝ) :
    RealM hb h1 (-1) x y z ↔ Real.logb b (b ^ x + b ^ y) = z := by
  refine ((realBase b hb h1).level_neg_one _ x y z).trans ⟨fun h => h.2, fun h => ⟨?_, h⟩⟩
  exact add_pos (Real.rpow_pos_of_pos hb x) (Real.rpow_pos_of_pos hb y)

/-- Proposition 1.2: `log_b (x+y) = log_b x M(b,-1) log_b y`. -/
theorem real_log_of_sum {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    RealM hb h1 (-1) (Real.logb b x) (Real.logb b y) (Real.logb b (x + y)) :=
  (realBase b hb h1).marta_log_of_sum _ x y hx hy (add_pos hx hy)

/-- Level -2, in the form without logarithms. -/
theorem real_level_neg_two (x y z : ℝ) :
    RealM hb h1 (-2) x y z ↔ b ^ (b ^ z) = b ^ (b ^ x) + b ^ (b ^ y) := by
  constructor
  · rintro ⟨u, v, hu, hv, hz⟩
    rw [ExpLog.LInt_eq_step] at hu hv hz
    have hu' : b ^ (b ^ x) = u := hu
    have hv' : b ^ (b ^ y) = v := hv
    have hz' : b ^ (b ^ z) = u + v := hz
    rw [hz', hu', hv']
  · intro h
    refine ⟨b ^ (b ^ x), b ^ (b ^ y), ?_, ?_, ?_⟩
    · rw [ExpLog.LInt_eq_step]; exact (rfl : b ^ (b ^ x) = _)
    · rw [ExpLog.LInt_eq_step]; exact (rfl : b ^ (b ^ y) = _)
    · rw [ExpLog.LInt_eq_step]; exact h

include hb h1 in
/-- For `s > 0`, `b^(b^z) = s` has a solution if and only if `log_b s > 0`. -/
theorem real_exp_exp_solvable {s : ℝ} (hs : 0 < s) :
    (∃ z : ℝ, b ^ (b ^ z) = s) ↔ 0 < Real.logb b s := by
  constructor
  · rintro ⟨z, hz⟩
    rw [← hz, Real.logb_rpow hb h1]; exact Real.rpow_pos_of_pos hb z
  · intro h
    exact ⟨Real.logb b (Real.logb b s), by
      rw [Real.rpow_logb hb h1 h, Real.rpow_logb hb h1 hs]⟩

/-- Level -2 with `b > 1` exists for all real `x`, `y`. -/
theorem real_level_neg_two_exists_of_one_lt (hb1 : 1 < b) (x y : ℝ) :
    ∃ z, RealM hb h1 (-2) x y z := by
  have hx : 1 < b ^ (b ^ x) := Real.one_lt_rpow hb1 (Real.rpow_pos_of_pos hb x)
  have hy : 0 < b ^ (b ^ y) := Real.rpow_pos_of_pos hb _
  obtain ⟨z, hz⟩ := (real_exp_exp_solvable hb h1 (add_pos (zero_lt_one.trans hx) hy)).2
    (Real.logb_pos hb1 (by linarith))
  exact ⟨z, (real_level_neg_two hb h1 x y z).2 hz⟩

/-- Level -2 with `0 < b < 1` exists if and only if `b^(b^x) + b^(b^y) < 1`. -/
theorem real_level_neg_two_exists_of_lt_one (hb1 : b < 1) (x y : ℝ) :
    (∃ z, RealM hb h1 (-2) x y z) ↔ b ^ (b ^ x) + b ^ (b ^ y) < 1 := by
  have hs : 0 < b ^ (b ^ x) + b ^ (b ^ y) :=
    add_pos (Real.rpow_pos_of_pos hb _) (Real.rpow_pos_of_pos hb _)
  rw [← Real.logb_pos_iff_of_base_lt_one hb hb1 hs, ← real_exp_exp_solvable hb h1 hs]
  exact exists_congr fun z => real_level_neg_two hb h1 x y z

/-- Theorem 4.9 (a) for the real numbers. -/
theorem real_comm (n : Int) (x y z : ℝ) :
    RealM hb h1 n x y z ↔ RealM hb h1 n y x z :=
  (realBase b hb h1).M_comm _ add_comm n x y z

/-- Theorem 4.9 (b) for the real numbers. -/
theorem real_assoc (n : Nat) (x y z t : ℝ) :
    (∃ w, RealM hb h1 n x y w ∧ RealM hb h1 n w z t) ↔
      (∃ w, RealM hb h1 n y z w ∧ RealM hb h1 n x w t) :=
  (realBase b hb h1).M_assoc _ add_assoc n x y z t

/-- Theorem 4.9 (c) for the real numbers. -/
theorem real_cancel (n : Int) {x y z t : ℝ}
    (h : RealM hb h1 n x z t) (h' : RealM hb h1 n y z t) : x = y :=
  (realBase b hb h1).M_cancel (fun s t => s + t) (fun _ _ _ e => add_right_cancel e) n h h'

/-- Theorem 4.9 (e) for the real numbers. -/
theorem real_idempotent (n : Nat) (x : ℝ) :
    RealM hb h1 n x x x ↔ x = iter (fun t => b ^ t) n 0 :=
  (realBase b hb h1).M_idempotent _ 0 (fun u => by constructor <;> intro h <;> linarith) n x

/-- Theorem 4.11 for the real numbers. -/
theorem real_distrib (n : Nat) {x y z s t p q : ℝ}
    (h₁ : RealM hb h1 n y z s) (h₂ : RealM hb h1 ((n+1 : Nat) : Int) x s t)
    (h₃ : RealM hb h1 ((n+1 : Nat) : Int) x y p)
    (h₄ : RealM hb h1 ((n+1 : Nat) : Int) x z q) : RealM hb h1 n p q t :=
  (realBase b hb h1).M_distrib _ (fun s t => s * t) (real_exp_add hb h1) mul_add n h₁ h₂ h₃ h₄

end Real

/-- Theorem 1.1 for the real numbers: for two different bases, no single
operation turns the logarithm of a sum into an operation on the logarithms. -/
theorem real_no_common_operation {k l : ℝ} (hk : 0 < k) (hk1 : k ≠ 1)
    (hl : 0 < l) (hl1 : l ≠ 1) (hkl : k ≠ l) :
    ¬ ∃ star : ℝ → ℝ → ℝ, ∀ x y : ℝ, 0 < x → 0 < y →
      Real.logb k (x + y) = star (Real.logb k x) (Real.logb k y) ∧
      Real.logb l (x + y) = star (Real.logb l x) (Real.logb l y) := by
  rintro ⟨star, h⟩
  refine (realBase k hk hk1).no_common_operation (realBase l hl hl1)
    (fun s t => s + t) 1 ?_ ?_ ⟨star, h 1 1 one_pos one_pos⟩
  · show Real.logb k 1 = Real.logb l 1
    rw [Real.logb_one, Real.logb_one]
  · show Real.logb k (1 + 1) ≠ Real.logb l (1 + 1)
    intro e
    have h2 : Real.log (1 + 1) ≠ 0 := (Real.log_pos (by norm_num)).ne'
    have e' : Real.log k = Real.log l := by
      have := e
      unfold Real.logb at this
      rw [div_eq_mul_inv, div_eq_mul_inv] at this
      exact inv_injective (mul_left_cancel₀ h2 this)
    exact hkl (Real.log_injOn_pos (Set.mem_Ioi.2 hk) (Set.mem_Ioi.2 hl) e')

/-! ### Theorem D (i): the threshold 1/16 -/

section Threshold
variable {b : ℝ}

/-- The operation of level `-k` exists at `(x, y)` if and only if
`P(b,k)(x) + P(b,k)(y)` lies in `D(b,k)`. -/
theorem real_neg_exists (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (x y : ℝ) :
    (∃ z, RealM hb h1 (-(k : Int)) x y z) ↔
      Domain (fun t : ℝ => b ^ t) k
        (iter (fun t : ℝ => b ^ t) k x + iter (fun t : ℝ => b ^ t) k y) := by
  have key : ∀ s u : ℝ, (realBase b hb h1).LInt (-(k : Int)) s u ↔
      iter (fun t : ℝ => b ^ t) k s = u := by
    intro s u
    have h := (realBase b hb h1).LInt_iter k 0 s u
    rw [zero_sub] at h
    exact h.symm
  constructor
  · rintro ⟨z, u, v, hu, hv, hz⟩
    rw [key] at hu hv hz
    exact ⟨z, by rw [hz, hu, hv]⟩
  · rintro ⟨z, hz⟩
    exact ⟨z, _, _, (key _ _).2 rfl, (key _ _).2 rfl, (key _ _).2 hz⟩

/-- For `0 < b < 1` there is `a > 0` with `b^a = 2a`. -/
theorem exists_double (hb : 0 < b) (hb1 : b < 1) : ∃ a : ℝ, 0 < a ∧ b ^ a = 2 * a := by
  have hc : Continuous fun t : ℝ => b ^ t - 2 * t :=
    (Real.continuous_const_rpow hb.ne').sub (continuous_const.mul continuous_id)
  have h0 : (0 : ℝ) ∈ Set.Icc (b ^ (1 : ℝ) - 2 * 1) (b ^ (0 : ℝ) - 2 * 0) := by
    rw [Real.rpow_one, Real.rpow_zero]; constructor <;> linarith
  obtain ⟨a, ha, he⟩ := intermediate_value_Icc' zero_le_one hc.continuousOn h0
  have he' : b ^ a = 2 * a := by
    have : b ^ a - 2 * a = 0 := he
    linarith
  have := Real.rpow_pos_of_pos hb a
  exact ⟨a, by linarith, he'⟩

/-- If `b ≤ 1/16` and `b^a = 2a`, then `[a, 2a]` lies in every domain `D(b,k)`. -/
theorem double_mem_domain (hb : 0 < b) (h16 : b ≤ 1 / 16) {a : ℝ} (ha : 0 < a)
    (he : b ^ a = 2 * a) (k : Nat) :
    ∀ s : ℝ, a ≤ s → s ≤ 2 * a → Domain (fun t : ℝ => b ^ t) k s := by
  have hb1 : b < 1 := by linarith
  have ha4 : a ≤ 1 / 4 := by
    by_contra h
    push Not at h
    have h2 : b ^ a < b ^ (1 / 4 : ℝ) := Real.rpow_lt_rpow_of_exponent_gt hb hb1 h
    have h3 : b ^ (1 / 4 : ℝ) ≤ (1 / 16 : ℝ) ^ (1 / 4 : ℝ) :=
      Real.rpow_le_rpow hb.le h16 (by norm_num)
    have h4 : (1 / 16 : ℝ) ^ (1 / 4 : ℝ) = 1 / 2 := by
      rw [show (1 / 16 : ℝ) = (1 / 2 : ℝ) ^ (4 : ℝ) by norm_num,
        ← Real.rpow_mul (by norm_num)]
      norm_num
    linarith
  have he2 : b ^ (2 * a) ≤ a := by
    have : b ^ (2 * a) = b ^ a * b ^ a := by rw [← Real.rpow_add hb]; ring_nf
    rw [this, he]; nlinarith
  induction k with
  | zero => intro s _ _; exact ⟨s, rfl⟩
  | succ k ih =>
    intro s h1 h2
    have hs : 0 < s := by linarith
    have hr : b ^ Real.logb b s = s := Real.rpow_logb hb hb1.ne hs
    refine (domain_succ _ k s).2 ⟨Real.logb b s, ih _ ?_ ?_, hr⟩
    · by_contra h
      push Not at h
      have := Real.rpow_lt_rpow_of_exponent_gt hb hb1 h
      linarith
    · by_contra h
      push Not at h
      have := Real.rpow_lt_rpow_of_exponent_gt hb hb1 h
      linarith

/-- `e^d - 1 ≤ 2d/(2-d)` for `0 ≤ d < 2`. -/
theorem exp_sub_one_le {d : ℝ} (h0 : 0 ≤ d) (h2 : d < 2) :
    Real.exp d - 1 ≤ 2 * d / (2 - d) := by
  have hp : 0 < 2 - d := by linarith
  have hx : 0 ≤ 2 * d / (2 - d) := by positivity
  have h := Real.le_log_one_add_of_nonneg hx
  have e : 2 * (2 * d / (2 - d)) / (2 * d / (2 - d) + 2) = d := by
    field_simp; ring
  rw [e] at h
  have := (Real.le_log_iff_exp_le (by linarith)).1 h
  linarith

/-- If `b > 1/16`, a cycle `b^u = v`, `b^v = u` never has `v ≥ 2u`. -/
theorem no_wide_cycle (h16 : 1 / 16 < b) (hb1 : b < 1) {u v : ℝ} (hu : 0 < u)
    (huv : b ^ u = v) (hvu : b ^ v = u) : v < 2 * u := by
  by_contra hcon
  push Not at hcon
  have hb : 0 < b := by linarith
  obtain ⟨a, ha, he⟩ := exists_double hb hb1
  have hua : u ≤ a := by
    by_contra h
    push Not at h
    have := Real.rpow_lt_rpow_of_exponent_gt hb hb1 h
    linarith
  have ha4 : 1 / 4 < a := by
    by_contra h
    push Not at h
    have h2 : b ^ (1 / 4 : ℝ) ≤ b ^ a := Real.rpow_le_rpow_of_exponent_ge hb hb1.le h
    have h3 : (1 / 16 : ℝ) ^ (1 / 4 : ℝ) < b ^ (1 / 4 : ℝ) :=
      Real.rpow_lt_rpow (by norm_num) h16 (by norm_num)
    have h4 : (1 / 16 : ℝ) ^ (1 / 4 : ℝ) = 1 / 2 := by
      rw [show (1 / 16 : ℝ) = (1 / 2 : ℝ) ^ (4 : ℝ) by norm_num,
        ← Real.rpow_mul (by norm_num)]
      norm_num
    linarith
  -- `l = -ln b`, `w = l a = -ln (2a)`, `d = l (a - u)`
  obtain ⟨l, hl⟩ : ∃ l, l = -Real.log b := ⟨_, rfl⟩
  have hl0 : 0 < l := by have := Real.log_neg hb hb1; linarith
  have hw : Real.log (2 * a) = -(l * a) := by
    rw [← he, Real.log_rpow hb, hl]; ring
  have hla : Real.log a = -(l * a) - Real.log 2 := by
    rw [Real.log_mul (by norm_num) ha.ne'] at hw; linarith
  have hlu : Real.log u = -(l * v) := by
    rw [← hvu, Real.log_rpow hb, hl]; ring
  have hwlt : l * a < Real.log 2 := by
    have : Real.log (1 / 2) < Real.log (2 * a) := Real.log_lt_log (by norm_num) (by linarith)
    rw [hw, one_div, Real.log_inv] at this; linarith
  have hwb : l * a < 0.6931471808 := hwlt.trans Real.log_two_lt_d9
  have hw0 : 0 < l * a := mul_pos hl0 ha
  have hlu0 : 0 < l * u := mul_pos hl0 hu
  have hd0 : 0 ≤ l * (a - u) := mul_nonneg hl0.le (by linarith)
  have hdw : l * (a - u) < l * a := by nlinarith
  have hv : v = 2 * a * Real.exp (l * (a - u)) := by
    rw [← huv, ← he, Real.rpow_def_of_pos hb, Real.rpow_def_of_pos hb, ← Real.exp_add]
    congr 1; rw [hl]; ring
  have heq : 2 * (l * a) * Real.exp (l * (a - u)) = l * a + Real.log 2 +
      (Real.log a - Real.log u) := by
    have : l * v = 2 * (l * a) * Real.exp (l * (a - u)) := by rw [hv]; ring
    linarith
  have hlog : 2 * (l * (a - u)) / (2 * (l * a) - l * (a - u)) ≤ Real.log a - Real.log u := by
    have hx : 0 ≤ (a - u) / u := div_nonneg (by linarith) hu.le
    have h := Real.le_log_one_add_of_nonneg hx
    have e1 : 1 + (a - u) / u = a / u := by field_simp; ring
    have e2 : 2 * ((a - u) / u) / ((a - u) / u + 2)
        = 2 * (l * (a - u)) / (2 * (l * a) - l * (a - u)) := by
      have p1 : 0 < a + u := by linarith
      have q1 : (a - u) / u + 2 = (a + u) / u := by field_simp; ring
      have q2 : 2 * (l * a) - l * (a - u) = l * (a + u) := by ring
      rw [q1, q2]; field_simp
    rw [e1, e2, Real.log_div ha.ne' hu.ne'] at h
    exact h
  have hexp := exp_sub_one_le hd0 (by linarith)
  generalize l * (a - u) = d at *
  generalize l * a = w at *
  have p1 : 0 < 2 - d := by linarith
  have p2 : 0 < 2 * w - d := by linarith
  have hq : 2 * w * (2 * d / (2 - d)) ≤ 2 * d / (2 * w - d) := by
    rw [← mul_div_assoc, div_le_div_iff₀ p1 p2]
    have : 2 * w * (2 * w - d) ≤ 2 - d := by
      rcases le_total (1 / 2) w with h | h
      · nlinarith
      · nlinarith
    nlinarith
  have hm : 2 * w * (Real.exp d - 1) ≤ 2 * w * (2 * d / (2 - d)) :=
    mul_le_mul_of_nonneg_left hexp (by linarith)
  nlinarith

/-- The ends of `D(b,k+2)`: `(0, 1)`, and then `(u, v)` becomes `(b^v, b^u)`. -/
noncomputable def ends (b : ℝ) : Nat → ℝ × ℝ
  | 0 => (0, 1)
  | k+1 => (b ^ (ends b k).2, b ^ (ends b k).1)

theorem domain_subset_ends (hb : 0 < b) (hb1 : b < 1) (k : Nat) :
    ∀ s : ℝ, Domain (fun t : ℝ => b ^ t) (k+2) s → (ends b k).1 < s ∧ s < (ends b k).2 := by
  induction k with
  | zero =>
    rintro s ⟨t, ht⟩
    have ht' : b ^ (b ^ t) = s := ht
    rw [← ht']
    exact ⟨Real.rpow_pos_of_pos hb _,
      Real.rpow_lt_one hb.le hb1 (Real.rpow_pos_of_pos hb _)⟩
  | succ k ih =>
    intro s hs
    obtain ⟨t, ht, he⟩ := (domain_succ _ (k+2) s).1 hs
    have he' : b ^ t = s := he
    obtain ⟨h1, h2⟩ := ih t ht
    rw [← he']
    exact ⟨Real.rpow_lt_rpow_of_exponent_gt hb hb1 h2,
      Real.rpow_lt_rpow_of_exponent_gt hb hb1 h1⟩

theorem ends_step (hb : 0 < b) (hb1 : b < 1) (k : Nat) :
    (ends b k).1 ≤ (ends b (k+1)).1 ∧ (ends b (k+1)).2 ≤ (ends b k).2 := by
  induction k with
  | zero =>
    show (0 : ℝ) ≤ b ^ (1 : ℝ) ∧ b ^ (0 : ℝ) ≤ (1 : ℝ)
    rw [Real.rpow_one, Real.rpow_zero]; exact ⟨hb.le, le_refl _⟩
  | succ k ih =>
    exact ⟨Real.rpow_le_rpow_of_exponent_ge hb hb1.le ih.2,
      Real.rpow_le_rpow_of_exponent_ge hb hb1.le ih.1⟩

/-- If `2u < v` for all the ends, the limits form a cycle with `v ≥ 2u`. -/
theorem exists_wide_cycle (hb : 0 < b) (hb1 : b < 1)
    (h : ∀ k, 2 * (ends b k).1 < (ends b k).2) :
    ∃ u v : ℝ, 0 < u ∧ b ^ u = v ∧ b ^ v = u ∧ 2 * u ≤ v ∧
      Filter.Tendsto (fun k => (ends b k).1) Filter.atTop (nhds u) ∧
      Filter.Tendsto (fun k => (ends b k).2) Filter.atTop (nhds v) := by
  have mu : Monotone fun k => (ends b k).1 := monotone_nat_of_le_succ fun k => (ends_step hb hb1 k).1
  have mv : Antitone fun k => (ends b k).2 := antitone_nat_of_succ_le fun k => (ends_step hb hb1 k).2
  have u0 : ∀ k, 0 ≤ (ends b k).1 := fun k => mu (Nat.zero_le k)
  have v1 : ∀ k, (ends b k).2 ≤ 1 := fun k => mv (Nat.zero_le k)
  have bu : BddAbove (Set.range fun k => (ends b k).1) :=
    ⟨1, by rintro _ ⟨k, rfl⟩; show (ends b k).1 ≤ 1; linarith [h k, u0 k, v1 k]⟩
  have bv : BddBelow (Set.range fun k => (ends b k).2) :=
    ⟨0, by rintro _ ⟨k, rfl⟩; show 0 ≤ (ends b k).2; linarith [h k, u0 k]⟩
  have tu := tendsto_atTop_ciSup mu bu
  have tv := tendsto_atTop_ciInf mv bv
  generalize (⨆ k, (ends b k).1) = u at tu
  generalize (⨅ k, (ends b k).2) = v at tv
  have hc : Continuous fun t : ℝ => b ^ t := Real.continuous_const_rpow hb.ne'
  have e1 : b ^ u = v :=
    tendsto_nhds_unique ((hc.tendsto u).comp tu) ((Filter.tendsto_add_atTop_iff_nat 1).2 tv)
  have e2 : b ^ v = u :=
    tendsto_nhds_unique ((hc.tendsto v).comp tv) ((Filter.tendsto_add_atTop_iff_nat 1).2 tu)
  exact ⟨u, v, by rw [← e2]; exact Real.rpow_pos_of_pos hb v, e1, e2,
    le_of_tendsto_of_tendsto' (tu.const_mul 2) tv fun k => (h k).le, tu, tv⟩

/-- Theorem D (i). Let `0 < b < 1`. Every negative level has real pairs on which
the operation is defined if and only if `b ≤ 1/16`. -/
theorem real_threshold (hb : 0 < b) (hb1 : b < 1) :
    (∀ k : Nat, 1 ≤ k → ∃ x y z, RealM hb hb1.ne (-(k : Int)) x y z) ↔ b ≤ 1 / 16 := by
  constructor
  · intro h
    by_contra hcon
    push Not at hcon
    obtain ⟨u, v, hu, e1, e2, h2, _, _⟩ := exists_wide_cycle hb hb1 (by
      intro k
      obtain ⟨x, y, hz⟩ := h (k+2) (by omega)
      have hd := (real_neg_exists hb hb1.ne (k+2) x y).1 hz
      have hs := (domain_subset_ends hb hb1 k _ hd).2
      have hx := (domain_subset_ends hb hb1 k _ ⟨x, rfl⟩).1
      have hy := (domain_subset_ends hb hb1 k _ ⟨y, rfl⟩).1
      linarith)
    have := no_wide_cycle hcon hb1 hu e1 e2
    linarith
  · intro h k _
    obtain ⟨a, ha, he⟩ := exists_double hb hb1
    obtain ⟨x, hx⟩ := double_mem_domain hb h ha he k a (le_refl _) (by linarith)
    refine ⟨x, x, (real_neg_exists hb hb1.ne k x x).2 ?_⟩
    rw [hx, ← two_mul]
    exact double_mem_domain hb h ha he k (2 * a) (by linarith) (le_refl _)

end Threshold

/-! ### Theorem D (ii): one pair for all negative levels -/

section SamePair
variable {b : ℝ}

/-- If `b^s ≥ t` and `b^t ≤ s`, then `[s, t]` lies in every domain `D(b,k)`. -/
theorem interval_mem_domain (hb : 0 < b) (hb1 : b < 1) {s t : ℝ} (hs : 0 < s)
    (h1 : t ≤ b ^ s) (h2 : b ^ t ≤ s) (k : Nat) :
    ∀ r : ℝ, s ≤ r → r ≤ t → Domain (fun t : ℝ => b ^ t) k r := by
  induction k with
  | zero => intro r _ _; exact ⟨r, rfl⟩
  | succ k ih =>
    intro r hr1 hr2
    have hr : b ^ Real.logb b r = r := Real.rpow_logb hb hb1.ne (by linarith)
    refine (domain_succ _ k r).2 ⟨Real.logb b r, ih _ ?_ ?_, hr⟩
    · by_contra h
      push Not at h
      have := Real.rpow_lt_rpow_of_exponent_gt hb hb1 h
      linarith
    · by_contra h
      push Not at h
      have := Real.rpow_lt_rpow_of_exponent_gt hb hb1 h
      linarith

/-- `s + l e^(-l e^s)` is strictly convex where `l e^s ≥ 1`. -/
theorem strictConvexOn_aux {l : ℝ} (hl : 0 < l) :
    StrictConvexOn ℝ (Set.Ici (-Real.log l))
      fun s : ℝ => s + l * Real.exp (-(l * Real.exp s)) := by
  have d0 : ∀ s : ℝ, HasDerivAt (fun s : ℝ => Real.exp (-(l * Real.exp s)))
      (Real.exp (-(l * Real.exp s)) * -(l * Real.exp s)) s := fun s =>
    (((Real.hasDerivAt_exp s).const_mul l).neg).exp
  have d1 : ∀ s : ℝ, HasDerivAt (fun s : ℝ => s + l * Real.exp (-(l * Real.exp s)))
      (1 + l * (Real.exp (-(l * Real.exp s)) * -(l * Real.exp s))) s := fun s =>
    (hasDerivAt_id s).add ((d0 s).const_mul l)
  have e1 : deriv (fun s : ℝ => s + l * Real.exp (-(l * Real.exp s))) =
      fun s => 1 + l * (Real.exp (-(l * Real.exp s)) * -(l * Real.exp s)) :=
    funext fun s => (d1 s).deriv
  have d2 : ∀ s : ℝ, HasDerivAt
      (fun s : ℝ => 1 + l * (Real.exp (-(l * Real.exp s)) * -(l * Real.exp s)))
      (l * (Real.exp (-(l * Real.exp s)) * -(l * Real.exp s) * -(l * Real.exp s) +
        Real.exp (-(l * Real.exp s)) * -(l * Real.exp s))) s := fun s =>
    (((d0 s).mul ((Real.hasDerivAt_exp s).const_mul l).neg).const_mul l).const_add 1
  refine strictConvexOn_of_deriv2_pos (convex_Ici _)
    (fun s _ => (d1 s).continuousAt.continuousWithinAt) ?_
  intro s hs
  rw [interior_Ici, Set.mem_Ioi] at hs
  have hw : 1 < l * Real.exp s := by
    have h := Real.exp_lt_exp.2 hs
    rw [Real.exp_neg, Real.exp_log hl] at h
    calc (1 : ℝ) = l * l⁻¹ := (mul_inv_cancel₀ hl.ne').symm
      _ < l * Real.exp s := mul_lt_mul_of_pos_left h hl
  show 0 < deriv (deriv _) s
  rw [e1, (d2 s).deriv]
  have he := Real.exp_pos (-(l * Real.exp s))
  have : l * (Real.exp (-(l * Real.exp s)) * -(l * Real.exp s) * -(l * Real.exp s) +
      Real.exp (-(l * Real.exp s)) * -(l * Real.exp s)) =
      l * Real.exp (-(l * Real.exp s)) * (l * Real.exp s) * (l * Real.exp s - 1) := by ring
  rw [this]
  have h3 : 0 < l * Real.exp s - 1 := by linarith
  have h4 : 0 < l * Real.exp s := by linarith
  positivity

/-- Between the fixed point `p` and the upper end `v` of the cycle, `b^(b^r) > r`. -/
theorem lt_exp_exp (hb : 0 < b) (h16 : b ≤ 1 / 16) {p u v r : ℝ} (hp : b ^ p = p)
    (hu : 0 < u) (huv : b ^ u = v) (hvu : b ^ v = u) (h1 : p < r) (h2 : r < v) :
    r < b ^ (b ^ r) := by
  have hp0 : 0 < p := by rw [← hp]; exact Real.rpow_pos_of_pos hb p
  have hr0 : 0 < r := hp0.trans h1
  have hv0 : 0 < v := hr0.trans h2
  obtain ⟨l, hl⟩ : ∃ l, l = -Real.log b := ⟨_, rfl⟩
  have hE : ∀ t : ℝ, b ^ t = Real.exp (-(l * t)) := by
    intro t; rw [Real.rpow_def_of_pos hb, hl]; congr 1; ring
  have hl4 : 4 * Real.log 2 ≤ l := by
    have h := Real.log_le_log hb h16
    rw [show (1 / 16 : ℝ) = (2 ^ (4 : ℕ))⁻¹ by norm_num, Real.log_inv, Real.log_pow] at h
    push_cast at h; linarith
  have hl0 : 0 < l := by have := Real.log_pos (one_lt_two : (1 : ℝ) < 2); linarith
  have hlp : Real.log p = -(l * p) := by
    have := congrArg Real.log hp
    rw [hE, Real.log_exp] at this; exact this.symm
  have hlv : Real.log v = -(l * u) := by rw [← huv, hE, Real.log_exp]
  -- `l p ≥ 1`
  have hw : 1 ≤ l * p := by
    by_contra h
    push Not at h
    have h3 : Real.exp (l * p) < Real.exp 1 := Real.exp_lt_exp.2 h
    have h4 : p * Real.exp (l * p) = 1 := by
      have : p = Real.exp (-(l * p)) := by rw [← hE]; exact hp.symm
      calc p * Real.exp (l * p) = Real.exp (-(l * p)) * Real.exp (l * p) := by rw [← this]
        _ = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
    have h5 : l = l * p * Real.exp (l * p) := by rw [mul_assoc, h4, mul_one]
    have h6 : l * p * Real.exp (l * p) ≤ Real.exp (l * p) := by
      nlinarith [Real.exp_pos (l * p)]
    have := Real.exp_one_lt_d9
    have := Real.log_two_gt_d9
    linarith
  have hmem : -Real.log l ≤ Real.log p := by
    have h := Real.log_nonneg hw
    rw [Real.log_mul hl0.ne' hp0.ne'] at h; linarith
  have q1 : Real.log p < Real.log r := Real.log_lt_log hp0 h1
  have q2 : Real.log r < Real.log v := Real.log_lt_log hr0 h2
  have hseg : Real.log r ∈ openSegment ℝ (Real.log p) (Real.log v) := by
    rw [openSegment_eq_Ioo (q1.trans q2)]; exact ⟨q1, q2⟩
  have hc := (strictConvexOn_aux hl0).lt_on_openSegment (Set.mem_Ici.2 hmem)
    (Set.mem_Ici.2 (hmem.trans (q1.trans q2).le)) (q1.trans q2).ne hseg
  have vp : Real.log p + l * Real.exp (-(l * Real.exp (Real.log p))) = 0 := by
    rw [Real.exp_log hp0, ← hE, hp, hlp]; ring
  have vv : Real.log v + l * Real.exp (-(l * Real.exp (Real.log v))) = 0 := by
    rw [Real.exp_log hv0, ← hE, hvu, hlv]; ring
  simp only [vp, vv, max_self] at hc
  rw [Real.exp_log hr0, ← hE] at hc
  rw [hE (b ^ r), ← Real.log_lt_iff_lt_exp hr0]
  linarith

theorem exp_exp_mono (hb : 0 < b) (hb1 : b < 1) {s t : ℝ} (h : s ≤ t) :
    b ^ (b ^ s) ≤ b ^ (b ^ t) :=
  Real.rpow_le_rpow_of_exponent_ge hb hb1.le (Real.rpow_le_rpow_of_exponent_ge hb hb1.le h)

/-- From a point above `p`, the even iterates come up to `v` or stay above it. -/
theorem even_iter_large (hb : 0 < b) (h16 : b ≤ 1 / 16) {p u v t : ℝ} (hp : b ^ p = p)
    (hu : 0 < u) (huv : b ^ u = v) (hvu : b ^ v = u) (ht : p < t) {e : ℝ} (he : 0 < e) :
    ∃ N : Nat, ∀ j, N ≤ j → v - e < iter (fun r : ℝ => b ^ r) (2 * j) t := by
  have hb1 : b < 1 := by linarith
  have hs : ∀ j : Nat, iter (fun r : ℝ => b ^ r) (2 * (j+1)) t =
      b ^ (b ^ iter (fun r : ℝ => b ^ r) (2 * j) t) := fun j => rfl
  have hfv : b ^ (b ^ v) = v := by rw [hvu, huv]
  rcases le_or_gt v t with h | h
  · refine ⟨0, fun j _ => ?_⟩
    have : v ≤ iter (fun r : ℝ => b ^ r) (2 * j) t := by
      induction j with
      | zero => exact h
      | succ j ih => rw [hs, ← hfv]; exact exp_exp_mono hb hb1 (ih (Nat.zero_le _))
    linarith
  · have hle : ∀ j : Nat, t ≤ iter (fun r : ℝ => b ^ r) (2 * j) t ∧
        iter (fun r : ℝ => b ^ r) (2 * j) t ≤ v := by
      intro j
      induction j with
      | zero => exact ⟨le_refl _, h.le⟩
      | succ j ih =>
        rw [hs]
        exact ⟨(lt_exp_exp hb h16 hp hu huv hvu ht h).le.trans (exp_exp_mono hb hb1 ih.1),
          by conv_rhs => rw [← hfv]
             exact exp_exp_mono hb hb1 ih.2⟩
    have hm : Monotone fun j : Nat => iter (fun r : ℝ => b ^ r) (2 * j) t := by
      refine monotone_nat_of_le_succ fun j => ?_
      show iter (fun r : ℝ => b ^ r) (2 * j) t ≤ iter (fun r : ℝ => b ^ r) (2 * (j+1)) t
      rw [hs]
      rcases (hle j).2.lt_or_eq with h' | h'
      · exact (lt_exp_exp hb h16 hp hu huv hvu (ht.trans_le (hle j).1) h').le
      · rw [h', hfv]
    have hbd : BddAbove (Set.range fun j : Nat => iter (fun r : ℝ => b ^ r) (2 * j) t) :=
      ⟨v, by rintro _ ⟨j, rfl⟩; exact (hle j).2⟩
    have tq := tendsto_atTop_ciSup hm hbd
    generalize (⨆ j : Nat, iter (fun r : ℝ => b ^ r) (2 * j) t) = q at tq
    have hcE : Continuous fun r : ℝ => b ^ r := Real.continuous_const_rpow hb.ne'
    have hq : b ^ (b ^ q) = q :=
      tendsto_nhds_unique (((hcE.comp hcE).tendsto q).comp tq)
        ((Filter.tendsto_add_atTop_iff_nat 1).2 tq)
    have q1 : t ≤ q := ge_of_tendsto' tq fun j => (hle j).1
    have q2 : q ≤ v := le_of_tendsto' tq fun j => (hle j).2
    have q3 : q = v := by
      rcases q2.lt_or_eq with h' | h'
      · have := lt_exp_exp hb h16 hp hu huv hvu (ht.trans_le q1) h'
        rw [hq] at this; exact absurd this (lt_irrefl _)
      · exact h'
    rw [q3] at tq
    exact Filter.eventually_atTop.1 (tq.eventually (lt_mem_nhds (by linarith : v - e < v)))

/-- If one pair serves at all negative levels, both operands are the fixed point. -/
theorem operand_eq_fixed (hb : 0 < b) (hb1 : b < 1) {p x y : ℝ} (hp : b ^ p = p)
    (h : ∀ k : Nat, 1 ≤ k → ∃ z, RealM hb hb1.ne (-(k : Int)) x y z) : x = p := by
  have h16 : b ≤ 1 / 16 :=
    (real_threshold hb hb1).1 fun k hk => ⟨x, y, h k hk⟩
  have hk : ∀ k : Nat, (ends b k).1 < iter (fun t : ℝ => b ^ t) (k+2) x ∧
      (ends b k).1 < iter (fun t : ℝ => b ^ t) (k+2) y ∧
      iter (fun t : ℝ => b ^ t) (k+2) x + iter (fun t : ℝ => b ^ t) (k+2) y
        < (ends b k).2 := fun k =>
    ⟨(domain_subset_ends hb hb1 k _ ⟨x, rfl⟩).1, (domain_subset_ends hb hb1 k _ ⟨y, rfl⟩).1,
      (domain_subset_ends hb hb1 k _
        ((real_neg_exists hb hb1.ne (k+2) x y).1 (h (k+2) (by omega)))).2⟩
  obtain ⟨u, v, hu, huv, hvu, _, tu, tv⟩ := exists_wide_cycle hb hb1 fun k => by
    obtain ⟨h1, h2, h3⟩ := hk k; linarith
  -- an iterate of `x` of order `m` above `p` is impossible
  have key : ∀ m : Nat, ¬ p < iter (fun t : ℝ => b ^ t) m x := by
    intro m hm
    obtain ⟨N, hN⟩ := even_iter_large hb h16 hp hu huv hvu hm (by linarith : 0 < u / 3)
    obtain ⟨N1, hN1⟩ := Filter.eventually_atTop.1
      (tu.eventually (lt_mem_nhds (by linarith : u - u / 3 < u)))
    obtain ⟨N2, hN2⟩ := Filter.eventually_atTop.1
      (tv.eventually (gt_mem_nhds (by linarith : v < v + u / 3)))
    obtain ⟨k, hk1⟩ : ∃ k, k + 2 = 2 * (N + N1 + N2 + 1) + m := ⟨2 * (N + N1 + N2) + m, by omega⟩
    have a1 := hN (N + N1 + N2 + 1) (by omega)
    have a2 := hN1 k (by omega)
    have a3 := hN2 k (by omega)
    obtain ⟨_, h2, h3⟩ := hk k
    rw [← iter_add, ← hk1] at a1
    linarith
  rcases lt_trichotomy x p with h' | h' | h'
  · refine absurd ?_ (key 1)
    show p < b ^ x
    calc p = b ^ p := hp.symm
      _ < b ^ x := Real.rpow_lt_rpow_of_exponent_gt hb hb1 h'
  · exact h'
  · exact absurd h' (key 0)

theorem iter_fixed {p : ℝ} (hp : b ^ p = p) (k : Nat) :
    iter (fun t : ℝ => b ^ t) k p = p := by
  induction k with
  | zero => rfl
  | succ k ih => show b ^ iter (fun t : ℝ => b ^ t) k p = p; rw [ih, hp]

/-- The pair `(p, p)` serves at all negative levels if and only if `p^p ≥ 2p`. -/
theorem fixed_pair_iff (hb : 0 < b) (hb1 : b < 1) {p : ℝ} (hp : b ^ p = p) :
    (∀ k : Nat, 1 ≤ k → ∃ z, RealM hb hb1.ne (-(k : Int)) p p z) ↔ 2 * p ≤ p ^ p := by
  have hp0 : 0 < p := by rw [← hp]; exact Real.rpow_pos_of_pos hb p
  have hp1 : p < 1 := by
    have := Real.rpow_lt_one hb.le hb1 hp0
    rwa [hp] at this
  have e1 : b ^ (2 * p) = p * p := by
    rw [two_mul, Real.rpow_add hb, hp]
  have e2 : b ^ (p * p) = p ^ p := by rw [Real.rpow_mul hb.le, hp]
  constructor
  · intro h
    have h16 : b ≤ 1 / 16 := (real_threshold hb hb1).1 fun k hk => ⟨p, p, h k hk⟩
    have hk : ∀ k : Nat, (ends b k).1 < p ∧ 2 * p < (ends b k).2 := by
      intro k
      have h1 := (domain_subset_ends hb hb1 k _ ⟨p, rfl⟩).1
      have h2 := (domain_subset_ends hb hb1 k _
        ((real_neg_exists hb hb1.ne (k+2) p p).1 (h (k+2) (by omega)))).2
      rw [iter_fixed hp] at h1 h2
      exact ⟨h1, by linarith⟩
    obtain ⟨u, v, hu, huv, hvu, _, _, tv⟩ := exists_wide_cycle hb hb1 fun k => by
      obtain ⟨h1, h2⟩ := hk k; linarith
    have h2v : 2 * p ≤ v := ge_of_tendsto' tv fun k => (hk k).2.le
    rw [← e2, ← e1]
    rcases h2v.lt_or_eq with h' | h'
    · exact (lt_exp_exp hb h16 hp hu huv hvu (by linarith) h').le
    · rw [h', hvu, huv]
  · intro h k _
    refine (real_neg_exists hb hb1.ne k p p).2 ?_
    rw [iter_fixed hp, ← two_mul]
    exact interval_mem_domain hb hb1 (mul_pos hp0 hp0) (by rw [e2]; exact h) e1.le k _
      (by nlinarith) (le_refl _)

/-- For `0 < t < 1`, `t^t ≥ 2t` means `ln 2 ≤ (1-t)(-ln t)`. -/
theorem self_pow_ge_iff {t : ℝ} (h0 : 0 < t) :
    2 * t ≤ t ^ t ↔ Real.log 2 ≤ (1 - t) * -Real.log t := by
  rw [← Real.log_le_log_iff (by linarith) (Real.rpow_pos_of_pos h0 t),
    Real.log_mul (by norm_num) h0.ne', Real.log_rpow h0]
  constructor <;> intro h <;> linarith

theorem self_pow_eq_iff {t : ℝ} (h0 : 0 < t) :
    t ^ t = 2 * t ↔ (1 - t) * -Real.log t = Real.log 2 := by
  rw [← Real.log_injOn_pos.eq_iff (Set.mem_Ioi.2 (Real.rpow_pos_of_pos h0 t))
    (Set.mem_Ioi.2 (by linarith : (0 : ℝ) < 2 * t)),
    Real.log_mul (by norm_num) h0.ne', Real.log_rpow h0]
  constructor <;> intro h <;> linarith

theorem aux_strictAnti {s t : ℝ} (h0 : 0 < s) (h : s < t) (h1 : t < 1) :
    (1 - t) * -Real.log t < (1 - s) * -Real.log s := by
  have a1 := Real.log_lt_log h0 h
  have a2 := Real.log_neg (h0.trans h) h1
  nlinarith

/-- There is exactly one `c` in `(0,1)` with `c^c = 2c`. -/
theorem critical_exists_unique : ∃! c : ℝ, 0 < c ∧ c < 1 ∧ c ^ c = 2 * c := by
  have hc : ContinuousOn (fun t : ℝ => (1 - t) * -Real.log t) (Set.Icc (1 / 4) (1 / 2)) := by
    refine (continuousOn_const.sub continuousOn_id).mul (ContinuousOn.neg ?_)
    exact Real.continuousOn_log.mono fun t ht => by
      have : (1 / 4 : ℝ) ≤ t := ht.1
      exact (by linarith : (0 : ℝ) < t).ne'
  have l2 : 0 < Real.log 2 := Real.log_pos one_lt_two
  have l4 : Real.log (1 / 4) = -(2 * Real.log 2) := by
    rw [show (1 / 4 : ℝ) = (2 ^ (2 : ℕ))⁻¹ by norm_num, Real.log_inv, Real.log_pow]
    push_cast; ring
  have l1 : Real.log (1 / 2) = -Real.log 2 := by rw [one_div, Real.log_inv]
  have hm : Real.log 2 ∈ Set.Icc ((1 - 1 / 2 : ℝ) * -Real.log (1 / 2))
      ((1 - 1 / 4 : ℝ) * -Real.log (1 / 4)) := by
    rw [l1, l4]; constructor <;> linarith
  obtain ⟨c, hcI, hce⟩ := intermediate_value_Icc' (by norm_num) hc hm
  have c0 : 0 < c := by have := hcI.1; linarith
  have c1 : c < 1 := by have := hcI.2; linarith
  refine ⟨c, ⟨c0, c1, (self_pow_eq_iff c0).2 hce⟩, ?_⟩
  rintro d ⟨d0, d1, hd⟩
  have hd' := (self_pow_eq_iff d0).1 hd
  have hce' : (1 - c) * -Real.log c = Real.log 2 := hce
  rcases lt_trichotomy d c with h | h | h
  · have := aux_strictAnti d0 h c1; linarith
  · exact h
  · have := aux_strictAnti c0 h d1; linarith

/-- For the fixed point `p`, `p ≤ c` if and only if `b ≤ c^(1/c)`. -/
theorem fixed_le_iff (hb : 0 < b) (hb1 : b < 1) {p c : ℝ} (hp : b ^ p = p) (hc0 : 0 < c)
    (hc1 : c < 1) : p ≤ c ↔ b ≤ c ^ (1 / c) := by
  have hp0 : 0 < p := by rw [← hp]; exact Real.rpow_pos_of_pos hb p
  have e : (c ^ (1 / c)) ^ c = c := by
    rw [← Real.rpow_mul hc0.le, one_div, inv_mul_cancel₀ hc0.ne', Real.rpow_one]
  have hB : 0 < c ^ (1 / c) := Real.rpow_pos_of_pos hc0 _
  constructor
  · intro h
    by_contra hcon
    push Not at hcon
    have h1 : c < b ^ c := by
      have := Real.rpow_lt_rpow hB.le hcon hc0
      rwa [e] at this
    have h2 : b ^ c ≤ b ^ p := Real.rpow_le_rpow_of_exponent_ge hb hb1.le h
    linarith
  · intro h
    by_contra hcon
    push Not at hcon
    have h1 : b ^ c ≤ c := by
      have := Real.rpow_le_rpow hb.le h hc0.le
      rwa [e] at this
    have h2 : b ^ p < b ^ c := Real.rpow_lt_rpow_of_exponent_gt hb hb1 hcon
    linarith

/-- Theorem D (ii). Let `0 < b < 1`, let `p` be the number with `b^p = p`, and let
`c` be the number in `(0,1)` with `c^c = 2c`. The pair `(x, y)` is admissible at all
negative levels if and only if `x = y = p` and `b ≤ c^(1/c)`. -/
theorem real_same_pair (hb : 0 < b) (hb1 : b < 1) {p c : ℝ} (hp : b ^ p = p)
    (hc0 : 0 < c) (hc1 : c < 1) (hc : c ^ c = 2 * c) (x y : ℝ) :
    (∀ k : Nat, 1 ≤ k → ∃ z, RealM hb hb1.ne (-(k : Int)) x y z) ↔
      x = p ∧ y = p ∧ b ≤ c ^ (1 / c) := by
  have hp0 : 0 < p := by rw [← hp]; exact Real.rpow_pos_of_pos hb p
  have hp1 : p < 1 := by
    have := Real.rpow_lt_one hb.le hb1 hp0
    rwa [hp] at this
  have hc' := (self_pow_eq_iff hc0).1 hc
  have hpc : 2 * p ≤ p ^ p ↔ p ≤ c := by
    rw [self_pow_ge_iff hp0]
    constructor
    · intro h
      by_contra hcon
      push Not at hcon
      have := aux_strictAnti hc0 hcon hp1
      linarith
    · intro h
      rcases h.lt_or_eq with h' | h'
      · have := aux_strictAnti hp0 h' hc1; linarith
      · rw [h', hc']
  rw [← fixed_le_iff hb hb1 hp hc0 hc1, ← hpc, ← fixed_pair_iff hb hb1 hp]
  constructor
  · intro h
    have hx := operand_eq_fixed hb hb1 hp h
    have hy := operand_eq_fixed (x := y) (y := x) hb hb1 hp fun k hk => by
      obtain ⟨z, hz⟩ := h k hk
      exact ⟨z, (real_comm hb hb1.ne _ x y z).1 hz⟩
    subst hx
    exact ⟨rfl, hy, by rw [hy] at h; exact h⟩
  · rintro ⟨rfl, rfl, h⟩
    exact h

/-- For `0 < b < 1` there is exactly one real `p` with `b^p = p`. -/
theorem fixed_exists_unique (hb : 0 < b) (hb1 : b < 1) : ∃! p : ℝ, b ^ p = p := by
  have hc : Continuous fun t : ℝ => b ^ t - t :=
    (Real.continuous_const_rpow hb.ne').sub continuous_id
  have h0 : (0 : ℝ) ∈ Set.Icc (b ^ (1 : ℝ) - 1) (b ^ (0 : ℝ) - 0) := by
    rw [Real.rpow_one, Real.rpow_zero]; constructor <;> linarith
  obtain ⟨p, _, he⟩ := intermediate_value_Icc' zero_le_one hc.continuousOn h0
  have he' : b ^ p = p := by
    have : b ^ p - p = 0 := he
    linarith
  refine ⟨p, he', fun q hq => ?_⟩
  have hq' : b ^ q = q := hq
  rcases lt_trichotomy q p with h | h | h
  · have := Real.rpow_lt_rpow_of_exponent_gt hb hb1 h; linarith
  · exact h
  · have := Real.rpow_lt_rpow_of_exponent_gt hb hb1 h; linarith

end SamePair

/-! ### Theorem B: the same value at four consecutive levels -/

section FourLevels

/-- If `X > Y > 0` and `X + Y = X Y`, then `Y ln X > X ln Y`. -/
theorem log_cross_lt {X Y : ℝ} (hY : 0 < Y) (hXY : Y < X) (h : X + Y = X * Y) :
    X * Real.log Y < Y * Real.log X := by
  have hX : 0 < X := hY.trans hXY
  have hY1 : 1 < Y := by
    by_contra hc
    push Not at hc
    nlinarith
  have hw : 1 < X - 1 := by nlinarith
  have hw0 : 0 < X - 1 := by linarith
  have e : X = (X - 1) * Y := by linarith
  have e1 : Y - 1 = (X - 1)⁻¹ := by
    rw [inv_eq_one_div, eq_div_iff hw0.ne']; linarith
  have l1 : Real.log X = Real.log (X - 1) + Real.log Y := by
    rw [← Real.log_mul hw0.ne' hY.ne', ← e]
  have l2 : Real.log Y < Y - 1 := Real.log_lt_sub_one_of_pos hY hY1.ne'
  have l3 : 1 - (X - 1)⁻¹ < Real.log (X - 1) := by
    have := Real.log_lt_sub_one_of_pos (inv_pos.2 hw0) (by
      rw [← e1]; intro hh
      have hY2 : Y = 2 := by linarith
      rw [hY2] at hXY e; linarith)
    rw [Real.log_inv] at this; linarith
  have l4 : (X - 1 - 1) * Real.log Y < (X - 1 - 1) * (X - 1)⁻¹ := by
    rw [← e1]; exact mul_lt_mul_of_pos_left l2 (by linarith)
  have l5 : (X - 1 - 1) * (X - 1)⁻¹ = 1 - (X - 1)⁻¹ := by
    rw [sub_mul, mul_inv_cancel₀ hw0.ne', one_mul]
  have l6 : (X - 1) * Real.log Y < Real.log X := by rw [l1]; linarith
  calc X * Real.log Y = Y * ((X - 1) * Real.log Y) := by
        conv_lhs => rw [e]
        ring
    _ < Y * Real.log X := mul_lt_mul_of_pos_left l6 hY

/-- The three equations of the levels 0 to 3 force `X = Y`. -/
theorem three_sums {l X Y A B : ℝ} (hX : 0 < X) (hY : 0 < Y) (hA : 0 < A) (hB : 0 < B)
    (hl : 0 < l) (lX : Real.log X = l * A) (lY : Real.log Y = l * B)
    (h1 : Real.exp (-(l * X)) + Real.exp (-(l * Y)) = 1)
    (h2 : X + Y = X * Y) (h3 : A + B = A * B) : X = Y := by
  have hs : ∀ {Z C : ℝ}, 0 < Z → Real.log Z = l * C →
      1 + l * C - l * Z ≤ Z * Real.exp (-(l * Z)) := by
    intro Z C hZ hC
    have h := Real.add_one_le_exp (l * C - l * Z)
    have e : Real.exp (l * C - l * Z) = Z * Real.exp (-(l * Z)) := by
      rw [sub_eq_add_neg, Real.exp_add, ← hC, Real.exp_log hZ]
    rw [e] at h; linarith
  have a1 := mul_le_mul_of_nonneg_left (hs hX lX) hY.le
  have a2 := mul_le_mul_of_nonneg_left (hs hY lY) hX.le
  have a3 : Y * (X * Real.exp (-(l * X))) + X * (Y * Real.exp (-(l * Y))) = X * Y := by
    calc _ = X * Y * (Real.exp (-(l * X)) + Real.exp (-(l * Y))) := by ring
      _ = X * Y := by rw [h1, mul_one]
  have a4 : Y * (l * A) + X * (l * B) ≤ 2 * (l * (X * Y)) := by linarith
  have a5 : (Y * (l * A) + X * (l * B)) * (A + B) ≤ 2 * (l * (X * Y)) * (A + B) :=
    mul_le_mul_of_nonneg_right a4 (by linarith)
  have a6 : 2 * (l * (X * Y)) * (A + B) = 2 * l * (X + Y) * (A * B) := by rw [h2, h3]; ring
  have a7 : l * ((A - B) * (Y * A - X * B)) ≤ 0 := by nlinarith
  have key : (A - B) * (Y * A - X * B) ≤ 0 := by
    by_contra hc
    push Not at hc
    have := mul_pos hl hc
    linarith
  rcases lt_trichotomy X Y with h | h | h
  · have c1 := log_cross_lt hX h (by linarith)
    have c2 := Real.log_lt_log hX h
    rw [lX, lY] at c1 c2
    have d1 : A < B := lt_of_mul_lt_mul_left c2 hl.le
    have d2 : Y * A < X * B := by
      refine lt_of_mul_lt_mul_left (a := l) ?_ hl.le
      linarith
    have := mul_pos (sub_pos.2 d1) (sub_pos.2 d2)
    nlinarith
  · exact h
  · have c1 := log_cross_lt hY h h2
    have c2 := Real.log_lt_log hY h
    rw [lX, lY] at c1 c2
    have d1 : B < A := lt_of_mul_lt_mul_left c2 hl.le
    have d2 : X * B < Y * A := by
      refine lt_of_mul_lt_mul_left (a := l) ?_ hl.le
      linarith
    have := mul_pos (sub_pos.2 d1) (sub_pos.2 d2)
    linarith

variable {b : ℝ} (hb : 0 < b) (h1 : b ≠ 1)

include hb h1 in
theorem base_rpow_inj {s t : ℝ} (h : b ^ s = b ^ t) : s = t :=
  (realBase b hb h1).exp_inj h

/-- Theorem B for the levels 0, 1, 2 and 3. -/
theorem real_four_levels_zero {x y z : ℝ} (r0 : RealM hb h1 0 x y z)
    (r1 : RealM hb h1 1 x y z) (r2 : RealM hb h1 2 x y z) (r3 : RealM hb h1 3 x y z) :
    b = Real.sqrt 2 ∧ x = 2 ∧ y = 2 := by
  have e0 := (real_level_zero hb h1 x y z).1 r0
  obtain ⟨hx, hy, e1⟩ := (real_level_one hb h1 x y z).1 r1
  obtain ⟨X, Y, kX, kY, hX, hY, e2⟩ :=
    ((realBase b hb h1).product_form _ (fun s t => s * t) (real_exp_add hb h1) 1 x y z).1 r2
  obtain ⟨A, B, kA, kB, hA, hB, e3⟩ :=
    ((realBase b hb h1).product_form _ (fun s t => s * t) (real_exp_add hb h1) 2 x y z).1 r3
  have kX' : b ^ X = x := kX
  have kY' : b ^ Y = y := kY
  have e2' : b ^ (X * Y) = z := e2
  have kA' : b ^ (b ^ A) = x := kA
  have kB' : b ^ (b ^ B) = y := kB
  have e3' : b ^ (b ^ (A * B)) = z := e3
  have hX0 : 0 < X := hX
  have hY0 : 0 < Y := hY
  have hA0 : 0 < A := hA
  have hB0 : 0 < B := hB
  have XA : b ^ A = X := base_rpow_inj hb h1 (kA'.trans kX'.symm)
  have YB : b ^ B = Y := base_rpow_inj hb h1 (kB'.trans kY'.symm)
  have s2 : X + Y = X * Y := by
    apply base_rpow_inj hb h1
    rw [Real.rpow_add hb, kX', kY', e1, e2']
  have s3 : A + B = A * B := by
    apply base_rpow_inj hb h1
    rw [Real.rpow_add hb, XA, YB]
    exact base_rpow_inj hb h1 (e2'.trans e3'.symm)
  have hE : ∀ t : ℝ, b ^ t = Real.exp (Real.log b * t) := fun t => Real.rpow_def_of_pos hb t
  have s1 : x + y = x * y := e0.trans e1.symm
  have hx1 : 1 < x := by
    by_contra hc
    push Not at hc
    nlinarith
  have hl : 0 < Real.log b := by
    have h := Real.log_pos hx1
    rw [← kX', Real.log_rpow hb] at h
    exact (mul_pos_iff_of_pos_left hX0).1 h
  have t1 : Real.exp (-(Real.log b * X)) + Real.exp (-(Real.log b * Y)) = 1 := by
    rw [Real.exp_neg, Real.exp_neg, ← hE, ← hE, kX', kY']
    field_simp
    linarith
  have lX : Real.log X = Real.log b * A := by rw [← XA, Real.log_rpow hb]; ring
  have lY : Real.log Y = Real.log b * B := by rw [← YB, Real.log_rpow hb]; ring
  have hXY := three_sums hX0 hY0 hA0 hB0 hl lX lY t1 s2 s3
  have hAB : A = B := by
    apply base_rpow_inj hb h1
    rw [XA, YB, hXY]
  have X2 : X = 2 := by
    rw [← hXY] at s2
    have : X * (X - 2) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h <;> linarith
  have A2 : A = 2 := by
    rw [← hAB] at s3
    have : A * (A - 2) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h <;> linarith
  have b2 : b ^ (2 : ℝ) = 2 := by rw [A2, X2] at XA; exact XA
  have b2' : b ^ (2 : ℕ) = 2 := by rw [← Real.rpow_natCast]; exact_mod_cast b2
  refine ⟨?_, ?_, ?_⟩
  · rw [← b2', Real.sqrt_sq hb.le]
  · rw [← kX', X2, b2]
  · rw [← kY', ← hXY, X2, b2]

theorem sqrt_two_rpow_two : Real.sqrt 2 ^ (2 : ℝ) = 2 := by
  have h : Real.sqrt 2 ^ (2 : ℕ) = 2 := Real.sq_sqrt (by norm_num)
  rw [← Real.rpow_natCast] at h; exact_mod_cast h

theorem sqrt_two_rpow_four : Real.sqrt 2 ^ (4 : ℝ) = 4 := by
  rw [show (4 : ℝ) = 2 + 2 by norm_num, Real.rpow_add (Real.sqrt_pos.2 (by norm_num)),
    sqrt_two_rpow_two]
  norm_num

/-- A fixed point of `b^t` is its own coordinate at every integer level. -/
theorem LInt_fixed {p : ℝ} (hp : b ^ p = p) (n : Int) :
    (realBase b hb h1).LInt n p p := by
  rw [ExpLog.LInt_eq_step]
  cases n with
  | ofNat k => exact iter_fixed hp k
  | negSucc k => exact iter_fixed hp (k+1)

/-- `2 M(√2,n) 2 = 4` for every integer `n`. -/
theorem real_two_two (hs : 0 < Real.sqrt 2) (hs1 : Real.sqrt 2 ≠ 1) (n : Int) :
    RealM hs hs1 n 2 2 4 := by
  refine ⟨2, 2, LInt_fixed hs hs1 sqrt_two_rpow_two n, LInt_fixed hs hs1 sqrt_two_rpow_two n, ?_⟩
  show (realBase (Real.sqrt 2) hs hs1).LInt n 4 (2 + 2)
  rw [show (2 : ℝ) + 2 = 4 by norm_num]
  exact LInt_fixed hs hs1 sqrt_two_rpow_four n

/-- Theorem B. The operation has one and the same value at the levels `j`, `j+1`,
`j+2` and `j+3` if and only if `b = √2` and `x = y = 2`. -/
theorem real_four_levels (j : Int) (x y : ℝ) :
    (∃ z, RealM hb h1 j x y z ∧ RealM hb h1 (j+1) x y z ∧ RealM hb h1 (j+2) x y z ∧
      RealM hb h1 (j+3) x y z) ↔ b = Real.sqrt 2 ∧ x = 2 ∧ y = 2 := by
  constructor
  · rintro ⟨z, r0, r1, r2, r3⟩
    rcases Int.eq_nat_or_neg j with ⟨k, rfl | rfl⟩
    · -- `j = k ≥ 0`: go down to the coordinates of level `k`
      obtain ⟨u, v, hu, hv, hz⟩ := r0
      rw [ExpLog.LInt_nat] at hu hv hz
      have down : ∀ i : Int, RealM hb h1 ((k : Int) + i) x y z →
          RealM hb h1 i u v (u + v) := by
        intro i hi
        have h := ((realBase b hb h1).descent (fun s t => s + t) ((k : Int) + i) k u v
          (u + v)).2 ⟨z, by rw [hu, hv]; exact hi, hz⟩
        rwa [add_sub_cancel_left] at h
      obtain ⟨e, eu, ev⟩ := real_four_levels_zero hb h1
        ((real_level_zero hb h1 u v (u + v)).2 rfl) (down 1 r1) (down 2 r2) (down 3 r3)
      have h2 : b ^ (2 : ℝ) = 2 := by rw [e]; exact sqrt_two_rpow_two
      exact ⟨e, by rw [← hu, eu]; exact iter_fixed h2 k, by rw [← hv, ev]; exact iter_fixed h2 k⟩
    · -- `j = -k ≤ 0`: go up `k` levels
      have up : ∀ i : Int, RealM hb h1 (-(k : Int) + i) x y z →
          RealM hb h1 i (iter (fun t : ℝ => b ^ t) k x) (iter (fun t : ℝ => b ^ t) k y)
            (iter (fun t : ℝ => b ^ t) k z) := by
        intro i hi
        rw [neg_add_eq_sub] at hi
        obtain ⟨w, hw, e⟩ := ((realBase b hb h1).descent (fun s t => s + t) i k x y z).1 hi
        have e' : iter (fun t : ℝ => b ^ t) k z = w := e
        rw [e']; exact hw
      obtain ⟨e, ex, ey⟩ := real_four_levels_zero hb h1
        (up 0 (by rw [add_zero]; exact r0)) (up 1 r1) (up 2 r2) (up 3 r3)
      have h2 : b ^ (2 : ℝ) = 2 := by rw [e]; exact sqrt_two_rpow_two
      have inj := fun {a c : ℝ} => iter_injective (fun t : ℝ => b ^ t)
        (base_rpow_inj hb h1) k (x := a) (y := c)
      exact ⟨e, inj (ex.trans (iter_fixed h2 k).symm), inj (ey.trans (iter_fixed h2 k).symm)⟩
  · rintro ⟨rfl, rfl, rfl⟩
    exact ⟨4, real_two_two hb h1 _, real_two_two hb h1 _, real_two_two hb h1 _,
      real_two_two hb h1 _⟩

end FourLevels

/-! ### Theorem C: the limit of the levels `-k` for `b > 1` -/

section LowLimit
variable {b : ℝ}

/-- `x M(b,-k) y = z` means `P(b,k)(z) = P(b,k)(x) + P(b,k)(y)`, in every base. -/
theorem real_neg_iff (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (x y z : ℝ) :
    RealM hb h1 (-(k : Int)) x y z ↔
      iter (fun t : ℝ => b ^ t) k z =
        iter (fun t : ℝ => b ^ t) k x + iter (fun t : ℝ => b ^ t) k y := by
  have key : ∀ s u : ℝ, (realBase b hb h1).LInt (-(k : Int)) s u ↔
      iter (fun t : ℝ => b ^ t) k s = u := by
    intro s u
    have h := (realBase b hb h1).LInt_iter k 0 s u
    rw [zero_sub] at h
    exact h.symm
  constructor
  · rintro ⟨u, v, hu, hv, hz⟩
    rw [key] at hu hv hz
    rw [hz, hu, hv]
  · intro hz
    exact ⟨_, _, (key _ _).2 rfl, (key _ _).2 rfl, (key _ _).2 hz⟩

theorem iter_strictMono (hb1 : 1 < b) (k : Nat) :
    StrictMono (iter (fun t : ℝ => b ^ t) k) := by
  induction k with
  | zero => exact fun _ _ h => h
  | succ k ih => exact fun _ _ h => Real.rpow_lt_rpow_of_exponent_lt hb1 (ih h)

/-- For `b > 1`, a number above an element of `D(b,k)` lies in `D(b,k)`. -/
theorem domain_upward (hb1 : 1 < b) (k : Nat) : ∀ {s t : ℝ},
    Domain (fun t : ℝ => b ^ t) k s → s ≤ t → Domain (fun t : ℝ => b ^ t) k t := by
  have hb : 0 < b := by linarith
  induction k with
  | zero => intro s t _ _; exact ⟨t, rfl⟩
  | succ k ih =>
    intro s t hs hst
    obtain ⟨r, hr, e⟩ := (domain_succ _ k s).1 hs
    have e' : b ^ r = s := e
    have hs0 : 0 < s := by rw [← e']; exact Real.rpow_pos_of_pos hb r
    have ht : b ^ Real.logb b t = t := Real.rpow_logb hb hb1.ne' (by linarith)
    refine (domain_succ _ k t).2 ⟨Real.logb b t, ih hr ?_, ht⟩
    rw [← e', ← ht] at hst
    exact (Real.rpow_le_rpow_left_iff hb1).1 hst

/-- For `b > 1`, all the negative levels exist for all real operands. -/
theorem real_neg_exists_of_one_lt (hb : 0 < b) (hb1 : 1 < b) (k : Nat) (x y : ℝ) :
    ∃ z, RealM hb hb1.ne' (-(k : Int)) x y z := by
  rw [real_neg_exists]
  cases k with
  | zero => exact ⟨_, rfl⟩
  | succ k =>
    refine domain_upward hb1 (k+1) ⟨x, rfl⟩ ?_
    have : 0 < iter (fun t : ℝ => b ^ t) (k+1) y := Real.rpow_pos_of_pos hb _
    linarith

/-- `b^s > s` for some `s` above any given number. -/
theorem exists_large (hb1 : 1 < b) (t : ℝ) : ∃ s, t ≤ s ∧ s < b ^ s := by
  have hb : 0 < b := by linarith
  have hL : 0 < Real.log b := Real.log_pos hb1
  refine ⟨max t (4 / Real.log b ^ 2), le_max_left _ _, ?_⟩
  have h4 : 4 / Real.log b ^ 2 ≤ max t (4 / Real.log b ^ 2) := le_max_right _ _
  generalize max t (4 / Real.log b ^ 2) = s at h4
  have hs : 0 < s := lt_of_lt_of_le (by positivity) h4
  have h5 : 4 ≤ s * Real.log b ^ 2 := (div_le_iff₀ (by positivity)).1 h4
  have h6 := Real.add_one_le_exp (Real.log b * s / 2)
  have h7 : 0 < Real.log b * s / 2 := by positivity
  have h8 : b ^ s = Real.exp (Real.log b * s / 2) * Real.exp (Real.log b * s / 2) := by
    rw [← Real.exp_add, Real.rpow_def_of_pos hb]; congr 1; ring
  have h9 : (Real.log b * s / 2 + 1) * (Real.log b * s / 2 + 1) ≤ b ^ s := by
    rw [h8]; exact mul_self_le_mul_self (by linarith) h6
  have h10 : 4 * s ≤ s * Real.log b ^ 2 * s := mul_le_mul_of_nonneg_right h5 hs.le
  nlinarith

/-- Between a point with `b^t ≤ t` and infinity there is a fixed point. -/
theorem exists_fixed_above (hb1 : 1 < b) {t : ℝ} (ht : b ^ t ≤ t) :
    ∃ q, t ≤ q ∧ b ^ q = q := by
  have hb : 0 < b := by linarith
  obtain ⟨s, hts, hs⟩ := exists_large hb1 t
  have hc : Continuous fun t : ℝ => b ^ t - t :=
    (Real.continuous_const_rpow hb.ne').sub continuous_id
  obtain ⟨q, hq, e⟩ := intermediate_value_Icc hts hc.continuousOn
    (show (0 : ℝ) ∈ Set.Icc (b ^ t - t) (b ^ s - s) from ⟨by linarith, by linarith⟩)
  have e' : b ^ q - q = 0 := e
  exact ⟨q, hq.1, by linarith⟩

theorem iter_tendsto_fixed (hb : 0 < b) {s q : ℝ}
    (h : Filter.Tendsto (fun k => iter (fun t : ℝ => b ^ t) k s) Filter.atTop (nhds q)) :
    b ^ q = q :=
  tendsto_nhds_unique (((Real.continuous_const_rpow hb.ne').tendsto q).comp h)
    ((Filter.tendsto_add_atTop_iff_nat 1).2 h)

theorem iter_mono_of_le (hb1 : 1 < b) {s : ℝ} (h : s ≤ b ^ s) :
    Monotone fun k => iter (fun t : ℝ => b ^ t) k s := by
  refine monotone_nat_of_le_succ fun k => ?_
  show iter (fun t : ℝ => b ^ t) k s ≤ iter (fun t : ℝ => b ^ t) (k+1) s
  rw [iter_add]
  exact (iter_strictMono hb1 k).monotone h

theorem iter_anti_of_le (hb1 : 1 < b) {s : ℝ} (h : b ^ s ≤ s) :
    Antitone fun k => iter (fun t : ℝ => b ^ t) k s := by
  refine antitone_nat_of_succ_le fun k => ?_
  show iter (fun t : ℝ => b ^ t) (k+1) s ≤ iter (fun t : ℝ => b ^ t) k s
  rw [iter_add]
  exact (iter_strictMono hb1 k).monotone h

/-- With no fixed point at or above `m`, the iterates of `m` go to infinity. -/
theorem iter_tendsto_top (hb1 : 1 < b) {m : ℝ} (h : ∀ q, m ≤ q → b ^ q ≠ q) :
    Filter.Tendsto (fun k => iter (fun t : ℝ => b ^ t) k m) Filter.atTop Filter.atTop := by
  have hb : 0 < b := by linarith
  have hm : m ≤ b ^ m := by
    by_contra hc
    push Not at hc
    obtain ⟨q, h1, h2⟩ := exists_fixed_above hb1 hc.le
    exact h q h1 h2
  have mono := iter_mono_of_le hb1 hm
  rcases tendsto_of_monotone mono with h' | ⟨q, h'⟩
  · exact h'
  · exact absurd (iter_tendsto_fixed hb h') (h q (mono.ge_of_tendsto h' 0))

/-- If the iterates of `m` go to infinity, those of a larger number become at least
twice as large. -/
theorem iter_double (hb1 : 1 < b) {m t : ℝ} (hmt : m < t)
    (h : Filter.Tendsto (fun k => iter (fun t : ℝ => b ^ t) k m) Filter.atTop Filter.atTop) :
    ∃ N : Nat, ∀ k, N ≤ k →
      2 * iter (fun t : ℝ => b ^ t) k m ≤ iter (fun t : ℝ => b ^ t) k t := by
  have hb : 0 < b := by linarith
  have hL : 0 < Real.log b := Real.log_pos hb1
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (h.eventually_ge_atTop (2 / Real.log b))
  -- one step: `b^t' ≥ b^m' (1 + (ln b)(t' - m'))`
  have step : ∀ k, iter (fun t : ℝ => b ^ t) (k+1) m *
      (1 + Real.log b * (iter (fun t : ℝ => b ^ t) k t - iter (fun t : ℝ => b ^ t) k m)) ≤
      iter (fun t : ℝ => b ^ t) (k+1) t := by
    intro k
    show b ^ iter (fun t : ℝ => b ^ t) k m * _ ≤ b ^ iter (fun t : ℝ => b ^ t) k t
    generalize iter (fun t : ℝ => b ^ t) k t = t'
    generalize iter (fun t : ℝ => b ^ t) k m = m'
    have e : b ^ t' = b ^ m' * Real.exp (Real.log b * (t' - m')) := by
      rw [Real.rpow_def_of_pos hb, Real.rpow_def_of_pos hb, ← Real.exp_add]; congr 1; ring
    rw [e]
    refine mul_le_mul_of_nonneg_left ?_ (Real.rpow_pos_of_pos hb _).le
    linarith [Real.add_one_le_exp (Real.log b * (t' - m'))]
  have pos : ∀ k, 0 < iter (fun t : ℝ => b ^ t) k t - iter (fun t : ℝ => b ^ t) k m :=
    fun k => sub_pos.2 (iter_strictMono hb1 k hmt)
  have grow : ∀ i : Nat, 2 ^ i * (iter (fun t : ℝ => b ^ t) N t - iter (fun t : ℝ => b ^ t) N m)
      ≤ iter (fun t : ℝ => b ^ t) (N+i) t - iter (fun t : ℝ => b ^ t) (N+i) m := by
    intro i
    induction i with
    | zero => rw [pow_zero, one_mul]; exact le_refl _
    | succ i ih =>
      have s := step (N+i)
      have p := pos (N+i)
      have q : 2 ≤ iter (fun t : ℝ => b ^ t) (N+i+1) m * Real.log b :=
        (div_le_iff₀ hL).1 (hN (N+i+1) (by omega))
      have r := mul_le_mul_of_nonneg_right q p.le
      rw [pow_succ]
      show _ ≤ iter (fun t : ℝ => b ^ t) (N+i+1) t - iter (fun t : ℝ => b ^ t) (N+i+1) m
      linarith
  obtain ⟨i, hi⟩ := pow_unbounded_of_one_lt
    (1 / Real.log b / (iter (fun t : ℝ => b ^ t) N t - iter (fun t : ℝ => b ^ t) N m))
    (one_lt_two : (1 : ℝ) < 2)
  refine ⟨N + i + 1, fun k hk => ?_⟩
  obtain ⟨j, rfl⟩ : ∃ j, k = N + (i + j) + 1 := ⟨k - (N + i + 1), by omega⟩
  have g := grow (i+j)
  have g1 : (2 : ℝ) ^ i ≤ 2 ^ (i+j) := pow_le_pow_right₀ one_le_two (by omega)
  have g2 := (div_lt_iff₀ (pos N)).1 hi
  have g3 := mul_le_mul_of_nonneg_right g1 (pos N).le
  have g4 : 1 / Real.log b ≤ iter (fun t : ℝ => b ^ t) (N+(i+j)) t -
      iter (fun t : ℝ => b ^ t) (N+(i+j)) m := by linarith
  have g5 := (div_le_iff₀ hL).1 g4
  have p : 0 < iter (fun t : ℝ => b ^ t) (N+(i+j)+1) m := Real.rpow_pos_of_pos hb _
  have s := step (N+(i+j))
  have g6 := mul_le_mul_of_nonneg_left g5 p.le
  linarith

/-- The value is above both operands, from level `-1` down. -/
theorem max_lt_value (hb : 0 < b) (hb1 : 1 < b) {k : Nat} (hk : 1 ≤ k) {x y z : ℝ}
    (h : RealM hb hb1.ne' (-(k : Int)) x y z) : max x y < z := by
  rw [real_neg_iff] at h
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have px : 0 < iter (fun t : ℝ => b ^ t) (j+1) x := Real.rpow_pos_of_pos hb _
  have py : 0 < iter (fun t : ℝ => b ^ t) (j+1) y := Real.rpow_pos_of_pos hb _
  refine max_lt ?_ ?_ <;> refine (iter_strictMono hb1 (j+1)).lt_iff_lt.1 ?_ <;> linarith

/-- If there is no fixed point at or above `max(x,y)`, the limit is `max(x,y)`. -/
theorem limit_eq_max (hb : 0 < b) (hb1 : 1 < b) {x y : ℝ} {z : Nat → ℝ}
    (hz : ∀ k : Nat, RealM hb hb1.ne' (-(k : Int)) x y (z k))
    (h : ∀ q, max x y ≤ q → b ^ q ≠ q) :
    Filter.Tendsto z Filter.atTop (nhds (max x y)) := by
  rw [Metric.tendsto_atTop]
  intro e he
  obtain ⟨N, hN⟩ := iter_double hb1 (by linarith : max x y < max x y + e / 2)
    (iter_tendsto_top hb1 h)
  refine ⟨N + 1, fun k hk => ?_⟩
  have a1 := max_lt_value hb hb1 (by omega : 1 ≤ k) (hz k)
  have a2 : z k ≤ max x y + e / 2 := by
    refine (iter_strictMono hb1 k).le_iff_le.1 ?_
    rw [(real_neg_iff hb hb1.ne' k x y (z k)).1 (hz k)]
    have b1 := (iter_strictMono hb1 k).monotone (le_max_left x y)
    have b2 := (iter_strictMono hb1 k).monotone (le_max_right x y)
    have b3 := hN k (by omega)
    linarith
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith

/-- `ln t < t/e` for `t > 0`, `t ≠ e`. -/
theorem log_lt_div_e {t : ℝ} (ht : 0 < t) (hne : t ≠ Real.exp 1) :
    Real.log t < t / Real.exp 1 := by
  have he := Real.exp_pos 1
  have h := Real.log_lt_sub_one_of_pos (div_pos ht he) fun h => hne ((div_eq_one_iff_eq he.ne').1 h)
  rw [Real.log_div ht.ne' he.ne', Real.log_exp] at h
  linarith

/-- For `b > e^(1/e)`, `b^t > t` for every real `t`. -/
theorem lt_rpow_of_large (h : Real.exp (1 / Real.exp 1) < b) (t : ℝ) : t < b ^ t := by
  have hb : 0 < b := (Real.exp_pos _).trans h
  rcases le_or_gt t 0 with ht | ht
  · exact ht.trans_lt (Real.rpow_pos_of_pos hb t)
  · have he := Real.exp_pos 1
    have hL : 1 / Real.exp 1 < Real.log b := (Real.lt_log_iff_exp_lt hb).2 h
    rw [Real.rpow_def_of_pos hb, ← Real.log_lt_iff_lt_exp ht]
    have h1 : Real.log t ≤ t / Real.exp 1 := by
      by_cases hne : t = Real.exp 1
      · rw [hne, Real.log_exp, div_self he.ne']
      · exact (log_lt_div_e ht hne).le
    have h2 := mul_lt_mul_of_pos_right hL ht
    have h3 : 1 / Real.exp 1 * t = t / Real.exp 1 := by ring
    linarith

/-- Theorem C, for `b > e^(1/e)`: the limit is the larger operand. -/
theorem real_limit_large (h : Real.exp (1 / Real.exp 1) < b) (hb : 0 < b) (hb1 : 1 < b)
    {x y : ℝ} {z : Nat → ℝ} (hz : ∀ k : Nat, RealM hb hb1.ne' (-(k : Int)) x y (z k)) :
    Filter.Tendsto z Filter.atTop (nhds (max x y)) :=
  limit_eq_max hb hb1 hz fun q _ => (lt_rpow_of_large h q).ne'

theorem strictConvexOn_rpow_base (hb1 : 1 < b) :
    StrictConvexOn ℝ Set.univ fun t : ℝ => b ^ t := by
  have hb : 0 < b := by linarith
  have hL : 0 < Real.log b := Real.log_pos hb1
  have d : ∀ c t : ℝ, HasDerivAt (fun t : ℝ => c * Real.exp (Real.log b * t))
      (c * Real.log b * Real.exp (Real.log b * t)) t := by
    intro c t
    have h := (((hasDerivAt_id t).const_mul (Real.log b)).exp).const_mul c
    refine h.congr_deriv ?_
    show c * (Real.exp (Real.log b * t) * (Real.log b * 1)) = _
    ring
  have e0 : (fun t : ℝ => b ^ t) = fun t => 1 * Real.exp (Real.log b * t) := by
    funext t; rw [one_mul, Real.rpow_def_of_pos hb]
  have e1 : ∀ c : ℝ, deriv (fun t : ℝ => c * Real.exp (Real.log b * t)) =
      fun t => c * Real.log b * Real.exp (Real.log b * t) := fun c => funext fun t => (d c t).deriv
  rw [e0]
  refine strictConvexOn_of_deriv2_pos' convex_univ
    (fun t _ => (d 1 t).continuousAt.continuousWithinAt) fun t _ => ?_
  show 0 < deriv (deriv _) t
  rw [e1, e1]
  positivity

/-- Between two points with `b^t ≤ t`, `b^s < s`. -/
theorem rpow_lt_between (hb1 : 1 < b) {p q s : ℝ} (hp : b ^ p ≤ p) (hq : b ^ q ≤ q)
    (h1 : p < s) (h2 : s < q) : b ^ s < s := by
  have hs : s ∈ openSegment ℝ p q := by
    rw [openSegment_eq_Ioo (h1.trans h2)]; exact ⟨h1, h2⟩
  obtain ⟨c, d, hc, hd, hcd, e⟩ := hs
  have h := (strictConvexOn_rpow_base hb1).2 (Set.mem_univ p) (Set.mem_univ q)
    (h1.trans h2).ne hc hd hcd
  rw [e] at h
  have h3 : c • b ^ p + d • b ^ q ≤ c • p + d • q := by
    rw [smul_eq_mul, smul_eq_mul, smul_eq_mul, smul_eq_mul]
    exact add_le_add (mul_le_mul_of_nonneg_left hp hc.le) (mul_le_mul_of_nonneg_left hq hd.le)
  rw [e] at h3
  exact lt_of_lt_of_le h h3

theorem rpow_e_le (hb1 : 1 < b) (h : b ≤ Real.exp (1 / Real.exp 1)) :
    b ^ Real.exp 1 ≤ Real.exp 1 := by
  have hb : 0 < b := by linarith
  have he := Real.exp_pos 1
  have hL : Real.log b ≤ 1 / Real.exp 1 := (Real.log_le_iff_le_exp hb).2 h
  rw [Real.rpow_def_of_pos hb]
  refine Real.exp_le_exp.2 ?_
  have := mul_le_mul_of_nonneg_right hL he.le
  rwa [one_div, inv_mul_cancel₀ he.ne'] at this

/-- If `b^e = e`, then `e` is the only fixed point, and `b^s > s` elsewhere. -/
theorem lt_rpow_of_critical (hb1 : 1 < b) (h : b ^ Real.exp 1 = Real.exp 1) {s : ℝ}
    (hs : s ≠ Real.exp 1) : s < b ^ s := by
  have hb : 0 < b := by linarith
  have he := Real.exp_pos 1
  rcases le_or_gt s 0 with h0 | h0
  · exact h0.trans_lt (Real.rpow_pos_of_pos hb s)
  · have hL : Real.log b * Real.exp 1 = 1 := by
      have := congrArg Real.log h
      rw [Real.log_rpow hb, Real.log_exp] at this; linarith
    have hL' : Real.log b = 1 / Real.exp 1 := by rw [eq_div_iff he.ne']; exact hL
    rw [Real.rpow_def_of_pos hb, ← Real.log_lt_iff_lt_exp h0, hL']
    have := log_lt_div_e h0 hs
    have e : 1 / Real.exp 1 * s = s / Real.exp 1 := by ring
    linarith

/-- For `1 < b ≤ e^(1/e)` there is a largest fixed point of `b^t`. -/
theorem exists_largest_fixed (hb1 : 1 < b) (h : b ≤ Real.exp (1 / Real.exp 1)) :
    ∃ β : ℝ, b ^ β = β ∧ ∀ q, b ^ q = q → q ≤ β := by
  have he := rpow_e_le hb1 h
  rcases he.lt_or_eq with h' | h'
  · obtain ⟨β, h1, h2⟩ := exists_fixed_above hb1 he
    have h3 : Real.exp 1 < β := by
      rcases h1.lt_or_eq with h3 | h3
      · exact h3
      · rw [← h3] at h2; exact absurd h2 h'.ne
    refine ⟨β, h2, fun q hq => ?_⟩
    by_contra hc
    push Not at hc
    have := rpow_lt_between hb1 he hq.le h3 hc
    rw [h2] at this; exact absurd this (lt_irrefl _)
  · refine ⟨Real.exp 1, h', fun q hq => ?_⟩
    by_contra hc
    push Not at hc
    have := lt_rpow_of_critical hb1 h' hc.ne'
    rw [hq] at this; exact absurd this (lt_irrefl _)

/-- The smallest fixed point `α`, with the sign of `b^s - s` below it and up to `β`. -/
theorem exists_smallest_fixed (hb1 : 1 < b) (h : b ≤ Real.exp (1 / Real.exp 1)) {β : ℝ}
    (hβ : b ^ β = β) (hmax : ∀ q, b ^ q = q → q ≤ β) :
    ∃ α : ℝ, 0 < α ∧ α ≤ β ∧ b ^ α = α ∧ (∀ s, s < α → s < b ^ s) ∧
      ∀ s, α < s → s < β → b ^ s < s := by
  have hb : 0 < b := by linarith
  have he := rpow_e_le hb1 h
  rcases he.lt_or_eq with h' | h'
  · have hc : Continuous fun t : ℝ => b ^ t - t :=
      (Real.continuous_const_rpow hb.ne').sub continuous_id
    obtain ⟨α, hα, e⟩ := intermediate_value_Icc' (Real.exp_pos 1).le hc.continuousOn
      (show (0 : ℝ) ∈ Set.Icc (b ^ Real.exp 1 - Real.exp 1) (b ^ (0 : ℝ) - 0) from
        ⟨by linarith, by rw [Real.rpow_zero]; norm_num⟩)
    have e' : b ^ α = α := by
      have : b ^ α - α = 0 := e
      linarith
    have h3 : α < Real.exp 1 := by
      rcases hα.2.lt_or_eq with h3 | h3
      · exact h3
      · rw [h3] at e'; exact absurd e' h'.ne
    refine ⟨α, by rw [← e']; exact Real.rpow_pos_of_pos hb α, hmax α e', e', ?_, ?_⟩
    · intro s hs
      by_contra hc'
      push Not at hc'
      have := rpow_lt_between hb1 hc' he hs h3
      rw [e'] at this; exact absurd this (lt_irrefl _)
    · intro s h1 h2
      exact rpow_lt_between hb1 e'.le hβ.le h1 h2
  · have e : β = Real.exp 1 := by
      by_contra hne
      have := lt_rpow_of_critical hb1 h' hne
      rw [hβ] at this; exact absurd this (lt_irrefl _)
    refine ⟨Real.exp 1, Real.exp_pos 1, e.ge, h', fun s hs => lt_rpow_of_critical hb1 h' hs.ne, ?_⟩
    intro s h1 h2
    rw [e] at h2; exact absurd (h1.trans h2) (lt_irrefl _)

/-- Theorem C, for `1 < b ≤ e^(1/e)`: the limit is the maximum of the two operands
and the largest fixed point `β`. -/
theorem real_limit_small (h : b ≤ Real.exp (1 / Real.exp 1)) (hb : 0 < b) (hb1 : 1 < b)
    {β : ℝ} (hβ : b ^ β = β) (hmax : ∀ q, b ^ q = q → q ≤ β)
    {x y : ℝ} {z : Nat → ℝ} (hz : ∀ k : Nat, RealM hb hb1.ne' (-(k : Int)) x y (z k)) :
    Filter.Tendsto z Filter.atTop (nhds (max (max x y) β)) := by
  rcases lt_or_ge β (max x y) with hm | hm
  · rw [max_eq_left hm.le]
    exact limit_eq_max hb hb1 hz fun q hq e => absurd (hmax q e) (by linarith)
  rw [max_eq_right hm]
  obtain ⟨α, hα0, hαβ, hα, below, between⟩ := exists_smallest_fixed hb1 h hβ hmax
  have fixα : ∀ k, iter (fun t : ℝ => b ^ t) k α = α := iter_fixed hα
  have fixβ : ∀ k, iter (fun t : ℝ => b ^ t) k β = β := iter_fixed hβ
  -- every sequence of iterates is eventually above `α - α/4`
  have lower : ∀ s : ℝ, ∃ N : Nat, ∀ k, N ≤ k →
      α - α / 4 < iter (fun t : ℝ => b ^ t) k s := by
    intro s
    rcases le_or_gt α s with hs | hs
    · refine ⟨0, fun k _ => ?_⟩
      have := (iter_strictMono hb1 k).monotone hs
      rw [fixα] at this; linarith
    · have mono := iter_mono_of_le hb1 (below s hs).le
      have bd : ∀ k, iter (fun t : ℝ => b ^ t) k s ≤ α := by
        intro k
        have := (iter_strictMono hb1 k).monotone hs.le
        rwa [fixα] at this
      have t := tendsto_atTop_ciSup mono ⟨α, by rintro _ ⟨k, rfl⟩; exact bd k⟩
      generalize (⨆ k, iter (fun t : ℝ => b ^ t) k s) = q at t
      have hq := iter_tendsto_fixed hb t
      have q2 : q ≤ α := le_of_tendsto' t bd
      have q3 : q = α := by
        rcases q2.lt_or_eq with h' | h'
        · have := below q h'
          rw [hq] at this; exact absurd this (lt_irrefl _)
        · exact h'
      rw [q3] at t
      exact Filter.eventually_atTop.1 (t.eventually (lt_mem_nhds (by linarith)))
  -- below `β` it is eventually below `α + α/4`
  have upper : ∀ s : ℝ, s < β → ∃ N : Nat, ∀ k, N ≤ k →
      iter (fun t : ℝ => b ^ t) k s < α + α / 4 := by
    intro s hsβ
    rcases le_or_gt s α with hs | hs
    · refine ⟨0, fun k _ => ?_⟩
      have := (iter_strictMono hb1 k).monotone hs
      rw [fixα] at this; linarith
    · have anti := iter_anti_of_le hb1 (between s hs hsβ).le
      have bd : ∀ k, α ≤ iter (fun t : ℝ => b ^ t) k s := by
        intro k
        have := (iter_strictMono hb1 k).monotone hs.le
        rwa [fixα] at this
      have t := tendsto_atTop_ciInf anti ⟨α, by rintro _ ⟨k, rfl⟩; exact bd k⟩
      generalize (⨅ k, iter (fun t : ℝ => b ^ t) k s) = q at t
      have hq := iter_tendsto_fixed hb t
      have q1 : q ≤ s := anti.le_of_tendsto t 0
      have q2 : α ≤ q := ge_of_tendsto' t bd
      have q3 : q = α := by
        rcases q2.lt_or_eq with h' | h'
        · have := between q h' (q1.trans_lt hsβ)
          rw [hq] at this; exact absurd this (lt_irrefl _)
        · exact h'.symm
      rw [q3] at t
      exact Filter.eventually_atTop.1 (t.eventually (gt_mem_nhds (by linarith)))
  rw [Metric.tendsto_atTop]
  intro e he
  obtain ⟨N1, h1⟩ := lower x
  obtain ⟨N2, h2⟩ := lower y
  obtain ⟨N3, h3⟩ := upper (β - e / 2) (by linarith)
  have top := iter_tendsto_top hb1 (m := β + e / 2) fun q hq e' =>
    absurd (hmax q e') (by linarith)
  obtain ⟨N4, h4⟩ := Filter.eventually_atTop.1 (top.eventually_ge_atTop (2 * β))
  refine ⟨N1 + N2 + N3 + N4, fun k hk => ?_⟩
  have hs := (real_neg_iff hb hb1.ne' k x y (z k)).1 (hz k)
  have a1 : β - e / 2 < z k := by
    refine (iter_strictMono hb1 k).lt_iff_lt.1 ?_
    rw [hs]
    have c1 := h1 k (by omega)
    have c2 := h2 k (by omega)
    have c3 := h3 k (by omega)
    linarith
  have a2 : z k ≤ β + e / 2 := by
    refine (iter_strictMono hb1 k).le_iff_le.1 ?_
    rw [hs]
    have c1 := (iter_strictMono hb1 k).monotone ((le_max_left x y).trans hm)
    have c2 := (iter_strictMono hb1 k).monotone ((le_max_right x y).trans hm)
    rw [fixβ] at c1 c2
    have c3 := h4 k (by omega)
    linarith
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith

end LowLimit

/-! ### Theorem A: change of base -/

section ChangeOfBase
open Filter Topology

variable {b k : ℝ}

theorem iter_inj_real (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) {s t : ℝ}
    (h : iter (fun t : ℝ => b ^ t) n s = iter (fun t : ℝ => b ^ t) n t) : s = t :=
  iter_injective (fun t : ℝ => b ^ t) (base_rpow_inj hb h1) n h

/-- The iterated exponential has a derivative, with the sign of `(ln b)^n`. -/
theorem iter_hasDerivAt (hb : 0 < b) (n : Nat) (t : ℝ) :
    ∃ P : ℝ, 0 < P ∧
      HasDerivAt (iter (fun t : ℝ => b ^ t) n) (Real.log b ^ n * P) t := by
  induction n with
  | zero => exact ⟨1, one_pos, by rw [pow_zero, one_mul]; exact hasDerivAt_id t⟩
  | succ n ih =>
    obtain ⟨P, hP, hd⟩ := ih
    refine ⟨P * b ^ iter (fun t : ℝ => b ^ t) n t, mul_pos hP (Real.rpow_pos_of_pos hb _), ?_⟩
    have h := (hd.const_mul (Real.log b)).exp
    have e : iter (fun t : ℝ => b ^ t) (n+1) =
        fun t => Real.exp (Real.log b * iter (fun t : ℝ => b ^ t) n t) := by
      funext t; exact Real.rpow_def_of_pos hb _
    rw [e]
    refine h.congr_deriv ?_
    rw [Real.rpow_def_of_pos hb]; ring

theorem iter_continuous (hb : 0 < b) (n : Nat) : Continuous (iter (fun t : ℝ => b ^ t) n) :=
  continuous_iff_continuousAt.2 fun t => by
    obtain ⟨P, _, h⟩ := iter_hasDerivAt hb n t
    exact h.continuousAt

theorem iter_analytic (hb : 0 < b) (n : Nat) :
    AnalyticOnNhd ℝ (iter (fun t : ℝ => b ^ t) n) Set.univ := by
  induction n with
  | zero => exact fun t _ => analyticAt_id
  | succ n ih =>
    intro t ht
    have e : iter (fun t : ℝ => b ^ t) (n+1) =
        fun t => Real.exp (Real.log b * iter (fun t : ℝ => b ^ t) n t) := by
      funext t; exact Real.rpow_def_of_pos hb _
    rw [e]
    exact (analyticAt_const.mul (ih t ht)).rexp'

/-- Near `P(b,n)(u)`, the iterated logarithm inverts the iterated exponential and
has a derivative. -/
theorem iterlog_spec (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) : ∀ u : ℝ,
    iter (Real.logb b) n (iter (fun t : ℝ => b ^ t) n u) = u ∧
    DifferentiableAt ℝ (iter (Real.logb b) n) (iter (fun t : ℝ => b ^ t) n u) ∧
    ∀ᶠ s in 𝓝 (iter (fun t : ℝ => b ^ t) n u),
      iter (fun t : ℝ => b ^ t) n (iter (Real.logb b) n s) = s := by
  induction n with
  | zero => exact fun u => ⟨rfl, differentiableAt_id, Eventually.of_forall fun s => rfl⟩
  | succ n ih =>
    intro u
    have e : iter (fun t : ℝ => b ^ t) (n+1) u = iter (fun t : ℝ => b ^ t) n (b ^ u) :=
      iter_add _ n 1 u
    obtain ⟨i1, i2, i3⟩ := ih (b ^ u)
    have p : 0 < b ^ u := Real.rpow_pos_of_pos hb u
    rw [e]
    refine ⟨?_, ?_, ?_⟩
    · show Real.logb b (iter (Real.logb b) n _) = u
      rw [i1, Real.logb_rpow hb h1]
    · have h : DifferentiableAt ℝ (fun s => Real.log (iter (Real.logb b) n s) / Real.log b)
          (iter (fun t : ℝ => b ^ t) n (b ^ u)) :=
        (i2.log (by rw [i1]; exact p.ne')).div_const _
      exact h
    · have hpos : ∀ᶠ s in 𝓝 (iter (fun t : ℝ => b ^ t) n (b ^ u)),
          0 < iter (Real.logb b) n s :=
        i2.continuousAt.eventually (by rw [i1]; exact lt_mem_nhds p)
      filter_upwards [i3, hpos] with s h2 h3
      rw [iter_add]
      show iter (fun t : ℝ => b ^ t) n (b ^ Real.logb b (iter (Real.logb b) n s)) = s
      rw [Real.rpow_logb hb h1 h3, h2]

/-- If the sum `T(X) + T(Y)` depends only on `X + Y` in a square, `T` is affine there. -/
theorem affine_of_sum {T : ℝ → ℝ} {X₀ Y₀ δ : ℝ} (hδ : 0 < δ)
    (dX : ∀ X, |X - X₀| < δ → DifferentiableAt ℝ T X)
    (dY : DifferentiableAt ℝ T Y₀)
    (hs : ∀ X Y X' Y', |X - X₀| < δ → |Y - Y₀| < δ → |X' - X₀| < δ → |Y' - Y₀| < δ →
      X + Y = X' + Y' → T X + T Y = T X' + T Y') :
    ∃ c d : ℝ, ∀ X, |X - X₀| < δ → T X = c * X + d := by
  have hder : ∀ X, |X - X₀| < δ → deriv T X = deriv T Y₀ := by
    intro X hX
    have g1 : HasDerivAt (fun s : ℝ => T (X + s) + T (Y₀ - s)) (deriv T X - deriv T Y₀) 0 := by
      have a1 : HasDerivAt T (deriv T X) (X + 0) := by rw [add_zero]; exact (dX X hX).hasDerivAt
      have a2 : HasDerivAt T (deriv T Y₀) (Y₀ - 0) := by rw [sub_zero]; exact dY.hasDerivAt
      have b1 := a1.comp (0 : ℝ) ((hasDerivAt_id (0 : ℝ)).const_add X)
      have b2 := a2.comp (0 : ℝ) ((hasDerivAt_id (0 : ℝ)).const_sub Y₀)
      refine (b1.add b2).congr_deriv ?_
      ring
    have g2 : HasDerivAt (fun s : ℝ => T (X + s) + T (Y₀ - s)) 0 0 := by
      refine (hasDerivAt_const (0 : ℝ) (T X + T Y₀)).congr_of_eventuallyEq ?_
      have hpos : 0 < δ - |X - X₀| := by linarith
      filter_upwards [Metric.ball_mem_nhds (0 : ℝ) hpos] with s hs'
      rw [Metric.mem_ball, Real.dist_eq, sub_zero] at hs'
      have t1 : |X + s - X₀| ≤ |X - X₀| + |s| := by
        have := abs_add_le (X - X₀) s
        rwa [show X - X₀ + s = X + s - X₀ by ring] at this
      refine hs _ _ _ _ (by linarith) ?_ hX (by rw [sub_self, abs_zero]; exact hδ) (by ring)
      rw [show Y₀ - s - Y₀ = -s by ring, abs_neg]
      have := abs_nonneg (X - X₀)
      linarith
    have := g1.unique g2
    linarith
  refine ⟨deriv T Y₀, T X₀ - deriv T Y₀ * X₀, fun X hX => ?_⟩
  have ho : IsOpen (Metric.ball X₀ δ) := Metric.isOpen_ball
  have hd : ∀ s ∈ Metric.ball X₀ δ,
      HasDerivAt (fun s => T s - deriv T Y₀ * s) 0 s := by
    intro s hs'
    rw [Metric.mem_ball, Real.dist_eq] at hs'
    have := (dX s hs').hasDerivAt.sub ((hasDerivAt_id s).const_mul (deriv T Y₀))
    refine this.congr_deriv ?_
    rw [hder s hs']; ring
  have h := ho.is_const_of_deriv_eq_zero (convex_ball X₀ δ).isPreconnected
    (f := fun s => T s - deriv T Y₀ * s)
    (fun s hs' => (hd s hs').differentiableAt.differentiableWithinAt)
    (fun s hs' => (hd s hs').deriv)
    (show X ∈ Metric.ball X₀ δ by rw [Metric.mem_ball, Real.dist_eq]; exact hX)
    (Metric.mem_ball_self hδ)
  have h' : T X - deriv T Y₀ * X = T X₀ - deriv T Y₀ * X₀ := h
  linarith

/-- A conversion from base `b` to base `k` at level `n`, on a set `S` of pairs
admissible for both bases. -/
def IsConversion (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (hk1 : k ≠ 1) (n : Int)
    (S : Set (ℝ × ℝ)) (C : ℝ → ℝ) : Prop :=
  ∀ p ∈ S, ∃ A, RealM hb h1 n p.1 p.2 A ∧ RealM hk hk1 n p.1 p.2 (C A)

theorem exists_square {S : Set (ℝ × ℝ)} (hS : IsOpen S) {x y : ℝ} (h : (x, y) ∈ S) :
    ∃ δ > 0, ∀ x' y', |x' - x| < δ → |y' - y| < δ → (x', y') ∈ S := by
  obtain ⟨δ, hδ, hsub⟩ := Metric.isOpen_iff.1 hS _ h
  refine ⟨δ, hδ, fun x' y' h1 h2 => hsub ?_⟩
  rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq]
  exact ⟨h1, h2⟩

/-- At a level `n ≥ 0`, a conversion forces `P(k,n)(c t + d) = P(b,n)(t)` for all `t`. -/
theorem conversion_nonneg (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (hk1 : k ≠ 1) (n : Nat)
    {S : Set (ℝ × ℝ)} (hS : IsOpen S) (hne : S.Nonempty) {C : ℝ → ℝ}
    (hC : IsConversion hb h1 hk hk1 (n : Int) S C) :
    ∃ c d : ℝ, ∀ t : ℝ, iter (fun t : ℝ => k ^ t) n (c * t + d) =
      iter (fun t : ℝ => b ^ t) n t := by
  -- the data at a pair of `S`, in coordinates
  have data : ∀ X Y, (iter (fun t : ℝ => b ^ t) n X, iter (fun t : ℝ => b ^ t) n Y) ∈ S →
      ∃ u v, iter (fun t : ℝ => k ^ t) n u = iter (fun t : ℝ => b ^ t) n X ∧
        iter (fun t : ℝ => k ^ t) n v = iter (fun t : ℝ => b ^ t) n Y ∧
        C (iter (fun t : ℝ => b ^ t) n (X + Y)) = iter (fun t : ℝ => k ^ t) n (u + v) := by
    intro X Y h
    obtain ⟨A, ⟨X', Y', hX, hY, hA⟩, ⟨u, v, hu, hv, hB⟩⟩ := hC _ h
    rw [ExpLog.LInt_nat] at hX hY hA hu hv hB
    have eX : X' = X := iter_inj_real hb h1 n hX
    have eY : Y' = Y := iter_inj_real hb h1 n hY
    rw [eX, eY] at hA
    have hA' : iter (fun t : ℝ => b ^ t) n (X + Y) = A := hA
    exact ⟨u, v, hu, hv, by rw [hA']; exact hB.symm⟩
  obtain ⟨⟨x, y⟩, hp⟩ := hne
  obtain ⟨A, ⟨X₀, Y₀, hX₀, hY₀, _⟩, _⟩ := hC _ hp
  rw [ExpLog.LInt_nat] at hX₀ hY₀
  have hX₀' : iter (fun t : ℝ => b ^ t) n X₀ = x := hX₀
  have hY₀' : iter (fun t : ℝ => b ^ t) n Y₀ = y := hY₀
  have hc := iter_continuous hb n
  have hS' : IsOpen {p : ℝ × ℝ |
      (iter (fun t : ℝ => b ^ t) n p.1, iter (fun t : ℝ => b ^ t) n p.2) ∈ S} :=
    hS.preimage ((hc.comp continuous_fst).prodMk (hc.comp continuous_snd))
  obtain ⟨δ, hδ, hsq⟩ := exists_square hS' (x := X₀) (y := Y₀)
    (show (iter (fun t : ℝ => b ^ t) n X₀, iter (fun t : ℝ => b ^ t) n Y₀) ∈ S by
      rw [hX₀', hY₀']; exact hp)
  -- the transition function
  have hT : ∀ X u, iter (fun t : ℝ => k ^ t) n u = iter (fun t : ℝ => b ^ t) n X →
      iter (Real.logb k) n (iter (fun t : ℝ => b ^ t) n X) = u ∧
      DifferentiableAt ℝ (fun X => iter (Real.logb k) n (iter (fun t : ℝ => b ^ t) n X)) X := by
    intro X u hu
    obtain ⟨i1, i2, _⟩ := iterlog_spec hk hk1 n u
    rw [hu] at i1 i2
    obtain ⟨P, _, hd⟩ := iter_hasDerivAt hb n X
    exact ⟨i1, i2.comp X hd.differentiableAt⟩
  have z : |Y₀ - Y₀| < δ := by rw [sub_self, abs_zero]; exact hδ
  have z' : |X₀ - X₀| < δ := by rw [sub_self, abs_zero]; exact hδ
  obtain ⟨c, d, hcd⟩ := affine_of_sum
    (T := fun X => iter (Real.logb k) n (iter (fun t : ℝ => b ^ t) n X)) hδ
    (fun X hX => by
      obtain ⟨u, v, hu, _, _⟩ := data X Y₀ (hsq _ _ hX z)
      exact (hT X u hu).2)
    (by
      obtain ⟨u, v, _, hv, _⟩ := data X₀ Y₀ (hsq _ _ z' z)
      exact (hT Y₀ v hv).2)
    (fun X Y X' Y' a1 a2 a3 a4 e => by
      obtain ⟨u, v, hu, hv, hB⟩ := data X Y (hsq _ _ a1 a2)
      obtain ⟨u', v', hu', hv', hB'⟩ := data X' Y' (hsq _ _ a3 a4)
      show iter (Real.logb k) n _ + iter (Real.logb k) n _ =
        iter (Real.logb k) n _ + iter (Real.logb k) n _
      rw [(hT X u hu).1, (hT Y v hv).1, (hT X' u' hu').1, (hT Y' v' hv').1]
      rw [e, hB'] at hB
      exact (iter_inj_real hk hk1 n hB).symm)
  refine ⟨c, d, fun t => ?_⟩
  have an : AnalyticOnNhd ℝ (fun t : ℝ => iter (fun t : ℝ => k ^ t) n (c * t + d)) Set.univ := by
    intro t _
    exact AnalyticAt.comp' (f := fun t : ℝ => c * t + d) (iter_analytic hk n _ (Set.mem_univ _))
      ((analyticAt_const.mul analyticAt_id).add analyticAt_const)
  refine congrFun (an.eq_of_eventuallyEq (iter_analytic hb n) (z₀ := X₀) ?_) t
  filter_upwards [Metric.ball_mem_nhds X₀ hδ] with X hX
  rw [Metric.mem_ball, Real.dist_eq] at hX
  obtain ⟨u, v, hu, _, _⟩ := data X Y₀ (hsq _ _ hX z)
  have h2 := hcd X hX
  have h3 := (hT X u hu).1
  have h4 : c * X + d = u := h2.symm.trans h3
  show iter (fun t : ℝ => k ^ t) n (c * X + d) = _
  rw [h4, hu]

/-- At level `-m`, a conversion forces `P(k,m)(x) = c P(b,m)(x) + d` for all `x`. -/
theorem conversion_neg (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (hk1 : k ≠ 1) (m : Nat)
    {S : Set (ℝ × ℝ)} (hS : IsOpen S) (hne : S.Nonempty) {C : ℝ → ℝ}
    (hC : IsConversion hb h1 hk hk1 (-(m : Int)) S C) :
    ∃ c d : ℝ, ∀ x : ℝ, iter (fun t : ℝ => k ^ t) m x =
      c * iter (fun t : ℝ => b ^ t) m x + d := by
  have data : ∀ x y, (x, y) ∈ S → ∃ A,
      iter (fun t : ℝ => b ^ t) m A =
        iter (fun t : ℝ => b ^ t) m x + iter (fun t : ℝ => b ^ t) m y ∧
      iter (fun t : ℝ => k ^ t) m (C A) =
        iter (fun t : ℝ => k ^ t) m x + iter (fun t : ℝ => k ^ t) m y := by
    intro x y h
    obtain ⟨A, hA, hB⟩ := hC _ h
    exact ⟨A, (real_neg_iff hb h1 m x y A).1 hA, (real_neg_iff hk hk1 m x y _).1 hB⟩
  obtain ⟨⟨x₀, y₀⟩, hp⟩ := hne
  obtain ⟨ε, hε, hsq⟩ := exists_square hS hp
  -- near `P(b,m)(x₀)` the iterated logarithm is an inverse and stays near `x₀`
  have near : ∀ x₁ : ℝ, ∃ δ > 0, ∀ X, |X - iter (fun t : ℝ => b ^ t) m x₁| < δ →
      iter (fun t : ℝ => b ^ t) m (iter (Real.logb b) m X) = X ∧
      |iter (Real.logb b) m X - x₁| < ε := by
    intro x₁
    obtain ⟨i1, i2, i3⟩ := iterlog_spec hb h1 m x₁
    have i4 : ∀ᶠ X in 𝓝 (iter (fun t : ℝ => b ^ t) m x₁), |iter (Real.logb b) m X - x₁| < ε := by
      have := i2.continuousAt.eventually
        (show Metric.ball x₁ ε ∈ 𝓝 (iter (Real.logb b) m (iter (fun t : ℝ => b ^ t) m x₁)) by
          rw [i1]; exact Metric.ball_mem_nhds x₁ hε)
      filter_upwards [this] with X hX
      have hX' : dist (iter (Real.logb b) m X) x₁ < ε := hX
      rwa [Real.dist_eq] at hX'
    obtain ⟨δ, hδ, h⟩ := Metric.eventually_nhds_iff.1 (i3.and i4)
    exact ⟨δ, hδ, fun X hX => h (by rw [Real.dist_eq]; exact hX)⟩
  obtain ⟨δ₁, hδ₁, n1⟩ := near x₀
  obtain ⟨δ₂, hδ₂, n2⟩ := near y₀
  have hδ : 0 < min δ₁ δ₂ := lt_min hδ₁ hδ₂
  have dT : ∀ X, iter (fun t : ℝ => b ^ t) m (iter (Real.logb b) m X) = X →
      DifferentiableAt ℝ (fun X => iter (fun t : ℝ => k ^ t) m (iter (Real.logb b) m X)) X := by
    intro X hX
    obtain ⟨_, i2, _⟩ := iterlog_spec hb h1 m (iter (Real.logb b) m X)
    rw [hX] at i2
    obtain ⟨P, _, hd⟩ := iter_hasDerivAt hk m (iter (Real.logb b) m X)
    exact hd.differentiableAt.comp X i2
  obtain ⟨c, d, hcd⟩ := affine_of_sum
    (T := fun X => iter (fun t : ℝ => k ^ t) m (iter (Real.logb b) m X))
    (X₀ := iter (fun t : ℝ => b ^ t) m x₀) (Y₀ := iter (fun t : ℝ => b ^ t) m y₀) hδ
    (fun X hX => dT X (n1 X (hX.trans_le (min_le_left _ _))).1)
    (dT _ (n2 _ (by rw [sub_self, abs_zero]; exact hδ₂)).1)
    (fun X Y X' Y' a1 a2 a3 a4 e => by
      obtain ⟨p1, q1⟩ := n1 X (a1.trans_le (min_le_left _ _))
      obtain ⟨p2, q2⟩ := n2 Y (a2.trans_le (min_le_right _ _))
      obtain ⟨p3, q3⟩ := n1 X' (a3.trans_le (min_le_left _ _))
      obtain ⟨p4, q4⟩ := n2 Y' (a4.trans_le (min_le_right _ _))
      obtain ⟨A, hA, hB⟩ := data _ _ (hsq _ _ q1 q2)
      obtain ⟨A', hA', hB'⟩ := data _ _ (hsq _ _ q3 q4)
      rw [p1, p2] at hA
      rw [p3, p4] at hA'
      have eA : A = A' := iter_inj_real hb h1 m (by rw [hA, hA', e])
      show iter (fun t : ℝ => k ^ t) m _ + iter (fun t : ℝ => k ^ t) m _ =
        iter (fun t : ℝ => k ^ t) m _ + iter (fun t : ℝ => k ^ t) m _
      rw [← hB, ← hB', eA])
  refine ⟨c, d, fun x => ?_⟩
  have an : AnalyticOnNhd ℝ (fun x : ℝ => c * iter (fun t : ℝ => b ^ t) m x + d) Set.univ :=
    fun t _ => (analyticAt_const.mul (iter_analytic hb m t (Set.mem_univ _))).add analyticAt_const
  refine congrFun ((iter_analytic hk m).eq_of_eventuallyEq an (z₀ := x₀) ?_) x
  have ev := (iter_continuous hb m).continuousAt.eventually
    (Metric.ball_mem_nhds (iter (fun t : ℝ => b ^ t) m x₀) hδ)
  filter_upwards [ev] with s hs
  have hs' : dist (iter (fun t : ℝ => b ^ t) m s) (iter (fun t : ℝ => b ^ t) m x₀) <
    min δ₁ δ₂ := hs
  rw [Real.dist_eq] at hs'
  have h2 := hcd _ hs'
  have h3 := (iterlog_spec hb h1 m s).1
  have h4 : iter (fun t : ℝ => k ^ t) m (iter (Real.logb b) m (iter (fun t : ℝ => b ^ t) m s)) =
    c * iter (fun t : ℝ => b ^ t) m s + d := h2
  rwa [h3] at h4

/-! Limits of the iterated exponentials. -/

theorem rpow_base_eq (hb : 0 < b) :
    (fun t : ℝ => b ^ t) = fun t => Real.exp (Real.log b * t) :=
  funext fun t => Real.rpow_def_of_pos hb t

theorem rpow_tendsto_zero_bot (hb1 : 1 < b) :
    Tendsto (fun t : ℝ => b ^ t) atBot (𝓝 0) := by
  rw [rpow_base_eq (by linarith)]
  exact Real.tendsto_exp_atBot.comp (tendsto_id.const_mul_atBot (Real.log_pos hb1))

theorem rpow_tendsto_top (hb1 : 1 < b) : Tendsto (fun t : ℝ => b ^ t) atTop atTop := by
  rw [rpow_base_eq (by linarith)]
  exact Real.tendsto_exp_atTop.comp (tendsto_id.const_mul_atTop (Real.log_pos hb1))

theorem rpow_tendsto_zero_top (hb : 0 < b) (hb1 : b < 1) :
    Tendsto (fun t : ℝ => b ^ t) atTop (𝓝 0) := by
  rw [rpow_base_eq hb]
  exact Real.tendsto_exp_atBot.comp (tendsto_id.const_mul_atTop_of_neg (Real.log_neg hb hb1))

theorem rpow_tendsto_top_bot (hb : 0 < b) (hb1 : b < 1) :
    Tendsto (fun t : ℝ => b ^ t) atBot atTop := by
  rw [rpow_base_eq hb]
  exact Real.tendsto_exp_atTop.comp (tendsto_id.const_mul_atBot_of_neg (Real.log_neg hb hb1))

/-- Where `b^t → 0`, `P(b,n+1)(t) → P(b,n)(0)`. -/
theorem iter_tendsto_of_zero (hb : 0 < b) (n : Nat) {F : Filter ℝ}
    (h : Tendsto (fun t : ℝ => b ^ t) F (𝓝 0)) :
    Tendsto (iter (fun t : ℝ => b ^ t) (n+1)) F (𝓝 (iter (fun t : ℝ => b ^ t) n 0)) := by
  have e : iter (fun t : ℝ => b ^ t) (n+1) = fun t => iter (fun t : ℝ => b ^ t) n (b ^ t) :=
    funext fun t => iter_add _ n 1 t
  rw [e]
  exact ((iter_continuous hb n).tendsto 0).comp h

theorem iter_atTop (hb1 : 1 < b) (n : Nat) :
    Tendsto (iter (fun t : ℝ => b ^ t) n) atTop atTop := by
  induction n with
  | zero => exact tendsto_id
  | succ n ih => exact (rpow_tendsto_top hb1).comp ih

/-- For `1 < b < k`, `P(b,n+2)(0) < P(k,n+2)(0)`. -/
theorem iter_zero_lt (hb1 : 1 < b) (hbk : b < k) (n : Nat) :
    iter (fun t : ℝ => b ^ t) (n+2) 0 < iter (fun t : ℝ => k ^ t) (n+2) 0 := by
  have hb : 0 < b := by linarith
  have hk1 : 1 < k := hb1.trans hbk
  induction n with
  | zero =>
    show b ^ (b ^ (0 : ℝ)) < k ^ (k ^ (0 : ℝ))
    rw [Real.rpow_zero, Real.rpow_zero, Real.rpow_one, Real.rpow_one]; exact hbk
  | succ n ih =>
    show b ^ iter (fun t : ℝ => b ^ t) (n+2) 0 < k ^ iter (fun t : ℝ => k ^ t) (n+2) 0
    have p : 0 < iter (fun t : ℝ => b ^ t) (n+2) 0 := Real.rpow_pos_of_pos hb _
    exact (Real.rpow_lt_rpow hb.le hbk p).trans (Real.rpow_lt_rpow_of_exponent_lt hk1 ih)

theorem iter_zero_ne (hb1 : 1 < b) (hk1 : 1 < k) (hbk : b ≠ k) (n : Nat) :
    iter (fun t : ℝ => b ^ t) (n+2) 0 ≠ iter (fun t : ℝ => k ^ t) (n+2) 0 := by
  rcases lt_or_gt_of_ne hbk with h | h
  · exact (iter_zero_lt hb1 h n).ne
  · exact (iter_zero_lt hk1 h n).ne'

/-- For `0 < b < 1`, the values of `P(b,n+2)` are below 1. -/
theorem iter_lt_one (hb : 0 < b) (hb1 : b < 1) (n : Nat) (t : ℝ) :
    iter (fun t : ℝ => b ^ t) (n+2) t < 1 :=
  Real.rpow_lt_one hb.le hb1 (Real.rpow_pos_of_pos hb _)

/-- For `n ≥ 3` the identity `P(k,n)(c t + d) = P(b,n)(t)` forces `b = k`. -/
theorem no_affine_high (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (hk1 : k ≠ 1) (hbk : b ≠ k)
    (n : Nat) (c d : ℝ) :
    ¬ ∀ t : ℝ, iter (fun t : ℝ => k ^ t) (n+3) (c * t + d) =
      iter (fun t : ℝ => b ^ t) (n+3) t := by
  intro h
  have hc0 : c ≠ 0 := by
    rintro rfl
    have := iter_inj_real hb h1 (n+3) ((h 0).symm.trans (by
      rw [zero_mul, ← h 1, zero_mul] : _ = iter (fun t : ℝ => b ^ t) (n+3) 1))
    exact zero_ne_one this
  -- the sign of `c`, when the logarithms of the bases have the same sign
  have sign : 0 < Real.log b * Real.log k → 0 < c := by
    intro hs
    obtain ⟨P, hP, d1⟩ := iter_hasDerivAt hb (n+3) 0
    obtain ⟨Q, hQ, d2⟩ := iter_hasDerivAt hk (n+3) (c * 0 + d)
    have d3 : HasDerivAt (fun t : ℝ => c * t + d) c 0 := by
      refine (((hasDerivAt_id (0 : ℝ)).const_mul c).add_const d).congr_deriv ?_
      rw [mul_one]
    have d4 := d2.comp (0 : ℝ) d3
    have e : (iter (fun t : ℝ => k ^ t) (n+3) ∘ fun t : ℝ => c * t + d) =
        iter (fun t : ℝ => b ^ t) (n+3) := funext h
    rw [e] at d4
    have d5 := d4.unique d1
    have s1 : 0 < (Real.log b * Real.log k) ^ (n+3) := pow_pos hs _
    have s2 : 0 < Real.log k ^ (n+3) * Real.log k ^ (n+3) := by
      have : Real.log k ≠ 0 := by rintro h0; rw [h0, mul_zero] at hs; exact lt_irrefl _ hs
      exact mul_self_pos.2 (pow_ne_zero _ this)
    have s3 : Real.log k ^ (n+3) * Real.log k ^ (n+3) * Q * c =
        (Real.log b * Real.log k) ^ (n+3) * P := by
      rw [mul_pow]
      calc _ = Real.log k ^ (n+3) * (Real.log k ^ (n+3) * Q * c) := by ring
        _ = Real.log k ^ (n+3) * (Real.log b ^ (n+3) * P) := by rw [d5]
        _ = _ := by ring
    have s4 : 0 < Real.log k ^ (n+3) * Real.log k ^ (n+3) * Q * c := by
      rw [s3]; exact mul_pos s1 hP
    exact (mul_pos_iff_of_pos_left (mul_pos s2 hQ)).1 s4
  have e : (fun t : ℝ => iter (fun t : ℝ => k ^ t) (n+3) (c * t + d)) =
      iter (fun t : ℝ => b ^ t) (n+3) := funext h
  rcases lt_or_gt_of_ne h1 with b1 | b1 <;> rcases lt_or_gt_of_ne hk1 with k1 | k1
  · -- both below 1: compare the two limits
    have hc := sign (mul_pos_of_neg_of_neg (Real.log_neg hb b1) (Real.log_neg hk k1))
    have l1 : Tendsto (fun t : ℝ => c * t + d) atTop atTop :=
      tendsto_atTop_add_const_right _ d (tendsto_id.const_mul_atTop hc)
    have l2 : Tendsto (fun t : ℝ => c * t + d) atBot atBot :=
      tendsto_atBot_add_const_right _ d (tendsto_id.const_mul_atBot hc)
    have u1 := iter_tendsto_of_zero hb (n+2) (rpow_tendsto_zero_top hb b1)
    have u2 := (iter_tendsto_of_zero hk (n+2) (rpow_tendsto_zero_top hk k1)).comp l1
    have two : ∀ {a : ℝ} (ha : 0 < a) (ha1 : a < 1),
        Tendsto (iter (fun t : ℝ => a ^ t) (n+3)) atBot
          (𝓝 (iter (fun t : ℝ => a ^ t) (n+1) 0)) := by
      intro a ha ha1
      have e2 : iter (fun t : ℝ => a ^ t) (n+3) =
          iter (fun t : ℝ => a ^ t) (n+2) ∘ fun t : ℝ => a ^ t :=
        funext fun t => iter_add _ (n+2) 1 t
      rw [e2]
      exact (iter_tendsto_of_zero ha (n+1) (rpow_tendsto_zero_top ha ha1)).comp
        (rpow_tendsto_top_bot ha ha1)
    have v1 := two hb b1
    have v2 := (two hk k1).comp l2
    have E1 : iter (fun t : ℝ => k ^ t) (n+2) 0 = iter (fun t : ℝ => b ^ t) (n+2) 0 := by
      refine tendsto_nhds_unique ?_ u1
      rw [← e]; exact u2
    have E2 : iter (fun t : ℝ => k ^ t) (n+1) 0 = iter (fun t : ℝ => b ^ t) (n+1) 0 := by
      refine tendsto_nhds_unique ?_ v1
      rw [← e]; exact v2
    have E3 : k ^ iter (fun t : ℝ => k ^ t) (n+1) 0 = b ^ iter (fun t : ℝ => b ^ t) (n+1) 0 := E1
    rw [E2] at E3
    have p : 0 < iter (fun t : ℝ => b ^ t) (n+1) 0 := Real.rpow_pos_of_pos hb _
    rcases lt_or_gt_of_ne hbk with q | q
    · exact (Real.rpow_lt_rpow hb.le q p).ne' E3
    · exact (Real.rpow_lt_rpow hk.le q p).ne E3
  · -- `b < 1 < k`
    have hf : ∀ s : ℝ, iter (fun t : ℝ => k ^ t) (n+3) s < 1 := by
      intro s
      have := h ((s - d) / c)
      rw [mul_div_cancel₀ _ hc0, sub_add_cancel] at this
      rw [this]; exact iter_lt_one hb b1 (n+1) _
    obtain ⟨s, hs⟩ := ((iter_atTop k1 (n+3)).eventually_ge_atTop 1).exists
    linarith [hf s]
  · -- `k < 1 < b`
    obtain ⟨s, hs⟩ := ((iter_atTop b1 (n+3)).eventually_ge_atTop 1).exists
    have := iter_lt_one hk k1 (n+1) (c * s + d)
    have e3 := h s
    linarith
  · -- both above 1: compare the lower limits
    have hc := sign (mul_pos (Real.log_pos b1) (Real.log_pos k1))
    have l2 : Tendsto (fun t : ℝ => c * t + d) atBot atBot :=
      tendsto_atBot_add_const_right _ d (tendsto_id.const_mul_atBot hc)
    have u1 := iter_tendsto_of_zero hb (n+2) (rpow_tendsto_zero_bot b1)
    have u2 := (iter_tendsto_of_zero hk (n+2) (rpow_tendsto_zero_bot k1)).comp l2
    refine iter_zero_ne b1 k1 hbk n (tendsto_nhds_unique u1 ?_)
    rw [← e]; exact u2

/-- If `b^x → 0` and `(k/b)^x → 0` along `F`, then `P(k,m)` is not an affine function
of `P(b,m)`, for `m ≥ 1`. -/
theorem no_affine_low_aux (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (m : Nat) (c d : ℝ)
    (hc : c ≠ 0) {F : Filter ℝ} [F.NeBot]
    (hF : Tendsto (fun t : ℝ => b ^ t) F (𝓝 0)) (hG : Tendsto (fun t : ℝ => k ^ t) F (𝓝 0))
    (hq : Tendsto (fun t : ℝ => k ^ t / b ^ t) F (𝓝 0)) :
    ¬ ∀ x : ℝ, iter (fun t : ℝ => k ^ t) (m+1) x = c * iter (fun t : ℝ => b ^ t) (m+1) x + d := by
  intro h
  -- the slope of `P(a,m)` at 0
  have slope0 : ∀ {a : ℝ} (ha : 0 < a), Tendsto (fun t : ℝ => a ^ t) F (𝓝 0) →
      ∃ D : ℝ, (a ≠ 1 → D ≠ 0) ∧ Tendsto (fun t : ℝ =>
        (iter (fun t : ℝ => a ^ t) (m+1) t - iter (fun t : ℝ => a ^ t) m 0) / a ^ t) F (𝓝 D) := by
    intro a ha hA
    obtain ⟨P, hP, hd⟩ := iter_hasDerivAt ha m 0
    refine ⟨Real.log a ^ m * P, fun ha1 => mul_ne_zero (pow_ne_zero m (Real.log_ne_zero_of_pos_of_ne_one ha ha1))
      hP.ne', ?_⟩
    have hs := hasDerivAt_iff_tendsto_slope.1 hd
    have hA' : Tendsto (fun t : ℝ => a ^ t) F (𝓝[≠] 0) :=
      tendsto_nhdsWithin_iff.2 ⟨hA, Eventually.of_forall fun t => (Real.rpow_pos_of_pos ha t).ne'⟩
    refine (hs.comp hA').congr fun t => ?_
    show slope (iter (fun t : ℝ => a ^ t) m) 0 (a ^ t) = _
    rw [slope_def_field, sub_zero, iter_add]
    rfl
  obtain ⟨D, hD, tb⟩ := slope0 hb hF
  obtain ⟨D', _, tk⟩ := slope0 hk hG
  -- the limit of the identity
  have lim : iter (fun t : ℝ => k ^ t) m 0 = c * iter (fun t : ℝ => b ^ t) m 0 + d := by
    refine tendsto_nhds_unique (iter_tendsto_of_zero hk m hG) ?_
    rw [show iter (fun t : ℝ => k ^ t) (m+1) =
      fun x => c * iter (fun t : ℝ => b ^ t) (m+1) x + d from funext h]
    exact ((iter_tendsto_of_zero hb m hF).const_mul c).add_const d
  have t1 := tk.mul hq
  rw [mul_zero] at t1
  have t2 := tb.const_mul c
  have : c * D = 0 := by
    refine tendsto_nhds_unique t2 (t1.congr fun t => ?_)
    have p := (Real.rpow_pos_of_pos hb t).ne'
    have q := (Real.rpow_pos_of_pos hk t).ne'
    rw [h t, lim]
    field_simp
    ring
  exact mul_ne_zero hc (hD h1) this

/-- For `m ≥ 1` the identity `P(k,m)(x) = c P(b,m)(x) + d` forces `b = k`. -/
theorem no_affine_low (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (hk1 : k ≠ 1) (hbk : b ≠ k)
    (m : Nat) (c d : ℝ) :
    ¬ ∀ x : ℝ, iter (fun t : ℝ => k ^ t) (m+1) x =
      c * iter (fun t : ℝ => b ^ t) (m+1) x + d := by
  intro h
  have hc0 : c ≠ 0 := by
    rintro rfl
    have := iter_inj_real hk hk1 (m+1) ((h 0).trans (by
      rw [zero_mul, h 1, zero_mul] : _ = iter (fun t : ℝ => k ^ t) (m+1) 1))
    exact zero_ne_one this
  -- the inverse identity
  have h' : ∀ x : ℝ, iter (fun t : ℝ => b ^ t) (m+1) x =
      c⁻¹ * iter (fun t : ℝ => k ^ t) (m+1) x + -(c⁻¹ * d) := by
    intro x; rw [h x]; field_simp; ring
  have quot : ∀ {a a' : ℝ} (ha : 0 < a) (ha' : 0 < a'),
      (fun t : ℝ => a' ^ t / a ^ t) = fun t : ℝ => (a' / a) ^ t := by
    intro a a' ha ha'
    funext t; rw [Real.div_rpow ha'.le ha.le]
  rcases lt_or_gt_of_ne h1 with b1 | b1 <;> rcases lt_or_gt_of_ne hk1 with k1 | k1
  · -- both below 1
    rcases lt_or_gt_of_ne hbk with q | q
    · refine no_affine_low_aux hk hk1 hb m c⁻¹ (-(c⁻¹ * d)) (inv_ne_zero hc0)
        (rpow_tendsto_zero_top hk k1) (rpow_tendsto_zero_top hb b1) ?_ h'
      rw [quot hk hb]
      exact rpow_tendsto_zero_top (div_pos hb hk) ((div_lt_one hk).2 q)
    · refine no_affine_low_aux hb h1 hk m c d hc0
        (rpow_tendsto_zero_top hb b1) (rpow_tendsto_zero_top hk k1) ?_ h
      rw [quot hb hk]
      exact rpow_tendsto_zero_top (div_pos hk hb) ((div_lt_one hb).2 q)
  · -- `b < 1 < k`: one side is unbounded, the other converges
    have t := iter_tendsto_of_zero hb m (rpow_tendsto_zero_top hb b1)
    have t2 := (t.const_mul c).add_const d
    rw [← show iter (fun t : ℝ => k ^ t) (m+1) =
      fun x => c * iter (fun t : ℝ => b ^ t) (m+1) x + d from funext h] at t2
    exact not_tendsto_nhds_of_tendsto_atTop (iter_atTop k1 (m+1)) _ t2
  · -- `k < 1 < b`
    have t := iter_tendsto_of_zero hk m (rpow_tendsto_zero_top hk k1)
    have t2 := (t.const_mul c⁻¹).add_const (-(c⁻¹ * d))
    rw [← show iter (fun t : ℝ => b ^ t) (m+1) =
      fun x => c⁻¹ * iter (fun t : ℝ => k ^ t) (m+1) x + -(c⁻¹ * d) from funext h'] at t2
    exact not_tendsto_nhds_of_tendsto_atTop (iter_atTop b1 (m+1)) _ t2
  · -- both above 1
    have low : ∀ {a a' : ℝ}, 0 < a → a < a' →
        Tendsto (fun t : ℝ => (a' / a) ^ t) atBot (𝓝 0) := fun ha haa =>
      rpow_tendsto_zero_bot ((one_lt_div ha).2 haa)
    rcases lt_or_gt_of_ne hbk with q | q
    · refine no_affine_low_aux hb h1 hk m c d hc0
        (rpow_tendsto_zero_bot b1) (rpow_tendsto_zero_bot k1) ?_ h
      rw [quot hb hk]; exact low hb q
    · refine no_affine_low_aux hk hk1 hb m c⁻¹ (-(c⁻¹ * d)) (inv_ne_zero hc0)
        (rpow_tendsto_zero_bot k1) (rpow_tendsto_zero_bot b1) ?_ h'
      rw [quot hk hb]; exact low hk q

/-- Theorem A, negative part. Let `b ≠ k`. At a level `n ≤ -1` or `n ≥ 3` there is no
conversion on any nonempty open set of pairs. -/
theorem real_no_conversion (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (hk1 : k ≠ 1) (hbk : b ≠ k)
    {n : Int} (hn : n ≤ -1 ∨ 3 ≤ n) {S : Set (ℝ × ℝ)} (hS : IsOpen S) (hne : S.Nonempty) :
    ¬ ∃ C : ℝ → ℝ, IsConversion hb h1 hk hk1 n S C := by
  rintro ⟨C, hC⟩
  rcases hn with hn | hn
  · obtain ⟨m, rfl⟩ : ∃ m : Nat, n = -((m+1 : Nat) : Int) := ⟨(-n - 1).toNat, by omega⟩
    obtain ⟨c, d, h⟩ := conversion_neg hb h1 hk hk1 (m+1) hS hne hC
    exact no_affine_low hb h1 hk hk1 hbk m c d h
  · obtain ⟨m, rfl⟩ : ∃ m : Nat, n = ((m+3 : Nat) : Int) := ⟨(n - 3).toNat, by omega⟩
    obtain ⟨c, d, h⟩ := conversion_nonneg hb h1 hk hk1 (m+3) hS hne hC
    exact no_affine_high hb h1 hk hk1 hbk m c d h

/-- The same, in terms of pairs: if all the pairs of `S` are admissible for both bases,
two of them have the same value in base `b` and different values in base `k`. -/
theorem real_same_value_pairs (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (hk1 : k ≠ 1)
    (hbk : b ≠ k) {n : Int} (hn : n ≤ -1 ∨ 3 ≤ n) {S : Set (ℝ × ℝ)} (hS : IsOpen S)
    (hne : S.Nonempty)
    (ha : ∀ p ∈ S, (∃ A, RealM hb h1 n p.1 p.2 A) ∧ ∃ B, RealM hk hk1 n p.1 p.2 B) :
    ∃ p ∈ S, ∃ q ∈ S, ∃ A B B', RealM hb h1 n p.1 p.2 A ∧ RealM hb h1 n q.1 q.2 A ∧
      RealM hk hk1 n p.1 p.2 B ∧ RealM hk hk1 n q.1 q.2 B' ∧ B ≠ B' := by
  classical
  by_contra hcon
  refine real_no_conversion hb h1 hk hk1 hbk hn hS hne
    ⟨fun A => if h : ∃ B, ∃ p ∈ S, RealM hb h1 n p.1 p.2 A ∧ RealM hk hk1 n p.1 p.2 B
      then h.choose else 0, fun p hp => ?_⟩
  obtain ⟨⟨A, hA⟩, B, hB⟩ := ha p hp
  have h : ∃ B, ∃ p ∈ S, RealM hb h1 n p.1 p.2 A ∧ RealM hk hk1 n p.1 p.2 B :=
    ⟨B, p, hp, hA, hB⟩
  refine ⟨A, hA, ?_⟩
  show RealM hk hk1 n p.1 p.2 (dite _ _ _)
  rw [dif_pos h]
  obtain ⟨q, hq, hqA, hqB⟩ := h.choose_spec
  by_cases e : B = h.choose
  · rw [← e]; exact hB
  · exact absurd ⟨p, hp, q, hq, A, B, _, hA, hqA, hB, hqB, e⟩ hcon

/-- Theorem A, levels 0 and 1: the value does not depend on the base. -/
theorem real_conversion_zero_one (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (hk1 : k ≠ 1)
    {n : Int} (hn : n = 0 ∨ n = 1) (x y z : ℝ) :
    RealM hb h1 n x y z ↔ RealM hk hk1 n x y z := by
  rcases hn with rfl | rfl
  · rw [real_level_zero, real_level_zero]
  · rw [real_level_one, real_level_one]

/-- Theorem A, level 2: for bases on the same side of 1, `C(t) = t^(log_k b)` is a
conversion on the set of all pairs admissible for `b`, which are admissible for `k`. -/
theorem real_conversion_two (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (hk1 : k ≠ 1)
    (hs : 0 < Real.log b * Real.log k) :
    IsConversion hb h1 hk hk1 2 {p | ∃ A, RealM hb h1 2 p.1 p.2 A}
      fun t => t ^ Real.logb k b := by
  rintro ⟨x, y⟩ ⟨A, hA⟩
  refine ⟨A, hA, ?_⟩
  obtain ⟨hx, hy, lx, ly, e⟩ := (real_level_two hb h1 x y A).1 hA
  have b0 : Real.log b ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hb h1
  have k0 : Real.log k ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hk hk1
  have r : 0 < Real.log b / Real.log k := by
    have : Real.log b / Real.log k = Real.log b * Real.log k / (Real.log k * Real.log k) := by
      field_simp
    rw [this]; exact div_pos hs (mul_self_pos.2 k0)
  have conv : ∀ t : ℝ, Real.logb k t = Real.logb b t * (Real.log b / Real.log k) := by
    intro t; unfold Real.logb; field_simp
  refine (real_level_two hk hk1 x y _).2 ⟨hx, hy, ?_, ?_, ?_⟩
  · rw [conv]; exact mul_pos lx r
  · rw [conv]; exact mul_pos ly r
  · show k ^ (Real.logb k x * Real.logb k y) = A ^ Real.logb k b
    rw [← e, ← Real.rpow_mul hb.le, conv x, conv y, Real.rpow_def_of_pos hk,
      Real.rpow_def_of_pos hb]
    congr 1
    unfold Real.logb
    field_simp

end ChangeOfBase

/-! ### Theorem E: neutral elements in the extended complex numbers -/

section Extended

/-- A coordinate in `[-∞, +∞]`. -/
inductive Line where
  | ninf : Line
  | num : ℝ → Line
  | pinf : Line

/-- A point `a + ci`, with `a` and `c` in `[-∞, +∞]`: only `(a, c)` is kept. -/
abbrev Point := Line × Line

/-- A complex number as a point. -/
def ofC (z : ℂ) : Point := (Line.num z.re, Line.num z.im)

/-- A real number as a point. -/
def ofR (x : ℝ) : Point := ofC (x : ℂ)

/-- Addition on one axis; `∞ - ∞` has no value. -/
def Line.add : Line → Line → Option Line
  | .num a, .num c => some (.num (a + c))
  | .num _, y => some y
  | x, .num _ => some x
  | .pinf, .pinf => some .pinf
  | .ninf, .ninf => some .ninf
  | .pinf, .ninf => none
  | .ninf, .pinf => none

/-- Addition, on each axis separately. -/
def extAdd (z w : Point) : Option Point :=
  (Line.add z.1 w.1).bind fun a => (Line.add z.2 w.2).bind fun c => some (a, c)

/-- The limit of `r t` when `r → +∞`. -/
noncomputable def signInf (t : ℝ) : Line :=
  if 0 < t then .pinf else if t < 0 then .ninf else .num 0

/-- The exponential when the radius is infinite, with `c` the imaginary part. -/
noncomputable def expInf (b : ℝ) : Line → Option Point
  | .num c => some (signInf (Real.cos (Real.log b * c)), signInf (Real.sin (Real.log b * c)))
  | _ => none

/-- The exponential `b^z`, where it has a value. -/
noncomputable def extExp (b : ℝ) : Point → Option Point
  | (.num a, .num c) => some (ofC ((b : ℂ) ^ (⟨a, c⟩ : ℂ)))
  | (.num _, _) => none
  | (.ninf, c) => if 1 < b then some (ofC 0) else expInf b c
  | (.pinf, c) => if 1 < b then expInf b c else some (ofC 0)

/-- `log_b (+∞)`. -/
noncomputable def logInf (b : ℝ) : Line := if 1 < b then .pinf else .ninf

/-- The principal logarithm `log_b z`, where it has a value. The number 0 and the
corners have none. -/
noncomputable def extLog (b : ℝ) : Point → Option Point
  | (.num a, .num c) =>
      if (⟨a, c⟩ : ℂ) = 0 then none else some (ofC (Complex.log ⟨a, c⟩ / (Real.log b : ℂ)))
  | (.pinf, .num _) => some (logInf b, .num 0)
  | (.ninf, .num _) => some (logInf b, .num (Real.pi / Real.log b))
  | (.num _, .pinf) => some (logInf b, .num (Real.pi / 2 / Real.log b))
  | (.num _, .ninf) => some (logInf b, .num (-(Real.pi / 2) / Real.log b))
  | _ => none

/-- The levels `n ≥ 0`: `u M(b,n+1) v = b^(log_b u M(b,n) log_b v)`. -/
noncomputable def extUp (b : ℝ) : Nat → Point → Point → Option Point
  | 0, x, y => extAdd x y
  | n+1, x, y => (extLog b x).bind fun u => (extLog b y).bind fun v =>
      (extUp b n u v).bind (extExp b)

/-- The levels `-k ≤ 0`: `x M(b,-k-1) y = log_b (b^x M(b,-k) b^y)`. -/
noncomputable def extDown (b : ℝ) : Nat → Point → Point → Option Point
  | 0, x, y => extAdd x y
  | k+1, x, y => (extExp b x).bind fun u => (extExp b y).bind fun v =>
      (extDown b k u v).bind (extLog b)

/-- The operation of level `n` on the extended complex numbers. -/
noncomputable def extM (b : ℝ) : Int → Point → Point → Option Point
  | Int.ofNat n => extUp b n
  | Int.negSucc k => extDown b (k+1)

/-- `w` is neutral for the reals at level `n`: `x M(b,n) w = x` for every real `x`. -/
def ExtNeutral (b : ℝ) (n : Int) (w : Point) : Prop := ∀ x : ℝ, extM b n (ofR x) w = some (ofR x)

theorem extM_neg (b : ℝ) (k : Nat) : extM b (-(k : Int)) = extDown b k := by
  cases k with
  | zero => rfl
  | succ k => rfl

/-- `k` applications of a partial function. -/
def iterO (f : Point → Option Point) : Nat → Point → Option Point
  | 0, x => some x
  | k+1, x => (f x).bind (iterO f k)

theorem iterO_succ (f : Point → Option Point) (k : Nat) :
    ∀ x, iterO f (k+1) x = (iterO f k x).bind f := by
  induction k with
  | zero =>
    intro x
    show (f x).bind some = f x
    cases f x <;> rfl
  | succ k ih =>
    intro x
    show (f x).bind (iterO f (k+1)) = ((f x).bind (iterO f k)).bind f
    rw [Option.bind_assoc]
    congr 1; funext y; exact ih y

/-- `x M(b,-k) y = L_k (P_k (x) + P_k (y))`. -/
theorem extDown_eq (b : ℝ) (k : Nat) : ∀ x y : Point, extDown b k x y =
    (iterO (extExp b) k x).bind fun u => (iterO (extExp b) k y).bind fun v =>
      (extAdd u v).bind (iterO (extLog b) k) := by
  induction k with
  | zero =>
    intro x y
    show extAdd x y = (extAdd x y).bind some
    cases extAdd x y <;> rfl
  | succ k ih =>
    intro x y
    show (extExp b x).bind (fun u => (extExp b y).bind fun v =>
      (extDown b k u v).bind (extLog b)) = ((extExp b x).bind (iterO (extExp b) k)).bind _
    rw [Option.bind_assoc]
    congr 1; funext u
    cases hy : extExp b y with
    | none =>
      have : iterO (extExp b) (k+1) y = none := by
        show (extExp b y).bind _ = none
        rw [hy]; rfl
      simp only [this]
      cases iterO (extExp b) k u <;> rfl
    | some v =>
      have : iterO (extExp b) (k+1) y = iterO (extExp b) k v := by
        show (extExp b y).bind _ = _
        rw [hy]; rfl
      simp only [this]
      show (extDown b k u v).bind (extLog b) = _
      rw [ih, Option.bind_assoc]
      congr 1; funext s
      rw [Option.bind_assoc]
      congr 1; funext t
      rw [Option.bind_assoc]
      congr 1; funext r
      exact (iterO_succ _ k r).symm

theorem extExp_ofC (b : ℝ) (z : ℂ) : extExp b (ofC z) = some (ofC ((b : ℂ) ^ z)) := rfl

theorem extExp_ofR {b : ℝ} (hb : 0 < b) (x : ℝ) : extExp b (ofR x) = some (ofR (b ^ x)) := by
  show some (ofC ((b : ℂ) ^ (x : ℂ))) = some (ofC ((b ^ x : ℝ) : ℂ))
  rw [Complex.ofReal_cpow hb.le]

theorem extLog_ofC (b : ℝ) {z : ℂ} (hz : z ≠ 0) :
    extLog b (ofC z) = some (ofC (Complex.log z / (Real.log b : ℂ))) := if_neg hz

theorem extLog_ofR (b : ℝ) {x : ℝ} (hx : 0 < x) :
    extLog b (ofR x) = some (ofR (Real.logb b x)) := by
  show extLog b (ofC (x : ℂ)) = some (ofC ((Real.logb b x : ℝ) : ℂ))
  rw [extLog_ofC b (Complex.ofReal_ne_zero.2 hx.ne')]
  unfold Real.logb
  rw [Complex.ofReal_div, Complex.ofReal_log hx.le]

theorem iterExp_ofR {b : ℝ} (hb : 0 < b) (k : Nat) (x : ℝ) :
    iterO (extExp b) k (ofR x) = some (ofR (iter (fun t : ℝ => b ^ t) k x)) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [iterO_succ, ih]; exact extExp_ofR hb _

theorem iterLog_ofR {b : ℝ} (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (x : ℝ) :
    iterO (extLog b) k (ofR (iter (fun t : ℝ => b ^ t) k x)) = some (ofR x) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    show (extLog b (ofR (b ^ iter (fun t : ℝ => b ^ t) k x))).bind _ = _
    rw [extLog_ofR b (Real.rpow_pos_of_pos hb _), Real.logb_rpow hb h1]; exact ih

theorem ofC_injective {z w : ℂ} (h : ofC z = ofC w) : z = w := by
  have a := congrArg Prod.fst h
  have c := congrArg Prod.snd h
  exact Complex.ext (Line.num.inj a) (Line.num.inj c)

theorem ofR_injective {x y : ℝ} (h : ofR x = ofR y) : x = y :=
  Complex.ofReal_injective (ofC_injective h)

theorem extAdd_ofR (x y : ℝ) : extAdd (ofR x) (ofR y) = some (ofR (x + y)) := by
  show some (Line.num ((x : ℂ).re + (y : ℂ).re), Line.num ((x : ℂ).im + (y : ℂ).im)) =
    some (ofC ((x + y : ℝ) : ℂ))
  rw [Complex.ofReal_add]; rfl

theorem iterExp_ofC (b : ℝ) (k : Nat) (z : ℂ) : ∃ w, iterO (extExp b) k (ofC z) = some (ofC w) := by
  induction k with
  | zero => exact ⟨z, rfl⟩
  | succ k ih =>
    obtain ⟨w, hw⟩ := ih
    exact ⟨(b : ℂ) ^ w, by rw [iterO_succ, hw]; rfl⟩

theorem logInf_ne_num (b r : ℝ) : logInf b ≠ Line.num r := by
  unfold logInf; split <;> exact fun h => Line.noConfusion h

/-- A finite logarithm is the logarithm of a finite point, and `E` undoes it. -/
theorem extExp_of_extLog {b : ℝ} (hb : 0 < b) (h1 : b ≠ 1) {S : Point} {z : ℂ}
    (h : extLog b S = some (ofC z)) : extExp b (ofC z) = some S := by
  have inf : ∀ c : Line, some (logInf b, c) ≠ some (ofC z) := fun c e =>
    logInf_ne_num b z.re (congrArg Prod.fst (Option.some.inj e))
  match S, h with
  | (.num a, .num c), h =>
    by_cases h0 : (⟨a, c⟩ : ℂ) = 0
    · have : extLog b (.num a, .num c) = none := if_pos h0
      rw [this] at h; exact absurd h (by simp)
    · have : extLog b (.num a, .num c) = _ := if_neg h0
      rw [this] at h
      have e := ofC_injective (Option.some.inj h)
      have hl : (Real.log b : ℂ) ≠ 0 :=
        Complex.ofReal_ne_zero.2 (Real.log_ne_zero_of_pos_of_ne_one hb h1)
      rw [extExp_ofC, ← e, Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.2 hb.ne'),
        ← Complex.ofReal_log hb.le, mul_div_cancel₀ _ hl, Complex.exp_log h0]
      rfl
  | (.pinf, .num _), h => exact absurd h (inf _)
  | (.ninf, .num _), h => exact absurd h (inf _)
  | (.num _, .pinf), h => exact absurd h (inf _)
  | (.num _, .ninf), h => exact absurd h (inf _)
  | (.pinf, .pinf), h => exact absurd h (by simp [extLog])
  | (.pinf, .ninf), h => exact absurd h (by simp [extLog])
  | (.ninf, .pinf), h => exact absurd h (by simp [extLog])
  | (.ninf, .ninf), h => exact absurd h (by simp [extLog])

/-- If `k` logarithms of `S` give a complex number `z`, then `k` exponentials of `z`
give `S`. -/
theorem iterExp_of_iterLog {b : ℝ} (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) : ∀ (S : Point) (z : ℂ),
    iterO (extLog b) k S = some (ofC z) → iterO (extExp b) k (ofC z) = some S := by
  induction k with
  | zero => intro S z h; exact h.symm
  | succ k ih =>
    intro S z h
    cases hS : extLog b S with
    | none =>
      have : iterO (extLog b) (k+1) S = none := by
        show (extLog b S).bind _ = none
        rw [hS]; rfl
      rw [this] at h; exact absurd h (by simp)
    | some T =>
      have e : iterO (extLog b) (k+1) S = iterO (extLog b) k T := by
        show (extLog b S).bind _ = _
        rw [hS]; rfl
      rw [e] at h
      have h2 := ih T z h
      obtain ⟨w, hw⟩ := iterExp_ofC b k z
      have hT : T = ofC w := Option.some.inj (h2.symm.trans hw)
      rw [hT] at hS
      rw [iterO_succ, hw]
      exact extExp_of_extLog hb h1 hS

theorem extAdd_eq_left {z : ℂ} {v : Point} : extAdd (ofC z) v = some (ofC z) ↔ v = ofC 0 := by
  constructor
  · intro h
    match v, h with
    | (.num a, .num c), h =>
      have e := Option.some.inj h
      have e1 : z.re + a = z.re := Line.num.inj (congrArg Prod.fst e)
      have e2 : z.im + c = z.im := Line.num.inj (congrArg Prod.snd e)
      have e1' : a = 0 := by linarith
      have e2' : c = 0 := by linarith
      rw [e1', e2']; rfl
    | (.num _, .pinf), h => exact absurd (congrArg Prod.snd (Option.some.inj h)) nofun
    | (.num _, .ninf), h => exact absurd (congrArg Prod.snd (Option.some.inj h)) nofun
    | (.pinf, .num _), h => exact absurd (congrArg Prod.fst (Option.some.inj h)) nofun
    | (.pinf, .pinf), h => exact absurd (congrArg Prod.fst (Option.some.inj h)) nofun
    | (.pinf, .ninf), h => exact absurd (congrArg Prod.fst (Option.some.inj h)) nofun
    | (.ninf, .num _), h => exact absurd (congrArg Prod.fst (Option.some.inj h)) nofun
    | (.ninf, .pinf), h => exact absurd (congrArg Prod.fst (Option.some.inj h)) nofun
    | (.ninf, .ninf), h => exact absurd (congrArg Prod.fst (Option.some.inj h)) nofun
  · rintro rfl
    show some (Line.num (z.re + (0 : ℂ).re), Line.num (z.im + (0 : ℂ).im)) = _
    rw [Complex.zero_re, Complex.zero_im, add_zero, add_zero]; rfl

/-- The points that `k` exponentials take to 0. -/
def Root (b : ℝ) (k : Nat) (w : Point) : Prop := iterO (extExp b) k w = some (ofC 0)

/-- `w` is neutral for the reals at level `-k` if and only if `P_k (w) = 0`. One real
operand is enough. -/
theorem neutral_at_iff_root {b : ℝ} (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (w : Point) (x : ℝ) :
    extM b (-(k : Int)) (ofR x) w = some (ofR x) ↔ Root b k w := by
  rw [extM_neg, extDown_eq, iterExp_ofR hb]
  show ((iterO (extExp b) k w).bind fun v =>
    (extAdd (ofR (iter (fun t : ℝ => b ^ t) k x)) v).bind (iterO (extLog b) k)) = _ ↔ _
  unfold Root
  cases hw : iterO (extExp b) k w with
  | none => exact ⟨fun h => absurd h (by simp), fun h => absurd h (by simp)⟩
  | some v =>
    show (extAdd (ofR (iter (fun t : ℝ => b ^ t) k x)) v).bind (iterO (extLog b) k) = _ ↔ _
    constructor
    · intro h
      cases hs : extAdd (ofR (iter (fun t : ℝ => b ^ t) k x)) v with
      | none => rw [hs] at h; exact absurd h (by simp)
      | some S =>
        rw [hs] at h
        have e := iterExp_of_iterLog hb h1 k S (x : ℂ) h
        have e2 : S = ofR (iter (fun t : ℝ => b ^ t) k x) :=
          Option.some.inj (e.symm.trans (iterExp_ofR hb k x))
        rw [e2] at hs
        rw [extAdd_eq_left.1 hs]
    · intro h
      have hv : v = ofC 0 := Option.some.inj h
      have e : extAdd (ofR (iter (fun t : ℝ => b ^ t) k x)) v =
        some (ofR (iter (fun t : ℝ => b ^ t) k x)) := extAdd_eq_left.2 hv
      rw [e]; exact iterLog_ofR hb h1 k x

theorem extNeutral_iff_root {b : ℝ} (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (w : Point) :
    ExtNeutral b (-(k : Int)) w ↔ Root b k w :=
  ⟨fun h => (neutral_at_iff_root hb h1 k w 0).1 (h 0),
    fun h x => (neutral_at_iff_root hb h1 k w x).2 h⟩

theorem root_succ (b : ℝ) (k : Nat) (w : Point) :
    Root b (k+1) w ↔ ∃ v, extExp b w = some v ∧ Root b k v := by
  show (extExp b w).bind (iterO (extExp b) k) = some (ofC 0) ↔ _
  exact Option.bind_eq_some_iff

/-! The signs of the infinite exponentials. -/

theorem signInf_ninf {t : ℝ} : signInf t = .ninf ↔ t < 0 := by
  unfold signInf
  split
  · exact ⟨nofun, fun h => by linarith⟩
  · split
    · exact ⟨fun _ => by assumption, fun _ => rfl⟩
    · exact ⟨nofun, fun h => absurd h (by assumption)⟩

theorem signInf_pinf {t : ℝ} : signInf t = .pinf ↔ 0 < t := by
  unfold signInf
  split
  · exact ⟨fun _ => by assumption, fun _ => rfl⟩
  · split
    · exact ⟨nofun, fun h => absurd h (by assumption)⟩
    · exact ⟨nofun, fun h => absurd h (by assumption)⟩

theorem signInf_num {t r : ℝ} : signInf t = .num r ↔ t = 0 ∧ r = 0 := by
  unfold signInf
  split
  · exact ⟨nofun, fun h => by linarith [h.1]⟩
  · split
    · exact ⟨nofun, fun h => by linarith [h.1]⟩
    · constructor
      · intro h; exact ⟨by linarith, (Line.num.inj h).symm⟩
      · rintro ⟨_, rfl⟩; rfl

theorem cpow_ne_zero_base {b : ℝ} (hb : 0 < b) (z : ℂ) : (b : ℂ) ^ z ≠ 0 := by
  rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.2 hb.ne')]; exact Complex.exp_ne_zero _

theorem expInf_ne_zero (b : ℝ) (c : Line) : expInf b c ≠ some (ofC 0) := by
  match c with
  | .pinf => exact nofun
  | .ninf => exact nofun
  | .num c =>
    intro h
    have e := Option.some.inj h
    have e1 := (signInf_num.1 (congrArg Prod.fst e)).1
    have e2 := (signInf_num.1 (congrArg Prod.snd e)).1
    have := Real.sin_sq_add_cos_sq (Real.log b * c)
    rw [e1, e2] at this; norm_num at this

/-- `E` gives `-∞ + v i` only from an infinite radius and a negative cosine. -/
theorem expInf_eq {b : ℝ} {c : Line} {v : Point} (h : expInf b c = some v) :
    ∃ r, c = .num r ∧ v = (signInf (Real.cos (Real.log b * r)), signInf (Real.sin (Real.log b * r))) := by
  match c, h with
  | .num r, h => exact ⟨r, rfl, (Option.some.inj h).symm⟩

/-- The odd multiples of `π`. -/
theorem odd_multiple_iff {t : ℝ} :
    Real.cos t < 0 ∧ Real.sin t = 0 ↔ ∃ m : ℤ, t = (2 * m + 1) * Real.pi := by
  constructor
  · rintro ⟨h1, h2⟩
    have h3 : Real.cos t = -1 := by
      have := Real.sin_sq_add_cos_sq t
      rw [h2] at this
      nlinarith
    have h4 : Real.cos (t - Real.pi) = 1 := by rw [Real.cos_sub_pi, h3, neg_neg]
    obtain ⟨m, hm⟩ := (Real.cos_eq_one_iff _).1 h4
    exact ⟨m, by linarith⟩
  · rintro ⟨m, rfl⟩
    have h4 : Real.cos ((2 * m + 1) * Real.pi - Real.pi) = 1 :=
      (Real.cos_eq_one_iff _).2 ⟨m, by ring⟩
    have h3 : Real.cos ((2 * m + 1) * Real.pi) = -1 := by
      rw [Real.cos_sub_pi] at h4; linarith
    refine ⟨by rw [h3]; norm_num, ?_⟩
    have := Real.sin_sq_add_cos_sq ((2 * m + 1) * Real.pi)
    rw [h3] at this
    nlinarith

theorem root_one_of_one_lt {b : ℝ} (hb1 : 1 < b) (w : Point) : Root b 1 w ↔ w.1 = .ninf := by
  have hb : 0 < b := by linarith
  rw [root_succ]
  show (∃ v, extExp b w = some v ∧ some v = some (ofC 0)) ↔ _
  have : (∃ v, extExp b w = some v ∧ some v = some (ofC 0)) ↔ extExp b w = some (ofC 0) :=
    ⟨fun ⟨v, h, e⟩ => by rw [h, e], fun h => ⟨_, h, rfl⟩⟩
  rw [this]
  match w with
  | (.ninf, c) => exact ⟨fun _ => rfl, fun _ => if_pos hb1⟩
  | (.num a, .num c) =>
    exact ⟨fun h => absurd (ofC_injective (Option.some.inj h)) (cpow_ne_zero_base hb _), nofun⟩
  | (.num a, .pinf) => exact ⟨nofun, nofun⟩
  | (.num a, .ninf) => exact ⟨nofun, nofun⟩
  | (.pinf, c) =>
    have e : extExp b (.pinf, c) = expInf b c := if_pos hb1
    rw [e]; exact ⟨fun h => absurd h (expInf_ne_zero b c), nofun⟩

theorem root_one_of_lt_one {b : ℝ} (hb : 0 < b) (hb1 : b < 1) (w : Point) :
    Root b 1 w ↔ w.1 = .pinf := by
  have hn : ¬ 1 < b := by linarith
  rw [root_succ]
  show (∃ v, extExp b w = some v ∧ some v = some (ofC 0)) ↔ _
  have : (∃ v, extExp b w = some v ∧ some v = some (ofC 0)) ↔ extExp b w = some (ofC 0) :=
    ⟨fun ⟨v, h, e⟩ => by rw [h, e], fun h => ⟨_, h, rfl⟩⟩
  rw [this]
  match w with
  | (.pinf, c) => exact ⟨fun _ => rfl, fun _ => if_neg hn⟩
  | (.num a, .num c) =>
    exact ⟨fun h => absurd (ofC_injective (Option.some.inj h)) (cpow_ne_zero_base hb _), nofun⟩
  | (.num a, .pinf) => exact ⟨nofun, nofun⟩
  | (.num a, .ninf) => exact ⟨nofun, nofun⟩
  | (.ninf, c) =>
    have e : extExp b (.ninf, c) = expInf b c := if_neg hn
    rw [e]; exact ⟨fun h => absurd h (expInf_ne_zero b c), nofun⟩

/-- For `b > 1`, an infinite value of `E` comes from `+∞ + ci` with `c` finite. -/
theorem infinite_exp_of_one_lt {b : ℝ} (hb1 : 1 < b) {w v : Point} (h : extExp b w = some v)
    (hv : ∀ r, v.1 ≠ .num r) : ∃ c, w = (.pinf, .num c) ∧
      v = (signInf (Real.cos (Real.log b * c)), signInf (Real.sin (Real.log b * c))) := by
  match w, h with
  | (.num a, .num c), h => exact absurd (congrArg Prod.fst (Option.some.inj h)).symm (hv _)
  | (.ninf, c), h =>
    have e : extExp b (.ninf, c) = some (ofC 0) := if_pos hb1
    rw [e] at h; exact absurd (congrArg Prod.fst (Option.some.inj h)).symm (hv _)
  | (.pinf, c), h =>
    have e : extExp b (.pinf, c) = expInf b c := if_pos hb1
    rw [e] at h
    obtain ⟨r, rfl, e2⟩ := expInf_eq h
    exact ⟨r, rfl, e2⟩

/-- For `0 < b < 1`, an infinite value of `E` comes from `-∞ + ci` with `c` finite. -/
theorem infinite_exp_of_lt_one {b : ℝ} (hb1 : b < 1) {w v : Point} (h : extExp b w = some v)
    (hv : ∀ r, v.1 ≠ .num r) : ∃ c, w = (.ninf, .num c) ∧
      v = (signInf (Real.cos (Real.log b * c)), signInf (Real.sin (Real.log b * c))) := by
  have hn : ¬ 1 < b := by linarith
  match w, h with
  | (.num a, .num c), h => exact absurd (congrArg Prod.fst (Option.some.inj h)).symm (hv _)
  | (.pinf, c), h =>
    have e : extExp b (.pinf, c) = some (ofC 0) := if_neg hn
    rw [e] at h; exact absurd (congrArg Prod.fst (Option.some.inj h)).symm (hv _)
  | (.ninf, c), h =>
    have e : extExp b (.ninf, c) = expInf b c := if_neg hn
    rw [e] at h
    obtain ⟨r, rfl, e2⟩ := expInf_eq h
    exact ⟨r, rfl, e2⟩

theorem root_two_of_one_lt {b : ℝ} (hb1 : 1 < b) (w : Point) :
    Root b 2 w ↔ ∃ c, w = (.pinf, .num c) ∧ Real.cos (Real.log b * c) < 0 := by
  rw [root_succ]
  constructor
  · rintro ⟨v, h, hr⟩
    have hv := (root_one_of_one_lt hb1 v).1 hr
    obtain ⟨c, rfl, e⟩ := infinite_exp_of_one_lt hb1 h (fun r => by rw [hv]; exact nofun)
    rw [e] at hv
    exact ⟨c, rfl, signInf_ninf.1 hv⟩
  · rintro ⟨c, rfl, hc⟩
    exact ⟨_, (if_pos hb1 : extExp b (.pinf, .num c) = expInf b (.num c)),
      (root_one_of_one_lt hb1 _).2 (signInf_ninf.2 hc)⟩

theorem root_two_of_lt_one {b : ℝ} (hb : 0 < b) (hb1 : b < 1) (w : Point) :
    Root b 2 w ↔ ∃ c, w = (.ninf, .num c) ∧ 0 < Real.cos (Real.log b * c) := by
  have hn : ¬ 1 < b := by linarith
  rw [root_succ]
  constructor
  · rintro ⟨v, h, hr⟩
    have hv := (root_one_of_lt_one hb hb1 v).1 hr
    obtain ⟨c, rfl, e⟩ := infinite_exp_of_lt_one hb1 h (fun r => by rw [hv]; exact nofun)
    rw [e] at hv
    exact ⟨c, rfl, signInf_pinf.1 hv⟩
  · rintro ⟨c, rfl, hc⟩
    exact ⟨_, (if_neg hn : extExp b (.ninf, .num c) = expInf b (.num c)),
      (root_one_of_lt_one hb hb1 _).2 (signInf_pinf.2 hc)⟩

theorem root_three_of_lt_one {b : ℝ} (hb : 0 < b) (hb1 : b < 1) (w : Point) :
    Root b 3 w ↔ ∃ c, w = (.ninf, .num c) ∧ ∃ m : ℤ, Real.log b * c = (2 * m + 1) * Real.pi := by
  have hn : ¬ 1 < b := by linarith
  rw [root_succ]
  constructor
  · rintro ⟨v, h, hr⟩
    obtain ⟨c', rfl, _⟩ := (root_two_of_lt_one hb hb1 v).1 hr
    obtain ⟨c, rfl, e⟩ := infinite_exp_of_lt_one hb1 h (fun r => nofun)
    have e1 := signInf_ninf.1 (congrArg Prod.fst e).symm
    have e2 := (signInf_num.1 (congrArg Prod.snd e).symm).1
    exact ⟨c, rfl, odd_multiple_iff.1 ⟨e1, e2⟩⟩
  · rintro ⟨c, rfl, hm⟩
    obtain ⟨h1, h2⟩ := odd_multiple_iff.2 hm
    refine ⟨_, (if_neg hn : extExp b (.ninf, .num c) = expInf b (.num c)), ?_⟩
    rw [root_two_of_lt_one hb hb1, signInf_ninf.2 h1, signInf_num.2 ⟨h2, rfl⟩]
    exact ⟨0, rfl, by rw [mul_zero, Real.cos_zero]; exact one_pos⟩

theorem no_root_add {b : ℝ} {k : Nat} (h : ∀ w, ¬ Root b k w) (j : Nat) : ∀ w, ¬ Root b (k+j) w := by
  induction j with
  | zero => exact h
  | succ j ih =>
    intro w hw
    obtain ⟨v, _, hv⟩ := (root_succ b (k+j) w).1 hw
    exact ih v hv

theorem no_root_three_of_one_lt {b : ℝ} (hb1 : 1 < b) (w : Point) : ¬ Root b 3 w := by
  intro hw
  obtain ⟨v, h, hr⟩ := (root_succ b 2 w).1 hw
  obtain ⟨c', rfl, hc⟩ := (root_two_of_one_lt hb1 v).1 hr
  obtain ⟨c, _, e⟩ := infinite_exp_of_one_lt hb1 h (fun r => nofun)
  have e2 := (signInf_num.1 (congrArg Prod.snd e).symm).2
  rw [e2, mul_zero, Real.cos_zero] at hc; linarith

theorem no_root_four_of_lt_one {b : ℝ} (hb : 0 < b) (hb1 : b < 1) (w : Point) : ¬ Root b 4 w := by
  intro hw
  obtain ⟨v, h, hr⟩ := (root_succ b 3 w).1 hw
  obtain ⟨c', rfl, hc⟩ := (root_three_of_lt_one hb hb1 v).1 hr
  obtain ⟨c, _, e⟩ := infinite_exp_of_lt_one hb1 h (fun r => nofun)
  have e2 := (signInf_num.1 (congrArg Prod.snd e).symm).2
  have h1 := (odd_multiple_iff.2 hc).1
  rw [e2, mul_zero, Real.cos_zero] at h1; linarith

/-- All the neutral elements for the reals at the negative levels, for `b > 1`. -/
theorem ext_neutral_table_of_one_lt {b : ℝ} (hb1 : 1 < b) (w : Point) :
    (ExtNeutral b (-1) w ↔ w.1 = .ninf) ∧
    (ExtNeutral b (-2) w ↔ ∃ c, w = (.pinf, .num c) ∧ Real.cos (Real.log b * c) < 0) ∧
    ∀ k : Nat, 3 ≤ k → ¬ ExtNeutral b (-(k : Int)) w := by
  have hb : 0 < b := by linarith
  refine ⟨(extNeutral_iff_root hb hb1.ne' 1 w).trans (root_one_of_one_lt hb1 w),
    (extNeutral_iff_root hb hb1.ne' 2 w).trans (root_two_of_one_lt hb1 w), fun k hk h => ?_⟩
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hk
  exact no_root_add (no_root_three_of_one_lt hb1) j w ((extNeutral_iff_root hb hb1.ne' _ w).1 h)

/-- All the neutral elements for the reals at the negative levels, for `0 < b < 1`. -/
theorem ext_neutral_table_of_lt_one {b : ℝ} (hb : 0 < b) (hb1 : b < 1) (w : Point) :
    (ExtNeutral b (-1) w ↔ w.1 = .pinf) ∧
    (ExtNeutral b (-2) w ↔ ∃ c, w = (.ninf, .num c) ∧ 0 < Real.cos (Real.log b * c)) ∧
    (ExtNeutral b (-3) w ↔
      ∃ c, w = (.ninf, .num c) ∧ ∃ m : ℤ, Real.log b * c = (2 * m + 1) * Real.pi) ∧
    ∀ k : Nat, 4 ≤ k → ¬ ExtNeutral b (-(k : Int)) w := by
  refine ⟨(extNeutral_iff_root hb hb1.ne 1 w).trans (root_one_of_lt_one hb hb1 w),
    (extNeutral_iff_root hb hb1.ne 2 w).trans (root_two_of_lt_one hb hb1 w),
    (extNeutral_iff_root hb hb1.ne 3 w).trans (root_three_of_lt_one hb hb1 w), fun k hk h => ?_⟩
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hk
  exact no_root_add (no_root_four_of_lt_one hb hb1) j w ((extNeutral_iff_root hb hb1.ne _ w).1 h)

/-- Theorem E, for `b > 1`: there is a neutral element for the reals at level `-k`,
`k ≥ 1`, if and only if `k ≤ 2`. -/
theorem ext_neutral_exists_of_one_lt {b : ℝ} (hb1 : 1 < b) {k : Nat} (hk : 1 ≤ k) :
    (∃ w, ExtNeutral b (-(k : Int)) w) ↔ k ≤ 2 := by
  have hl : Real.log b ≠ 0 := (Real.log_pos hb1).ne'
  constructor
  · rintro ⟨w, h⟩
    by_contra hc
    exact (ext_neutral_table_of_one_lt hb1 w).2.2 k (by omega) h
  · intro h
    obtain rfl | rfl : k = 1 ∨ k = 2 := by omega
    · exact ⟨(.ninf, .num 0), (ext_neutral_table_of_one_lt hb1 _).1.2 rfl⟩
    · refine ⟨(.pinf, .num (Real.pi / Real.log b)),
        (ext_neutral_table_of_one_lt hb1 _).2.1.2 ⟨_, rfl, ?_⟩⟩
      rw [mul_div_cancel₀ _ hl, Real.cos_pi]; norm_num

/-- Theorem E, for `0 < b < 1`: there is a neutral element for the reals at level `-k`,
`k ≥ 1`, if and only if `k ≤ 3`. -/
theorem ext_neutral_exists_of_lt_one {b : ℝ} (hb : 0 < b) (hb1 : b < 1) {k : Nat} (hk : 1 ≤ k) :
    (∃ w, ExtNeutral b (-(k : Int)) w) ↔ k ≤ 3 := by
  have hl : Real.log b ≠ 0 := (Real.log_neg hb hb1).ne
  constructor
  · rintro ⟨w, h⟩
    by_contra hc
    exact (ext_neutral_table_of_lt_one hb hb1 w).2.2.2 k (by omega) h
  · intro h
    obtain rfl | rfl | rfl : k = 1 ∨ k = 2 ∨ k = 3 := by omega
    · exact ⟨(.pinf, .num 0), (ext_neutral_table_of_lt_one hb hb1 _).1.2 rfl⟩
    · refine ⟨(.ninf, .num 0), (ext_neutral_table_of_lt_one hb hb1 _).2.1.2 ⟨_, rfl, ?_⟩⟩
      rw [mul_zero, Real.cos_zero]; exact one_pos
    · refine ⟨(.ninf, .num (Real.pi / Real.log b)),
        (ext_neutral_table_of_lt_one hb hb1 _).2.2.1.2 ⟨_, rfl, 0, ?_⟩⟩
      rw [mul_div_cancel₀ _ hl]; norm_num

/-- Where the real operation exists, the operation on the extended complex numbers has
the same value. -/
theorem ext_extends_real {b : ℝ} (hb : 0 < b) (h1 : b ≠ 1) (n : Int) {x y z : ℝ}
    (h : RealM hb h1 n x y z) : extM b n (ofR x) (ofR y) = some (ofR z) := by
  rcases Int.eq_nat_or_neg n with ⟨k, rfl | rfl⟩
  · obtain ⟨u, v, hu, hv, hz⟩ := h
    rw [ExpLog.LInt_nat] at hu hv hz
    subst hu; subst hv; subst hz
    show extUp b k (ofR (iter (fun t : ℝ => b ^ t) k u)) (ofR (iter (fun t : ℝ => b ^ t) k v)) =
      some (ofR (iter (fun t : ℝ => b ^ t) k (u + v)))
    induction k with
    | zero => exact extAdd_ofR u v
    | succ k ih =>
      show (extLog b (ofR (b ^ iter (fun t : ℝ => b ^ t) k u))).bind (fun s =>
        (extLog b (ofR (b ^ iter (fun t : ℝ => b ^ t) k v))).bind fun t =>
          (extUp b k s t).bind (extExp b)) = _
      rw [extLog_ofR b (Real.rpow_pos_of_pos hb _), extLog_ofR b (Real.rpow_pos_of_pos hb _),
        Real.logb_rpow hb h1, Real.logb_rpow hb h1]
      show (extUp b k _ _).bind (extExp b) = _
      rw [ih]; exact extExp_ofR hb _
  · rw [extM_neg, extDown_eq, iterExp_ofR hb, iterExp_ofR hb]
    show (extAdd (ofR (iter (fun t : ℝ => b ^ t) k x))
      (ofR (iter (fun t : ℝ => b ^ t) k y))).bind (iterO (extLog b) k) = some (ofR z)
    rw [extAdd_ofR, ← (real_neg_iff hb h1 k x y z).1 h]
    exact iterLog_ofR hb h1 k z

/-- At the negative levels, a real value on the extended complex numbers is the value
of the real operation. -/
theorem ext_real_value_iff {b : ℝ} (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (x y z : ℝ) :
    extM b (-(k : Int)) (ofR x) (ofR y) = some (ofR z) ↔ RealM hb h1 (-(k : Int)) x y z := by
  refine ⟨fun h => ?_, ext_extends_real hb h1 _⟩
  rw [extM_neg, extDown_eq, iterExp_ofR hb, iterExp_ofR hb] at h
  have h' : (extAdd (ofR (iter (fun t : ℝ => b ^ t) k x))
    (ofR (iter (fun t : ℝ => b ^ t) k y))).bind (iterO (extLog b) k) = some (ofR z) := h
  rw [extAdd_ofR] at h'
  have e := iterExp_of_iterLog hb h1 k _ (z : ℂ) h'
  exact (real_neg_iff hb h1 k x y z).2
    (ofR_injective (Option.some.inj ((iterExp_ofR hb k z).symm.trans e)))

end Extended

/-! ### The Marta complex numbers: ordinary objects with real data

An ordinary object stores the rectangular form `(a, c)` and the polar form
`(r, φ, v)`. Here all the data are real numbers, and not hyperreal ones. The zeros
with direction and the absolute infinities come in the next part. -/

namespace Marta

/-- An ordinary object `⟨(a, c); (r, φ, v)⟩`: radius `r > 0`, angle `φ` in `(-π, π]`,
number of turns `v`, and `a + ci` with the complete angle `φ + 2πv`. -/
structure Obj where
  a : ℝ
  c : ℝ
  r : ℝ
  φ : ℝ
  v : ℝ
  r_pos : 0 < r
  φ_gt : -Real.pi < φ
  φ_le : φ ≤ Real.pi
  a_eq : a = r * Real.cos (φ + 2 * Real.pi * v)
  c_eq : c = r * Real.sin (φ + 2 * Real.pi * v)

namespace Obj

/-- The complete angle `Θ = φ + 2πv`. -/
noncomputable def angle (Z : Obj) : ℝ := Z.φ + 2 * Real.pi * Z.v

/-- The value `a + ci`. -/
def val (Z : Obj) : ℂ := ⟨Z.a, Z.c⟩

/-- Whole form: the number of turns is an integer. -/
def IsWhole (Z : Obj) : Prop := ∃ m : ℤ, Z.v = m

theorem val_eq (Z : Obj) : Z.val = (Z.r : ℂ) * Complex.exp ((Z.angle : ℂ) * Complex.I) := by
  apply Complex.ext
  · rw [Complex.re_ofReal_mul, Complex.exp_ofReal_mul_I_re]; exact Z.a_eq
  · rw [Complex.im_ofReal_mul, Complex.exp_ofReal_mul_I_im]; exact Z.c_eq

theorem norm_val (Z : Obj) : ‖Z.val‖ = Z.r := by
  rw [val_eq, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real,
    Real.norm_of_nonneg Z.r_pos.le]

theorem val_ne_zero (Z : Obj) : Z.val ≠ 0 := by
  intro h
  have := norm_val Z
  rw [h, norm_zero] at this
  exact Z.r_pos.ne this

/-- An object is determined by its polar form. -/
theorem ext_polar {Z W : Obj} (h1 : Z.r = W.r) (h2 : Z.φ = W.φ) (h3 : Z.v = W.v) : Z = W := by
  obtain ⟨a, c, r, φ, v, _, _, _, ha, hc⟩ := Z
  obtain ⟨a', c', r', φ', v', _, _, _, ha', hc'⟩ := W
  dsimp only at h1 h2 h3
  subst h1; subst h2; subst h3; subst ha; subst hc; subst ha'; subst hc'
  rfl

/-- The object with a given polar form. -/
noncomputable def ofPolar (r φ v : ℝ) (hr : 0 < r) (h1 : -Real.pi < φ) (h2 : φ ≤ Real.pi) : Obj :=
  ⟨_, _, r, φ, v, hr, h1, h2, rfl, rfl⟩

end Obj

open Obj

/-- Two angles in `(-π, π]` that differ by complete turns are equal. -/
theorem angle_unique {s t : ℝ} (hs1 : -Real.pi < s) (hs2 : s ≤ Real.pi) (ht1 : -Real.pi < t)
    (ht2 : t ≤ Real.pi) {m : ℤ} (h : s = t + m * (2 * Real.pi)) : m = 0 := by
  have hp := Real.pi_pos
  have a1 : (m : ℝ) < 1 := by
    by_contra hc
    push Not at hc
    nlinarith
  have a2 : (-1 : ℝ) < m := by
    by_contra hc
    push Not at hc
    nlinarith
  have b1 : m < 1 := by exact_mod_cast a1
  have b2 : -1 < m := by exact_mod_cast a2
  omega

/-- The object in whole form with radius `r` and complete angle `t`. -/
noncomputable def ofAngle (r : ℝ) (hr : 0 < r) (t : ℝ) : Obj :=
  ofPolar r (toIocMod Real.two_pi_pos (-Real.pi) t) (toIocDiv Real.two_pi_pos (-Real.pi) t) hr
    (toIocMod_mem_Ioc Real.two_pi_pos (-Real.pi) t).1
    (by
      have := (toIocMod_mem_Ioc Real.two_pi_pos (-Real.pi) t).2
      linarith)

theorem ofAngle_whole (r : ℝ) (hr : 0 < r) (t : ℝ) : (ofAngle r hr t).IsWhole := ⟨_, rfl⟩

theorem ofAngle_angle (r : ℝ) (hr : 0 < r) (t : ℝ) : (ofAngle r hr t).angle = t := by
  have h := toIocMod_add_toIocDiv_zsmul Real.two_pi_pos (-Real.pi) t
  rw [zsmul_eq_mul] at h
  show toIocMod Real.two_pi_pos (-Real.pi) t +
    2 * Real.pi * (toIocDiv Real.two_pi_pos (-Real.pi) t : ℝ) = t
  linarith

/-- Among the objects in whole form, the radius and the complete angle are enough. -/
theorem whole_ext {Z W : Obj} (hZ : Z.IsWhole) (hW : W.IsWhole) (h1 : Z.r = W.r)
    (h2 : Z.angle = W.angle) : Z = W := by
  obtain ⟨m, hm⟩ := hZ
  obtain ⟨n, hn⟩ := hW
  have h2' : Z.φ + 2 * Real.pi * Z.v = W.φ + 2 * Real.pi * W.v := h2
  rw [hm, hn] at h2'
  have e : n - m = 0 := angle_unique Z.φ_gt Z.φ_le W.φ_gt W.φ_le (m := n - m) (by
    push_cast; linarith)
  have e' : n = m := by omega
  subst e'
  exact ext_polar h1 (by linarith) (by rw [hm, hn])

/-- Two objects have the same value if and only if they have the same radius and
complete angles that differ by complete turns. -/
theorem val_eq_iff (Z W : Obj) :
    Z.val = W.val ↔ Z.r = W.r ∧ ∃ m : ℤ, Z.angle = W.angle + m * (2 * Real.pi) := by
  constructor
  · intro h
    have hr : Z.r = W.r := by rw [← norm_val, ← norm_val, h]
    refine ⟨hr, ?_⟩
    rw [val_eq, val_eq, hr] at h
    have h' := mul_left_cancel₀ (Complex.ofReal_ne_zero.2 W.r_pos.ne') h
    obtain ⟨m, hm⟩ := Complex.exp_eq_exp_iff_exists_int.1 h'
    refine ⟨m, ?_⟩
    have := congrArg Complex.im hm
    simpa using this
  · rintro ⟨hr, m, hm⟩
    rw [val_eq, val_eq, hr]
    congr 1
    refine Complex.exp_eq_exp_iff_exists_int.2 ⟨m, ?_⟩
    rw [hm]; push_cast; ring

/-- The object of value `z ≠ 0` without turns. -/
noncomputable def num (z : ℂ) (hz : z ≠ 0) : Obj :=
  ofPolar ‖z‖ (Complex.arg z) 0 (norm_pos_iff.2 hz) (Complex.neg_pi_lt_arg z) (Complex.arg_le_pi z)

theorem num_angle (z : ℂ) (hz : z ≠ 0) : (num z hz).angle = Complex.arg z := by
  show Complex.arg z + 2 * Real.pi * 0 = _
  ring

theorem num_val (z : ℂ) (hz : z ≠ 0) : (num z hz).val = z := by
  rw [val_eq, num_angle]; exact Complex.norm_mul_exp_arg_mul_I z

theorem num_whole (z : ℂ) (hz : z ≠ 0) : (num z hz).IsWhole := ⟨0, by
  show (0 : ℝ) = ((0 : ℤ) : ℝ)
  norm_num⟩

/-- The polar form can be prescribed at will, and determines the object. -/
theorem exists_unique_polar {r φ : ℝ} (v : ℝ) (hr : 0 < r) (h1 : -Real.pi < φ) (h2 : φ ≤ Real.pi) :
    ∃! Z : Obj, Z.r = r ∧ Z.φ = φ ∧ Z.v = v :=
  ⟨ofPolar r φ v hr h1 h2, ⟨rfl, rfl, rfl⟩, fun W ⟨a, b, c⟩ => ext_polar a b c⟩

/-- The value, not 0, and the number of turns can be prescribed at will, and determine
the object. -/
theorem exists_unique_val {z : ℂ} (hz : z ≠ 0) (v : ℝ) : ∃! Z : Obj, Z.val = z ∧ Z.v = v := by
  have hφ := toIocMod_mem_Ioc Real.two_pi_pos (-Real.pi) (Complex.arg z - 2 * Real.pi * v)
  have hd := toIocMod_add_toIocDiv_zsmul Real.two_pi_pos (-Real.pi) (Complex.arg z - 2 * Real.pi * v)
  rw [zsmul_eq_mul] at hd
  refine ⟨ofPolar ‖z‖ _ v (norm_pos_iff.2 hz) hφ.1 (by linarith [hφ.2]), ⟨?_, rfl⟩, ?_⟩
  · refine Eq.trans ((val_eq_iff _ (num z hz)).2 ⟨rfl,
      -toIocDiv Real.two_pi_pos (-Real.pi) (Complex.arg z - 2 * Real.pi * v), ?_⟩) (num_val z hz)
    rw [num_angle]
    show toIocMod Real.two_pi_pos (-Real.pi) (Complex.arg z - 2 * Real.pi * v) +
      2 * Real.pi * v = _
    push_cast; linarith
  · rintro W ⟨hW, hv⟩
    obtain ⟨hr, m, hm⟩ := (val_eq_iff W (num z hz)).1 (by rw [hW, num_val])
    rw [num_angle] at hm
    have hm' : W.φ + 2 * Real.pi * W.v = Complex.arg z + m * (2 * Real.pi) := hm
    rw [hv] at hm'
    have e := angle_unique W.φ_gt W.φ_le hφ.1 (by linarith [hφ.2])
      (m := m + toIocDiv Real.two_pi_pos (-Real.pi) (Complex.arg z - 2 * Real.pi * v)) (by
        push_cast; linarith)
    have e' : (m : ℝ) + (toIocDiv Real.two_pi_pos (-Real.pi) (Complex.arg z - 2 * Real.pi * v) : ℝ)
      = 0 := by exact_mod_cast e
    refine ext_polar hr ?_ hv
    show W.φ = toIocMod Real.two_pi_pos (-Real.pi) (Complex.arg z - 2 * Real.pi * v)
    have : ((m : ℝ) + (toIocDiv Real.two_pi_pos (-Real.pi)
      (Complex.arg z - 2 * Real.pi * v) : ℝ)) * (2 * Real.pi) = 0 := by rw [e', zero_mul]
    linarith

/-! The exponential and the logarithm. -/

variable {b : ℝ}

/-- The logarithm with index `m` reads the polar form:
`log_b r + i (Θ + 2πm) / ln b`. This is its value. -/
noncomputable def logT (b : ℝ) (m : ℤ) (Z : Obj) : ℂ :=
  ⟨Real.logb b Z.r, (Z.angle + 2 * Real.pi * m) / Real.log b⟩

/-- The exponential with `m` added turns reads the value `a + ci`: radius `b^a`,
complete angle `c ln b + 2πm`, in whole form. -/
noncomputable def expT (hb : 0 < b) (m : ℤ) (z : ℂ) : Obj :=
  ofAngle (b ^ z.re) (Real.rpow_pos_of_pos hb _) (Real.log b * z.im + 2 * Real.pi * m)

theorem expT_r (hb : 0 < b) (m : ℤ) (z : ℂ) : (expT hb m z).r = b ^ z.re := rfl

theorem expT_angle (hb : 0 < b) (m : ℤ) (z : ℂ) :
    (expT hb m z).angle = Real.log b * z.im + 2 * Real.pi * m := ofAngle_angle _ _ _

theorem expT_whole (hb : 0 < b) (m : ℤ) (z : ℂ) : (expT hb m z).IsWhole := ofAngle_whole _ _ _

/-- The value of the exponential is the usual `b^z`, for every number of added turns. -/
theorem expT_val (hb : 0 < b) (m : ℤ) (z : ℂ) : (expT hb m z).val = (b : ℂ) ^ z := by
  rw [val_eq, expT_r, expT_angle, Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.2 hb.ne'),
    Real.rpow_def_of_pos hb, ← Complex.ofReal_log hb.le, Complex.ofReal_exp, ← Complex.exp_add]
  refine Complex.exp_eq_exp_iff_exists_int.2 ⟨m, ?_⟩
  conv_rhs => rw [← Complex.re_add_im z]
  push_cast; ring

/-- `E` applied to a logarithm: same radius, and the added turns. -/
theorem expT_logT_angle (hb : 0 < b) (h1 : b ≠ 1) (k m : ℤ) (Z : Obj) :
    (expT hb k (logT b m Z)).r = Z.r ∧
      (expT hb k (logT b m Z)).angle = Z.angle + 2 * Real.pi * (m + k) := by
  have hl : Real.log b ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hb h1
  refine ⟨Real.rpow_logb hb h1 Z.r_pos, ?_⟩
  rw [expT_angle]
  show Real.log b * ((Z.angle + 2 * Real.pi * m) / Real.log b) + 2 * Real.pi * k = _
  rw [mul_div_cancel₀ _ hl]; ring

/-- `E(log_b w)` has the value of `w`, for every index of the logarithm. -/
theorem expT_logT_val (hb : 0 < b) (h1 : b ≠ 1) (m : ℤ) (Z : Obj) :
    (expT hb 0 (logT b m Z)).val = Z.val := by
  obtain ⟨e1, e2⟩ := expT_logT_angle hb h1 0 m Z
  refine (val_eq_iff _ _).2 ⟨e1, m, ?_⟩
  rw [e2]; push_cast; ring

/-- `E(log_b w) = w`, turns included, if and only if `w` is in whole form. -/
theorem expT_logT_iff (hb : 0 < b) (h1 : b ≠ 1) (Z : Obj) :
    expT hb 0 (logT b 0 Z) = Z ↔ Z.IsWhole := by
  constructor
  · intro h; rw [← h]; exact expT_whole hb _ _
  · intro h
    obtain ⟨e1, e2⟩ := expT_logT_angle hb h1 0 0 Z
    refine whole_ext (expT_whole hb _ _) h e1 ?_
    rw [e2]; push_cast; ring

/-- The logarithm of the exponential returns the number, for every complex `z`. -/
theorem logT_expT (hb : 0 < b) (h1 : b ≠ 1) (z : ℂ) : logT b 0 (expT hb 0 z) = z := by
  have hl : Real.log b ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hb h1
  apply Complex.ext
  · exact Real.logb_rpow hb h1
  · show ((expT hb 0 z).angle + 2 * Real.pi * ((0 : ℤ) : ℝ)) / Real.log b = z.im
    rw [expT_angle, div_eq_iff hl]; push_cast; ring

/-- The objects in whole form. -/
abbrev Whole := {Z : Obj // Z.IsWhole}

/-- The concrete instance of `Turns`: the abstract theorem on turns applies to it. -/
noncomputable def turns (hb : 0 < b) (h1 : b ≠ 1) : Turns ℂ Whole where
  log m w := logT b m w.1
  exp m z := ⟨expT hb m z, expT_whole hb m z⟩
  val w := w.1.val
  polar z := open Classical in if h : z = 0 then none else some ⟨num z h, num_whole z h⟩
  val_polar z w h := by
    classical
    by_cases hz : z = 0
    · rw [dif_pos hz] at h; exact absurd h (by simp)
    · rw [dif_neg hz] at h
      rw [← Option.some.inj h]; exact num_val z hz
  exp_log m w := by
    apply Subtype.ext
    obtain ⟨e1, e2⟩ := expT_logT_angle hb h1 (-m) m w.1
    refine whole_ext (expT_whole hb _ _) w.2 e1 ?_
    rw [e2]; push_cast; ring
  val_exp m z := by
    show (expT hb m z).val = (expT hb 0 z).val
    rw [expT_val, expT_val]

/-- Inversion with turns. If `z` is the iterated logarithm of `w`, with the indices
`m₁, m₂, ...` and through ordinary objects only, then the iterated exponential that
adds `-m₁` turns to its last result gives `w`, turns included. -/
theorem inversion_with_turns (hb : 0 < b) (h1 : b ≠ 1) (m : ℤ) (l : List ℤ) (w : Whole) (z : ℂ)
    (h : (turns hb h1).L m l w = some z) : (turns hb h1).P l.length (-m) z = w :=
  (turns hb h1).P_L l m w z h

/-! Levels 1 and 2. -/

/-- Level 1: `x M(b,1) y = E(log_b x + log_b y)`. -/
noncomputable def mul1 (hb : 0 < b) (x y : Obj) : Obj := expT hb 0 (logT b 0 x + logT b 0 y)

/-- Level 1 multiplies the radii and adds the complete angles, in whole form. -/
theorem mul1_spec (hb : 0 < b) (h1 : b ≠ 1) (x y : Obj) :
    (mul1 hb x y).r = x.r * y.r ∧ (mul1 hb x y).angle = x.angle + y.angle ∧
      (mul1 hb x y).IsWhole := by
  have hl : Real.log b ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hb h1
  refine ⟨?_, ?_, expT_whole hb _ _⟩
  · show b ^ (Real.logb b x.r + Real.logb b y.r) = _
    rw [Real.rpow_add hb, Real.rpow_logb hb h1 x.r_pos, Real.rpow_logb hb h1 y.r_pos]
  · show (expT hb 0 _).angle = _
    rw [expT_angle]
    show Real.log b * ((x.angle + 2 * Real.pi * ((0 : ℤ) : ℝ)) / Real.log b +
      (y.angle + 2 * Real.pi * ((0 : ℤ) : ℝ)) / Real.log b) + 2 * Real.pi * ((0 : ℤ) : ℝ) = _
    push_cast; field_simp; ring

/-- The value of level 1 is the product of the values. -/
theorem mul1_val (hb : 0 < b) (h1 : b ≠ 1) (x y : Obj) : (mul1 hb x y).val = x.val * y.val := by
  obtain ⟨e1, e2, _⟩ := mul1_spec hb h1 x y
  rw [val_eq, val_eq, val_eq, e1, e2]
  push_cast
  rw [add_mul, Complex.exp_add]; ring

/-- The value at level 1 of two numbers without turns. If one of them is 0, its
logarithm is an absolute infinity and the result is a zero. -/
noncomputable def val1 (hb : 0 < b) (s t : ℂ) : ℂ :=
  open Classical in if h : s ≠ 0 ∧ t ≠ 0 then (mul1 hb (num s h.1) (num t h.2)).val else 0

theorem val1_eq (hb : 0 < b) (h1 : b ≠ 1) (s t : ℂ) : val1 hb s t = s * t := by
  classical
  unfold val1
  by_cases h : s ≠ 0 ∧ t ≠ 0
  · rw [dif_pos h, mul1_val hb h1, num_val, num_val]
  · rw [dif_neg h]
    by_cases hs : s = 0
    · rw [hs, zero_mul]
    · have ht : t = 0 := by
        by_contra ht; exact h ⟨hs, ht⟩
      rw [ht, mul_zero]

/-- Level 2: `x M(b,2) y = E(log_b x M(b,1) log_b y)`. -/
noncomputable def mul2 (hb : 0 < b) (x y : Obj) : Obj :=
  expT hb 0 (val1 hb (logT b 0 x) (logT b 0 y))

theorem mul2_eq (hb : 0 < b) (h1 : b ≠ 1) (x y : Obj) :
    mul2 hb x y = expT hb 0 (logT b 0 x * logT b 0 y) := by
  unfold mul2; rw [val1_eq hb h1]

/-- The logarithm is a bijection from the objects in whole form onto `ℂ`. -/
noncomputable def logEquiv (hb : 0 < b) (h1 : b ≠ 1) : Whole ≃ ℂ where
  toFun x := logT b 0 x.1
  invFun z := ⟨expT hb 0 z, expT_whole hb 0 z⟩
  left_inv x := Subtype.ext ((expT_logT_iff hb h1 x.1).2 x.2)
  right_inv z := logT_expT hb h1 z

/-- With the turns stored, the objects in whole form are a field, with level 1 as
addition and level 2 as multiplication. Its zero is the number 1, its unit is `b`, and
the logarithm is an isomorphism onto `ℂ`. -/
theorem whole_field (hb : 0 < b) (h1 : b ≠ 1) :
    ∃ F : Field Whole, letI := F
      (∀ x y : Whole, (x + y).1 = mul1 hb x.1 y.1) ∧
      (∀ x y : Whole, (x * y).1 = mul2 hb x.1 y.1) ∧
      (0 : Whole).1 = num 1 one_ne_zero ∧
      (1 : Whole).1 = num (b : ℂ) (Complex.ofReal_ne_zero.2 hb.ne') ∧
      ∃ f : Whole ≃+* ℂ, ∀ x, f x = logT b 0 x.1 := by
  refine ⟨(logEquiv hb h1).field, ?_, ?_, ?_, ?_, ?_⟩
  · intro x y; rfl
  · intro x y; exact (mul2_eq hb h1 x.1 y.1).symm
  · show expT hb 0 0 = _
    refine whole_ext (expT_whole hb _ _) (num_whole _ _) ?_ ?_
    · show b ^ (0 : ℂ).re = ‖(1 : ℂ)‖
      rw [Complex.zero_re, Real.rpow_zero, norm_one]
    · rw [expT_angle, num_angle, Complex.arg_one, Complex.zero_im]; push_cast; ring
  · show expT hb 0 1 = _
    refine whole_ext (expT_whole hb _ _) (num_whole _ _) ?_ ?_
    · show b ^ (1 : ℂ).re = ‖(b : ℂ)‖
      rw [Complex.one_re, Real.rpow_one, Complex.norm_real, Real.norm_of_nonneg hb.le]
    · rw [expT_angle, num_angle, Complex.arg_ofReal_of_nonneg hb.le, Complex.one_im]
      push_cast; ring
  · letI := (logEquiv hb h1).field
    exact ⟨(logEquiv hb h1).ringEquiv, fun x => rfl⟩

/-- `(-1) M(b,1) (-1)` is the number 1 with one complete turn, and not the object 1. -/
theorem neg_one_mul1 (hb : 0 < b) (h1 : b ≠ 1) :
    (mul1 hb (ofAngle 1 one_pos Real.pi) (ofAngle 1 one_pos Real.pi)).val = 1 ∧
    (mul1 hb (ofAngle 1 one_pos Real.pi) (ofAngle 1 one_pos Real.pi)).v = 1 ∧
    mul1 hb (ofAngle 1 one_pos Real.pi) (ofAngle 1 one_pos Real.pi) ≠ num 1 one_ne_zero := by
  obtain ⟨e1, e2, e3⟩ := mul1_spec hb h1 (ofAngle 1 one_pos Real.pi) (ofAngle 1 one_pos Real.pi)
  rw [ofAngle_angle] at e2
  have hp := Real.pi_pos
  have key : mul1 hb (ofAngle 1 one_pos Real.pi) (ofAngle 1 one_pos Real.pi) =
      ofPolar 1 0 1 one_pos (by linarith) hp.le := by
    refine whole_ext e3 ⟨1, by show (1 : ℝ) = ((1 : ℤ) : ℝ); norm_num⟩ ?_ ?_
    · rw [e1]; exact one_mul 1
    · rw [e2]; show _ = 0 + 2 * Real.pi * 1; ring
  rw [key]
  refine ⟨?_, rfl, fun h => ?_⟩
  · rw [← num_val 1 one_ne_zero]
    refine (val_eq_iff _ _).2 ⟨norm_one.symm, 1, ?_⟩
    rw [num_angle, Complex.arg_one]
    show 0 + 2 * Real.pi * 1 = _
    push_cast; ring
  · have : (1 : ℝ) = 0 := congrArg Obj.v h
    exact one_ne_zero this

/-- Level 1 does not see the turns: the value depends only on the values. -/
theorem mul1_congr (hb : 0 < b) (h1 : b ≠ 1) {x x' y y' : Obj} (hx : x.val = x'.val)
    (hy : y.val = y'.val) : (mul1 hb x y).val = (mul1 hb x' y').val := by
  rw [mul1_val hb h1, mul1_val hb h1, hx, hy]

/-- Level 2 sees the turns: with `b = e`, `-1` and `-1` with one more turn, operated
with `e^(1/2)`, give `i` and `-i`. -/
theorem mul2_sees_turns : ∃ x x' y : Obj, x.val = x'.val ∧
    (mul2 (Real.exp_pos 1) x y).val = Complex.I ∧
    (mul2 (Real.exp_pos 1) x' y).val = -Complex.I := by
  have h1 : Real.exp 1 ≠ 1 := (Real.one_lt_exp_iff.2 one_pos).ne'
  have key : ∀ t : ℝ, (mul2 (Real.exp_pos 1) (ofAngle 1 one_pos t)
      (ofAngle (Real.exp (1/2)) (Real.exp_pos _) 0)).val =
      Complex.exp ((t / 2 : ℝ) * Complex.I) := by
    intro t
    have e : logT (Real.exp 1) 0 (ofAngle 1 one_pos t) *
        logT (Real.exp 1) 0 (ofAngle (Real.exp (1/2)) (Real.exp_pos _) 0) =
        ((t / 2 : ℝ) : ℂ) * Complex.I := by
      have e1 : logT (Real.exp 1) 0 (ofAngle 1 one_pos t) = ⟨0, t⟩ := by
        apply Complex.ext
        · show Real.logb (Real.exp 1) 1 = 0
          exact Real.logb_one
        · show ((ofAngle 1 one_pos t).angle + 2 * Real.pi * ((0 : ℤ) : ℝ)) / Real.log (Real.exp 1) = t
          rw [ofAngle_angle, Real.log_exp]; push_cast; ring
      have e2 : logT (Real.exp 1) 0 (ofAngle (Real.exp (1/2)) (Real.exp_pos _) 0) = ⟨1/2, 0⟩ := by
        apply Complex.ext
        · show Real.log (Real.exp (1/2)) / Real.log (Real.exp 1) = 1/2
          rw [Real.log_exp, Real.log_exp]; ring
        · show ((ofAngle (Real.exp (1/2)) (Real.exp_pos _) 0).angle +
            2 * Real.pi * ((0 : ℤ) : ℝ)) / Real.log (Real.exp 1) = 0
          rw [ofAngle_angle, Real.log_exp]; push_cast; ring
      rw [e1, e2]
      apply Complex.ext
      · simp
      · simp; ring
    rw [mul2_eq _ h1, e, expT_val, Complex.cpow_def_of_ne_zero
      (Complex.ofReal_ne_zero.2 (Real.exp_pos 1).ne'), ← Complex.ofReal_log (Real.exp_pos 1).le,
      Real.log_exp, Complex.ofReal_one, one_mul]
  refine ⟨ofAngle 1 one_pos Real.pi, ofAngle 1 one_pos (3 * Real.pi),
    ofAngle (Real.exp (1/2)) (Real.exp_pos _) 0, ?_, ?_, ?_⟩
  · refine (val_eq_iff _ _).2 ⟨rfl, -1, ?_⟩
    rw [ofAngle_angle, ofAngle_angle]; push_cast; ring
  · rw [key]; push_cast; exact Complex.exp_pi_div_two_mul_I
  · rw [key]
    have : ((3 * Real.pi / 2 : ℝ) : ℂ) * Complex.I =
        (Real.pi : ℂ) * Complex.I + (Real.pi : ℂ) / 2 * Complex.I := by push_cast; ring
    rw [this, Complex.exp_add, Complex.exp_pi_mul_I, Complex.exp_pi_div_two_mul_I]; ring

/-- In a ring, `1 + m = 0` and `m m = w` force `w = 1`: a product that adds the turns
is not the product of a ring in which `1 + (-1) = 0`. -/
theorem no_ring_with_turn {R : Type*} [Ring R] {m w : R} (h1 : 1 + m = 0) (h2 : m * m = w) :
    w = 1 := by
  have e : m = -1 := (neg_eq_of_add_eq_zero_right h1).symm
  rw [← h2, e, neg_one_mul, neg_neg]

end Marta

/-! ### Zeros with direction, absolute infinities and layered numbers, with real data

A computation of Section 10 may leave a coordinate undetermined, and its result has
several possible values. Here the exponential, the logarithm and the sum give the
set of the possible values. A result is equal to `x` when this set is `{x}`. -/

namespace Marta
open Set Obj

/-- `l` is the coordinate of an absolute infinity whose direction has the sine or
cosine `t`. -/
def Fits : Line → ℝ → Prop
  | .pinf, t => 0 < t
  | .ninf, t => t < 0
  | .num _, t => t = 0

/-- An absolute infinity: coordinates in `[-∞, +∞]`, angle `φ` and turns `v`, with a
direction that agrees with the coordinates. In particular one of them is infinite. -/
structure AInf where
  a : Line
  c : Line
  φ : ℝ
  v : ℝ
  φ_gt : -Real.pi < φ
  φ_le : φ ≤ Real.pi
  fits_a : Fits a (Real.cos (φ + 2 * Real.pi * v))
  fits_c : Fits c (Real.sin (φ + 2 * Real.pi * v))

noncomputable def AInf.angle (I : AInf) : ℝ := I.φ + 2 * Real.pi * I.v

theorem AInf.ext' {I J : AInf} (h1 : I.a = J.a) (h2 : I.c = J.c) (h3 : I.φ = J.φ) (h4 : I.v = J.v) :
    I = J := by
  cases I; cases J; dsimp only at h1 h2 h3 h4; subst h1; subst h2; subst h3; subst h4; rfl

theorem AInf.whole_ext {I J : AInf} (h1 : I.a = J.a) (h2 : I.c = J.c) (hI : ∃ m : ℤ, I.v = m)
    (hJ : ∃ m : ℤ, J.v = m) (h : I.angle = J.angle) : I = J := by
  obtain ⟨m, hm⟩ := hI
  obtain ⟨n, hn⟩ := hJ
  have h' : I.φ + 2 * Real.pi * I.v = J.φ + 2 * Real.pi * J.v := h
  rw [hm, hn] at h'
  have e : n - m = 0 := angle_unique I.φ_gt I.φ_le J.φ_gt J.φ_le (m := n - m) (by
    push_cast; linarith)
  have e' : n = m := by omega
  subst e'
  exact AInf.ext' h1 h2 (by linarith) (by rw [hm, hn])

/-- The absolute infinity in whole form with given coordinates and complete angle. -/
noncomputable def infOf (a c : Line) (t : ℝ) (ha : Fits a (Real.cos t)) (hc : Fits c (Real.sin t)) :
    AInf :=
  have e : toIocMod Real.two_pi_pos (-Real.pi) t +
      2 * Real.pi * (toIocDiv Real.two_pi_pos (-Real.pi) t : ℝ) = t := ofAngle_angle 1 one_pos t
  ⟨a, c, toIocMod Real.two_pi_pos (-Real.pi) t, toIocDiv Real.two_pi_pos (-Real.pi) t,
    (ofAngle 1 one_pos t).φ_gt, (ofAngle 1 one_pos t).φ_le, by rw [e]; exact ha, by rw [e]; exact hc⟩

theorem infOf_angle (a c : Line) (t : ℝ) (ha hc) : (infOf a c t ha hc).angle = t :=
  ofAngle_angle 1 one_pos t

theorem infOf_whole (a c : Line) (t : ℝ) (ha hc) : ∃ m : ℤ, (infOf a c t ha hc).v = m := ⟨_, rfl⟩

theorem fits_signInf (t : ℝ) : Fits (signInf t) t := by
  rcases lt_trichotomy t 0 with h | h | h
  · rw [signInf_ninf.2 h]; exact h
  · rw [signInf_num.2 ⟨h, rfl⟩]; exact h
  · rw [signInf_pinf.2 h]; exact h

/-- `∞ cos t + i ∞ sin t`, with complete angle `t`. -/
noncomputable def infAngle (t : ℝ) : AInf :=
  infOf (signInf (Real.cos t)) (signInf (Real.sin t)) t (fits_signInf _) (fits_signInf _)

/-- `+∞ + yi`, with the direction of its half-axis and no turns. -/
noncomputable def halfP (y : ℝ) : AInf :=
  ⟨.pinf, .num y, 0, 0, by linarith [Real.pi_pos], Real.pi_pos.le,
    by show 0 < Real.cos (0 + 2 * Real.pi * 0)
       rw [mul_zero, add_zero, Real.cos_zero]; exact one_pos,
    by show Real.sin (0 + 2 * Real.pi * 0) = 0
       rw [mul_zero, add_zero, Real.sin_zero]⟩

/-- `-∞ + yi`, with the direction of its half-axis and no turns. -/
noncomputable def halfN (y : ℝ) : AInf :=
  ⟨.ninf, .num y, Real.pi, 0, by linarith [Real.pi_pos], le_refl _,
    by show Real.cos (Real.pi + 2 * Real.pi * 0) < 0
       rw [mul_zero, add_zero, Real.cos_pi]; linarith,
    by show Real.sin (Real.pi + 2 * Real.pi * 0) = 0
       rw [mul_zero, add_zero, Real.sin_pi]⟩

theorem halfP_angle (y : ℝ) : (halfP y).angle = 0 := by
  show 0 + 2 * Real.pi * 0 = _; ring

theorem halfN_angle (y : ℝ) : (halfN y).angle = Real.pi := by
  show Real.pi + 2 * Real.pi * 0 = _; ring

theorem halfP_whole (y : ℝ) : ∃ m : ℤ, (halfP y).v = m := ⟨0, by
  show (0 : ℝ) = ((0 : ℤ) : ℝ)
  norm_num⟩

theorem halfN_whole (y : ℝ) : ∃ m : ℤ, (halfN y).v = m := ⟨0, by
  show (0 : ℝ) = ((0 : ℤ) : ℝ)
  norm_num⟩

theorem infAngle_zero : infAngle 0 = halfP 0 := by
  refine AInf.whole_ext ?_ ?_ (infOf_whole _ _ _ _ _) (halfP_whole _) ?_
  · show signInf (Real.cos 0) = .pinf
    rw [signInf_pinf, Real.cos_zero]; exact one_pos
  · show signInf (Real.sin 0) = .num 0
    rw [signInf_num, Real.sin_zero]; exact ⟨rfl, rfl⟩
  · rw [halfP_angle]; exact infOf_angle _ _ _ _ _

theorem infAngle_pi : infAngle Real.pi = halfN 0 := by
  refine AInf.whole_ext ?_ ?_ (infOf_whole _ _ _ _ _) (halfN_whole _) ?_
  · show signInf (Real.cos Real.pi) = .ninf
    rw [signInf_ninf, Real.cos_pi]; linarith
  · show signInf (Real.sin Real.pi) = .num 0
    rw [signInf_num, Real.sin_pi]; exact ⟨rfl, rfl⟩
  · rw [halfN_angle]; exact infOf_angle _ _ _ _ _

/-- The Marta complex numbers with real data: ordinary objects, the common zero, the
zeros `0_Θ` with a complete angle, and the absolute infinities. An undetermined zero is
represented by the set of the zeros that it can be. -/
inductive MC where
  | ord : Obj → MC
  | zero : MC
  | dzero : ℝ → MC
  | inf : AInf → MC

/-- The rectangular form, a point of the extended complex numbers. -/
def rect : MC → Point
  | .ord Z => ofC Z.val
  | .zero => ofC 0
  | .dzero _ => ofC 0
  | .inf I => (I.a, I.c)

def IsZero (u : MC) : Prop := u = .zero ∨ ∃ t, u = .dzero t

/-- A complex number as an element of the set, without turns. -/
noncomputable def ofNum (z : ℂ) : MC := open Classical in if h : z = 0 then .zero else .ord (num z h)

noncomputable def ofReal (x : ℝ) : MC := ofNum (x : ℂ)

theorem ofNum_zero : ofNum 0 = .zero := by unfold ofNum; rw [dif_pos rfl]

theorem ofNum_ne {z : ℂ} (h : z ≠ 0) : ofNum z = .ord (num z h) := by unfold ofNum; rw [dif_neg h]

theorem rect_ofNum (z : ℂ) : rect (ofNum z) = ofC z := by
  by_cases h : z = 0
  · rw [h, ofNum_zero]; rfl
  · rw [ofNum_ne h]; show ofC (num z h).val = _; rw [num_val]

theorem rect_inf_ne (I : AInf) (z : ℂ) : rect (.inf I) ≠ ofC z := by
  intro h
  have h1 : I.a = .num z.re := congrArg Prod.fst h
  have h2 : I.c = .num z.im := congrArg Prod.snd h
  have e1 := I.fits_a
  have e2 := I.fits_c
  rw [h1] at e1
  rw [h2] at e2
  have e1' : Real.cos (I.φ + 2 * Real.pi * I.v) = 0 := e1
  have e2' : Real.sin (I.φ + 2 * Real.pi * I.v) = 0 := e2
  have := Real.sin_sq_add_cos_sq (I.φ + 2 * Real.pi * I.v)
  rw [e1', e2'] at this; norm_num at this

theorem isZero_iff (u : MC) : IsZero u ↔ rect u = ofC 0 := by
  cases u with
  | ord Z =>
    constructor
    · rintro (h | ⟨t, h⟩) <;> exact absurd h nofun
    · intro h; exact absurd (ofC_injective h) Z.val_ne_zero
  | zero => exact ⟨fun _ => rfl, fun _ => Or.inl rfl⟩
  | dzero t => exact ⟨fun _ => rfl, fun _ => Or.inr ⟨t, rfl⟩⟩
  | inf I =>
    constructor
    · rintro (h | ⟨t, h⟩) <;> exact absurd h nofun
    · intro h; exact absurd h (rect_inf_ne I 0)

/-- Every point of the extended complex numbers is the rectangular form of an element. -/
theorem rect_surjective (p : Point) : ∃ u, rect u = p := by
  have hp := Real.pi_pos
  have mk : ∀ (a c : Line) (t : ℝ), Fits a (Real.cos t) → Fits c (Real.sin t) →
      ∃ u, rect u = (a, c) := fun a c t ha hc => ⟨.inf (infOf a c t ha hc), rfl⟩
  have c1 : 0 < Real.cos (Real.pi / 4) := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have s1 : 0 < Real.sin (Real.pi / 4) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have c3 : Real.cos (3 * Real.pi / 4) < 0 :=
    Real.cos_neg_of_pi_div_two_lt_of_lt (by linarith) (by linarith)
  have s3 : 0 < Real.sin (3 * Real.pi / 4) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  match p with
  | (.num a, .num c) => exact ⟨ofNum ⟨a, c⟩, rect_ofNum _⟩
  | (.pinf, .num y) => exact ⟨.inf (halfP y), rfl⟩
  | (.ninf, .num y) => exact ⟨.inf (halfN y), rfl⟩
  | (.num y, .pinf) =>
    exact mk _ _ (Real.pi / 2) Real.cos_pi_div_two (by
      show 0 < _
      rw [Real.sin_pi_div_two]; exact one_pos)
  | (.num y, .ninf) =>
    exact mk _ _ (-(Real.pi / 2)) (by
      show _ = _
      rw [Real.cos_neg, Real.cos_pi_div_two]) (by
      show _ < _
      rw [Real.sin_neg, Real.sin_pi_div_two]; linarith)
  | (.pinf, .pinf) => exact mk _ _ (Real.pi / 4) c1 s1
  | (.ninf, .pinf) => exact mk _ _ (3 * Real.pi / 4) c3 s3
  | (.pinf, .ninf) =>
    exact mk _ _ (-(Real.pi / 4)) (by show 0 < _; rw [Real.cos_neg]; exact c1)
      (by show _ < _; rw [Real.sin_neg]; linarith)
  | (.ninf, .ninf) =>
    exact mk _ _ (-(3 * Real.pi / 4)) (by show _ < _; rw [Real.cos_neg]; exact c3)
      (by show _ < _; rw [Real.sin_neg]; linarith)

/-! The exponential. -/

inductive Rad where
  | zero : Rad
  | fin (r : ℝ) (hr : 0 < r) : Rad
  | inf : Rad

variable {b : ℝ}

/-- The radius `b^a`, with `a` in `[-∞, +∞]`. -/
noncomputable def radius (hb : 0 < b) : Line → Rad
  | .num x => .fin (b ^ x) (Real.rpow_pos_of_pos hb x)
  | .ninf => if 1 < b then .zero else .inf
  | .pinf => if 1 < b then .inf else .zero

/-- The possible complete angles `c ln b`: any real number, if `c` is infinite. -/
noncomputable def angles (b : ℝ) : Line → Set ℝ
  | .num y => {Real.log b * y}
  | _ => univ

/-- The object with a given radius and complete angle, in whole form. -/
noncomputable def polar : Rad → ℝ → MC
  | .zero, t => .dzero t
  | .fin r hr, t => .ord (ofAngle r hr t)
  | .inf, t => .inf (infAngle t)

/-- The possible values of the exponential at a point. -/
noncomputable def expP (hb : 0 < b) (p : Point) : Set MC := polar (radius hb p.1) '' angles b p.2

/-- The exponential reads the rectangular form. -/
noncomputable def expM (hb : 0 < b) (u : MC) : Set MC := expP hb (rect u)

theorem angles_nonempty (b : ℝ) (l : Line) : (angles b l).Nonempty := by
  cases l with
  | num y => exact singleton_nonempty _
  | pinf => exact univ_nonempty
  | ninf => exact univ_nonempty

theorem expM_nonempty (hb : 0 < b) (u : MC) : (expM hb u).Nonempty := (angles_nonempty b _).image _

/-- The exponential of an element with a complex value. -/
theorem expM_of_value (hb : 0 < b) {u : MC} {z : ℂ} (h : rect u = ofC z) :
    expM hb u = {.ord (expT hb 0 z)} := by
  unfold expM; rw [h]
  show polar (.fin (b ^ z.re) _) '' {Real.log b * z.im} = _
  rw [image_singleton]
  show {MC.ord (ofAngle _ _ (Real.log b * z.im))} = {MC.ord (ofAngle _ _ (Real.log b * z.im + _))}
  rw [show Real.log b * z.im + 2 * Real.pi * ((0 : ℤ) : ℝ) = Real.log b * z.im by push_cast; ring]

theorem expM_ofReal (hb : 0 < b) (x : ℝ) : expM hb (ofReal x) = {ofReal (b ^ x)} := by
  have hp := Real.rpow_pos_of_pos hb x
  have hne : ((b ^ x : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hp.ne'
  rw [expM_of_value hb (u := ofReal x) (rect_ofNum (x : ℂ))]
  unfold ofReal
  rw [ofNum_ne hne]
  congr 2
  refine whole_ext (expT_whole hb _ _) (num_whole _ _) ?_ ?_
  · show b ^ x = ‖((b ^ x : ℝ) : ℂ)‖
    rw [Complex.norm_real, Real.norm_of_nonneg hp.le]
  · rw [expT_angle, num_angle, Complex.arg_ofReal_of_nonneg hp.le, Complex.ofReal_im]
    push_cast; ring

/-! The logarithm. -/

/-- `log_b ∞ + yi`. -/
noncomputable def logInfM (b y : ℝ) : AInf := if 1 < b then halfP y else halfN y

/-- `log_b 0 + yi`. -/
noncomputable def logZeroM (b y : ℝ) : AInf := if 1 < b then halfN y else halfP y

/-- The logarithm reads the polar form. For the common zero the angle, and with it the
imaginary part, is undetermined. -/
noncomputable def logM (b : ℝ) : MC → Set MC
  | .ord Z => {ofNum (logT b 0 Z)}
  | .zero => range fun t => .inf (logZeroM b (t / Real.log b))
  | .dzero t => {.inf (logZeroM b (t / Real.log b))}
  | .inf I => {.inf (logInfM b (I.angle / Real.log b))}

theorem logM_nonempty (b : ℝ) (u : MC) : (logM b u).Nonempty := by
  cases u with
  | ord Z => exact singleton_nonempty _
  | zero => exact range_nonempty _
  | dzero t => exact singleton_nonempty _
  | inf I => exact singleton_nonempty _

theorem logM_ofReal (hb : 0 < b) {x : ℝ} (hx : 0 < x) :
    logM b (ofReal x) = {ofReal (Real.logb b x)} := by
  unfold ofReal
  rw [ofNum_ne (Complex.ofReal_ne_zero.2 hx.ne')]
  show {ofNum _} = _
  congr 2
  apply Complex.ext
  · show Real.logb b ‖(x : ℂ)‖ = _
    rw [Complex.norm_real, Real.norm_of_nonneg hx.le, Complex.ofReal_re]
  · show ((num (x : ℂ) _).angle + 2 * Real.pi * ((0 : ℤ) : ℝ)) / Real.log b = _
    rw [num_angle, Complex.arg_ofReal_of_nonneg hx.le, Complex.ofReal_im]
    push_cast; rw [mul_zero, add_zero, zero_div]

/-- If a logarithm of `s` has a complex value `z`, then `s` is an ordinary object of
value `b^z`. -/
theorem value_of_logM (hb : 0 < b) (h1 : b ≠ 1) {s t : MC} {z : ℂ} (h : t ∈ logM b s)
    (ht : rect t = ofC z) : rect s = ofC ((b : ℂ) ^ z) := by
  cases s with
  | ord Z =>
    have e : t = ofNum (logT b 0 Z) := h
    rw [e, rect_ofNum] at ht
    rw [← ofC_injective ht, ← expT_val hb 0, expT_logT_val hb h1]; rfl
  | zero =>
    obtain ⟨y, rfl⟩ := h
    exact absurd ht (rect_inf_ne _ _)
  | dzero y =>
    have e : t = .inf _ := h
    rw [e] at ht; exact absurd ht (rect_inf_ne _ _)
  | inf I =>
    have e : t = .inf _ := h
    rw [e] at ht; exact absurd ht (rect_inf_ne _ _)

/-! Level 0. -/

/-- The angles allowed for a sum: `Θ_min - π < Θ < Θ_max + π`. -/
def Window (s t u : ℝ) : Prop := min s t - Real.pi < u ∧ u < max s t + Real.pi

theorem window_left (s t : ℝ) : Window s t s :=
  ⟨by linarith [min_le_left s t, Real.pi_pos], by linarith [le_max_left s t, Real.pi_pos]⟩

theorem window_right (s t : ℝ) : Window s t t :=
  ⟨by linarith [min_le_right s t, Real.pi_pos], by linarith [le_max_right s t, Real.pi_pos]⟩

/-- The possible sums of an ordinary object and an absolute infinity `J`: the
coordinates are added, and the direction is that of `J`. -/
def addInf (z : ℂ) (s : ℝ) (J : AInf) : Set MC :=
  {u | ∃ K : AInf, u = .inf K ∧ Line.add (.num z.re) J.a = some K.a ∧
    Line.add (.num z.im) J.c = some K.c ∧ (∃ m : ℤ, K.v = m) ∧
    (∃ m : ℤ, K.angle = J.angle + m * (2 * Real.pi)) ∧ Window s J.angle K.angle}

/-- Level 0: the possible values of a sum. The sum of two absolute infinities is given
only when no axis has `∞ - ∞`; otherwise this set is empty, and the case is not
treated here. -/
noncomputable def addM : MC → MC → Set MC
  | .zero, y => {y}
  | x, .zero => {x}
  | .dzero s, .dzero t => open Classical in if s = t then {.dzero s} else range .dzero
  | .dzero _, y => {y}
  | x, .dzero _ => {x}
  | .ord Z, .ord W => open Classical in if Z.val + W.val = 0 then {.zero} else
      {u | ∃ X : Obj, u = .ord X ∧ X.IsWhole ∧ X.val = Z.val + W.val ∧
        Window Z.angle W.angle X.angle}
  | .ord Z, .inf J => addInf Z.val Z.angle J
  | .inf I, .ord W => addInf W.val W.angle I
  | .inf I, .inf J => {u | ∃ K : AInf, u = .inf K ∧ Line.add I.a J.a = some K.a ∧
      Line.add I.c J.c = some K.c ∧ (∃ m : ℤ, K.v = m) ∧ Window I.angle J.angle K.angle}

/-- The set of the possible angles of a sum of two ordinary objects is not empty. -/
theorem junction_nonempty (Z W : Obj) (h : Z.val + W.val ≠ 0) :
    ∃ X : Obj, X.IsWhole ∧ X.val = Z.val + W.val ∧ Window Z.angle W.angle X.angle := by
  have hp := Real.pi_pos
  by_cases e : Z.angle = W.angle
  · refine ⟨ofAngle (Z.r + W.r) (add_pos Z.r_pos W.r_pos) Z.angle, ofAngle_whole _ _ _, ?_, ?_⟩
    · rw [val_eq, val_eq, val_eq, ofAngle_angle, ← e]
      show ((Z.r + W.r : ℝ) : ℂ) * _ = _
      push_cast; ring
    · rw [ofAngle_angle]; exact window_left _ _
  · have hlt : min Z.angle W.angle < max Z.angle W.angle := min_lt_max.2 e
    have hm := toIocMod_mem_Ioc Real.two_pi_pos (min Z.angle W.angle - Real.pi)
      (Complex.arg (Z.val + W.val))
    have hd := toIocMod_add_toIocDiv_zsmul Real.two_pi_pos (min Z.angle W.angle - Real.pi)
      (Complex.arg (Z.val + W.val))
    rw [zsmul_eq_mul] at hd
    refine ⟨ofAngle ‖Z.val + W.val‖ (norm_pos_iff.2 h) (toIocMod Real.two_pi_pos
      (min Z.angle W.angle - Real.pi) (Complex.arg (Z.val + W.val))), ofAngle_whole _ _ _, ?_, ?_⟩
    · refine Eq.trans ((val_eq_iff _ (num _ h)).2 ⟨rfl, -toIocDiv Real.two_pi_pos
        (min Z.angle W.angle - Real.pi) (Complex.arg (Z.val + W.val)), ?_⟩) (num_val _ h)
      rw [ofAngle_angle, num_angle]; push_cast; linarith
    · rw [ofAngle_angle]; exact ⟨hm.1, by linarith [hm.2]⟩

theorem fits_add {l : Line} {t : ℝ} (x : ℝ) (h : Fits l t) :
    ∃ l', Line.add (.num x) l = some l' ∧ Fits l' t := by
  cases l with
  | num y => exact ⟨_, rfl, h⟩
  | pinf => exact ⟨_, rfl, h⟩
  | ninf => exact ⟨_, rfl, h⟩

theorem addInf_nonempty (z : ℂ) (s : ℝ) (J : AInf) : (addInf z s J).Nonempty := by
  obtain ⟨a, ha, fa⟩ := fits_add z.re J.fits_a
  obtain ⟨c, hc, fc⟩ := fits_add z.im J.fits_c
  have fa : Fits a (Real.cos J.angle) := fa
  have fc : Fits c (Real.sin J.angle) := fc
  refine ⟨_, infOf a c J.angle fa fc, rfl, ha, hc, infOf_whole _ _ _ _ _, ⟨0, ?_⟩, ?_⟩
  · rw [infOf_angle]; push_cast; ring
  · rw [infOf_angle]; exact window_right _ _

theorem addM_ord_nonempty (Z : Obj) (v : MC) : (addM (.ord Z) v).Nonempty := by
  classical
  cases v with
  | ord W =>
    show (ite _ _ _ : Set MC).Nonempty
    by_cases h : Z.val + W.val = 0
    · rw [if_pos h]; exact singleton_nonempty _
    · rw [if_neg h]
      obtain ⟨X, h1, h2, h3⟩ := junction_nonempty Z W h
      exact ⟨_, X, rfl, h1, h2, h3⟩
  | zero => exact singleton_nonempty _
  | dzero t => exact singleton_nonempty _
  | inf J => exact addInf_nonempty _ _ _

/-- The value of a sum is the sum of the values. -/
theorem addM_ord_value {Z : Obj} {v s : MC} {z : ℂ} (h : s ∈ addM (.ord Z) v) (hs : rect s = ofC z) :
    ∃ w, rect v = ofC w ∧ Z.val + w = z := by
  classical
  cases v with
  | ord W =>
    refine ⟨W.val, rfl, ?_⟩
    have h' : s ∈ (ite _ _ _ : Set MC) := h
    by_cases h0 : Z.val + W.val = 0
    · rw [if_pos h0] at h'
      have e : s = .zero := h'
      rw [e] at hs
      rw [h0]; exact ofC_injective hs
    · rw [if_neg h0] at h'
      obtain ⟨X, rfl, _, e, _⟩ := h'
      rw [← e]; exact ofC_injective hs
  | zero =>
    have e : s = .ord Z := h
    rw [e] at hs
    exact ⟨0, rfl, by rw [add_zero]; exact ofC_injective hs⟩
  | dzero t =>
    have e : s = .ord Z := h
    rw [e] at hs
    exact ⟨0, rfl, by rw [add_zero]; exact ofC_injective hs⟩
  | inf J =>
    obtain ⟨K, rfl, _⟩ := h
    exact absurd hs (rect_inf_ne _ _)

theorem addM_ord_zero (Z : Obj) {v : MC} (h : IsZero v) : addM (.ord Z) v = {.ord Z} := by
  rcases h with rfl | ⟨t, rfl⟩ <;> rfl

/-! Iterates of functions with several possible values. -/

/-- `k` applications. -/
def iterS {α : Type*} (f : α → Set α) : Nat → α → Set α
  | 0, x => {x}
  | k+1, x => ⋃ y ∈ f x, iterS f k y

theorem iterS_of_eq {α : Type*} {f : α → Set α} {x y : α} (h : f x = {y}) (k : Nat) :
    iterS f (k+1) x = iterS f k y := by
  show ⋃ z ∈ f x, iterS f k z = _
  rw [h, biUnion_singleton]

theorem iterS_nonempty {α : Type*} {f : α → Set α} (hf : ∀ x, (f x).Nonempty) (k : Nat) :
    ∀ x, (iterS f k x).Nonempty := by
  induction k with
  | zero => intro x; exact singleton_nonempty _
  | succ k ih =>
    intro x
    obtain ⟨y, hy⟩ := hf x
    obtain ⟨z, hz⟩ := ih y
    exact ⟨z, mem_biUnion hy hz⟩

theorem bind_assoc_set {α β γ : Type*} (A : Set α) (G : α → Set β) (H : β → Set γ) :
    (⋃ s ∈ ⋃ a ∈ A, G a, H s) = ⋃ a ∈ A, ⋃ s ∈ G a, H s := by
  ext w
  simp only [mem_iUnion, exists_prop]
  constructor
  · rintro ⟨s, ⟨a, ha, hs⟩, hw⟩; exact ⟨a, ha, s, hs, hw⟩
  · rintro ⟨a, ha, s, hs, hw⟩; exact ⟨s, ⟨a, ha, hs⟩, hw⟩

theorem iterS_succ {α : Type*} (f : α → Set α) (k : Nat) :
    ∀ x, iterS f (k+1) x = ⋃ y ∈ iterS f k x, f y := by
  induction k with
  | zero =>
    intro x
    show (⋃ y ∈ f x, ({y} : Set α)) = ⋃ y ∈ ({x} : Set α), f y
    rw [biUnion_singleton, biUnion_of_singleton]
  | succ k ih =>
    intro x
    show (⋃ y ∈ f x, iterS f (k+1) y) = ⋃ y ∈ ⋃ z ∈ f x, iterS f k z, f y
    rw [bind_assoc_set]
    exact iUnion₂_congr fun y _ => ih y

theorem iterExpM_ofReal (hb : 0 < b) (k : Nat) : ∀ x : ℝ,
    iterS (expM hb) k (ofReal x) = {ofReal (iter (fun t : ℝ => b ^ t) k x)} := by
  induction k with
  | zero => intro x; rfl
  | succ k ih =>
    intro x
    rw [iterS_of_eq (expM_ofReal hb x), ih, iter_add _ k 1 x]; rfl

theorem iterLogM_ofReal (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (x : ℝ) :
    iterS (logM b) k (ofReal (iter (fun t : ℝ => b ^ t) k x)) = {ofReal x} := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have e : logM b (ofReal (iter (fun t : ℝ => b ^ t) (k+1) x)) =
        {ofReal (iter (fun t : ℝ => b ^ t) k x)} := by
      show logM b (ofReal (b ^ iter (fun t : ℝ => b ^ t) k x)) = _
      rw [logM_ofReal hb (Real.rpow_pos_of_pos hb _), Real.logb_rpow hb h1]
    rw [iterS_of_eq e, ih]

/-- If `k` logarithms of `s` can give the real number `x`, then `s` has the value
`P_k (x)`. -/
theorem value_of_iterLogM (hb : 0 < b) (h1 : b ≠ 1) (x : ℝ) (k : Nat) : ∀ s : MC,
    ofReal x ∈ iterS (logM b) k s → rect s = ofC ((iter (fun t : ℝ => b ^ t) k x : ℝ) : ℂ) := by
  induction k with
  | zero =>
    intro s h
    have e : ofReal x = s := h
    rw [← e]; exact rect_ofNum _
  | succ k ih =>
    intro s h
    obtain ⟨t, ht, h'⟩ := mem_iUnion₂.1 h
    rw [value_of_logM hb h1 ht (ih t h')]
    congr 1
    exact (Complex.ofReal_cpow hb.le _).symm

/-! The negative levels and the exact neutral elements. -/

/-- The possible values of `x M(b,-k) y = L_k (P_k (x) + P_k (y))`. -/
noncomputable def opM (hb : 0 < b) (k : Nat) (x y : MC) : Set MC :=
  ⋃ u ∈ iterS (expM hb) k x, ⋃ v ∈ iterS (expM hb) k y, ⋃ s ∈ addM u v, iterS (logM b) k s

/-- `h` is an exact neutral element for the reals at level `-k`. -/
def ExactNeutral (hb : 0 < b) (k : Nat) (h : MC) : Prop :=
  ∀ x : ℝ, opM hb k (ofReal x) h = {ofReal x}

theorem opM_ofReal (hb : 0 < b) (k : Nat) (x : ℝ) (h : MC) : opM hb k (ofReal x) h =
    ⋃ v ∈ iterS (expM hb) k h, ⋃ s ∈ addM (ofReal (iter (fun t : ℝ => b ^ t) k x)) v,
      iterS (logM b) k s := by
  unfold opM; rw [iterExpM_ofReal, biUnion_singleton]

theorem ofReal_pos {x : ℝ} (hx : 0 < x) :
    ofReal x = .ord (num (x : ℂ) (Complex.ofReal_ne_zero.2 hx.ne')) := ofNum_ne _

/-- `h` is an exact neutral element at level `-k` if and only if `P_k (h)` is a zero. -/
theorem exactNeutral_iff_zero (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) (h : MC) :
    ExactNeutral hb k h ↔ ∀ v ∈ iterS (expM hb) k h, IsZero v := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have pos : ∀ x : ℝ, 0 < iter (fun t : ℝ => b ^ t) (j+1) x := fun x => Real.rpow_pos_of_pos hb _
  constructor
  · intro hn v hv
    have h0 := hn 0
    rw [opM_ofReal, ofReal_pos (pos 0)] at h0
    obtain ⟨s, hs⟩ := addM_ord_nonempty
      (num ((iter (fun t : ℝ => b ^ t) (j+1) 0 : ℝ) : ℂ) (Complex.ofReal_ne_zero.2 (pos 0).ne')) v
    obtain ⟨y, hy⟩ := iterS_nonempty (logM_nonempty b) (j+1) s
    have e : y ∈ ({ofReal 0} : Set MC) := by
      rw [← h0]; exact mem_biUnion hv (mem_biUnion hs hy)
    have e' : y = ofReal 0 := e
    rw [e'] at hy
    obtain ⟨w, hw, ew⟩ := addM_ord_value hs (value_of_iterLogM hb h1 0 (j+1) s hy)
    rw [num_val] at ew
    have w0 : w = 0 := by
      have := ew
      rwa [add_eq_left] at this
    rw [isZero_iff, hw, w0]
  · intro hz x
    rw [opM_ofReal]
    obtain ⟨v0, hv0⟩ := iterS_nonempty (expM_nonempty hb) (j+1) h
    have e : ∀ v ∈ iterS (expM hb) (j+1) h,
        (⋃ s ∈ addM (ofReal (iter (fun t : ℝ => b ^ t) (j+1) x)) v, iterS (logM b) (j+1) s) =
          {ofReal x} := by
      intro v hv
      rw [ofReal_pos (pos x), addM_ord_zero _ (hz v hv), biUnion_singleton, ← ofReal_pos (pos x)]
      exact iterLogM_ofReal hb h1 (j+1) x
    rw [iUnion₂_congr e]
    exact biUnion_const ⟨v0, hv0⟩ _

/-- No complex number other than 0 is taken to 0 by exponentials. -/
theorem not_root_ofC (hb : 0 < b) {z : ℂ} (hz : z ≠ 0) (k : Nat) : ¬ Root b k (ofC z) := by
  intro h
  cases k with
  | zero => exact hz (ofC_injective (Option.some.inj h))
  | succ k =>
    obtain ⟨w, hw⟩ := iterExp_ofC b k z
    have h' : iterO (extExp b) (k+1) (ofC z) = some (ofC 0) := h
    rw [iterO_succ, hw] at h'
    exact cpow_ne_zero_base hb w (ofC_injective (Option.some.inj h'))

/-- Where the exponential of the extended complex numbers has a value, it is the
rectangular form of every possible value here. -/
theorem rect_expP (hb : 0 < b) {p v : Point} (h : extExp b p = some v) {u : MC}
    (hu : u ∈ expP hb p) : rect u = v := by
  obtain ⟨t, ht, rfl⟩ := hu
  match p, h, ht with
  | (.num a, .num c), h, ht =>
    have e := expM_of_value hb (u := ofNum ⟨a, c⟩) (rect_ofNum _)
    have m : polar (radius hb (.num a)) t ∈ expM hb (ofNum ⟨a, c⟩) := by
      unfold expM; rw [rect_ofNum]; exact ⟨t, ht, rfl⟩
    rw [e] at m
    have m' : polar (radius hb (.num a)) t = _ := m
    show rect (polar (radius hb (.num a)) t) = v
    rw [m']
    show ofC _ = v
    rw [expT_val]; exact Option.some.inj h
  | (.ninf, c), h, ht =>
    by_cases hb1 : 1 < b
    · have e : extExp b (.ninf, c) = some (ofC 0) := if_pos hb1
      have r : radius hb .ninf = .zero := if_pos hb1
      show rect (polar (radius hb .ninf) t) = v
      rw [r]; rw [e] at h; exact Option.some.inj h
    · have e : extExp b (.ninf, c) = expInf b c := if_neg hb1
      have r : radius hb .ninf = .inf := if_neg hb1
      show rect (polar (radius hb .ninf) t) = v
      rw [r]; rw [e] at h
      obtain ⟨y, rfl, rfl⟩ := expInf_eq h
      have ht' : t = Real.log b * y := ht
      rw [ht']; rfl
  | (.pinf, c), h, ht =>
    by_cases hb1 : 1 < b
    · have e : extExp b (.pinf, c) = expInf b c := if_pos hb1
      have r : radius hb .pinf = .inf := if_pos hb1
      show rect (polar (radius hb .pinf) t) = v
      rw [r]; rw [e] at h
      obtain ⟨y, rfl, rfl⟩ := expInf_eq h
      have ht' : t = Real.log b * y := ht
      rw [ht']; rfl
    · have e : extExp b (.pinf, c) = some (ofC 0) := if_neg hb1
      have r : radius hb .pinf = .zero := if_neg hb1
      show rect (polar (radius hb .pinf) t) = v
      rw [r]; rw [e] at h; exact Option.some.inj h

/-- With an infinite radius and an undetermined angle, one possible value is a corner
whose exponential is again undetermined. -/
theorem bad_corner (b : ℝ) : ∃ t : ℝ, ∀ k, ¬ Root b k (rect (.inf (infAngle t))) := by
  have hp := Real.pi_pos
  have key : ∀ t : ℝ, (∃ l, rect (.inf (infAngle t)) = (l, .pinf) ∧ extExp b (l, .pinf) = none) →
      ∀ k, ¬ Root b k (rect (.inf (infAngle t))) := by
    rintro t ⟨l, h1, h2⟩ k hk
    cases k with
    | zero => exact rect_inf_ne _ 0 (Option.some.inj hk)
    | succ k =>
      obtain ⟨v, hv, _⟩ := (root_succ b k _).1 hk
      rw [h1, h2] at hv; exact absurd hv nofun
  by_cases hb1 : 1 < b
  · refine ⟨Real.pi / 4, key _ ⟨.pinf, ?_, (if_pos hb1 : _ = expInf b .pinf)⟩⟩
    show (signInf _, signInf _) = _
    rw [signInf_pinf.2 (Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩),
      signInf_pinf.2 (Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith))]
  · refine ⟨3 * Real.pi / 4, key _ ⟨.ninf, ?_, (if_neg hb1 : _ = expInf b .pinf)⟩⟩
    show (signInf _, signInf _) = _
    rw [signInf_ninf.2 (Real.cos_neg_of_pi_div_two_lt_of_lt (by linarith) (by linarith)),
      signInf_pinf.2 (Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith))]

theorem expP_none (hb : 0 < b) {p : Point} (h : extExp b p = none) (k : Nat) :
    ∃ u ∈ expP hb p, ¬ Root b k (rect u) := by
  obtain ⟨t, ht⟩ := bad_corner b
  have fin : ∀ a : ℝ, ¬ Root b k (rect (polar (radius hb (.num a)) 0)) := fun a =>
    not_root_ofC hb (val_ne_zero _) k
  match p, h with
  | (.num a, .pinf), _ => exact ⟨_, ⟨0, trivial, rfl⟩, fin a⟩
  | (.num a, .ninf), _ => exact ⟨_, ⟨0, trivial, rfl⟩, fin a⟩
  | (.ninf, c), h =>
    by_cases hb1 : 1 < b
    · have e : extExp b (.ninf, c) = some (ofC 0) := if_pos hb1
      rw [e] at h; exact absurd h nofun
    · have e : extExp b (.ninf, c) = expInf b c := if_neg hb1
      have r : radius hb .ninf = .inf := if_neg hb1
      rw [e] at h
      have m : t ∈ angles b c := by
        cases c with
        | num y => exact absurd h nofun
        | pinf => trivial
        | ninf => trivial
      refine ⟨polar (radius hb .ninf) t, ⟨t, m, rfl⟩, ?_⟩
      rw [r]; exact ht k
  | (.pinf, c), h =>
    by_cases hb1 : 1 < b
    · have e : extExp b (.pinf, c) = expInf b c := if_pos hb1
      have r : radius hb .pinf = .inf := if_pos hb1
      rw [e] at h
      have m : t ∈ angles b c := by
        cases c with
        | num y => exact absurd h nofun
        | pinf => trivial
        | ninf => trivial
      refine ⟨polar (radius hb .pinf) t, ⟨t, m, rfl⟩, ?_⟩
      rw [r]; exact ht k
    · have e : extExp b (.pinf, c) = some (ofC 0) := if_neg hb1
      rw [e] at h; exact absurd h nofun

/-- `P_k (h)` is a zero if and only if `k` exponentials take the rectangular form of
`h` to 0 in the extended complex numbers. -/
theorem zeros_iff_root (hb : 0 < b) (k : Nat) : ∀ h : MC,
    (∀ v ∈ iterS (expM hb) k h, IsZero v) ↔ Root b k (rect h) := by
  induction k with
  | zero =>
    intro h
    constructor
    · intro H; exact congrArg some ((isZero_iff h).1 (H h rfl))
    · intro H v hv
      have e : v = h := hv
      rw [e]; exact (isZero_iff h).2 (Option.some.inj H)
  | succ k ih =>
    intro h
    have e : (∀ v ∈ iterS (expM hb) (k+1) h, IsZero v) ↔ ∀ u ∈ expM hb h, Root b k (rect u) := by
      constructor
      · intro H u hu; exact (ih u).1 fun v hv => H v (mem_biUnion hu hv)
      · intro H v hv
        obtain ⟨u, hu, hv'⟩ := mem_iUnion₂.1 hv
        exact (ih u).2 (H u hu) v hv'
    rw [e]
    cases hx : extExp b (rect h) with
    | none =>
      constructor
      · intro H
        obtain ⟨u, hu, hn⟩ := expP_none hb hx k
        exact absurd (H u hu) hn
      · intro H
        obtain ⟨v, hv, _⟩ := (root_succ b k _).1 H
        rw [hx] at hv; exact absurd hv nofun
    | some p =>
      rw [root_succ]
      constructor
      · intro H
        obtain ⟨u, hu⟩ := expM_nonempty hb h
        exact ⟨p, hx, by rw [← rect_expP hb hx hu]; exact H u hu⟩
      · rintro ⟨v, hv, hr⟩ u hu
        rw [rect_expP hb hv hu]; exact hr

/-- The exact neutral elements at the negative levels are the elements whose rectangular
form is neutral in the extended complex numbers: neither the turns nor the zeros with
direction give new ones. -/
theorem exactNeutral_iff (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) (h : MC) :
    ExactNeutral hb k h ↔ ExtNeutral b (-(k : Int)) (rect h) := by
  rw [exactNeutral_iff_zero hb h1 hk, zeros_iff_root, extNeutral_iff_root hb h1]

/-- For `b > 1`, exact neutral elements exist at the levels `-1` and `-2` only. -/
theorem exactNeutral_exists_of_one_lt (hb : 0 < b) (hb1 : 1 < b) {k : Nat} (hk : 1 ≤ k) :
    (∃ h, ExactNeutral hb k h) ↔ k ≤ 2 := by
  rw [← ext_neutral_exists_of_one_lt hb1 hk]
  constructor
  · rintro ⟨h, H⟩; exact ⟨_, (exactNeutral_iff hb hb1.ne' hk h).1 H⟩
  · rintro ⟨w, H⟩
    obtain ⟨h, rfl⟩ := rect_surjective w
    exact ⟨h, (exactNeutral_iff hb hb1.ne' hk h).2 H⟩

/-- For `0 < b < 1`, exact neutral elements exist at the levels `-1`, `-2` and `-3` only. -/
theorem exactNeutral_exists_of_lt_one (hb : 0 < b) (hb1 : b < 1) {k : Nat} (hk : 1 ≤ k) :
    (∃ h, ExactNeutral hb k h) ↔ k ≤ 3 := by
  rw [← ext_neutral_exists_of_lt_one hb hb1 hk]
  constructor
  · rintro ⟨h, H⟩; exact ⟨_, (exactNeutral_iff hb hb1.ne hk h).1 H⟩
  · rintro ⟨w, H⟩
    obtain ⟨h, rfl⟩ := rect_surjective w
    exact ⟨h, (exactNeutral_iff hb hb1.ne hk h).2 H⟩

/-! Level 1 of two numbers, one of which can be 0. -/

/-- The possible values of `x M(b,1) y = E(log_b x + log_b y)`. -/
noncomputable def lev1 (hb : 0 < b) (x y : MC) : Set MC :=
  ⋃ u ∈ logM b x, ⋃ v ∈ logM b y, ⋃ s ∈ addM u v, expM hb s

theorem logZeroM_a (b y : ℝ) : (logZeroM b y).a = if 1 < b then .ninf else .pinf := by
  unfold logZeroM; split <;> rfl

theorem logZeroM_c (b y : ℝ) : (logZeroM b y).c = .num y := by
  unfold logZeroM; split <;> rfl

/-- An element with real part `log_b 0` has a zero as its exponential. -/
theorem expM_of_logZero (hb : 0 < b) {u : MC} (h : (rect u).1 = if 1 < b then .ninf else .pinf)
    {w : MC} (hw : w ∈ expM hb u) : IsZero w := by
  obtain ⟨t, _, rfl⟩ := hw
  have r : radius hb (rect u).1 = .zero := by
    rw [h]
    by_cases hb1 : 1 < b
    · rw [if_pos hb1]; exact if_pos hb1
    · rw [if_neg hb1]; exact if_neg hb1
  rw [r]; exact Or.inr ⟨t, rfl⟩

theorem addInf_logZero {z : ℂ} {s y : ℝ} {u : MC} (h : u ∈ addInf z s (logZeroM b y)) :
    (rect u).1 = if 1 < b then .ninf else .pinf := by
  obtain ⟨K, rfl, ha, _⟩ := h
  rw [logZeroM_a] at ha
  show K.a = _
  by_cases hb1 : 1 < b
  · rw [if_pos hb1] at ha ⊢; exact (Option.some.inj ha).symm
  · rw [if_neg hb1] at ha ⊢; exact (Option.some.inj ha).symm

/-- Level 1 of two complex numbers without turns has always a value, and it is their
product, also when one of them is 0. This is the case that `val1` takes as a definition. -/
theorem lev1_value (hb : 0 < b) (h1 : b ≠ 1) (s t : ℂ) :
    (lev1 hb (ofNum s) (ofNum t)).Nonempty ∧
      ∀ w ∈ lev1 hb (ofNum s) (ofNum t), rect w = ofC (s * t) := by
  classical
  -- it is enough to know the sums of the logarithms
  have red : ∀ x y : MC, (∀ u ∈ logM b x, ∀ v ∈ logM b y, (addM u v).Nonempty) →
      (lev1 hb x y).Nonempty := by
    intro x y H
    obtain ⟨u, hu⟩ := logM_nonempty b x
    obtain ⟨v, hv⟩ := logM_nonempty b y
    obtain ⟨m, hm⟩ := H u hu v hv
    obtain ⟨w, hw⟩ := expM_nonempty hb m
    exact ⟨w, mem_biUnion hu (mem_biUnion hv (mem_biUnion hm hw))⟩
  have red0 : ∀ x y : MC, (∀ u ∈ logM b x, ∀ v ∈ logM b y, ∀ m ∈ addM u v,
      (rect m).1 = if 1 < b then .ninf else .pinf) → ∀ w ∈ lev1 hb x y, rect w = ofC 0 := by
    intro x y H w hw
    obtain ⟨u, hu, hw⟩ := mem_iUnion₂.1 hw
    obtain ⟨v, hv, hw⟩ := mem_iUnion₂.1 hw
    obtain ⟨m, hm, hw⟩ := mem_iUnion₂.1 hw
    exact (isZero_iff w).1 (expM_of_logZero hb (H u hu v hv m hm) hw)
  by_cases hs : s = 0
  · rw [hs, zero_mul, ofNum_zero]
    by_cases ht : t = 0
    · rw [ht, ofNum_zero]
      constructor
      · refine red _ _ ?_
        rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩
        by_cases hb1 : 1 < b
        · have e : ∀ y, logZeroM b y = halfN y := fun y => if_pos hb1
          simp only [e]
          exact ⟨_, halfN (p / Real.log b + q / Real.log b), rfl, rfl, rfl, halfN_whole _, by
            rw [halfN_angle, halfN_angle, halfN_angle]; exact window_left _ _⟩
        · have e : ∀ y, logZeroM b y = halfP y := fun y => if_neg hb1
          simp only [e]
          exact ⟨_, halfP (p / Real.log b + q / Real.log b), rfl, rfl, rfl, halfP_whole _, by
            rw [halfP_angle, halfP_angle, halfP_angle]; exact window_left _ _⟩
      · refine red0 _ _ ?_
        rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩ m ⟨K, rfl, ha, _⟩
        rw [logZeroM_a, logZeroM_a] at ha
        show K.a = _
        by_cases hb1 : 1 < b
        · rw [if_pos hb1] at ha ⊢; exact (Option.some.inj ha).symm
        · rw [if_neg hb1] at ha ⊢; exact (Option.some.inj ha).symm
    · rw [ofNum_ne ht]
      constructor
      · refine red _ _ ?_
        rintro _ ⟨p, rfl⟩ v hv
        have e : v = ofNum _ := hv
        rw [e]
        by_cases h0 : logT b 0 (num t ht) = 0
        · rw [h0, ofNum_zero]; exact singleton_nonempty _
        · rw [ofNum_ne h0]; exact addInf_nonempty _ _ _
      · refine red0 _ _ ?_
        rintro _ ⟨p, rfl⟩ v hv m hm
        have e : v = ofNum _ := hv
        rw [e] at hm
        by_cases h0 : logT b 0 (num t ht) = 0
        · rw [h0, ofNum_zero] at hm
          have e2 : m = .inf (logZeroM b (p / Real.log b)) := hm
          rw [e2]; exact logZeroM_a _ _
        · rw [ofNum_ne h0] at hm; exact addInf_logZero hm
  · rw [ofNum_ne hs]
    by_cases ht : t = 0
    · rw [ht, mul_zero, ofNum_zero]
      constructor
      · refine red _ _ ?_
        rintro u hu _ ⟨p, rfl⟩
        have e : u = ofNum _ := hu
        rw [e]
        by_cases h0 : logT b 0 (num s hs) = 0
        · rw [h0, ofNum_zero]; exact singleton_nonempty _
        · rw [ofNum_ne h0]; exact addInf_nonempty _ _ _
      · refine red0 _ _ ?_
        rintro u hu _ ⟨p, rfl⟩ m hm
        have e : u = ofNum _ := hu
        rw [e] at hm
        by_cases h0 : logT b 0 (num s hs) = 0
        · rw [h0, ofNum_zero] at hm
          have e2 : m = .inf (logZeroM b (p / Real.log b)) := hm
          rw [e2]; exact logZeroM_a _ _
        · rw [ofNum_ne h0] at hm; exact addInf_logZero hm
    · rw [ofNum_ne ht]
      have hbC : (b : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hb.ne'
      have ev : ∀ (z : ℂ) (hz : z ≠ 0), (b : ℂ) ^ logT b 0 (num z hz) = z := by
        intro z hz
        rw [← expT_val hb 0, expT_logT_val hb h1, num_val]
      have sumv : ∀ m ∈ addM (ofNum (logT b 0 (num s hs))) (ofNum (logT b 0 (num t ht))),
          rect m = ofC (logT b 0 (num s hs) + logT b 0 (num t ht)) := by
        intro m hm
        by_cases h0 : logT b 0 (num s hs) = 0
        · rw [h0, ofNum_zero] at hm
          have e : m = ofNum (logT b 0 (num t ht)) := hm
          rw [e, rect_ofNum, h0, zero_add]
        · rw [ofNum_ne h0] at hm
          by_cases h0' : logT b 0 (num t ht) = 0
          · rw [h0', ofNum_zero] at hm
            have e : m = .ord (num _ h0) := hm
            rw [e, h0', add_zero]
            show ofC (num _ h0).val = _
            rw [num_val]
          · rw [ofNum_ne h0'] at hm
            have hm' : m ∈ (ite _ _ _ : Set MC) := hm
            rw [num_val, num_val] at hm'
            by_cases h2 : logT b 0 (num s hs) + logT b 0 (num t ht) = 0
            · rw [if_pos h2] at hm'
              have e : m = .zero := hm'
              rw [e, h2]; rfl
            · rw [if_neg h2] at hm'
              obtain ⟨X, rfl, _, e, _⟩ := hm'
              show ofC X.val = _
              rw [e]
      constructor
      · refine red _ _ ?_
        intro u hu v hv
        have e : u = ofNum _ := hu
        rw [e]
        by_cases h0 : logT b 0 (num s hs) = 0
        · rw [h0, ofNum_zero]; exact singleton_nonempty _
        · rw [ofNum_ne h0]; exact addM_ord_nonempty _ _
      · intro w hw
        obtain ⟨u, hu, hw⟩ := mem_iUnion₂.1 hw
        obtain ⟨v, hv, hw⟩ := mem_iUnion₂.1 hw
        obtain ⟨m, hm, hw⟩ := mem_iUnion₂.1 hw
        have e1 : u = ofNum _ := hu
        have e2 : v = ofNum _ := hv
        rw [e1, e2] at hm
        rw [expM_of_value hb (sumv m hm)] at hw
        have e3 : w = .ord _ := hw
        rw [e3]
        show ofC _ = _
        rw [expT_val, Complex.cpow_add _ _ hbC, ev, ev]

/-! The layered numbers: a neutral element at every negative level. -/

/-- An element with one further datum, the origin: `base z` has an empty origin, and
`over z o` has the forms of `z` and the origin `o`. -/
inductive Lay where
  | base : MC → Lay
  | over : MC → Lay → Lay

namespace Lay

/-- The forms, without the origin. -/
def form : Lay → MC
  | base z => z
  | over z _ => z

/-- The number of nested origins. -/
def layer : Lay → Nat
  | base _ => 0
  | over _ o => layer o + 1

end Lay

open Lay

/-- The exponential returns the origin, if there is one. -/
noncomputable def expL (hb : 0 < b) : Lay → Set Lay
  | .base z => Lay.base '' expM hb z
  | .over _ o => {o}

/-- The logarithm without origins. -/
noncomputable def logL (b : ℝ) (w : Lay) : Set Lay := Lay.base '' logM b w.form

/-- The layered logarithm: it stores `w` as the origin when the exponential would not
return `w`. -/
noncomputable def logS (hb : 0 < b) (w : Lay) : Set Lay :=
  open Classical in
  (fun t => if expL hb (.base t) = {w} then Lay.base t else Lay.over t w) '' logM b w.form

/-- Level 0: a zero added to an element that is not a zero leaves it unchanged, origin
included. The other sums have an empty origin. -/
noncomputable def addL (u v : Lay) : Set Lay :=
  open Classical in
  if IsZero v.form ∧ ¬ IsZero u.form then {u}
  else if IsZero u.form ∧ ¬ IsZero v.form then {v}
  else Lay.base '' addM u.form v.form

/-- The operation of level `-k` with the logarithm without origins. -/
noncomputable def opL (hb : 0 < b) (k : Nat) (x y : Lay) : Set Lay :=
  ⋃ u ∈ iterS (expL hb) k x, ⋃ v ∈ iterS (expL hb) k y, ⋃ s ∈ addL u v, iterS (logL b) k s

/-- The operation of level `-k` with the layered logarithm. -/
noncomputable def opS (hb : 0 < b) (k : Nat) (x y : Lay) : Set Lay :=
  ⋃ u ∈ iterS (expL hb) k x, ⋃ v ∈ iterS (expL hb) k y, ⋃ s ∈ addL u v, iterS (logS hb) k s

theorem expL_logS (hb : 0 < b) {w y : Lay} (h : y ∈ logS hb w) : expL hb y = {w} := by
  classical
  obtain ⟨t, _, rfl⟩ := h
  show expL hb (ite _ _ _) = _
  by_cases e : expL hb (.base t) = {w}
  · rw [if_pos e, e]
  · rw [if_neg e]; rfl

theorem logS_nonempty (hb : 0 < b) (w : Lay) : (logS hb w).Nonempty := (logM_nonempty b _).image _

/-- `P_k (L*_k (w)) = w`, for every `w`. -/
theorem iterExpL_iterLogS (hb : 0 < b) (k : Nat) : ∀ {w y : Lay}, y ∈ iterS (logS hb) k w →
    iterS (expL hb) k y = {w} := by
  induction k with
  | zero =>
    intro w y h
    have e : y = w := h
    rw [e]; rfl
  | succ k ih =>
    intro w y h
    obtain ⟨t, ht, hy⟩ := mem_iUnion₂.1 h
    have e1 := ih hy
    rw [iterS_succ, e1, biUnion_singleton, expL_logS hb ht]

theorem expL_real (hb : 0 < b) (x : ℝ) :
    expL hb (.base (ofReal x)) = {.base (ofReal (b ^ x))} := by
  show Lay.base '' expM hb (ofReal x) = _
  rw [expM_ofReal, image_singleton]

theorem iterExpL_real (hb : 0 < b) (k : Nat) : ∀ x : ℝ, iterS (expL hb) k (.base (ofReal x)) =
    {.base (ofReal (iter (fun t : ℝ => b ^ t) k x))} := by
  induction k with
  | zero => intro x; rfl
  | succ k ih => intro x; rw [iterS_of_eq (expL_real hb x), ih, iter_add _ k 1 x]; rfl

theorem iterLogL_real (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (x : ℝ) :
    iterS (logL b) k (.base (ofReal (iter (fun t : ℝ => b ^ t) k x))) = {.base (ofReal x)} := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have e : logL b (.base (ofReal (iter (fun t : ℝ => b ^ t) (k+1) x))) =
        {.base (ofReal (iter (fun t : ℝ => b ^ t) k x))} := by
      show Lay.base '' logM b (ofReal (b ^ iter (fun t : ℝ => b ^ t) k x)) = _
      rw [logM_ofReal hb (Real.rpow_pos_of_pos hb _), Real.logb_rpow hb h1, image_singleton]
    rw [iterS_of_eq e, ih]

theorem iterLogS_real (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (x : ℝ) :
    iterS (logS hb) k (.base (ofReal (iter (fun t : ℝ => b ^ t) k x))) = {.base (ofReal x)} := by
  classical
  induction k with
  | zero => rfl
  | succ k ih =>
    have e : logS hb (.base (ofReal (iter (fun t : ℝ => b ^ t) (k+1) x))) =
        {.base (ofReal (iter (fun t : ℝ => b ^ t) k x))} := by
      show _ '' logM b (ofReal (b ^ iter (fun t : ℝ => b ^ t) k x)) = _
      rw [logM_ofReal hb (Real.rpow_pos_of_pos hb _), Real.logb_rpow hb h1, image_singleton]
      exact congrArg (fun z : Lay => ({z} : Set Lay)) (if_pos (expL_real hb _))
    rw [iterS_of_eq e, ih]

theorem not_isZero_ord (Z : Obj) : ¬ IsZero (.ord Z) := by
  rintro (h | ⟨t, h⟩) <;> exact absurd h nofun

theorem not_isZero_inf (I : AInf) : ¬ IsZero (.inf I) := by
  rintro (h | ⟨t, h⟩) <;> exact absurd h nofun

/-- If `o` is any zero, `L*_k (o)` is an exact neutral element for the reals at level
`-k`, for both operations. -/
theorem layered_neutral (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) {o h : Lay}
    (ho : IsZero o.form) (hh : h ∈ iterS (logS hb) k o) (x : ℝ) :
    opL hb k (.base (ofReal x)) h = {.base (ofReal x)} ∧
    opS hb k (.base (ofReal x)) h = {.base (ofReal x)} := by
  classical
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have pos : 0 < iter (fun t : ℝ => b ^ t) (j+1) x := Real.rpow_pos_of_pos hb _
  have e : addL (.base (ofReal (iter (fun t : ℝ => b ^ t) (j+1) x))) o =
      {.base (ofReal (iter (fun t : ℝ => b ^ t) (j+1) x))} := by
    refine if_pos ⟨ho, ?_⟩
    show ¬ IsZero (ofReal _)
    rw [ofReal_pos pos]; exact not_isZero_ord _
  constructor
  · unfold opL
    rw [iterExpL_real, biUnion_singleton, iterExpL_iterLogS hb _ hh, biUnion_singleton, e,
      biUnion_singleton, iterLogL_real hb h1]
  · unfold opS
    rw [iterExpL_real, biUnion_singleton, iterExpL_iterLogS hb _ hh, biUnion_singleton, e,
      biUnion_singleton, iterLogS_real hb h1]

/-- The layered neutral elements `I*_{-k}`, in closed form. -/
noncomputable def Istar (b : ℝ) : Nat → Lay
  | 0 => .base (.dzero 0)
  | 1 => .base (.inf (logZeroM b 0))
  | 2 => .base (.inf (if 1 < b then halfP (Real.pi / Real.log b) else halfN 0))
  | 3 => if 1 < b then .over (.inf (halfP 0)) (Istar b 2)
      else .base (.inf (halfN (Real.pi / Real.log b)))
  | k+4 => .over (.inf (if 1 < b then halfP 0 else halfN (Real.pi / Real.log b))) (Istar b (k+3))

theorem expL_inf_pos (hb : 0 < b) (hb1 : 1 < b) (y : ℝ) :
    expL hb (.base (.inf (halfP y))) = {.base (.inf (infAngle (Real.log b * y)))} := by
  show Lay.base '' (polar (radius hb .pinf) '' {Real.log b * y}) = _
  have r : radius hb .pinf = .inf := if_pos hb1
  rw [r, image_singleton, image_singleton]; rfl

theorem expL_inf_neg (hb : 0 < b) (hb1 : ¬ 1 < b) (y : ℝ) :
    expL hb (.base (.inf (halfN y))) = {.base (.inf (infAngle (Real.log b * y)))} := by
  show Lay.base '' (polar (radius hb .ninf) '' {Real.log b * y}) = _
  have r : radius hb .ninf = .inf := if_neg hb1
  rw [r, image_singleton, image_singleton]; rfl

theorem expL_logZero (hb : 0 < b) (y : ℝ) :
    expL hb (.base (.inf (logZeroM b y))) = {.base (.dzero (Real.log b * y))} := by
  show Lay.base '' (polar (radius hb (logZeroM b y).a) '' angles b (logZeroM b y).c) = _
  have r : radius hb (logZeroM b y).a = .zero := by
    rw [logZeroM_a]
    by_cases hb1 : 1 < b
    · rw [if_pos hb1]; exact if_pos hb1
    · rw [if_neg hb1]; exact if_neg hb1
  rw [r, logZeroM_c]
  show Lay.base '' (polar .zero '' {Real.log b * y}) = _
  rw [image_singleton, image_singleton]; rfl

theorem logS_inf (hb : 0 < b) {w : Lay} {I : AInf} (h : w.form = .inf I) (t : MC)
    (ht : t = .inf (logInfM b (I.angle / Real.log b))) :
    (expL hb (.base t) = {w} → logS hb w = {.base t}) ∧
    (expL hb (.base t) ≠ {w} → logS hb w = {.over t w}) := by
  classical
  have e : logM b w.form = {t} := by rw [h, ht]; rfl
  constructor
  · intro H
    unfold logS
    rw [e, image_singleton]
    show {ite _ _ _} = _
    rw [if_pos H]
  · intro H
    unfold logS
    rw [e, image_singleton]
    show {ite _ _ _} = _
    rw [if_neg H]

/-- Each layered neutral element is the layered logarithm of the one above it. -/
theorem logS_Istar (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) : logS hb (Istar b k) = {Istar b (k+1)} := by
  classical
  have hl : Real.log b ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hb h1
  have hp : Real.log b * (Real.pi / Real.log b) = Real.pi := mul_div_cancel₀ _ hl
  have h0 : logS hb (Istar b 0) = {Istar b 1} := by
    unfold logS
    show _ '' {MC.inf (logZeroM b (0 / Real.log b))} = _
    rw [image_singleton, zero_div]
    show {ite _ _ _} = _
    rw [if_pos (by rw [expL_logZero, mul_zero]; rfl)]; rfl
  by_cases hb1 : 1 < b
  · have L : ∀ y, logInfM b y = halfP y := fun y => if_pos hb1
    have I1 : Istar b 1 = .base (.inf (halfN 0)) := by
      show Lay.base (.inf (logZeroM b 0)) = _
      rw [show logZeroM b 0 = halfN 0 from if_pos hb1]
    have I2 : Istar b 2 = .base (.inf (halfP (Real.pi / Real.log b))) := by
      show Lay.base (.inf (ite _ _ _)) = _
      rw [if_pos hb1]
    have I3 : Istar b 3 = .over (.inf (halfP 0)) (Istar b 2) := if_pos hb1
    have I4 : ∀ j, Istar b (j+4) = .over (.inf (halfP 0)) (Istar b (j+3)) := by
      intro j
      show Lay.over (.inf (ite _ _ _)) _ = _
      rw [if_pos hb1]
    match k with
    | 0 => exact h0
    | 1 =>
      rw [I2]
      refine (logS_inf hb (w := Istar b 1) (I := halfN 0) (by rw [I1]; rfl) _
        (by rw [L, halfN_angle])).1 ?_
      rw [expL_inf_pos hb hb1, hp, infAngle_pi, I1]
    | 2 =>
      rw [I3]
      refine (logS_inf hb (w := Istar b 2) (I := halfP (Real.pi / Real.log b)) (by rw [I2]; rfl) _
        (by rw [L, halfP_angle, zero_div])).2 ?_
      rw [expL_inf_pos hb hb1, mul_zero, infAngle_zero, I2]
      intro h
      have e := Lay.base.inj (singleton_injective h)
      have e2 : (Line.num 0) = .num (Real.pi / Real.log b) := congrArg AInf.c (MC.inf.inj e)
      exact div_ne_zero Real.pi_pos.ne' hl (Line.num.inj e2).symm
    | 3 =>
      rw [I4 0]
      refine (logS_inf hb (w := Istar b 3) (I := halfP 0) (by rw [I3]; rfl) _
        (by rw [L, halfP_angle, zero_div])).2 ?_
      rw [expL_inf_pos hb hb1, I3]
      intro h; exact absurd (singleton_injective h) nofun
    | j+4 =>
      rw [I4 (j+1)]
      refine (logS_inf hb (w := Istar b (j+4)) (I := halfP 0) (by rw [I4]; rfl) _
        (by rw [L, halfP_angle, zero_div])).2 ?_
      rw [expL_inf_pos hb hb1, I4]
      intro h; exact absurd (singleton_injective h) nofun
  · have L : ∀ y, logInfM b y = halfN y := fun y => if_neg hb1
    have I1 : Istar b 1 = .base (.inf (halfP 0)) := by
      show Lay.base (.inf (logZeroM b 0)) = _
      rw [show logZeroM b 0 = halfP 0 from if_neg hb1]
    have I2 : Istar b 2 = .base (.inf (halfN 0)) := by
      show Lay.base (.inf (ite _ _ _)) = _
      rw [if_neg hb1]
    have I3 : Istar b 3 = .base (.inf (halfN (Real.pi / Real.log b))) := if_neg hb1
    have I4 : ∀ j, Istar b (j+4) =
        .over (.inf (halfN (Real.pi / Real.log b))) (Istar b (j+3)) := by
      intro j
      show Lay.over (.inf (ite _ _ _)) _ = _
      rw [if_neg hb1]
    match k with
    | 0 => exact h0
    | 1 =>
      rw [I2]
      refine (logS_inf hb (w := Istar b 1) (I := halfP 0) (by rw [I1]; rfl) _
        (by rw [L, halfP_angle, zero_div])).1 ?_
      rw [expL_inf_neg hb hb1, mul_zero, infAngle_zero, I1]
    | 2 =>
      rw [I3]
      refine (logS_inf hb (w := Istar b 2) (I := halfN 0) (by rw [I2]; rfl) _
        (by rw [L, halfN_angle])).1 ?_
      rw [expL_inf_neg hb hb1, hp, infAngle_pi, I2]
    | 3 =>
      rw [I4 0]
      refine (logS_inf hb (w := Istar b 3) (I := halfN (Real.pi / Real.log b)) (by rw [I3]; rfl) _
        (by rw [L, halfN_angle])).2 ?_
      rw [expL_inf_neg hb hb1, hp, infAngle_pi, I3]
      intro h
      have e := Lay.base.inj (singleton_injective h)
      have e2 : (Line.num 0) = .num (Real.pi / Real.log b) := congrArg AInf.c (MC.inf.inj e)
      exact div_ne_zero Real.pi_pos.ne' hl (Line.num.inj e2).symm
    | j+4 =>
      rw [I4 (j+1)]
      refine (logS_inf hb (w := Istar b (j+4)) (I := halfN (Real.pi / Real.log b))
        (by rw [I4]; rfl) _ (by rw [L, halfN_angle])).2 ?_
      rw [expL_inf_neg hb hb1, I4]
      intro h; exact absurd (singleton_injective h) nofun

theorem iterLogS_Istar (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) : ∀ j,
    iterS (logS hb) k (Istar b j) = {Istar b (j+k)} := by
  induction k with
  | zero => intro j; rfl
  | succ k ih =>
    intro j
    rw [iterS_of_eq (logS_Istar hb h1 j), ih]
    congr 2; omega

/-- `I*_{-k} = L*_k (0_0)`, the formula of the neutral elements continued to the
negative levels. -/
theorem Istar_eq (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) :
    iterS (logS hb) k (.base (.dzero 0)) = {Istar b k} := by
  have := iterLogS_Istar hb h1 k 0
  rwa [zero_add] at this

/-- The element `I*_{-k}` is an exact neutral element for the reals at level `-k`, at
every negative level. -/
theorem Istar_neutral (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) (x : ℝ) :
    opL hb k (.base (ofReal x)) (Istar b k) = {.base (ofReal x)} ∧
    opS hb k (.base (ofReal x)) (Istar b k) = {.base (ofReal x)} :=
  layered_neutral hb h1 hk (o := .base (.dzero 0)) (Or.inr ⟨0, rfl⟩)
    (by rw [Istar_eq hb h1]; rfl) x

/-- The ladder: `E(I*_{-k-1}) = I*_{-k}`. -/
theorem expL_Istar (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) : expL hb (Istar b (k+1)) = {Istar b k} :=
  expL_logS hb (by rw [logS_Istar hb h1]; rfl)

theorem iterExpL_Istar (hb : 0 < b) (h1 : b ≠ 1) (k j : Nat) :
    iterS (expL hb) k (Istar b (j+k)) = {Istar b j} :=
  iterExpL_iterLogS hb k (by rw [iterLogS_Istar hb h1]; rfl)

/-- `I*_{-k}` is idempotent at its own level. -/
theorem Istar_idempotent (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) :
    opS hb k (Istar b k) (Istar b k) = {Istar b k} := by
  classical
  have e := iterExpL_Istar hb h1 k 0
  rw [zero_add] at e
  have z : IsZero (Istar b 0).form := Or.inr ⟨0, rfl⟩
  have a : addL (Istar b 0) (Istar b 0) = {Istar b 0} := by
    unfold addL
    rw [if_neg (fun h => h.2 z), if_neg (fun h => h.2 z)]
    show Lay.base '' (ite _ _ _) = _
    rw [if_pos rfl, image_singleton]; rfl
  unfold opS
  rw [e, biUnion_singleton, biUnion_singleton, a, biUnion_singleton, iterLogS_Istar hb h1, zero_add]

/-- The layers for `b > 1`. -/
theorem Istar_layer_of_one_lt (hb1 : 1 < b) (k : Nat) : (Istar b k).layer = k - 2 := by
  have step : ∀ j, (Istar b (j+3)).layer = j + 1 := by
    intro j
    induction j with
    | zero =>
      have e : Istar b 3 = .over (.inf (halfP 0)) (Istar b 2) := if_pos hb1
      rw [e]; rfl
    | succ j ih =>
      show (Istar b (j+3)).layer + 1 = _
      rw [ih]
  match k with
  | 0 => rfl
  | 1 => rfl
  | 2 => rfl
  | j+3 => rw [step]; omega

/-- The layers for `0 < b < 1`. -/
theorem Istar_layer_of_lt_one (hb1 : b < 1) (k : Nat) : (Istar b k).layer = k - 3 := by
  have step : ∀ j, (Istar b (j+3)).layer = j := by
    intro j
    induction j with
    | zero =>
      have e : Istar b 3 = .base (.inf (halfN (Real.pi / Real.log b))) := if_neg (by linarith)
      rw [e]; rfl
    | succ j ih =>
      show (Istar b (j+3)).layer + 1 = _
      rw [ih]
  match k with
  | 0 => rfl
  | 1 => rfl
  | 2 => rfl
  | j+3 => rw [step]; omega

/-- For `b > 1` all the elements `I*_{-k}` with `k ≥ 3` have the forms of `+∞`. -/
theorem Istar_form_of_one_lt (hb1 : 1 < b) (k : Nat) : (Istar b (k+3)).form = .inf (halfP 0) := by
  cases k with
  | zero =>
    have e : Istar b 3 = .over (.inf (halfP 0)) (Istar b 2) := if_pos hb1
    rw [e]; rfl
  | succ k =>
    show MC.inf (ite _ _ _) = _
    rw [if_pos hb1]

/-- The elements `I*_{-k}` are all different. -/
theorem Istar_injective (hb : 0 < b) (h1 : b ≠ 1) : Function.Injective (Istar b) := by
  have key : ∀ m d, Istar b m ≠ Istar b (m + (d+1)) := by
    intro m d h
    have e1 := iterExpL_Istar hb h1 m 0
    have e2 := iterExpL_Istar hb h1 m (d+1)
    rw [zero_add] at e1
    rw [show d + 1 + m = m + (d+1) by omega, ← h, e1] at e2
    have e := singleton_injective e2
    have z : IsZero (Istar b (d+1)).form := by rw [← e]; exact Or.inr ⟨0, rfl⟩
    match d, z with
    | 0, z => exact not_isZero_inf _ z
    | 1, z => exact not_isZero_inf _ z
    | 2, z =>
      by_cases hb1 : 1 < b
      · rw [Istar_form_of_one_lt hb1 0] at z; exact not_isZero_inf _ z
      · have e : Istar b 3 = .base (.inf (halfN (Real.pi / Real.log b))) := if_neg hb1
        have z' : IsZero (Istar b 3).form := z
        rw [e] at z'; exact not_isZero_inf _ z'
    | j+3, z => exact not_isZero_inf _ z
  intro m n h
  rcases lt_trichotomy m n with hl | hl | hl
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hl
    exact absurd h (key m d)
  · exact hl
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hl
    exact absurd h.symm (key n d)

/-- A positive real number does not change `log_b 0`. -/
theorem addL_logZero (h1 : b ≠ 1) {r : ℝ} (hr : 0 < r) :
    addL (.base (ofReal r)) (Istar b 1) = {Istar b 1} := by
  classical
  have hp := Real.pi_pos
  unfold addL
  rw [if_neg (fun h => not_isZero_inf _ h.1), if_neg (by
    rintro ⟨h, _⟩
    have h' : IsZero (ofReal r) := h
    rw [ofReal_pos hr] at h'; exact not_isZero_ord _ h')]
  show Lay.base '' addM (ofReal r) (.inf (logZeroM b 0)) = {Lay.base (.inf (logZeroM b 0))}
  suffices H : addM (ofReal r) (.inf (logZeroM b 0)) = {.inf (logZeroM b 0)} by
    rw [H, image_singleton]
  rw [ofReal_pos hr]
  have ang : (num (r : ℂ) (Complex.ofReal_ne_zero.2 hr.ne')).angle = 0 := by
    rw [num_angle, Complex.arg_ofReal_of_nonneg hr.le]
  have hv : (num (r : ℂ) (Complex.ofReal_ne_zero.2 hr.ne')).val = (r : ℂ) := num_val _ _
  have wh : ∃ m : ℤ, (logZeroM b 0).v = m := by
    unfold logZeroM; split
    · exact halfN_whole _
    · exact halfP_whole _
  have hang : (logZeroM b 0).angle = 0 ∨ (logZeroM b 0).angle = Real.pi := by
    unfold logZeroM; split
    · right; exact halfN_angle _
    · left; exact halfP_angle _
  have ha : Line.add (.num (r : ℂ).re) (logZeroM b 0).a = some (logZeroM b 0).a := by
    rw [logZeroM_a]; split <;> rfl
  have hc : Line.add (.num (r : ℂ).im) (logZeroM b 0).c = some (logZeroM b 0).c := by
    rw [logZeroM_c, Complex.ofReal_im]
    show some (Line.num (0 + 0)) = _
    rw [add_zero]
  apply Set.eq_singleton_iff_unique_mem.2
  constructor
  · refine ⟨_, rfl, ?_, ?_, wh, ⟨0, by push_cast; ring⟩, window_right _ _⟩
    · rw [hv]; exact ha
    · rw [hv]; exact hc
  · rintro u ⟨K, rfl, ka, kc, kw, ⟨m, km⟩, w1, w2⟩
    rw [hv] at ka kc
    rw [ang] at w1 w2
    have m0 : m = 0 := by
      rcases hang with e | e
      · rw [e] at km w1 w2
        rw [min_self] at w1; rw [max_self] at w2
        have a1 : (m : ℝ) < 1 := by
          by_contra hh; push Not at hh; nlinarith
        have a2 : (-1 : ℝ) < m := by
          by_contra hh; push Not at hh; nlinarith
        have b1 : m < 1 := by exact_mod_cast a1
        have b2 : -1 < m := by exact_mod_cast a2
        omega
      · rw [e] at km w1 w2
        rw [min_eq_left hp.le] at w1; rw [max_eq_right hp.le] at w2
        have a1 : (m : ℝ) < 1 := by
          by_contra hh; push Not at hh; nlinarith
        have a2 : (-1 : ℝ) < m := by
          by_contra hh; push Not at hh; nlinarith
        have b1 : m < 1 := by exact_mod_cast a1
        have b2 : -1 < m := by exact_mod_cast a2
        omega
    rw [m0] at km
    show MC.inf K = .inf _
    rw [AInf.whole_ext (Option.some.inj (ka.symm.trans ha)) (Option.some.inj (kc.symm.trans hc)) kw wh
      (by rw [km]; push_cast; ring)]

/-- The neutral element `I*_{-k-1}` of level `-k-1` is absorbing for the reals at level
`-k`. -/
theorem Istar_absorbing (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) (x : ℝ) :
    opS hb k (.base (ofReal x)) (Istar b (k+1)) = {Istar b (k+1)} := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have pos : 0 < iter (fun t : ℝ => b ^ t) (j+1) x := Real.rpow_pos_of_pos hb _
  have e := iterExpL_Istar hb h1 (j+1) 1
  rw [show 1 + (j+1) = j + 1 + 1 by omega] at e
  unfold opS
  rw [iterExpL_real, biUnion_singleton, e, biUnion_singleton, addL_logZero h1 pos,
    biUnion_singleton, iterLogS_Istar hb h1]
  congr 2; omega

/-- The sum of two sets of possible values. -/
noncomputable def addSet (A B : Set Lay) : Set Lay := ⋃ u ∈ A, ⋃ v ∈ B, addL u v

/-- Associativity of the layered operation of level `-k`: it holds for `x`, `y`, `z`
whenever the sum of `P_k (x)`, `P_k (y)`, `P_k (z)` does not depend on the grouping. -/
theorem layered_assoc (hb : 0 < b) (k : Nat) (x y z : Lay)
    (h : addSet (addSet (iterS (expL hb) k x) (iterS (expL hb) k y)) (iterS (expL hb) k z) =
      addSet (iterS (expL hb) k x) (addSet (iterS (expL hb) k y) (iterS (expL hb) k z))) :
    (⋃ s ∈ opS hb k x y, opS hb k s z) = ⋃ s ∈ opS hb k y z, opS hb k x s := by
  have form : ∀ x y : Lay, opS hb k x y =
      ⋃ s ∈ addSet (iterS (expL hb) k x) (iterS (expL hb) k y), iterS (logS hb) k s := by
    intro x y
    unfold opS addSet
    simp only [biUnion_iUnion]
  -- replacing the values of `x M* y` by the sums that they come from
  have pull : ∀ (A : Set Lay) (F : Set Lay → Set Lay),
      (⋃ s ∈ ⋃ a ∈ A, iterS (logS hb) k a, F (iterS (expL hb) k s)) = ⋃ a ∈ A, F {a} := by
    intro A F
    rw [bind_assoc_set]
    refine iUnion₂_congr fun a _ => ?_
    have e : ∀ s ∈ iterS (logS hb) k a, F (iterS (expL hb) k s) = F {a} := fun s hs => by
      rw [iterExpL_iterLogS hb k hs]
    rw [iUnion₂_congr e]
    exact biUnion_const (iterS_nonempty (logS_nonempty hb) k a) _
  have l : (⋃ s ∈ opS hb k x y, opS hb k s z) = ⋃ t ∈ addSet (addSet (iterS (expL hb) k x)
      (iterS (expL hb) k y)) (iterS (expL hb) k z), iterS (logS hb) k t := by
    simp only [form]
    rw [pull _ fun B => ⋃ t ∈ addSet B (iterS (expL hb) k z), iterS (logS hb) k t]
    unfold addSet
    simp only [biUnion_iUnion, biUnion_singleton]
  have r : (⋃ s ∈ opS hb k y z, opS hb k x s) = ⋃ t ∈ addSet (iterS (expL hb) k x)
      (addSet (iterS (expL hb) k y) (iterS (expL hb) k z)), iterS (logS hb) k t := by
    simp only [form]
    rw [pull _ fun B => ⋃ t ∈ addSet (iterS (expL hb) k x) B, iterS (logS hb) k t]
    ext w
    unfold addSet
    simp only [mem_iUnion, mem_singleton_iff, exists_prop]
    constructor
    · rintro ⟨a, ha, t, ⟨u, hu, v, rfl, ht⟩, hw⟩; exact ⟨t, ⟨u, hu, v, ha, ht⟩, hw⟩
    · rintro ⟨t, ⟨u, hu, v, hv, ht⟩, hw⟩; exact ⟨v, hv, t, ⟨u, hu, v, rfl, ht⟩, hw⟩
  rw [l, r, h]

end Marta

/-! ### The other results of Section 9, on the extended complex numbers -/

section ExtendedMore
open Filter Topology

variable {b : ℝ}

/-- The iterated exponential on the complex numbers. -/
noncomputable def cP (b : ℝ) (k : Nat) (z : ℂ) : ℂ := iter (fun t : ℂ => (b : ℂ) ^ t) k z

/-- The logarithm of a complex number with `m` additional turns. -/
noncomputable def clog (b : ℝ) (m : ℤ) (w : ℂ) : ℂ :=
  (Complex.log w + 2 * Real.pi * m * Complex.I) / (Real.log b : ℂ)

/-- The iterated logarithm with the indices `m₁, m₂, ...`; 0 has no logarithm. -/
noncomputable def LT (b : ℝ) : List ℤ → ℂ → Option ℂ
  | [], w => some w
  | m :: l, w => open Classical in if w = 0 then none else LT b l (clog b m w)

theorem LT_cons {w : ℂ} (hw : w ≠ 0) (m : ℤ) (l : List ℤ) :
    LT b (m :: l) w = LT b l (clog b m w) := if_neg hw

theorem LT_cons_zero (m : ℤ) (l : List ℤ) : LT b (m :: l) 0 = none := if_pos rfl

theorem cP_succ (k : Nat) (z : ℂ) : cP b (k+1) z = (b : ℂ) ^ cP b k z := rfl

theorem cP_succ' (k : Nat) (z : ℂ) : cP b (k+1) z = cP b k ((b : ℂ) ^ z) :=
  iter_add (fun t : ℂ => (b : ℂ) ^ t) k 1 z

theorem cP_ofReal (hb : 0 < b) (k : Nat) (x : ℝ) :
    cP b k (x : ℂ) = ((iter (fun t : ℝ => b ^ t) k x : ℝ) : ℂ) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [cP_succ, ih]; exact (Complex.ofReal_cpow hb.le _).symm

theorem cpow_eq_exp (hb : 0 < b) (z : ℂ) : (b : ℂ) ^ z = Complex.exp ((Real.log b : ℂ) * z) := by
  rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.2 hb.ne'), ← Complex.ofReal_log hb.le]

theorem logC_ne (hb : 0 < b) (h1 : b ≠ 1) : (Real.log b : ℂ) ≠ 0 :=
  Complex.ofReal_ne_zero.2 (Real.log_ne_zero_of_pos_of_ne_one hb h1)

/-- The exponential undoes every branch of the logarithm. -/
theorem cpow_clog (hb : 0 < b) (h1 : b ≠ 1) (m : ℤ) {w : ℂ} (hw : w ≠ 0) :
    (b : ℂ) ^ clog b m w = w := by
  rw [cpow_eq_exp hb]
  unfold clog
  rw [mul_div_cancel₀ _ (logC_ne hb h1)]
  conv_rhs => rw [← Complex.exp_log hw]
  exact Complex.exp_eq_exp_iff_exists_int.2 ⟨m, by ring⟩

/-- Inversion, part (a): whatever the indices are, `P_k` undoes the iterated logarithm. -/
theorem cP_of_LT (hb : 0 < b) (h1 : b ≠ 1) (l : List ℤ) : ∀ {w z : ℂ}, LT b l w = some z →
    cP b l.length z = w := by
  induction l with
  | nil => intro w z h; exact (Option.some.inj h).symm
  | cons m l ih =>
    intro w z h
    by_cases hw : w = 0
    · rw [hw, LT_cons_zero] at h; exact absurd h nofun
    · rw [LT_cons hw] at h
      show (b : ℂ) ^ cP b l.length z = w
      rw [ih h, cpow_clog hb h1 m hw]

/-- The principal logarithm of `b^u` is `u` if and only if the angle `λ Im u` is in
`(-π, π]`. -/
theorem clog_cpow_iff (hb : 0 < b) (h1 : b ≠ 1) (u : ℂ) :
    clog b 0 ((b : ℂ) ^ u) = u ↔
      -Real.pi < Real.log b * u.im ∧ Real.log b * u.im ≤ Real.pi := by
  have hl := logC_ne hb h1
  have im : ((Real.log b : ℂ) * u).im = Real.log b * u.im := Complex.im_ofReal_mul _ _
  have e : clog b 0 ((b : ℂ) ^ u) = Complex.log (Complex.exp ((Real.log b : ℂ) * u)) /
      (Real.log b : ℂ) := by
    unfold clog; rw [cpow_eq_exp hb]; push_cast; ring
  rw [e, div_eq_iff hl]
  constructor
  · intro h
    have h2 := congrArg Complex.im h
    rw [Complex.log_im, mul_comm u, im] at h2
    rw [← h2]; exact ⟨Complex.neg_pi_lt_arg _, Complex.arg_le_pi _⟩
  · rintro ⟨a1, a2⟩
    rw [Complex.log_exp (by rw [im]; exact a1) (by rw [im]; exact a2)]; ring

/-- Some index gives back `u`. -/
theorem exists_clog_cpow (hb : 0 < b) (h1 : b ≠ 1) (u : ℂ) : ∃ m : ℤ, clog b m ((b : ℂ) ^ u) = u := by
  have hl := logC_ne hb h1
  have h0 : (b : ℂ) ^ u ≠ 0 := cpow_ne_zero_base hb u
  obtain ⟨n, hn⟩ := Complex.exp_eq_exp_iff_exists_int.1
    ((Complex.exp_log h0).trans (cpow_eq_exp hb u))
  refine ⟨-n, ?_⟩
  unfold clog
  rw [div_eq_iff hl, hn]; push_cast; ring

/-- Inversion, part (b): `L_k (P_k (z)) = z` if and only if at each step the angle of
the exponential is in `(-π, π]`. -/
theorem LT_cP_iff (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (z : ℂ) :
    LT b (List.replicate k 0) (cP b k z) = some z ↔
      ∀ j < k, -Real.pi < Real.log b * (cP b j z).im ∧ Real.log b * (cP b j z).im ≤ Real.pi := by
  induction k with
  | zero => exact ⟨fun _ j hj => absurd hj (Nat.not_lt_zero j), fun _ => rfl⟩
  | succ k ih =>
    have e : LT b (List.replicate (k+1) 0) (cP b (k+1) z) =
        LT b (List.replicate k 0) (clog b 0 ((b : ℂ) ^ cP b k z)) :=
      LT_cons (cpow_ne_zero_base hb _) 0 _
    rw [e]
    constructor
    · intro h
      have e2 := cP_of_LT hb h1 _ h
      rw [List.length_replicate] at e2
      have c := (clog_cpow_iff hb h1 (cP b k z)).1 e2.symm
      rw [← e2] at h
      intro j hj
      rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
      · exact ih.1 h j hj
      · exact c
    · intro h
      rw [(clog_cpow_iff hb h1 _).2 (h k (Nat.lt_succ_self k))]
      exact ih.2 fun j hj => h j (Nat.lt_succ_of_lt hj)

/-- For every complex `z` there are indices with which the logarithms return `z`. -/
theorem exists_LT_cP (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (z : ℂ) :
    ∃ l : List ℤ, l.length = k ∧ LT b l (cP b k z) = some z := by
  induction k with
  | zero => exact ⟨[], rfl, rfl⟩
  | succ k ih =>
    obtain ⟨l, hl, h⟩ := ih
    obtain ⟨m, hm⟩ := exists_clog_cpow hb h1 (cP b k z)
    refine ⟨m :: l, by rw [List.length_cons, hl], ?_⟩
    rw [cP_succ, LT_cons (cpow_ne_zero_base hb _), hm, h]

/-- The iterated logarithm of the extended complex numbers, at a complex number. -/
theorem iterLog_ofC (k : Nat) : ∀ w : ℂ,
    iterO (extLog b) k (ofC w) = (LT b (List.replicate k 0) w).map ofC := by
  induction k with
  | zero => intro w; rfl
  | succ k ih =>
    intro w
    show (extLog b (ofC w)).bind (iterO (extLog b) k) = (LT b (0 :: List.replicate k 0) w).map ofC
    by_cases hw : w = 0
    · have e : extLog b (ofC w) = none := if_pos hw
      rw [e, hw, LT_cons_zero]; rfl
    · rw [extLog_ofC b hw, LT_cons hw, ← ih]
      show iterO (extLog b) k _ = _
      congr 2
      unfold clog; push_cast; ring

theorem iterExp_ofC_eq (k : Nat) (z : ℂ) : iterO (extExp b) k (ofC z) = some (ofC (cP b k z)) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [iterO_succ, ih]; rfl

theorem extAdd_ofC (z w : ℂ) : extAdd (ofC z) (ofC w) = some (ofC (z + w)) := rfl

/-- The levels `-k` for complex operands. -/
theorem extM_neg_ofC (k : Nat) (z w : ℂ) : extM b (-(k : Int)) (ofC z) (ofC w) =
    (LT b (List.replicate k 0) (cP b k z + cP b k w)).map ofC := by
  rw [extM_neg, extDown_eq, iterExp_ofC_eq, iterExp_ofC_eq]
  show (extAdd (ofC (cP b k z)) (ofC (cP b k w))).bind (iterO (extLog b) k) = _
  rw [extAdd_ofC]; exact iterLog_ofC k _

theorem map_ofC_eq {o : Option ℂ} {z : ℂ} : o.map ofC = some (ofC z) ↔ o = some z := by
  cases o with
  | none => exact ⟨nofun, nofun⟩
  | some w => exact ⟨fun h => congrArg some (ofC_injective (Option.some.inj h)), fun h => by rw [h]; rfl⟩

/-- A point `w` with `P_k (w) = 0` leaves the complex number `z` unchanged at level `-k`
if and only if at each step the angle of the exponential is in `(-π, π]`. -/
theorem neutral_for_complex_iff (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) {w : Point} (hw : Root b k w)
    (z : ℂ) : extM b (-(k : Int)) (ofC z) w = some (ofC z) ↔
      ∀ j < k, -Real.pi < Real.log b * (cP b j z).im ∧ Real.log b * (cP b j z).im ≤ Real.pi := by
  rw [← LT_cP_iff hb h1, ← map_ofC_eq, ← iterLog_ofC, extM_neg, extDown_eq, iterExp_ofC_eq]
  have hw' : iterO (extExp b) k w = some (ofC 0) := hw
  rw [hw']
  show (extAdd (ofC (cP b k z)) (ofC 0)).bind (iterO (extLog b) k) = _ ↔ _
  rw [extAdd_ofC, add_zero]; exact Iff.rfl

/-! The ladder. -/

/-- In any set that contains the real numbers and to which `E` extends, the steps of a
ladder `I₋ₖ, ..., I₋₁, I₀ = 0, I₁, ...` are all different. Here `I j` is the step of
index `j - K`. -/
theorem ladder_injective (hb : 0 < b) (h1 : b ≠ 1) {X : Type*} (r : ℝ → X)
    (hr : Function.Injective r) (E : X → X) (hE : ∀ x : ℝ, E (r x) = r (b ^ x)) (K : Nat) (I : Nat → X)
    (h0 : I K = r 0) (hI : ∀ j, E (I j) = I (j+1)) : Function.Injective I := by
  have up : ∀ i j, iter E i (I j) = I (j+i) := by
    intro i j
    induction i with
    | zero => rfl
    | succ i ih => show E (iter E i (I j)) = _; rw [ih, hI]; rfl
  have re : ∀ i, I (K+i) = r (iter (fun t : ℝ => b ^ t) i 0) := by
    intro i
    induction i with
    | zero => exact h0
    | succ i ih => rw [← Nat.add_assoc, ← hI, ih, hE]; rfl
  have key : ∀ m d, I m ≠ I (m + (d+1)) := by
    intro m d h
    have h' := congrArg (iter E K) h
    rw [up, up, show m + K = K + m by omega, show m + (d+1) + K = K + (m + (d+1)) by omega,
      re, re] at h'
    exact ExpLog.neutral_distinct (realBase b hb h1) 0 (lt_irrefl (0 : ℝ)) m d (hr h').symm
  intro m n h
  rcases lt_trichotomy m n with hl | hl | hl
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hl
    exact absurd h (key m d)
  · exact hl
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hl
    exact absurd h.symm (key n d)

/-! Absorbing elements. -/

theorem extM_neg_one (hb : 0 < b) (x : ℝ) (A : Point) : extM b (-1) (ofR x) A =
    (extExp b A).bind fun v => (extAdd (ofR (b ^ x)) v).bind (extLog b) := by
  show (extExp b (ofR x)).bind (fun u => (extExp b A).bind fun v =>
    (extDown b 0 u v).bind (extLog b)) = _
  rw [extExp_ofR hb]
  rfl

/-- `A` is absorbing for the reals at level `-k`. -/
def ExtAbsorbing (b : ℝ) (n : Int) (A : Point) : Prop := ∀ x : ℝ, extM b n (ofR x) A = some A

/-- A complex number is not absorbing. -/
theorem not_absorbing_ofC (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) (z : ℂ) (x : ℝ) :
    extM b (-(k : Int)) (ofR x) (ofC z) ≠ some (ofC z) := by
  intro h
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have h' : extM b (-((j+1 : Nat) : Int)) (ofC (x : ℂ)) (ofC z) = some (ofC z) := h
  rw [extM_neg_ofC, map_ofC_eq] at h'
  have e := cP_of_LT hb h1 _ h'
  rw [List.length_replicate, right_eq_add, cP_ofReal hb] at e
  exact (Real.rpow_pos_of_pos hb _).ne' (Complex.ofReal_eq_zero.1 e)

/-- The sum of a real number and an infinity of an axis or a corner. -/
theorem add_signInf (r t : ℝ) (h : t ≠ 0) : Line.add (.num r) (signInf t) = some (signInf t) := by
  rcases lt_or_gt_of_ne h with h | h
  · rw [signInf_ninf.2 h]; rfl
  · rw [signInf_pinf.2 h]; rfl

/-- The value of `x M(b,-1) A` when the radius of `b^A` is infinite and `Im A = c`. -/
theorem absorb_calc (x c : ℝ) : (extAdd (ofR (b ^ x))
      (signInf (Real.cos (Real.log b * c)), signInf (Real.sin (Real.log b * c)))).bind (extLog b) =
    some (logInf b, .num c) ↔
      c = 0 ∨ c = Real.pi / 2 / Real.log b ∨ c = Real.pi / Real.log b ∨
        c = -(Real.pi / 2) / Real.log b := by
  have hp := Real.pi_pos
  have sq := Real.sin_sq_add_cos_sq (Real.log b * c)
  have im0 : (((b ^ x : ℝ) : ℂ)).im = 0 := Complex.ofReal_im _
  have re0 : (((b ^ x : ℝ) : ℂ)).re = b ^ x := Complex.ofReal_re _
  have inj : ∀ d : ℝ, (some (logInf b, Line.num d) = some (logInf b, Line.num c)) ↔ c = d :=
    fun d => ⟨fun h => (Line.num.inj (congrArg Prod.snd (Option.some.inj h))).symm, fun h => by rw [h]⟩
  constructor
  · intro h
    by_cases hc : Real.cos (Real.log b * c) = 0
    · have hs : Real.sin (Real.log b * c) ≠ 0 := by
        intro hs; rw [hc, hs] at sq; norm_num at sq
      rw [signInf_num.2 ⟨hc, rfl⟩] at h
      rcases lt_or_gt_of_ne hs with hs | hs
      · rw [signInf_ninf.2 hs] at h
        have h' := (inj (-(Real.pi / 2) / Real.log b)).1 h
        exact Or.inr (Or.inr (Or.inr h'))
      · rw [signInf_pinf.2 hs] at h
        have h' := (inj (Real.pi / 2 / Real.log b)).1 h
        exact Or.inr (Or.inl h')
    · by_cases hs : Real.sin (Real.log b * c) = 0
      · rw [signInf_num.2 ⟨hs, rfl⟩] at h
        rcases lt_or_gt_of_ne hc with hc | hc
        · rw [signInf_ninf.2 hc] at h
          have h' := (inj (Real.pi / Real.log b)).1 h
          exact Or.inr (Or.inr (Or.inl h'))
        · rw [signInf_pinf.2 hc] at h
          exact Or.inl ((inj 0).1 h)
      · -- a corner has no logarithm
        exfalso
        rcases lt_or_gt_of_ne hc with hc | hc <;> rcases lt_or_gt_of_ne hs with hs | hs
        · rw [signInf_ninf.2 hc, signInf_ninf.2 hs] at h; exact absurd h nofun
        · rw [signInf_ninf.2 hc, signInf_pinf.2 hs] at h; exact absurd h nofun
        · rw [signInf_pinf.2 hc, signInf_ninf.2 hs] at h; exact absurd h nofun
        · rw [signInf_pinf.2 hc, signInf_pinf.2 hs] at h; exact absurd h nofun
  · intro h
    by_cases hl : Real.log b = 0
    · -- not a base; the four values are 0
      have hc : c = 0 := by
        rcases h with h | h | h | h
        · exact h
        all_goals rw [h, hl, div_zero]
      rw [hc, mul_zero, Real.cos_zero, Real.sin_zero, signInf_pinf.2 one_pos,
        signInf_num.2 ⟨rfl, rfl⟩]; rfl
    · rcases h with h | h | h | h
      · rw [h, mul_zero, Real.cos_zero, Real.sin_zero, signInf_pinf.2 one_pos,
          signInf_num.2 ⟨rfl, rfl⟩]; rfl
      · rw [h, mul_div_cancel₀ _ hl, Real.cos_pi_div_two, Real.sin_pi_div_two,
          signInf_pinf.2 one_pos, signInf_num.2 ⟨rfl, rfl⟩]; rfl
      · rw [h, mul_div_cancel₀ _ hl, Real.cos_pi, Real.sin_pi,
          signInf_ninf.2 (by norm_num : (-1 : ℝ) < 0), signInf_num.2 ⟨rfl, rfl⟩]; rfl
      · rw [h, mul_div_cancel₀ _ hl, Real.cos_neg, Real.sin_neg, Real.cos_pi_div_two,
          Real.sin_pi_div_two, signInf_ninf.2 (by norm_num : (-1 : ℝ) < 0),
          signInf_num.2 ⟨rfl, rfl⟩]; rfl

/-- The four absorbing elements for the reals at level `-1`: the logarithms of the four
infinities of the axes. The real part is `+∞` if `b > 1` and `-∞` if `0 < b < 1`. -/
theorem four_absorbing (hb : 0 < b) (h1 : b ≠ 1) (A : Point) : ExtAbsorbing b (-1) A ↔
    A = (logInf b, .num 0) ∨ A = (logInf b, .num (Real.pi / 2 / Real.log b)) ∨
      A = (logInf b, .num (Real.pi / Real.log b)) ∨
      A = (logInf b, .num (-(Real.pi / 2) / Real.log b)) := by
  -- the points with an infinite radius
  have main : ∀ c : Line, extExp b (logInf b, c) = expInf b c := by
    intro c
    unfold logInf
    by_cases hb1 : 1 < b
    · rw [if_pos hb1]; exact if_pos hb1
    · rw [if_neg hb1]; exact if_neg hb1
  have val : ∀ (x c : ℝ), extM b (-1) (ofR x) (logInf b, .num c) = some (logInf b, .num c) ↔
      c = 0 ∨ c = Real.pi / 2 / Real.log b ∨ c = Real.pi / Real.log b ∨
        c = -(Real.pi / 2) / Real.log b := by
    intro x c
    rw [extM_neg_one hb, main]; exact absorb_calc x c
  constructor
  · intro h
    have h0 := h 0
    -- a point with radius 0
    have zero : ∀ c : Line, ∀ l : Line, (∀ r, l ≠ .num r) → extExp b (l, c) = some (ofC 0) →
        A = (l, c) → False := by
      intro c l hl e hA
      rw [extM_neg_one hb, hA, e] at h0
      have h0' : (extAdd (ofR (b ^ (0 : ℝ))) (ofR 0)).bind (extLog b) = some (l, c) := h0
      rw [extAdd_ofR, add_zero] at h0'
      have h2 : extLog b (ofR (b ^ (0 : ℝ))) = some (l, c) := h0'
      rw [extLog_ofR b (Real.rpow_pos_of_pos hb _)] at h2
      exact hl _ (congrArg Prod.fst (Option.some.inj h2)).symm
    have inf : ∀ c : Line, A = (logInf b, c) →
        A = (logInf b, .num 0) ∨ A = (logInf b, .num (Real.pi / 2 / Real.log b)) ∨
          A = (logInf b, .num (Real.pi / Real.log b)) ∨
          A = (logInf b, .num (-(Real.pi / 2) / Real.log b)) := by
      intro c hA
      cases c with
      | num c =>
        rw [hA] at h0
        rcases (val 0 c).1 h0 with e | e | e | e
        · exact Or.inl (by rw [hA, e])
        · exact Or.inr (Or.inl (by rw [hA, e]))
        · exact Or.inr (Or.inr (Or.inl (by rw [hA, e])))
        · exact Or.inr (Or.inr (Or.inr (by rw [hA, e])))
      | pinf => rw [extM_neg_one hb, hA, main] at h0; exact absurd h0 nofun
      | ninf => rw [extM_neg_one hb, hA, main] at h0; exact absurd h0 nofun
    match A, zero, inf, h0 with
    | (.num a, .num c), _, _, h0 => exact absurd h0 (not_absorbing_ofC hb h1 (le_refl 1) ⟨a, c⟩ 0)
    | (.num a, .pinf), _, _, h0 => rw [extM_neg_one hb] at h0; exact absurd h0 nofun
    | (.num a, .ninf), _, _, h0 => rw [extM_neg_one hb] at h0; exact absurd h0 nofun
    | (.pinf, c), zero, inf, _ =>
      by_cases hb1 : 1 < b
      · exact inf c (by rw [show logInf b = .pinf from if_pos hb1])
      · exact (zero c .pinf (fun r => nofun) (if_neg hb1) rfl).elim
    | (.ninf, c), zero, inf, _ =>
      by_cases hb1 : 1 < b
      · exact (zero c .ninf (fun r => nofun) (if_pos hb1) rfl).elim
      · exact inf c (by rw [show logInf b = .ninf from if_neg hb1])
  · rintro (h | h | h | h) x
    · rw [h]; exact (val x _).2 (Or.inl rfl)
    · rw [h]; exact (val x _).2 (Or.inr (Or.inl rfl))
    · rw [h]; exact (val x _).2 (Or.inr (Or.inr (Or.inl rfl)))
    · rw [h]; exact (val x _).2 (Or.inr (Or.inr (Or.inr rfl)))

/-- If `P_k (A)` is a complex number and `A` is not, then `A` is not absorbing. -/
theorem not_absorbing_of_finite (hb : 0 < b) {k : Nat} {A : Point} {w : ℂ}
    (hA : iterO (extExp b) k A = some (ofC w)) (hn : ∀ z, A ≠ ofC z) (x : ℝ) :
    extM b (-(k : Int)) (ofR x) A ≠ some A := by
  intro h
  rw [extM_neg, extDown_eq, hA, iterExp_ofR hb] at h
  have h' : (extAdd (ofC ((iter (fun t : ℝ => b ^ t) k x : ℝ) : ℂ)) (ofC w)).bind
    (iterO (extLog b) k) = some A := h
  rw [extAdd_ofC] at h'
  have h2 : iterO (extLog b) k (ofC _) = some A := h'
  rw [iterLog_ofC] at h2
  obtain ⟨z, _, hz⟩ := Option.map_eq_some_iff.1 h2
  exact hn z hz.symm

/-- On the extended real line, for `b > 1`: the absorbing element for the reals is `+∞`,
at every negative level. -/
theorem line_absorbing_of_one_lt (hb1 : 1 < b) {k : Nat} (hk : 1 ≤ k) (l : Line) :
    ExtAbsorbing b (-(k : Int)) (l, .num 0) ↔ l = .pinf := by
  have hb : 0 < b := by linarith
  cases l with
  | num a =>
    refine ⟨fun h => absurd (h 0) (not_absorbing_ofC hb hb1.ne' hk ⟨a, 0⟩ 0), nofun⟩
  | ninf =>
    refine ⟨fun h => ?_, nofun⟩
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    have e : iterO (extExp b) (j+1) (.ninf, .num 0) = some (ofC (cP b j 0)) := by
      show (extExp b (.ninf, .num 0)).bind _ = _
      rw [show extExp b (.ninf, .num 0) = some (ofC 0) from if_pos hb1]
      exact iterExp_ofC_eq j 0
    exact absurd (h 0) (not_absorbing_of_finite hb e (fun z h => absurd (congrArg Prod.fst h) nofun) 0)
  | pinf =>
    refine ⟨fun _ => rfl, fun _ x => ?_⟩
    have E1 : extExp b (.pinf, .num 0) = some (.pinf, .num 0) := by
      rw [show extExp b (.pinf, .num 0) = expInf b (.num 0) from if_pos hb1]
      show some (signInf _, signInf _) = _
      rw [mul_zero, Real.cos_zero, Real.sin_zero, signInf_pinf.2 one_pos, signInf_num.2 ⟨rfl, rfl⟩]
    have L1 : extLog b (.pinf, .num 0) = some (.pinf, .num 0) := by
      show some (logInf b, _) = _
      rw [show logInf b = .pinf from if_pos hb1]
    have fix : ∀ (f : Point → Option Point) (p : Point), f p = some p → ∀ n, iterO f n p = some p := by
      intro f p hf n
      induction n with
      | zero => rfl
      | succ n ih => show (f p).bind _ = _; rw [hf]; exact ih
    rw [extM_neg, extDown_eq, iterExp_ofR hb, fix _ _ E1]
    have a : extAdd (ofR (iter (fun t : ℝ => b ^ t) k x)) (.pinf, .num 0) = some (.pinf, .num 0) := by
      show some (Line.pinf, Line.num (((iter (fun t : ℝ => b ^ t) k x : ℝ) : ℂ).im + 0)) = _
      rw [Complex.ofReal_im, add_zero]
    show (extAdd (ofR (iter (fun t : ℝ => b ^ t) k x)) (.pinf, .num 0)).bind
      (iterO (extLog b) k) = _
    rw [a]; exact fix _ _ L1 k

/-- On the extended real line, for `0 < b < 1`: the absorbing element for the reals is
`-∞`, at level `-1` only. -/
theorem line_absorbing_of_lt_one (hb : 0 < b) (hb1 : b < 1) {k : Nat} (hk : 1 ≤ k) (l : Line) :
    ExtAbsorbing b (-(k : Int)) (l, .num 0) ↔ l = .ninf ∧ k = 1 := by
  have hn : ¬ 1 < b := by linarith
  have Ep : extExp b (.pinf, .num 0) = some (ofC 0) := if_neg hn
  have En : extExp b (.ninf, .num 0) = some (.pinf, .num 0) := by
    rw [show extExp b (.ninf, .num 0) = expInf b (.num 0) from if_neg hn]
    show some (signInf _, signInf _) = _
    rw [mul_zero, Real.cos_zero, Real.sin_zero, signInf_pinf.2 one_pos, signInf_num.2 ⟨rfl, rfl⟩]
  cases l with
  | num a =>
    refine ⟨fun h => absurd (h 0) (not_absorbing_ofC hb hb1.ne hk ⟨a, 0⟩ 0), fun h => absurd h.1 nofun⟩
  | pinf =>
    refine ⟨fun h => ?_, fun h => absurd h.1 nofun⟩
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    have e : iterO (extExp b) (j+1) (.pinf, .num 0) = some (ofC (cP b j 0)) := by
      show (extExp b (.pinf, .num 0)).bind _ = _
      rw [Ep]; exact iterExp_ofC_eq j 0
    exact absurd (h 0) (not_absorbing_of_finite hb e (fun z h => absurd (congrArg Prod.fst h) nofun) 0)
  | ninf =>
    constructor
    · intro h
      refine ⟨rfl, ?_⟩
      by_contra hk1
      obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
      have e : iterO (extExp b) (j+2) (.ninf, .num 0) = some (ofC (cP b j 0)) := by
        show (extExp b (.ninf, .num 0)).bind (iterO (extExp b) (j+1)) = _
        rw [En]
        show (extExp b (.pinf, .num 0)).bind _ = _
        rw [Ep]; exact iterExp_ofC_eq j 0
      exact absurd (h 0)
        (not_absorbing_of_finite hb e (fun z h => absurd (congrArg Prod.fst h) nofun) 0)
    · rintro ⟨_, rfl⟩
      refine (four_absorbing hb hb1.ne _).2 (Or.inl ?_)
      rw [show logInf b = .ninf from if_neg hn]

/-- On the extended real line, for `b > 1`: the only neutral element for the reals is
`-∞`, at level `-1`. -/
theorem line_neutral_of_one_lt (hb1 : 1 < b) {k : Nat} (hk : 1 ≤ k) (l : Line) :
    ExtNeutral b (-(k : Int)) (l, .num 0) ↔ l = .ninf ∧ k = 1 := by
  have T := ext_neutral_table_of_one_lt hb1 (l, .num 0)
  constructor
  · intro h
    by_cases k3 : 3 ≤ k
    · exact absurd h (T.2.2 k k3)
    · obtain rfl | rfl : k = 1 ∨ k = 2 := by omega
      · exact ⟨T.1.1 h, rfl⟩
      · obtain ⟨c, e, hc⟩ := T.2.1.1 h
        have c0 : (0 : ℝ) = c := Line.num.inj (congrArg Prod.snd e)
        rw [← c0, mul_zero, Real.cos_zero] at hc; linarith
  · rintro ⟨h, rfl⟩; exact T.1.2 h

/-- On the extended real line, for `0 < b < 1`: the neutral elements for the reals are
`+∞` at level `-1` and `-∞` at level `-2`. -/
theorem line_neutral_of_lt_one (hb : 0 < b) (hb1 : b < 1) {k : Nat} (hk : 1 ≤ k) (l : Line) :
    ExtNeutral b (-(k : Int)) (l, .num 0) ↔ (l = .pinf ∧ k = 1) ∨ (l = .ninf ∧ k = 2) := by
  have T := ext_neutral_table_of_lt_one hb hb1 (l, .num 0)
  constructor
  · intro h
    by_cases k4 : 4 ≤ k
    · exact absurd h (T.2.2.2 k k4)
    · obtain rfl | rfl | rfl : k = 1 ∨ k = 2 ∨ k = 3 := by omega
      · exact Or.inl ⟨T.1.1 h, rfl⟩
      · obtain ⟨c, e, _⟩ := T.2.1.1 h
        exact Or.inr ⟨congrArg Prod.fst e, rfl⟩
      · obtain ⟨c, e, hm⟩ := T.2.2.1.1 h
        have c0 : (0 : ℝ) = c := Line.num.inj (congrArg Prod.snd e)
        have := (odd_multiple_iff.2 hm).1
        rw [← c0, mul_zero, Real.cos_zero] at this; linarith
  · rintro (⟨h, rfl⟩ | ⟨h, rfl⟩)
    · exact T.1.2 h
    · refine T.2.1.2 ⟨0, by rw [h], ?_⟩
      rw [mul_zero, Real.cos_zero]; exact one_pos

/-! Numbers that are not positive: all their logarithms exist and are not real. -/

/-- A logarithm of a number that is not a positive real number is not real. -/
theorem clog_not_real (hb : 0 < b) (h1 : b ≠ 1) {w : ℂ} (h0 : w ≠ 0)
    (hw : ∀ r : ℝ, 0 < r → w ≠ r) (m : ℤ) (r : ℝ) : clog b m w ≠ r := by
  intro h
  have e := cpow_clog hb h1 m h0
  rw [h, ← Complex.ofReal_cpow hb.le] at e
  exact hw _ (Real.rpow_pos_of_pos hb r) e.symm

theorem LT_not_real (hb : 0 < b) (h1 : b ≠ 1) (l : List ℤ) : ∀ {w : ℂ}, (∀ r : ℝ, w ≠ r) →
    ∃ z, LT b l w = some z ∧ ∀ r : ℝ, z ≠ r := by
  induction l with
  | nil => intro w hw; exact ⟨w, rfl, hw⟩
  | cons m l ih =>
    intro w hw
    have h0 : w ≠ 0 := by have := hw 0; rwa [Complex.ofReal_zero] at this
    rw [LT_cons h0]
    exact ih (clog_not_real hb h1 h0 (fun r _ => hw r) m)

/-- Opposites. For real `x` and `k ≥ 1`, `V = L_k (-P_k (x))` exists, is not real, and
`P_k (V) = -P_k (x)`; and `x M(b,-k) V` has no value. -/
theorem opposite (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) (x : ℝ) :
    ∃ V : ℂ, LT b (List.replicate k 0) (-cP b k x) = some V ∧ (∀ r : ℝ, V ≠ r) ∧
      cP b k V = -cP b k x ∧ extM b (-(k : Int)) (ofR x) (ofC V) = none := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have pos : 0 < iter (fun t : ℝ => b ^ t) (j+1) x := Real.rpow_pos_of_pos hb _
  have h0 : -cP b (j+1) (x : ℂ) ≠ 0 := by
    rw [cP_ofReal hb, neg_ne_zero]; exact Complex.ofReal_ne_zero.2 pos.ne'
  have hw : ∀ r : ℝ, 0 < r → -cP b (j+1) (x : ℂ) ≠ r := by
    intro r hr e
    rw [cP_ofReal hb, ← Complex.ofReal_neg] at e
    have := Complex.ofReal_injective e
    linarith
  obtain ⟨V, hV, hn⟩ := LT_not_real hb h1 (List.replicate j 0) (clog_not_real hb h1 h0 hw 0)
  have hV' : LT b (List.replicate (j+1) 0) (-cP b (j+1) (x : ℂ)) = some V := by
    show LT b (0 :: List.replicate j 0) _ = _
    rw [LT_cons h0, hV]
  have e := cP_of_LT hb h1 _ hV'
  rw [List.length_replicate] at e
  refine ⟨V, hV', hn, e, ?_⟩
  show extM b _ (ofC (x : ℂ)) (ofC V) = none
  rw [extM_neg_ofC, e, add_neg_cancel]
  show (LT b (0 :: List.replicate j 0) 0).map ofC = none
  rw [LT_cons_zero]; rfl

/-- At level `-1` the opposite of `x` is `x + (π/λ) i`. -/
theorem opposite_level_one (hb : 0 < b) (h1 : b ≠ 1) (x : ℝ) :
    LT b [0] (-cP b 1 x) = some ((x : ℂ) + ((Real.pi / Real.log b : ℝ) : ℂ) * Complex.I) := by
  have pos : 0 < b ^ x := Real.rpow_pos_of_pos hb x
  have e : -cP b 1 (x : ℂ) = ((-(b ^ x) : ℝ) : ℂ) := by
    rw [cP_ofReal hb, Complex.ofReal_neg]; rfl
  have h0 : ((-(b ^ x) : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (by linarith)
  have hl := logC_ne hb h1
  rw [e, LT_cons h0]
  show some _ = some _
  congr 1
  have l : Complex.log ((-(b ^ x) : ℝ) : ℂ) = ((Real.log b * x : ℝ) : ℂ) + Real.pi * Complex.I := by
    apply Complex.ext
    · rw [Complex.log_re, Complex.norm_real, Real.norm_eq_abs, abs_neg, abs_of_pos pos,
        Real.log_rpow hb]
      simp; ring
    · rw [Complex.log_im, Complex.arg_ofReal_of_neg (by linarith)]
      simp
  unfold clog
  rw [l]
  field_simp
  push_cast
  field_simp
  ring

/-! Complex values and complex operands. -/

/-- The iterated principal logarithm of `w` stops if and only if `w` is one of
`P_0 (0) = 0, P_1 (0), ..., P_{k-1} (0)`. -/
theorem LT_none_iff (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) : ∀ w : ℂ,
    LT b (List.replicate k 0) w = none ↔ ∃ j < k, w = cP b j 0 := by
  induction k with
  | zero => intro w; exact ⟨nofun, fun ⟨j, hj, _⟩ => absurd hj (Nat.not_lt_zero j)⟩
  | succ k ih =>
    intro w
    show LT b (0 :: List.replicate k 0) w = none ↔ _
    by_cases hw : w = 0
    · rw [hw, LT_cons_zero]
      exact ⟨fun _ => ⟨0, Nat.succ_pos k, rfl⟩, fun _ => rfl⟩
    · rw [LT_cons hw, ih]
      constructor
      · rintro ⟨j, hj, e⟩
        exact ⟨j+1, Nat.succ_lt_succ hj, by rw [cP_succ, ← e, cpow_clog hb h1 0 hw]⟩
      · rintro ⟨j, hj, e⟩
        cases j with
        | zero => exact absurd e hw
        | succ j =>
          refine ⟨j, Nat.lt_of_succ_lt_succ hj, ?_⟩
          rw [e, cP_succ, (clog_cpow_iff hb h1 _).2]
          have c := cP_ofReal hb j 0
          rw [Complex.ofReal_zero] at c
          rw [c, Complex.ofReal_im, mul_zero]
          exact ⟨by linarith [Real.pi_pos], Real.pi_pos.le⟩

/-- Complex values, part (a). For real operands, `x M(b,-k) y` has a value if and only
if `P_k (x) + P_k (y)` is none of the numbers `I_1, ..., I_{k-1}`, and then the value is a
complex number. -/
theorem complex_value_exists_iff (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) (x y : ℝ) :
    ((∃ p, extM b (-(k : Int)) (ofR x) (ofR y) = some p) ↔
      ∀ j, 1 ≤ j → j < k → iter (fun t : ℝ => b ^ t) k x + iter (fun t : ℝ => b ^ t) k y ≠
        iter (fun t : ℝ => b ^ t) j 0) ∧
    ∀ p, extM b (-(k : Int)) (ofR x) (ofR y) = some p → ∃ z, p = ofC z := by
  obtain ⟨i, rfl⟩ : ∃ i, k = i + 1 := ⟨k - 1, by omega⟩
  have px : 0 < iter (fun t : ℝ => b ^ t) (i+1) x := Real.rpow_pos_of_pos hb _
  have py : 0 < iter (fun t : ℝ => b ^ t) (i+1) y := Real.rpow_pos_of_pos hb _
  have e : extM b (-((i+1 : Nat) : Int)) (ofR x) (ofR y) =
      (LT b (List.replicate (i+1) 0) ((iter (fun t : ℝ => b ^ t) (i+1) x +
        iter (fun t : ℝ => b ^ t) (i+1) y : ℝ) : ℂ)).map ofC := by
    show extM b _ (ofC (x : ℂ)) (ofC (y : ℂ)) = _
    rw [extM_neg_ofC, cP_ofReal hb, cP_ofReal hb, Complex.ofReal_add]
  have c : ∀ j, cP b j 0 = ((iter (fun t : ℝ => b ^ t) j 0 : ℝ) : ℂ) := by
    intro j
    have := cP_ofReal hb j 0
    rwa [Complex.ofReal_zero] at this
  rw [e]
  constructor
  · have N := LT_none_iff hb h1 (i+1) ((iter (fun t : ℝ => b ^ t) (i+1) x +
        iter (fun t : ℝ => b ^ t) (i+1) y : ℝ) : ℂ)
    constructor
    · rintro ⟨p, hp⟩ j _ hj h
      rw [N.2 ⟨j, hj, by rw [c, h]⟩] at hp
      exact absurd hp nofun
    · intro H
      cases hL : LT b (List.replicate (i+1) 0) ((iter (fun t : ℝ => b ^ t) (i+1) x +
          iter (fun t : ℝ => b ^ t) (i+1) y : ℝ) : ℂ) with
      | some z => exact ⟨ofC z, rfl⟩
      | none =>
        obtain ⟨j, hj, h⟩ := N.1 hL
        rw [c] at h
        have h' := Complex.ofReal_injective h
        cases j with
        | zero =>
          have h2 : iter (fun t : ℝ => b ^ t) (i+1) x + iter (fun t : ℝ => b ^ t) (i+1) y = 0 := h'
          linarith
        | succ j => exact absurd h' (H (j+1) (Nat.succ_pos j) hj)
  · intro p hp
    obtain ⟨z, _, hz⟩ := Option.map_eq_some_iff.1 hp
    exact ⟨z, hz.symm⟩

/-- Complex values, part (b): the value is real if and only if `P_k (x) + P_k (y)` is in
`D(b,k)`. -/
theorem complex_value_real_iff (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (x y : ℝ) :
    (∃ r : ℝ, extM b (-(k : Int)) (ofR x) (ofR y) = some (ofR r)) ↔
      Domain (fun t : ℝ => b ^ t) k
        (iter (fun t : ℝ => b ^ t) k x + iter (fun t : ℝ => b ^ t) k y) := by
  rw [← real_neg_exists hb h1]
  exact exists_congr fun r => ext_real_value_iff hb h1 k x y r

/-- Complex values, part (c): if the first logarithm of a positive number has an index
`m ≠ 0`, all the logarithms exist, for any other indices, and none is real. -/
theorem complex_value_with_turns (hb : 0 < b) (h1 : b ≠ 1) {m : ℤ} (hm : m ≠ 0) (l : List ℤ)
    {s : ℝ} (hs : 0 < s) : ∃ z, LT b (m :: l) (s : ℂ) = some z ∧ ∀ r : ℝ, z ≠ r := by
  rw [LT_cons (Complex.ofReal_ne_zero.2 hs.ne')]
  apply LT_not_real hb h1
  intro r h
  have hl := logC_ne hb h1
  unfold clog at h
  rw [div_eq_iff hl, ← Complex.ofReal_log hs.le] at h
  have h2 := congrArg Complex.im h
  have h3 : 2 * Real.pi * (m : ℝ) = 0 := by simpa using h2
  have : (m : ℝ) = 0 := by
    rcases mul_eq_zero.1 h3 with h | h
    · exact absurd h Real.two_pi_pos.ne'
    · exact h
  exact hm (by exact_mod_cast this)

/-- Complex operands. If neither `w` nor `P_k (r) - w` is one of `P_0 (0), ...,
P_{k-1} (0)`, then `x = L_k (w)` and `y = L_k (P_k (r) - w)` give `x M(b,-k) y = r`. -/
theorem complex_operands (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (r : ℝ) (w : ℂ)
    (hw : ∀ j < k, w ≠ cP b j 0) (hw' : ∀ j < k, cP b k r - w ≠ cP b j 0) :
    ∃ x y : ℂ, LT b (List.replicate k 0) w = some x ∧
      LT b (List.replicate k 0) (cP b k r - w) = some y ∧
      extM b (-(k : Int)) (ofC x) (ofC y) = some (ofR r) := by
  have ex : ∀ u : ℂ, (∀ j < k, u ≠ cP b j 0) → ∃ x, LT b (List.replicate k 0) u = some x := by
    intro u hu
    cases h : LT b (List.replicate k 0) u with
    | some x => exact ⟨x, rfl⟩
    | none =>
      obtain ⟨j, hj, e⟩ := (LT_none_iff hb h1 k u).1 h
      exact absurd e (hu j hj)
  obtain ⟨x, hx⟩ := ex w hw
  obtain ⟨y, hy⟩ := ex _ hw'
  refine ⟨x, y, hx, hy, ?_⟩
  have e1 := cP_of_LT hb h1 _ hx
  have e2 := cP_of_LT hb h1 _ hy
  rw [List.length_replicate] at e1 e2
  rw [extM_neg_ofC, e1, e2, add_sub_cancel, cP_ofReal hb, ← iterLog_ofC]
  exact iterLog_ofR hb h1 k r

/-- Every real number is a value at every negative level, with complex operands. -/
theorem complex_operands_exist (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (r : ℝ) :
    ∃ x y : ℂ, extM b (-(k : Int)) (ofC x) (ofC y) = some (ofR r) := by
  have c : ∀ j, (cP b j 0).im = 0 := by
    intro j
    have := cP_ofReal hb j 0
    rw [Complex.ofReal_zero] at this
    rw [this, Complex.ofReal_im]
  obtain ⟨x, y, _, _, h⟩ := complex_operands hb h1 k r Complex.I
    (fun j _ h => by
      have := congrArg Complex.im h
      rw [c, Complex.I_im] at this; exact one_ne_zero this)
    (fun j _ h => by
      have := congrArg Complex.im h
      rw [c, cP_ofReal hb, Complex.sub_im, Complex.ofReal_im, Complex.I_im] at this
      norm_num at this)
  exact ⟨x, y, h⟩

/-! Approximate neutral elements. -/

/-- The iterated logarithm stops only at the numbers `P_j (0)`, for any indices. -/
theorem LT_none (hb : 0 < b) (h1 : b ≠ 1) (l : List ℤ) : ∀ {w : ℂ}, LT b l w = none →
    ∃ j < l.length, w = cP b j 0 := by
  induction l with
  | nil => intro w h; exact absurd h nofun
  | cons m l ih =>
    intro w h
    by_cases hw : w = 0
    · exact ⟨0, Nat.succ_pos _, hw⟩
    · rw [LT_cons hw] at h
      obtain ⟨j, hj, e⟩ := ih h
      exact ⟨j+1, Nat.succ_lt_succ hj, by rw [cP_succ, ← e, cpow_clog hb h1 m hw]⟩

/-- Near `P_k (x)`, `x` real, the principal iterated logarithm exists and is near `x`. -/
theorem LT_continuous (hb : 0 < b) (h1 : b ≠ 1) (x : ℝ) (k : Nat) : ∀ e > 0,
    ∀ᶠ u in 𝓝 (cP b k (x : ℂ)), ∃ v, LT b (List.replicate k 0) u = some v ∧ ‖v - x‖ < e := by
  induction k with
  | zero =>
    intro e he
    filter_upwards [Metric.ball_mem_nhds (x : ℂ) he] with u hu
    exact ⟨u, rfl, by rw [← dist_eq_norm]; exact hu⟩
  | succ k ih =>
    intro e he
    have pos : 0 < iter (fun t : ℝ => b ^ t) (k+1) x := Real.rpow_pos_of_pos hb _
    have hr := cP_ofReal hb (k+1) x
    have hne : cP b (k+1) (x : ℂ) ≠ 0 := by rw [hr]; exact Complex.ofReal_ne_zero.2 pos.ne'
    have hc : ContinuousAt (clog b 0) (cP b (k+1) (x : ℂ)) := by
      have : cP b (k+1) (x : ℂ) ∈ Complex.slitPlane := by
        rw [hr]; exact Complex.ofReal_mem_slitPlane.2 pos
      exact ((continuousAt_clog this).add continuousAt_const).div_const _
    have hv : clog b 0 (cP b (k+1) (x : ℂ)) = cP b k (x : ℂ) := by
      rw [cP_succ, (clog_cpow_iff hb h1 _).2]
      rw [cP_ofReal hb, Complex.ofReal_im, mul_zero]
      exact ⟨by linarith [Real.pi_pos], Real.pi_pos.le⟩
    have h2 := hc.eventually (by rw [hv]; exact ih e he)
    filter_upwards [h2, isOpen_ne.mem_nhds hne] with u hu hu0
    obtain ⟨v, h3, h4⟩ := hu
    refine ⟨v, ?_, h4⟩
    show LT b (0 :: List.replicate k 0) u = some v
    rw [LT_cons hu0, h3]

/-- Approximate neutral elements at every negative level. Let `w → 0` through nonzero
complex numbers, with any angles, and let `Z` be the iterated logarithm of `w` with `k`
indices, which can depend on `w`. Then `Z` exists for small `w` and `x M(b,-k) Z → x`. -/
theorem approximate_neutral (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (x : ℝ) {e : ℝ} (he : 0 < e) :
    ∃ δ > 0, ∀ w : ℂ, w ≠ 0 → ‖w‖ < δ → ∀ l : List ℤ, l.length = k →
      ∃ Z v : ℂ, LT b l w = some Z ∧ extM b (-(k : Int)) (ofR x) (ofC Z) = some (ofC v) ∧
        ‖v - x‖ < e := by
  -- a number below all `P_j (0)` with `1 ≤ j < k`
  have small : ∀ n : Nat, ∃ δ > 0, ∀ j, 1 ≤ j → j < n → δ ≤ ‖cP b j 0‖ := by
    intro n
    induction n with
    | zero => exact ⟨1, one_pos, fun j _ h => absurd h (Nat.not_lt_zero j)⟩
    | succ n ih =>
      obtain ⟨δ, hδ, h⟩ := ih
      cases n with
      | zero => exact ⟨1, one_pos, fun j h1 h2 => by omega⟩
      | succ n =>
        have p : 0 < ‖cP b (n+1) 0‖ := norm_pos_iff.2 (cpow_ne_zero_base hb _)
        refine ⟨min δ ‖cP b (n+1) 0‖, lt_min hδ p, fun j j1 j2 => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 j2 with j3 | rfl
        · exact (min_le_left _ _).trans (h j j1 j3)
        · exact min_le_right _ _
  obtain ⟨δ₁, hδ₁, s1⟩ := small k
  obtain ⟨δ₂, hδ₂, s2⟩ := Metric.eventually_nhds_iff.1 (LT_continuous hb h1 x k e he)
  refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun w hw0 hw l hl => ?_⟩
  cases hZ : LT b l w with
  | none =>
    obtain ⟨j, hj, ej⟩ := LT_none hb h1 l hZ
    cases j with
    | zero => exact absurd ej hw0
    | succ j =>
      have := s1 (j+1) (Nat.succ_pos j) (by omega)
      rw [← ej] at this
      exact absurd (hw.trans_le (min_le_left _ _)) (not_lt.2 this)
  | some Z =>
    have eZ := cP_of_LT hb h1 l hZ
    rw [hl] at eZ
    obtain ⟨v, hv, hv2⟩ := s2 (y := cP b k (x : ℂ) + w) (by
      rw [dist_eq_norm, add_sub_cancel_left]; exact hw.trans_le (min_le_right _ _))
    refine ⟨Z, v, rfl, ?_, hv2⟩
    show extM b _ (ofC (x : ℂ)) (ofC Z) = _
    rw [extM_neg_ofC, eZ, hv]; rfl

/-! What the principal logarithm loses. -/

/-- Level 2 with the principal logarithm, on the nonzero complex numbers. -/
noncomputable def prin (b : ℝ) (x y : ℂ) : ℂ := (b : ℂ) ^ (clog b 0 x * clog b 0 y)

theorem clog_zero (b : ℝ) (w : ℂ) : clog b 0 w = Complex.log w / (Real.log b : ℂ) := by
  unfold clog; push_cast; ring

theorem prin_comm (b : ℝ) (x y : ℂ) : prin b x y = prin b y x := by unfold prin; rw [mul_comm]

/-- `1` is absorbing. -/
theorem prin_one (b : ℝ) (x : ℂ) : prin b x 1 = 1 := by
  unfold prin; rw [clog_zero b 1, Complex.log_one, zero_div, mul_zero, Complex.cpow_zero]

/-- `x ∘ b^m = x^m` for every integer `m`; with `m = 1`, `b` is neutral. -/
theorem prin_zpow (hb : 0 < b) (h1 : b ≠ 1) {x : ℂ} (hx : x ≠ 0) (m : ℤ) :
    prin b x ((b : ℂ) ^ m) = x ^ m := by
  have hl := logC_ne hb h1
  have e : clog b 0 ((b : ℂ) ^ m) = (m : ℂ) := by
    rw [clog_zero, ← Complex.ofReal_zpow, ← Complex.ofReal_log (zpow_pos hb m).le, Real.log_zpow]
    push_cast; exact mul_div_cancel_right₀ _ hl
  unfold prin
  rw [e, Complex.cpow_mul_int, cpow_clog hb h1 0 hx]

/-- The operation is not associative: with `b = 2`, `((-1) ∘ 4) ∘ √2 = 1` and
`(-1) ∘ (4 ∘ √2) = -1`. -/
theorem prin_not_assoc : prin 2 (prin 2 (-1) 4) (Real.sqrt 2 : ℝ) = 1 ∧
    prin 2 (-1) (prin 2 4 (Real.sqrt 2 : ℝ)) = -1 := by
  have h2 : (0 : ℝ) < 2 := two_pos
  have h21 : (2 : ℝ) ≠ 1 := by norm_num
  have hl := logC_ne h2 h21
  have m1 : (-1 : ℂ) ≠ 0 := by norm_num
  have c1 : prin 2 (-1) 4 = 1 := by
    have := prin_zpow h2 h21 m1 2
    rw [show (((2 : ℝ) : ℂ) ^ (2 : ℤ)) = 4 by norm_num] at this
    rw [this]; norm_num
  have cs : clog 2 0 ((Real.sqrt 2 : ℝ) : ℂ) = 1 / 2 := by
    rw [clog_zero, ← Complex.ofReal_log (Real.sqrt_nonneg 2), Real.log_sqrt h2.le]
    push_cast; field_simp
  have c4 : clog 2 0 4 = 2 := by
    rw [clog_zero, show (4 : ℂ) = ((4 : ℝ) : ℂ) by norm_num, ← Complex.ofReal_log (by norm_num),
      show (4 : ℝ) = 2 ^ (2 : ℕ) by norm_num, Real.log_pow]
    push_cast; field_simp
  have c2 : prin 2 4 ((Real.sqrt 2 : ℝ) : ℂ) = 2 := by
    unfold prin
    rw [cs, c4, show (2 : ℂ) * (1 / 2) = 1 by norm_num, Complex.cpow_one]; norm_num
  constructor
  · rw [c1, prin_comm, prin_one]
  · rw [c2]
    have := prin_zpow h2 h21 m1 1
    rw [zpow_one, zpow_one] at this
    rw [show (2 : ℂ) = ((2 : ℝ) : ℂ) by norm_num]; exact this

/-- It does not distribute over the multiplication: with `b = 2`,
`(-1) ∘ ((-1)(-1)) = 1`, but `((-1) ∘ (-1))² = e^(-2π²/ln 2)`, which is not 1. -/
theorem prin_not_distrib : prin 2 (-1) ((-1) * (-1)) = 1 ∧
    prin 2 (-1) (-1) * prin 2 (-1) (-1) = ((Real.exp (-2 * Real.pi ^ 2 / Real.log 2) : ℝ) : ℂ) ∧
    ((Real.exp (-2 * Real.pi ^ 2 / Real.log 2) : ℝ) : ℂ) ≠ 1 := by
  have h2 : (0 : ℝ) < 2 := two_pos
  have hl := logC_ne h2 (by norm_num : (2 : ℝ) ≠ 1)
  refine ⟨?_, ?_, ?_⟩
  · rw [show (-1 : ℂ) * (-1) = 1 by norm_num, prin_one]
  · unfold prin
    rw [← Complex.cpow_add _ _ (Complex.ofReal_ne_zero.2 h2.ne'), cpow_eq_exp h2, clog_zero,
      Complex.log_neg_one, Complex.ofReal_exp]
    congr 1
    push_cast
    field_simp
    linear_combination 2 * Complex.I_sq
  · intro h
    have h' : Real.exp (-2 * Real.pi ^ 2 / Real.log 2) = 1 := by exact_mod_cast h
    rw [Real.exp_eq_one_iff] at h'
    have p : 0 < Real.log 2 := Real.log_pos one_lt_two
    have q : 0 < Real.pi ^ 2 := pow_pos Real.pi_pos 2
    have : -2 * Real.pi ^ 2 / Real.log 2 < 0 := div_neg_of_neg_of_pos (by linarith) p
    linarith

/-- Level `-1` of a complex number with itself: `z M(b,-1) z = log_b 2 + log_b (b^z)`, and
this is `z + log_b 2` if and only if the angle `λ Im z` is in `(-π, π]`. -/
theorem self_level_neg_one (hb : 0 < b) (h1 : b ≠ 1) (z : ℂ) :
    extM b (-1) (ofC z) (ofC z) =
      some (ofC ((Real.logb b 2 : ℝ) + clog b 0 ((b : ℂ) ^ z))) ∧
    (extM b (-1) (ofC z) (ofC z) = some (ofC (z + (Real.logb b 2 : ℝ))) ↔
      -Real.pi < Real.log b * z.im ∧ Real.log b * z.im ≤ Real.pi) := by
  have h0 : (b : ℂ) ^ z ≠ 0 := cpow_ne_zero_base hb z
  have h20 : ((2 : ℝ) : ℂ) * (b : ℂ) ^ z ≠ 0 := mul_ne_zero (Complex.ofReal_ne_zero.2 two_ne_zero) h0
  have e : extM b (-1) (ofC z) (ofC z) =
      some (ofC ((Real.logb b 2 : ℝ) + clog b 0 ((b : ℂ) ^ z))) := by
    have e1 : extM b (-1) (ofC z) (ofC z) = (LT b [0] (cP b 1 z + cP b 1 z)).map ofC :=
      extM_neg_ofC 1 z z
    have e2 : cP b 1 z + cP b 1 z = ((2 : ℝ) : ℂ) * (b : ℂ) ^ z := by
      show (b : ℂ) ^ z + (b : ℂ) ^ z = _
      push_cast; ring
    rw [e1, e2, LT_cons h20]
    show some (ofC _) = _
    congr 2
    rw [clog_zero, clog_zero, Complex.log_ofReal_mul two_pos h0]
    unfold Real.logb
    push_cast; ring
  refine ⟨e, ?_⟩
  rw [e, ← clog_cpow_iff hb h1 z]
  constructor
  · intro h
    have h' := ofC_injective (Option.some.inj h)
    linear_combination h'
  · intro h; rw [h, add_comm]

end ExtendedMore

/-! ### The Marta complex numbers with hyperreal data

The hyperreal numbers are the ultrapower of the reals on `ℕ`, which is the definition of
`Hyperreal` in Mathlib.
An element of `Star α` is a sequence of elements of `α`, and two sequences are equal
when they agree on a set of the ultrafilter. A function or a relation is extended term
by term. -/

namespace Marta
open Set Obj Filter

/-- The ultrapower of `α`. -/
abbrev Star (α : Type*) := Germ (hyperfilter ℕ : Filter ℕ) α

theorem ev_exists {β : Type*} [Nonempty β] {r : ℕ → β → Prop}
    (h : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), ∃ y, r n y) :
    ∃ f : ℕ → β, ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), r n (f n) := by
  classical
  refine ⟨fun n => if hn : ∃ y, r n y then hn.choose else Classical.arbitrary β, ?_⟩
  filter_upwards [h] with n hn
  rw [dif_pos hn]; exact hn.choose_spec

theorem star_ne {α : Type*} {f g : ℕ → α} :
    (f : Star α) ≠ (g : Star α) ↔ ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), f n ≠ g n := by
  rw [Ne, Germ.coe_eq]; exact Ultrafilter.eventually_not.symm

/-! The set. -/

/-- An ordinary object with hyperreal data: the polar form `(r, φ, v)`, with `r > 0` and
`φ` in `*(-π, π]`, can be prescribed at will and determines the object. -/
theorem star_obj_unique (r φ v : Star ℝ) (hr : 0 < r) (h1 : ((-Real.pi : ℝ) : Star ℝ) < φ)
    (h2 : φ ≤ ((Real.pi : ℝ) : Star ℝ)) :
    ∃! Z : Star Obj, Germ.map Obj.r Z = r ∧ Germ.map Obj.φ Z = φ ∧ Germ.map Obj.v Z = v := by
  induction r using Germ.inductionOn with | _ r
  induction φ using Germ.inductionOn with | _ φ
  induction v using Germ.inductionOn with | _ v
  have hr' : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), 0 < r n := Germ.coe_pos.1 hr
  have h1' : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), -Real.pi < φ n := Germ.coe_lt.1 h1
  have h2' : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), φ n ≤ Real.pi := Germ.coe_le.1 h2
  haveI : Nonempty Obj := ⟨num 1 one_ne_zero⟩
  obtain ⟨Z, hZ⟩ := ev_exists (r := fun n (Z : Obj) => Z.r = r n ∧ Z.φ = φ n ∧ Z.v = v n) (by
    filter_upwards [hr', h1', h2'] with n a b c
    exact ⟨ofPolar (r n) (φ n) (v n) a b c, rfl, rfl, rfl⟩)
  refine ⟨(Z : Star Obj), ⟨Germ.coe_eq.2 (hZ.mono fun n h => h.1),
    Germ.coe_eq.2 (hZ.mono fun n h => h.2.1), Germ.coe_eq.2 (hZ.mono fun n h => h.2.2)⟩, ?_⟩
  intro W hW
  induction W using Germ.inductionOn with | _ W
  obtain ⟨e1, e2, e3⟩ := hW
  apply Germ.coe_eq.2
  filter_upwards [hZ, Germ.coe_eq.1 e1, Germ.coe_eq.1 e2, Germ.coe_eq.1 e3] with n h a b c
  exact ext_polar (Eq.trans a h.1.symm) (Eq.trans b h.2.1.symm) (Eq.trans c h.2.2.symm)

/-- A coordinate of `Star Line` is a hyperreal number, `+∞` or `-∞`: the ultrapower adds
no other infinite symbol. -/
theorem star_line_cases (l : Star Line) :
    (∃ x : Star ℝ, l = Germ.map Line.num x) ∨ l = ((Line.pinf : Line) : Star Line) ∨
      l = ((Line.ninf : Line) : Star Line) := by
  induction l using Germ.inductionOn with | _ l
  have h : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ),
      (∃ x, l n = .num x) ∨ (l n = .pinf ∨ l n = .ninf) := Eventually.of_forall fun n => by
    cases l n with
    | num x => exact Or.inl ⟨x, rfl⟩
    | pinf => exact Or.inr (Or.inl rfl)
    | ninf => exact Or.inr (Or.inr rfl)
  rcases Ultrafilter.eventually_or.1 h with h | h
  · obtain ⟨x, hx⟩ := ev_exists h
    exact Or.inl ⟨(x : Star ℝ), Germ.coe_eq.2 hx⟩
  · rcases Ultrafilter.eventually_or.1 h with h | h
    · exact Or.inr (Or.inl (Germ.coe_eq.2 h))
    · exact Or.inr (Or.inr (Germ.coe_eq.2 h))

/-- An element of `Star MC` is an ordinary object with hyperreal data, the common zero, a
zero `0_Θ` with `Θ` hyperreal, or an absolute infinity. -/
theorem star_mc_cases (u : Star MC) :
    (∃ Z : Star Obj, u = Germ.map MC.ord Z) ∨ u = ((MC.zero : MC) : Star MC) ∨
      (∃ t : Star ℝ, u = Germ.map MC.dzero t) ∨ ∃ I : Star AInf, u = Germ.map MC.inf I := by
  haveI : Nonempty Obj := ⟨num 1 one_ne_zero⟩
  haveI : Nonempty AInf := ⟨halfP 0⟩
  induction u using Germ.inductionOn with | _ u
  have h : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), (∃ Z, u n = .ord Z) ∨ (u n = .zero ∨
      ((∃ t, u n = .dzero t) ∨ ∃ I, u n = .inf I)) := Eventually.of_forall fun n => by
    cases u n with
    | ord Z => exact Or.inl ⟨Z, rfl⟩
    | zero => exact Or.inr (Or.inl rfl)
    | dzero t => exact Or.inr (Or.inr (Or.inl ⟨t, rfl⟩))
    | inf I => exact Or.inr (Or.inr (Or.inr ⟨I, rfl⟩))
  rcases Ultrafilter.eventually_or.1 h with h | h
  · obtain ⟨x, hx⟩ := ev_exists h
    exact Or.inl ⟨(x : Star Obj), Germ.coe_eq.2 hx⟩
  · rcases Ultrafilter.eventually_or.1 h with h | h
    · exact Or.inr (Or.inl (Germ.coe_eq.2 h))
    · rcases Ultrafilter.eventually_or.1 h with h | h
      · obtain ⟨x, hx⟩ := ev_exists h
        exact Or.inr (Or.inr (Or.inl ⟨(x : Star ℝ), Germ.coe_eq.2 hx⟩))
      · obtain ⟨x, hx⟩ := ev_exists h
        exact Or.inr (Or.inr (Or.inr ⟨(x : Star AInf), Germ.coe_eq.2 hx⟩))

/-! The three pieces and the operation, with hyperreal data. -/

variable {b : ℝ}

/-- The extension of a function with several possible values. -/
noncomputable def liftS {α β : Type*} (f : α → Set β) (u : Star α) : Set (Star β) :=
  {v | Germ.LiftRel (fun a c => c ∈ f a) u v}

theorem mem_liftS {α β : Type*} {f : α → Set β} {u : ℕ → α} {v : ℕ → β} :
    (v : Star β) ∈ liftS f (u : Star α) ↔
      ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), v n ∈ f (u n) := Iff.rfl

theorem liftS_bind {α β γ : Type*} [Nonempty β] (f : α → Set β) (g : β → Set γ) (u : Star α) :
    (⋃ y ∈ liftS f u, liftS g y) = liftS (fun x => ⋃ y ∈ f x, g y) u := by
  induction u using Germ.inductionOn with | _ u
  ext w
  induction w using Germ.inductionOn with | _ w
  rw [mem_liftS]
  constructor
  · intro h
    obtain ⟨y, hy, hw⟩ := mem_iUnion₂.1 h
    induction y using Germ.inductionOn with | _ y
    filter_upwards [mem_liftS.1 hy, mem_liftS.1 hw] with n a c
    exact mem_biUnion a c
  · intro h
    obtain ⟨y, hy⟩ := ev_exists (r := fun n y => y ∈ f (u n) ∧ w n ∈ g y) (h.mono fun n h => by
      obtain ⟨y, h1, h2⟩ := mem_iUnion₂.1 h
      exact ⟨y, h1, h2⟩)
    exact mem_biUnion (x := (y : Star β)) (mem_liftS.2 (hy.mono fun n h => h.1))
      (mem_liftS.2 (hy.mono fun n h => h.2))

theorem liftS_singleton {α : Type*} (u : Star α) : liftS (fun x : α => {x}) u = {u} := by
  induction u using Germ.inductionOn with | _ u
  ext w
  induction w using Germ.inductionOn with | _ w
  exact Germ.coe_eq.symm

theorem iterS_liftS {α : Type*} [Nonempty α] (f : α → Set α) (k : Nat) : ∀ u : Star α,
    iterS (liftS f) k u = liftS (iterS f k) u := by
  induction k with
  | zero => intro u; exact (liftS_singleton u).symm
  | succ k ih =>
    intro u
    show (⋃ y ∈ liftS f u, iterS (liftS f) k y) = _
    rw [iUnion₂_congr fun y _ => ih y, liftS_bind]; rfl

instance : Nonempty MC := ⟨.zero⟩

/-- The exponential. -/
noncomputable def hexp (hb : 0 < b) : Star MC → Set (Star MC) := liftS (expM hb)

/-- The logarithm. -/
noncomputable def hlog (b : ℝ) : Star MC → Set (Star MC) := liftS (logM b)

/-- Level 0. -/
noncomputable def hadd (u v : Star MC) : Set (Star MC) :=
  liftS (fun p : MC × MC => addM p.1 p.2) (Germ.map₂ Prod.mk u v)

/-- The possible values of `x M(b,-k) y = L_k (P_k (x) + P_k (y))`. -/
noncomputable def hop (hb : 0 < b) (k : Nat) (x y : Star MC) : Set (Star MC) :=
  ⋃ u ∈ iterS (hexp hb) k x, ⋃ v ∈ iterS (hexp hb) k y, ⋃ s ∈ hadd u v, iterS (hlog b) k s

/-- The transfer for the operation. -/
theorem mem_hop (hb : 0 < b) (k : Nat) (x y w : ℕ → MC) :
    (w : Star MC) ∈ hop hb k (x : Star MC) (y : Star MC) ↔
      ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), w n ∈ opM hb k (x n) (y n) := by
  unfold hop hexp hlog hadd
  simp only [iterS_liftS]
  constructor
  · intro h
    obtain ⟨u, hu, h⟩ := mem_iUnion₂.1 h
    obtain ⟨v, hv, h⟩ := mem_iUnion₂.1 h
    obtain ⟨s, hs, h⟩ := mem_iUnion₂.1 h
    induction u using Germ.inductionOn with | _ u
    induction v using Germ.inductionOn with | _ v
    induction s using Germ.inductionOn with | _ s
    have hs' : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), s n ∈ addM (u n) (v n) := hs
    filter_upwards [mem_liftS.1 hu, mem_liftS.1 hv, hs', mem_liftS.1 h] with n a c d e
    exact mem_biUnion a (mem_biUnion c (mem_biUnion d e))
  · intro h
    obtain ⟨p, hp⟩ := ev_exists (r := fun n (p : MC × MC × MC) =>
      p.1 ∈ iterS (expM hb) k (x n) ∧ p.2.1 ∈ iterS (expM hb) k (y n) ∧
        p.2.2 ∈ addM p.1 p.2.1 ∧ w n ∈ iterS (logM b) k p.2.2) (h.mono fun n h => by
      obtain ⟨u, hu, h⟩ := mem_iUnion₂.1 h
      obtain ⟨v, hv, h⟩ := mem_iUnion₂.1 h
      obtain ⟨s, hs, h⟩ := mem_iUnion₂.1 h
      exact ⟨(u, v, s), hu, hv, hs, h⟩)
    have hs : ((fun n => (p n).2.2 : ℕ → MC) : Star MC) ∈
        liftS (fun p : MC × MC => addM p.1 p.2) (Germ.map₂ Prod.mk
          ((fun n => (p n).1 : ℕ → MC) : Star MC) ((fun n => (p n).2.1 : ℕ → MC) : Star MC)) :=
      hp.mono fun n h => h.2.2.1
    exact mem_biUnion (x := ((fun n => (p n).1 : ℕ → MC) : Star MC)) (hp.mono fun n h => h.1)
      (mem_biUnion (x := ((fun n => (p n).2.1 : ℕ → MC) : Star MC)) (hp.mono fun n h => h.2.1)
        (mem_biUnion (x := ((fun n => (p n).2.2 : ℕ → MC) : Star MC)) hs
          (hp.mono fun n h => h.2.2.2)))

/-- A real number as an element of the set with hyperreal data. -/
noncomputable def hreal (x : ℝ) : Star MC := ((ofReal x : MC) : Star MC)

/-! Exact neutral elements. -/

/-- `h` is an exact neutral element for the reals at level `-k`. -/
def HExact (hb : 0 < b) (k : Nat) (h : Star MC) : Prop := ∀ x : ℝ, hop hb k (hreal x) h = {hreal x}

/-- One real operand is enough for an exact neutral element with real data. -/
theorem exactNeutral_of_one (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) {h : MC} {x : ℝ}
    (hx : opM hb k (ofReal x) h = {ofReal x}) : ExactNeutral hb k h := by
  refine (exactNeutral_iff_zero hb h1 hk h).2 fun v hv => ?_
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have pos : 0 < iter (fun t : ℝ => b ^ t) (j+1) x := Real.rpow_pos_of_pos hb _
  rw [opM_ofReal, ofReal_pos pos] at hx
  obtain ⟨s, hs⟩ := addM_ord_nonempty
    (num ((iter (fun t : ℝ => b ^ t) (j+1) x : ℝ) : ℂ) (Complex.ofReal_ne_zero.2 pos.ne')) v
  obtain ⟨y, hy⟩ := iterS_nonempty (logM_nonempty b) (j+1) s
  have e : y ∈ ({ofReal x} : Set MC) := by
    rw [← hx]; exact mem_biUnion hv (mem_biUnion hs hy)
  have e' : y = ofReal x := e
  rw [e'] at hy
  obtain ⟨w, hw, ew⟩ := addM_ord_value hs (value_of_iterLogM hb h1 x (j+1) s hy)
  rw [num_val] at ew
  have w0 : w = 0 := by
    have := ew
    rwa [add_eq_left] at this
  rw [isZero_iff, hw, w0]

/-- The transfer for the exact neutral elements. -/
theorem hexact_iff (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) (h : ℕ → MC) :
    HExact hb k (h : Star MC) ↔
      ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), ExactNeutral hb k (h n) := by
  constructor
  · intro H
    by_contra hc
    rw [← Ultrafilter.eventually_not] at hc
    have H0 := H 0
    have hc' : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ),
        ofReal 0 ∈ opM hb k (ofReal 0) (h n) :=
      (mem_hop hb k (fun _ => ofReal 0) h (fun _ => ofReal 0)).1 (by
        show hreal 0 ∈ hop hb k (hreal 0) _
        rw [H0]; rfl)
    obtain ⟨w, hw⟩ := ev_exists (r := fun n w => w ∈ opM hb k (ofReal 0) (h n) ∧ w ≠ ofReal 0) (by
      filter_upwards [hc, hc'] with n a c
      by_contra hn
      push Not at hn
      exact a (exactNeutral_of_one hb h1 hk (Set.eq_singleton_iff_unique_mem.2 ⟨c, hn⟩)))
    have m : (w : Star MC) ∈ hop hb k (hreal 0) (h : Star MC) :=
      (mem_hop hb k (fun _ => ofReal 0) h w).2 (hw.mono fun n h => h.1)
    rw [H0] at m
    exact star_ne.2 (hw.mono fun n h => h.2) (show (w : Star MC) = hreal 0 from m)
  · intro H x
    ext w
    induction w using Germ.inductionOn with | _ w
    refine (mem_hop hb k (fun _ => ofReal x) h w).trans ?_
    refine Iff.trans ?_ (Germ.coe_eq (f := w) (g := fun _ => ofReal x)).symm
    refine eventually_congr (H.mono fun n hn => ?_)
    rw [hn x]; exact Iff.rfl

/-- The rectangular form, with coordinates in `*ℝ ∪ {±∞}`. -/
noncomputable def hrect (h : Star MC) : Star Point := Germ.map rect h

/-- The exact neutral elements at the negative levels with hyperreal data, for `b > 1`:
the table of the extended complex numbers, with `c` hyperreal. -/
theorem hexact_table_of_one_lt (hb : 0 < b) (hb1 : 1 < b) (h : Star MC) :
    (HExact hb 1 h ↔ Germ.map Prod.fst (hrect h) = ((Line.ninf : Line) : Star Line)) ∧
    (HExact hb 2 h ↔ ∃ c : Star ℝ, hrect h = Germ.map (fun c => (Line.pinf, Line.num c)) c ∧
      Germ.map (fun c => Real.cos (Real.log b * c)) c < 0) ∧
    ∀ k : Nat, 3 ≤ k → ¬ HExact hb k h := by
  induction h using Germ.inductionOn with | _ h
  have T := fun n => ext_neutral_table_of_one_lt hb1 (rect (h n))
  refine ⟨?_, ?_, ?_⟩
  · rw [hexact_iff hb hb1.ne' (le_refl 1)]
    refine Iff.trans (eventually_congr (Eventually.of_forall fun n => ?_)) Germ.coe_eq.symm
    exact (exactNeutral_iff hb hb1.ne' (le_refl 1) (h n)).trans (T n).1
  · rw [hexact_iff hb hb1.ne' (by norm_num)]
    constructor
    · intro H
      obtain ⟨c, hc⟩ := ev_exists (H.mono fun n hn =>
        (T n).2.1.1 ((exactNeutral_iff hb hb1.ne' (by norm_num) (h n)).1 hn))
      exact ⟨(c : Star ℝ), Germ.coe_eq.2 (hc.mono fun n h => h.1),
        Germ.coe_lt.2 (hc.mono fun n h => h.2)⟩
    · rintro ⟨c, h2, h3⟩
      induction c using Germ.inductionOn with | _ c
      have h3' : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), Real.cos (Real.log b * c n) < 0 :=
        Germ.coe_lt.1 h3
      filter_upwards [Germ.coe_eq.1 h2, h3'] with n a d
      exact (exactNeutral_iff hb hb1.ne' (by norm_num) (h n)).2 ((T n).2.1.2 ⟨c n, a, d⟩)
  · intro k hk H
    obtain ⟨n, hn⟩ := ((hexact_iff hb hb1.ne' (by omega) h).1 H).exists
    exact (T n).2.2 k hk ((exactNeutral_iff hb hb1.ne' (by omega) (h n)).1 hn)

/-- The same table for `0 < b < 1`. -/
theorem hexact_table_of_lt_one (hb : 0 < b) (hb1 : b < 1) (h : Star MC) :
    (HExact hb 1 h ↔ Germ.map Prod.fst (hrect h) = ((Line.pinf : Line) : Star Line)) ∧
    (HExact hb 2 h ↔ ∃ c : Star ℝ, hrect h = Germ.map (fun c => (Line.ninf, Line.num c)) c ∧
      0 < Germ.map (fun c => Real.cos (Real.log b * c)) c) ∧
    (HExact hb 3 h ↔ ∃ c : Star ℝ, hrect h = Germ.map (fun c => (Line.ninf, Line.num c)) c ∧
      ∃ m : Star ℤ, Germ.map (fun c => Real.log b * c) c =
        Germ.map (fun m : ℤ => (2 * m + 1) * Real.pi) m) ∧
    ∀ k : Nat, 4 ≤ k → ¬ HExact hb k h := by
  induction h using Germ.inductionOn with | _ h
  have T := fun n => ext_neutral_table_of_lt_one hb hb1 (rect (h n))
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [hexact_iff hb hb1.ne (le_refl 1)]
    refine Iff.trans (eventually_congr (Eventually.of_forall fun n => ?_)) Germ.coe_eq.symm
    exact (exactNeutral_iff hb hb1.ne (le_refl 1) (h n)).trans (T n).1
  · rw [hexact_iff hb hb1.ne (by norm_num)]
    constructor
    · intro H
      obtain ⟨c, hc⟩ := ev_exists (H.mono fun n hn =>
        (T n).2.1.1 ((exactNeutral_iff hb hb1.ne (by norm_num) (h n)).1 hn))
      exact ⟨(c : Star ℝ), Germ.coe_eq.2 (hc.mono fun n h => h.1),
        Germ.coe_lt.2 (hc.mono fun n h => h.2)⟩
    · rintro ⟨c, h2, h3⟩
      induction c using Germ.inductionOn with | _ c
      have h3' : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), 0 < Real.cos (Real.log b * c n) :=
        Germ.coe_lt.1 h3
      filter_upwards [Germ.coe_eq.1 h2, h3'] with n a d
      exact (exactNeutral_iff hb hb1.ne (by norm_num) (h n)).2 ((T n).2.1.2 ⟨c n, a, d⟩)
  · rw [hexact_iff hb hb1.ne (by norm_num)]
    constructor
    · intro H
      obtain ⟨c, hc⟩ := ev_exists (H.mono fun n hn =>
        (T n).2.2.1.1 ((exactNeutral_iff hb hb1.ne (by norm_num) (h n)).1 hn))
      obtain ⟨m, hm⟩ := ev_exists (hc.mono fun n h => h.2)
      exact ⟨(c : Star ℝ), Germ.coe_eq.2 (hc.mono fun n h => h.1), (m : Star ℤ),
        Germ.coe_eq.2 hm⟩
    · rintro ⟨c, h2, m, h3⟩
      induction c using Germ.inductionOn with | _ c
      induction m using Germ.inductionOn with | _ m
      filter_upwards [Germ.coe_eq.1 h2, Germ.coe_eq.1 h3] with n a d
      exact (exactNeutral_iff hb hb1.ne (by norm_num) (h n)).2 ((T n).2.2.1.2 ⟨c n, a, m n, d⟩)
  · intro k hk H
    obtain ⟨n, hn⟩ := ((hexact_iff hb hb1.ne (by omega) h).1 H).exists
    exact (T n).2.2.2 k hk ((exactNeutral_iff hb hb1.ne (by omega) (h n)).1 hn)

/-! Infinitesimal neutral elements: the computation with real data. -/

/-- The logarithm of a number without turns is its principal logarithm. -/
theorem logM_ofNum (b : ℝ) {z : ℂ} (hz : z ≠ 0) : logM b (ofNum z) = {ofNum (clog b 0 z)} := by
  rw [ofNum_ne hz]
  show {ofNum _} = _
  congr 2
  unfold clog
  have e : (Complex.log z + 2 * Real.pi * ((0 : ℤ) : ℂ) * Complex.I) = Complex.log z := by
    push_cast; ring
  rw [e]
  apply Complex.ext
  · rw [Complex.div_ofReal_re, Complex.log_re]; rfl
  · rw [Complex.div_ofReal_im, Complex.log_im]
    show ((num z hz).angle + 2 * Real.pi * ((0 : ℤ) : ℝ)) / Real.log b = _
    rw [num_angle]; push_cast; rw [mul_zero, add_zero]

theorem iterLogM_ofNum (b : ℝ) (k : Nat) : ∀ {z v : ℂ}, LT b (List.replicate k 0) z = some v →
    iterS (logM b) k (ofNum z) = {ofNum v} := by
  induction k with
  | zero => intro z v h; rw [Option.some.inj h]; rfl
  | succ k ih =>
    intro z v h
    have h' : LT b (0 :: List.replicate k 0) z = some v := h
    by_cases hz : z = 0
    · rw [hz, LT_cons_zero] at h'; exact absurd h' nofun
    · rw [LT_cons hz] at h'
      rw [iterS_of_eq (logM_ofNum b hz), ih h']

/-- The iterated exponential of a number: the last one gives an object in whole form,
which reads the previous value. -/
theorem iterExpM_ofNum (hb : 0 < b) (k : Nat) (z : ℂ) :
    iterS (expM hb) (k+1) (ofNum z) = {.ord (expT hb 0 (cP b k z))} := by
  have key : ∀ (k : Nat) (u : MC) (z : ℂ), rect u = ofC z →
      iterS (expM hb) (k+1) u = {.ord (expT hb 0 (cP b k z))} := by
    intro k
    induction k with
    | zero =>
      intro u z hu
      rw [iterS_of_eq (expM_of_value hb hu)]; rfl
    | succ k ih =>
      intro u z hu
      rw [iterS_of_eq (expM_of_value hb hu), ih _ ((b : ℂ) ^ z) (by
        show ofC (expT hb 0 z).val = _
        rw [expT_val]), cP_succ' k z]
  exact key k _ z (rect_ofNum z)

/-- A real number, with angle 0, plus a number with angle in `(-π, π]`: the rule of
the set `S` leaves one angle, the principal one. -/
theorem addM_principal {X Y : Obj} {p : ℝ} (hX : X.val = p) (aX : X.angle = 0)
    (aY : Y.angle = Complex.arg Y.val) (h0 : X.val + Y.val ≠ 0) :
    addM (.ord X) (.ord Y) = {ofNum (X.val + Y.val)} := by
  classical
  have pi := Real.pi_pos
  have im : (X.val + Y.val).im = Y.val.im := by rw [Complex.add_im, hX, Complex.ofReal_im, zero_add]
  have uniq : ∀ S : Obj, S.IsWhole → S.val = X.val + Y.val → Window X.angle Y.angle S.angle →
      S = num _ h0 := by
    intro S hS hv hw
    obtain ⟨hr, m, hm⟩ := (val_eq_iff S (num _ h0)).1 (by rw [hv, num_val])
    refine whole_ext hS (num_whole _ _) hr ?_
    rw [num_angle] at hm ⊢
    obtain ⟨w1, w2⟩ := hw
    rw [aX, aY] at w1 w2
    have a1 := Complex.neg_pi_lt_arg Y.val
    have a2 := Complex.arg_le_pi Y.val
    have b1 := Complex.neg_pi_lt_arg (X.val + Y.val)
    have b2 := Complex.arg_le_pi (X.val + Y.val)
    have m0 : m = 0 := by
      rcases le_or_gt 0 (Complex.arg Y.val) with h | h
      · have c : 0 ≤ Complex.arg (X.val + Y.val) := by
          rw [Complex.arg_nonneg_iff, im]; exact Complex.arg_nonneg_iff.1 h
        rw [min_eq_left h] at w1
        rw [max_eq_right h] at w2
        have d1 : (m : ℝ) < 1 := by
          by_contra hh; push Not at hh; nlinarith
        have d2 : (-1 : ℝ) < m := by
          by_contra hh; push Not at hh; nlinarith
        have e1 : m < 1 := by exact_mod_cast d1
        have e2 : -1 < m := by exact_mod_cast d2
        omega
      · have c : Complex.arg (X.val + Y.val) < 0 := by
          rw [Complex.arg_neg_iff, im]; exact Complex.arg_neg_iff.1 h
        rw [min_eq_right h.le] at w1
        rw [max_eq_left h.le] at w2
        have d1 : (m : ℝ) < 1 := by
          by_contra hh; push Not at hh; nlinarith
        have d2 : (-1 : ℝ) < m := by
          by_contra hh; push Not at hh; nlinarith
        have e1 : m < 1 := by exact_mod_cast d1
        have e2 : -1 < m := by exact_mod_cast d2
        omega
    rw [hm, m0]; push_cast; ring
  rw [ofNum_ne h0]
  show (ite _ _ _ : Set MC) = _
  rw [if_neg h0]
  apply Set.eq_singleton_iff_unique_mem.2
  constructor
  · obtain ⟨S, h1, h2, h3⟩ := junction_nonempty X Y h0
    exact ⟨S, by rw [uniq S h1 h2 h3], h1, h2, h3⟩
  · rintro u ⟨S, rfl, h1, h2, h3⟩; rw [uniq S h1 h2 h3]

/-- The infinitesimal neutral elements, before the transfer. For small `w ≠ 0` and any
`m₂, ..., m_{k+1}`, `Z = L_{k+1|0,m₂,...} (w)` exists and is not 0, `P_{k+1} (Z)` is `w`
without turns, and `x M(b,-k-1) Z` has exactly one value, a number near `x`. -/
theorem small_neutral (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (x : ℝ) {e : ℝ} (he : 0 < e) :
    ∃ δ > 0, ∀ w : ℂ, w ≠ 0 → ‖w‖ < δ → ∀ l : List ℤ, l.length = k →
      ∃ Z v : ℂ, LT b (0 :: l) w = some Z ∧ Z ≠ 0 ∧
        iterS (expM hb) (k+1) (ofNum Z) = {ofNum w} ∧
        opM hb (k+1) (ofReal x) (ofNum Z) = {ofNum v} ∧ ‖v - x‖ < e ∧ v ≠ x := by
  obtain ⟨δ, hδ, H⟩ := approximate_neutral hb h1 (k+1) x he
  have p : 0 < ‖cP b (k+1) 0‖ := norm_pos_iff.2 (cpow_ne_zero_base hb _)
  refine ⟨min δ ‖cP b (k+1) 0‖, lt_min hδ p, fun w hw0 hw l hl => ?_⟩
  obtain ⟨Z, v, hZ, hv, hve⟩ := H w hw0 (hw.trans_le (min_le_left _ _)) (0 :: l) (by
    rw [List.length_cons, hl])
  have eZ := cP_of_LT hb h1 _ hZ
  rw [List.length_cons, hl] at eZ
  have hv' : extM b (-((k+1 : Nat) : Int)) (ofC (x : ℂ)) (ofC Z) = some (ofC v) := hv
  rw [extM_neg_ofC, map_ofC_eq, eZ] at hv'
  have s0 : cP b (k+1) (x : ℂ) + w ≠ 0 := by
    intro h
    have hv2 : LT b (0 :: List.replicate k 0) (cP b (k+1) (x : ℂ) + w) = some v := hv'
    rw [h, LT_cons_zero] at hv2; exact absurd hv2 nofun
  have hZ' := hZ
  rw [LT_cons hw0] at hZ'
  have eZ' := cP_of_LT hb h1 _ hZ'
  rw [hl] at eZ'
  have hl0 : Real.log b ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hb h1
  -- the two objects that are added
  have Yv : (expT hb 0 (cP b k Z)).val = w := by rw [expT_val]; exact eZ
  have Ya : (expT hb 0 (cP b k Z)).angle = Complex.arg w := by
    rw [expT_angle, eZ', clog_zero, Complex.div_ofReal_im, Complex.log_im, mul_div_cancel₀ _ hl0]
    push_cast; ring
  have Xv : (expT hb 0 (cP b k (x : ℂ))).val = cP b (k+1) (x : ℂ) := expT_val hb 0 _
  have Xa : (expT hb 0 (cP b k (x : ℂ))).angle = 0 := by
    rw [expT_angle, cP_ofReal hb, Complex.ofReal_im]; push_cast; ring
  have pos : 0 < iter (fun t : ℝ => b ^ t) (k+1) x := Real.rpow_pos_of_pos hb _
  refine ⟨Z, v, hZ, ?_, ?_, ?_, hve, ?_⟩
  · intro h
    rw [h] at eZ
    rw [eZ] at hw
    exact absurd (hw.trans_le (min_le_right _ _)) (lt_irrefl _)
  · rw [iterExpM_ofNum, ofNum_ne hw0]
    congr 2
    refine whole_ext (expT_whole hb _ _) (num_whole _ _) ?_ ?_
    · rw [← norm_val, Yv]; rfl
    · rw [Ya, num_angle]
  · unfold opM ofReal
    rw [iterExpM_ofNum, iterExpM_ofNum, biUnion_singleton, biUnion_singleton,
      addM_principal (by rw [Xv, cP_ofReal hb]) Xa (by rw [Ya, Yv]) (by rw [Xv, Yv]; exact s0),
      biUnion_singleton, Xv, Yv]
    exact iterLogM_ofNum b (k+1) hv'
  · intro h
    have e1 := cP_of_LT hb h1 _ hv'
    rw [List.length_replicate, h, left_eq_add] at e1
    exact hw0 e1

/-! Infinitesimal neutral elements: the transfer. -/

/-- The hypercomplex number `w` as an element of the set, without turns. -/
noncomputable def hnum (w : Star ℂ) : Star MC := Germ.map ofNum w

/-- `|w|`. -/
noncomputable def hnorm (w : Star ℂ) : Star ℝ := Germ.map (fun z : ℂ => ‖z‖) w

/-- `w` is infinitesimal. -/
def Infinitesimal (w : Star ℂ) : Prop := ∀ e : ℝ, 0 < e → hnorm w < ((e : ℝ) : Star ℝ)

/-- The logarithm of a number with a hyperinteger number `m` of additional turns. -/
noncomputable def hclog (b : ℝ) (m : Star ℤ) (w : Star ℂ) : Star ℂ := Germ.map₂ (clog b) m w

/-- The iterated logarithm with hyperinteger indices `m₁, m₂, ...`. -/
noncomputable def HLT (b : ℝ) : List (Star ℤ) → Star ℂ → Option (Star ℂ)
  | [], w => some w
  | m :: l, w => open Classical in if w = 0 then none else HLT b l (hclog b m w)

theorem HLT_transfer (b : ℝ) (F : List (ℕ → ℤ)) : ∀ {w z : ℕ → ℂ},
    (∀ᶠ n in (hyperfilter ℕ : Filter ℕ), LT b (F.map fun f => f n) (w n) = some (z n)) →
      HLT b (List.map (fun f : ℕ → ℤ => (f : Star ℤ)) F) (w : Star ℂ) = some (z : Star ℂ) := by
  induction F with
  | nil =>
    intro w z h
    exact congrArg some (Germ.coe_eq.2 (h.mono fun n h => Option.some.inj h))
  | cons m F ih =>
    intro w z h
    have hn : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), w n ≠ 0 := h.mono fun n h h0 => by
      have h' : LT b (m n :: F.map fun f => f n) (w n) = some (z n) := h
      rw [h0, LT_cons_zero] at h'; exact absurd h' nofun
    have hw : (w : Star ℂ) ≠ 0 := star_ne.2 hn
    refine (if_neg hw).trans ?_
    refine ih (w := fun n => clog b (m n) (w n)) ?_
    filter_upwards [h, hn] with n h h0
    have h' : LT b (m n :: F.map fun f => f n) (w n) = some (z n) := h
    rwa [LT_cons h0] at h'

theorem exists_rep_list (l : List (Star ℤ)) :
    ∃ F : List (ℕ → ℤ), l = List.map (fun f : ℕ → ℤ => (f : Star ℤ)) F := by
  induction l with
  | nil => exact ⟨[], rfl⟩
  | cons m l ih =>
    obtain ⟨F, rfl⟩ := ih
    induction m using Germ.inductionOn with | _ m
    exact ⟨m :: F, rfl⟩

/-- Infinitesimal neutral elements at every negative level. Let `w` be an infinitesimal
hypercomplex number, not 0, and let `m₂, ..., m_{k+1}` be hyperintegers. Then
`Z = L_{k+1|0,m₂,...,m_{k+1}} (w)` exists and is an ordinary object, `P_{k+1} (Z) = w`, and
for every real `x` the operation `x M(b,-k-1) Z` has exactly one value, which is a number
infinitely close to `x` and different from `x`. -/
theorem infinitesimal_neutral (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) {w : Star ℂ} (hw : w ≠ 0)
    (hi : Infinitesimal w) (l : List (Star ℤ)) (hl : l.length = k) :
    ∃ Z : Star ℂ, HLT b (0 :: l) w = some Z ∧ Z ≠ 0 ∧
      iterS (hexp hb) (k+1) (hnum Z) = {hnum w} ∧
      ∀ x : ℝ, ∃ v : Star ℂ, hop hb (k+1) (hreal x) (hnum Z) = {hnum v} ∧
        Infinitesimal (v - ((x : ℂ) : Star ℂ)) ∧ v ≠ ((x : ℂ) : Star ℂ) := by
  classical
  obtain ⟨F, rfl⟩ := exists_rep_list l
  rw [List.length_map] at hl
  induction w using Germ.inductionOn with | _ w
  have hw' : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), w n ≠ 0 := star_ne.1 hw
  have hi' : ∀ e : ℝ, 0 < e → ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), ‖w n‖ < e :=
    fun e he => Germ.coe_lt.1 (hi e he)
  -- the real statement holds for almost all the terms
  have R : ∀ (x e : ℝ), 0 < e → ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), ∃ Z v : ℂ,
      LT b (0 :: F.map fun f => f n) (w n) = some Z ∧ Z ≠ 0 ∧
        iterS (expM hb) (k+1) (ofNum Z) = {ofNum (w n)} ∧
        opM hb (k+1) (ofReal x) (ofNum Z) = {ofNum v} ∧ ‖v - x‖ < e ∧ v ≠ x := by
    intro x e he
    obtain ⟨δ, hδ, H⟩ := small_neutral hb h1 k x he
    filter_upwards [hw', hi' δ hδ] with n a c
    exact H (w n) a c _ (by rw [List.length_map, hl])
  obtain ⟨Z, hZ⟩ := ev_exists (R 0 1 one_pos)
  refine ⟨(Z : Star ℂ), ?_, ?_, ?_, fun x => ?_⟩
  · refine HLT_transfer b ((fun _ => 0) :: F) (hZ.mono fun n h => ?_)
    obtain ⟨v, h, _⟩ := h
    exact h
  · refine star_ne.2 (hZ.mono fun n h => ?_)
    obtain ⟨v, _, h, _⟩ := h
    exact h
  · show iterS (liftS (expM hb)) (k+1) _ = _
    rw [iterS_liftS]
    ext u
    induction u using Germ.inductionOn with | _ u
    refine Iff.trans ?_ (Germ.coe_eq (f := u) (g := fun n => ofNum (w n))).symm
    refine eventually_congr (hZ.mono fun n h => ?_)
    obtain ⟨v, _, _, h, _⟩ := h
    show u n ∈ iterS (expM hb) (k+1) (ofNum (Z n)) ↔ _
    rw [h]; exact Iff.rfl
  · -- the value does not depend on the bound `e`
    have V : ∀ e : ℝ, 0 < e → ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), ∃ v : ℂ,
        opM hb (k+1) (ofReal x) (ofNum (Z n)) = {ofNum v} ∧ ‖v - x‖ < e ∧ v ≠ x := by
      intro e he
      filter_upwards [hZ, R x e he] with n h h'
      obtain ⟨_, hz, _⟩ := h
      obtain ⟨Z', v, hz', _, _, h3⟩ := h'
      have : Z' = Z n := Option.some.inj (hz'.symm.trans hz)
      rw [this] at h3
      exact ⟨v, h3⟩
    obtain ⟨v, hv⟩ := ev_exists (V 1 one_pos)
    refine ⟨(v : Star ℂ), ?_, ?_, star_ne.2 (hv.mono fun n h => h.2.2)⟩
    · ext u
      induction u using Germ.inductionOn with | _ u
      refine (mem_hop hb (k+1) (fun _ => ofReal x) (fun n => ofNum (Z n)) u).trans ?_
      refine Iff.trans ?_ (Germ.coe_eq (f := u) (g := fun n => ofNum (v n))).symm
      refine eventually_congr (hv.mono fun n h => ?_)
      rw [h.1]; exact Iff.rfl
    · intro e he
      refine Germ.coe_lt.2 ?_
      filter_upwards [hv, V e he] with n h h'
      obtain ⟨v', a, c, _⟩ := h'
      have e1 : ofNum (v n) = ofNum v' := singleton_injective (h.1.symm.trans a)
      have e2 : v n = v' := ofC_injective (by rw [← rect_ofNum, e1, rect_ofNum])
      show ‖v n - x‖ < e
      rw [e2]; exact c

/-- There are infinitesimal numbers other than 0, so that the theorem applies. -/
theorem exists_infinitesimal : ∃ w : Star ℂ, w ≠ 0 ∧ Infinitesimal w := by
  refine ⟨((fun n : ℕ => (((1 : ℝ) / ((n : ℝ) + 1) : ℝ) : ℂ) : ℕ → ℂ) : Star ℂ), ?_, ?_⟩
  · refine star_ne.2 (Eventually.of_forall fun n => ?_)
    exact Complex.ofReal_ne_zero.2 (by positivity)
  · intro e he
    refine Germ.coe_lt.2 ?_
    have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (gt_mem_nhds he)
    rw [← Nat.cofinite_eq_atTop] at h
    refine (h.filter_mono (hyperfilter_le_cofinite (α := ℕ))).mono fun n hn => ?_
    show ‖(((1 : ℝ) / ((n : ℝ) + 1) : ℝ) : ℂ)‖ < e
    rw [Complex.norm_real, Real.norm_of_nonneg (by positivity)]; exact hn

/-- With hyperreal data, the objects in whole form are a field, with level 1 as addition
and level 2 as multiplication, and the logarithm is an isomorphism onto `*ℂ`. -/
theorem hwhole_field (hb : 0 < b) (h1 : b ≠ 1) :
    ∃ F : Field (Star Whole), letI := F
      (∀ x y : Star Whole, Germ.map Subtype.val (x + y) =
        Germ.map₂ (fun x y : Whole => mul1 hb x.1 y.1) x y) ∧
      (∀ x y : Star Whole, Germ.map Subtype.val (x * y) =
        Germ.map₂ (fun x y : Whole => mul2 hb x.1 y.1) x y) ∧
      ∃ f : Star Whole ≃+* Star ℂ, ∀ x, f x = Germ.map (fun x : Whole => logT b 0 x.1) x := by
  let E : Star Whole ≃ Star ℂ :=
    { toFun := Germ.map (logEquiv hb h1)
      invFun := Germ.map (logEquiv hb h1).symm
      left_inv := fun x => by
        induction x using Germ.inductionOn with | _ x
        exact Germ.coe_eq.2 (Eventually.of_forall fun n => (logEquiv hb h1).left_inv (x n))
      right_inv := fun x => by
        induction x using Germ.inductionOn with | _ x
        exact Germ.coe_eq.2 (Eventually.of_forall fun n => (logEquiv hb h1).right_inv (x n)) }
  refine ⟨E.field, ?_, ?_, ?_⟩
  · intro x y
    induction x using Germ.inductionOn with | _ x
    induction y using Germ.inductionOn with | _ y
    rfl
  · intro x y
    induction x using Germ.inductionOn with | _ x
    induction y using Germ.inductionOn with | _ y
    exact Germ.coe_eq.2 (Eventually.of_forall fun n => (mul2_eq hb h1 (x n).1 (y n).1).symm)
  · letI := E.field
    exact ⟨E.ringEquiv, fun x => rfl⟩

end Marta

/-! ### The other results of Section 10 -/

namespace Marta
open Set Obj Filter

variable {b : ℝ}

/-! The values at level 0 and at the negative levels do not see the turns. -/

/-- The value of a sum of two ordinary objects is the sum of the values. -/
theorem rect_addM_ord {Z W : Obj} {s : MC} (h : s ∈ addM (.ord Z) (.ord W)) :
    rect s = ofC (Z.val + W.val) := by
  classical
  have h' : s ∈ (ite _ _ _ : Set MC) := h
  by_cases h0 : Z.val + W.val = 0
  · rw [if_pos h0] at h'
    have e : s = .zero := h'
    rw [e, h0]; rfl
  · rw [if_neg h0] at h'
    obtain ⟨X, rfl, _, e, _⟩ := h'
    show ofC X.val = _
    rw [e]

/-- At a level `-k`, `k ≥ 1`, the result depends only on the rectangular forms. -/
theorem opM_congr (hb : 0 < b) {k : Nat} (hk : 1 ≤ k) {x x' y y' : MC} (hx : rect x = rect x')
    (hy : rect y = rect y') : opM hb k x y = opM hb k x' y' := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have e : ∀ {u u' : MC}, rect u = rect u' →
      iterS (expM hb) (j+1) u = iterS (expM hb) (j+1) u' := by
    intro u u' h
    show (⋃ v ∈ expP hb (rect u), _) = ⋃ v ∈ expP hb (rect u'), _
    rw [h]
  unfold opM
  rw [e hx, e hy]

/-! The successive logarithms of the common zero. -/

theorem iterLogM_zero_one (b : ℝ) :
    iterS (logM b) 1 .zero = range fun t => .inf (logZeroM b (t / Real.log b)) := by
  show (⋃ y ∈ logM b .zero, ({y} : Set MC)) = _
  rw [biUnion_of_singleton]; rfl

theorem iterLogM_zero_of_one_lt (hb1 : 1 < b) :
    iterS (logM b) 2 .zero = {.inf (halfP (Real.pi / Real.log b))} ∧
    ∀ k, iterS (logM b) (k+3) .zero = {.inf (halfP 0)} := by
  have h2 : iterS (logM b) 2 .zero = {.inf (halfP (Real.pi / Real.log b))} := by
    rw [iterS_succ, iterLogM_zero_one]
    have e : ∀ y ∈ range fun t => MC.inf (logZeroM b (t / Real.log b)),
        logM b y = {.inf (halfP (Real.pi / Real.log b))} := by
      rintro _ ⟨t, rfl⟩
      show {MC.inf (logInfM b ((logZeroM b _).angle / _))} = _
      rw [show logZeroM b (t / Real.log b) = halfN _ from if_pos hb1, halfN_angle,
        show logInfM b _ = halfP _ from if_pos hb1]
    rw [iUnion₂_congr e]
    exact biUnion_const (range_nonempty _) _
  refine ⟨h2, fun k => ?_⟩
  have step : ∀ y, logM b (.inf (halfP y)) = {.inf (halfP 0)} := by
    intro y
    show {MC.inf (logInfM b ((halfP y).angle / _))} = _
    rw [halfP_angle, zero_div, show logInfM b _ = halfP _ from if_pos hb1]
  induction k with
  | zero => rw [iterS_succ, h2, biUnion_singleton, step]
  | succ k ih => rw [iterS_succ, ih, biUnion_singleton, step]

theorem iterLogM_zero_of_lt_one (hb1 : b < 1) :
    iterS (logM b) 2 .zero = {.inf (halfN 0)} ∧
    ∀ k, iterS (logM b) (k+3) .zero = {.inf (halfN (Real.pi / Real.log b))} := by
  have hn : ¬ 1 < b := by linarith
  have h2 : iterS (logM b) 2 .zero = {.inf (halfN 0)} := by
    rw [iterS_succ, iterLogM_zero_one]
    have e : ∀ y ∈ range fun t => MC.inf (logZeroM b (t / Real.log b)),
        logM b y = {.inf (halfN 0)} := by
      rintro _ ⟨t, rfl⟩
      show {MC.inf (logInfM b ((logZeroM b _).angle / _))} = _
      rw [show logZeroM b (t / Real.log b) = halfP _ from if_neg hn, halfP_angle, zero_div,
        show logInfM b _ = halfN _ from if_neg hn]
    rw [iUnion₂_congr e]
    exact biUnion_const (range_nonempty _) _
  refine ⟨h2, fun k => ?_⟩
  have step : ∀ y, logM b (.inf (halfN y)) = {.inf (halfN (Real.pi / Real.log b))} := by
    intro y
    show {MC.inf (logInfM b ((halfN y).angle / _))} = _
    rw [halfN_angle, show logInfM b _ = halfN _ from if_neg hn]
  induction k with
  | zero => rw [iterS_succ, h2, biUnion_singleton, step]
  | succ k ih => rw [iterS_succ, ih, biUnion_singleton, step]

/-! Opposites. -/

theorem ofNum_val_expT (hb : 0 < b) (k : Nat) (z : ℂ) :
    (expT hb 0 (cP b k z)).val = cP b (k+1) z := expT_val hb 0 _

/-- If the values of `P_k (x)` and `P_k (V)` cancel, the operation gives the logarithms of
the common zero. -/
theorem opM_cancel (hb : 0 < b) (k : Nat) {z V : ℂ} (h : cP b (k+1) z + cP b (k+1) V = 0) :
    opM hb (k+1) (ofNum z) (ofNum V) = iterS (logM b) (k+1) .zero := by
  classical
  unfold opM
  rw [iterExpM_ofNum, iterExpM_ofNum, biUnion_singleton, biUnion_singleton]
  have e : addM (.ord (expT hb 0 (cP b k z))) (.ord (expT hb 0 (cP b k V))) = {.zero} := by
    show (ite _ _ _ : Set MC) = _
    rw [if_pos (by rw [ofNum_val_expT, ofNum_val_expT]; exact h)]
  rw [e, biUnion_singleton]

/-- Opposites. For real `x` and `k ≥ 1`, `V = L_k (-P_k (x))` is a number that is not real,
and the results of `x M(b,-k) V` are the results of `L_k (0)`; there is at least one. They
are exact neutral elements of level `-k` exactly at the levels that have such elements. -/
theorem opposite_results (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) (x : ℝ) :
    ∃ V : ℂ, LT b (List.replicate k 0) (-cP b k x) = some V ∧ (∀ r : ℝ, V ≠ r) ∧
      opM hb k (ofReal x) (ofNum V) = iterS (logM b) k .zero ∧
      (opM hb k (ofReal x) (ofNum V)).Nonempty ∧
      ∀ h ∈ opM hb k (ofReal x) (ofNum V),
        (ExactNeutral hb k h ↔ ∃ h', ExactNeutral hb k h') := by
  obtain ⟨V, hV, hn, hP, _⟩ := opposite hb h1 hk x
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have e : opM hb (j+1) (ofReal x) (ofNum V) = iterS (logM b) (j+1) .zero :=
    opM_cancel hb j (by rw [hP, add_neg_cancel])
  refine ⟨V, hV, hn, e, ?_, ?_⟩
  · rw [e]; exact iterS_nonempty (logM_nonempty b) _ _
  intro h hh
  refine ⟨fun H => ⟨h, H⟩, fun H => ?_⟩
  rw [e] at hh
  have hl : Real.log b ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hb h1
  rw [exactNeutral_iff hb h1 hk]
  rcases lt_or_gt_of_ne h1 with b1 | b1
  · have hn1 : ¬ 1 < b := by linarith
    have T := ext_neutral_table_of_lt_one hb b1 (rect h)
    have k3 := (exactNeutral_exists_of_lt_one hb b1 hk).1 H
    obtain rfl | rfl | rfl : j = 0 ∨ j = 1 ∨ j = 2 := by omega
    · have hh' : h ∈ iterS (logM b) 1 .zero := hh
      rw [iterLogM_zero_one] at hh'
      obtain ⟨t, rfl⟩ := hh'
      refine T.1.2 ?_
      show (logZeroM b _).a = _
      rw [logZeroM_a, if_neg hn1]
    · have hh' : h ∈ iterS (logM b) 2 .zero := hh
      rw [(iterLogM_zero_of_lt_one b1).1] at hh'
      have e2 : h = _ := hh'
      refine T.2.1.2 ⟨0, by rw [e2]; rfl, ?_⟩
      rw [mul_zero, Real.cos_zero]; exact one_pos
    · have hh' : h ∈ iterS (logM b) (0+3) .zero := hh
      rw [(iterLogM_zero_of_lt_one b1).2 0] at hh'
      have e2 : h = _ := hh'
      refine T.2.2.1.2 ⟨Real.pi / Real.log b, by rw [e2]; rfl, 0, ?_⟩
      rw [mul_div_cancel₀ _ hl]; norm_num
  · have T := ext_neutral_table_of_one_lt b1 (rect h)
    have k2 := (exactNeutral_exists_of_one_lt hb b1 hk).1 H
    obtain rfl | rfl : j = 0 ∨ j = 1 := by omega
    · have hh' : h ∈ iterS (logM b) 1 .zero := hh
      rw [iterLogM_zero_one] at hh'
      obtain ⟨t, rfl⟩ := hh'
      refine T.1.2 ?_
      show (logZeroM b _).a = _
      rw [logZeroM_a, if_pos b1]
    · have hh' : h ∈ iterS (logM b) 2 .zero := hh
      rw [(iterLogM_zero_of_one_lt b1).1] at hh'
      have e2 : h = _ := hh'
      refine T.2.1.2 ⟨Real.pi / Real.log b, by rw [e2]; rfl, ?_⟩
      rw [mul_div_cancel₀ _ hl, Real.cos_pi]; norm_num

/-! The values for all real operands. -/

/-- The result for real operands is that of the iterated logarithm at
`P_k (x) + P_k (y)`. -/
theorem opM_real (hb : 0 < b) (k : Nat) (x y : ℝ) : opM hb (k+1) (ofReal x) (ofReal y) =
    iterS (logM b) (k+1) (ofReal (iter (fun t : ℝ => b ^ t) (k+1) x +
      iter (fun t : ℝ => b ^ t) (k+1) y)) := by
  have px : 0 < iter (fun t : ℝ => b ^ t) (k+1) x := Real.rpow_pos_of_pos hb _
  have py : 0 < iter (fun t : ℝ => b ^ t) (k+1) y := Real.rpow_pos_of_pos hb _
  have ang : ∀ r : ℝ, (hr : 0 < r) → (num (r : ℂ) (Complex.ofReal_ne_zero.2 hr.ne')).angle = 0 :=
    fun r hr => by rw [num_angle, Complex.arg_ofReal_of_nonneg hr.le]
  rw [opM_ofReal, iterExpM_ofReal, biUnion_singleton, ofReal_pos px, ofReal_pos py,
    addM_principal (p := iter (fun t : ℝ => b ^ t) (k+1) x) (num_val _ _) (ang _ px)
      (by rw [num_val, num_angle])
      (by
        rw [num_val, num_val, ← Complex.ofReal_add]
        exact Complex.ofReal_ne_zero.2 (add_pos px py).ne'),
    biUnion_singleton, num_val, num_val, ← Complex.ofReal_add]
  rfl

theorem iterS_add {α : Type*} (f : α → Set α) (m n : Nat) : ∀ x,
    iterS f (m+n) x = ⋃ y ∈ iterS f m x, iterS f n y := by
  induction m with
  | zero => intro x; rw [Nat.zero_add]; show _ = ⋃ y ∈ ({x} : Set α), _; rw [biUnion_singleton]
  | succ m ih =>
    intro x
    rw [show m + 1 + n = m + n + 1 by omega]
    show (⋃ y ∈ f x, iterS f (m+n) y) = ⋃ y ∈ ⋃ z ∈ f x, iterS f m z, _
    rw [bind_assoc_set]
    exact iUnion₂_congr fun y _ => ih y

/-- `j` logarithms take `I_j = P_j (0)` to the common zero. -/
theorem iterLogM_I (hb : 0 < b) (h1 : b ≠ 1) (j : Nat) :
    iterS (logM b) j (ofReal (iter (fun t : ℝ => b ^ t) j 0)) = {.zero} := by
  rw [iterLogM_ofReal hb h1]
  unfold ofReal
  rw [Complex.ofReal_zero, ofNum_zero]

/-- The values of `x M(b,-k) y` for all real `x` and `y`, `k ≥ 1`. There is always at least
one. It is the number of the extended complex numbers, unless `0 < b < 1` and
`P_k (x) + P_k (y) = I_j` with `1 ≤ j < k`; then it is `+∞ + (u/λ) i` with any `u` if
`k = j + 1`, it is `-∞` if `k = j + 2`, and `-∞ + (π/λ) i` if `k ≥ j + 3`. -/
theorem real_values_total (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) (x y : ℝ) :
    (opM hb k (ofReal x) (ofReal y)).Nonempty ∧
    ((∃ v : ℂ, extM b (-(k : Int)) (ofR x) (ofR y) = some (ofC v) ∧
        opM hb k (ofReal x) (ofReal y) = {ofNum v}) ∨
      (b < 1 ∧ ∃ j, 1 ≤ j ∧ j < k ∧
        iter (fun t : ℝ => b ^ t) k x + iter (fun t : ℝ => b ^ t) k y =
          iter (fun t : ℝ => b ^ t) j 0 ∧
        (k = j + 1 → opM hb k (ofReal x) (ofReal y) =
          range fun u : ℝ => .inf (halfP (u / Real.log b))) ∧
        (k = j + 2 → opM hb k (ofReal x) (ofReal y) = {.inf (halfN 0)}) ∧
        (j + 3 ≤ k → opM hb k (ofReal x) (ofReal y) =
          {.inf (halfN (Real.pi / Real.log b))}))) := by
  obtain ⟨i, rfl⟩ : ∃ i, k = i + 1 := ⟨k - 1, by omega⟩
  have px : 0 < iter (fun t : ℝ => b ^ t) (i+1) x := Real.rpow_pos_of_pos hb _
  have py : 0 < iter (fun t : ℝ => b ^ t) (i+1) y := Real.rpow_pos_of_pos hb _
  have R := opM_real hb i x y
  refine ⟨by rw [R]; exact iterS_nonempty (logM_nonempty b) _ _, ?_⟩
  cases hL : LT b (List.replicate (i+1) 0) ((iter (fun t : ℝ => b ^ t) (i+1) x +
      iter (fun t : ℝ => b ^ t) (i+1) y : ℝ) : ℂ) with
  | some v =>
    left
    refine ⟨v, ?_, by rw [R]; exact iterLogM_ofNum b (i+1) hL⟩
    show extM b _ (ofC (x : ℂ)) (ofC (y : ℂ)) = _
    rw [extM_neg_ofC, cP_ofReal hb, cP_ofReal hb, ← Complex.ofReal_add, hL]; rfl
  | none =>
    right
    obtain ⟨j, hj, h⟩ := (LT_none_iff hb h1 (i+1) _).1 hL
    have c := cP_ofReal hb j 0
    rw [Complex.ofReal_zero] at c
    rw [c] at h
    have hs := Complex.ofReal_injective h
    have j1 : 1 ≤ j := by
      by_contra hc
      have j0 : j = 0 := by omega
      rw [j0] at hs
      have hs' : iter (fun t : ℝ => b ^ t) (i+1) x + iter (fun t : ℝ => b ^ t) (i+1) y = 0 := hs
      linarith
    have b1 : b < 1 := by
      rcases lt_or_gt_of_ne h1 with b1 | b1
      · exact b1
      · exfalso
        have a1 : iter (fun t : ℝ => b ^ t) i 0 < iter (fun t : ℝ => b ^ t) (i+1) x := by
          rw [iter_add]; exact iter_strictMono b1 i (Real.rpow_pos_of_pos hb x)
        have a2 : iter (fun t : ℝ => b ^ t) j 0 ≤ iter (fun t : ℝ => b ^ t) i 0 :=
          iter_mono_of_le b1 (Real.rpow_pos_of_pos hb (0 : ℝ)).le (by omega)
        linarith
    have split : ∀ m, i + 1 = j + m → opM hb (i+1) (ofReal x) (ofReal y) =
        iterS (logM b) m .zero := by
      intro m hm
      rw [R, hs, hm, iterS_add, iterLogM_I hb h1, biUnion_singleton]
    refine ⟨b1, j, j1, hj, hs, fun e => ?_, fun e => ?_, fun e => ?_⟩
    · rw [split 1 e, iterLogM_zero_one]
      congr 1; funext t
      rw [show logZeroM b (t / Real.log b) = halfP _ from if_neg (by linarith)]
    · rw [split 2 e, (iterLogM_zero_of_lt_one b1).1]
    · obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le e
      rw [split (m+3) (by omega), (iterLogM_zero_of_lt_one b1).2]

/-- `0 M(1/2,-2) 0 = +∞ + (u/λ) i` with `u` undetermined. -/
theorem half_zero_zero (hb : (0 : ℝ) < 1 / 2) : opM hb 2 (ofReal 0) (ofReal 0) =
    range fun u : ℝ => .inf (halfP (u / Real.log (1 / 2))) := by
  have h1 : (1 / 2 : ℝ) ≠ 1 := by norm_num
  have s : iter (fun t : ℝ => (1 / 2 : ℝ) ^ t) 2 0 + iter (fun t : ℝ => (1 / 2 : ℝ) ^ t) 2 0 =
      iter (fun t : ℝ => (1 / 2 : ℝ) ^ t) 1 0 := by
    show (1 / 2 : ℝ) ^ ((1 / 2 : ℝ) ^ (0 : ℝ)) + (1 / 2 : ℝ) ^ ((1 / 2 : ℝ) ^ (0 : ℝ)) =
      (1 / 2 : ℝ) ^ (0 : ℝ)
    rw [Real.rpow_zero, Real.rpow_one]; norm_num
  rw [opM_real hb 1 0 0, s, show 1 + 1 = 1 + 1 from rfl, iterS_add, iterLogM_I hb h1,
    biUnion_singleton, iterLogM_zero_one]
  congr 1; funext t
  rw [show logZeroM (1 / 2) (t / Real.log (1 / 2)) = halfP _ from if_neg (by norm_num)]

/-! Turns at level 0. -/

/-- `t` is an argument of `z`. -/
def IsArg (t : ℝ) (z : ℂ) : Prop := z = (‖z‖ : ℂ) * Complex.exp ((t : ℂ) * Complex.I)

/-- There is no continuous choice of the complete angle of a sum. `D` is the set of the
`(r₁, Θ₁, r₂, Θ₂)` with positive radii and `r₁ e^(iΘ₁) + r₂ e^(iΘ₂) ≠ 0`. -/
theorem no_continuous_angle : ¬ ∃ T : ℝ × ℝ × ℝ × ℝ → ℝ,
    ContinuousOn T {p | 0 < p.1 ∧ 0 < p.2.2.1 ∧
      (p.1 : ℂ) * Complex.exp ((p.2.1 : ℂ) * Complex.I) +
        (p.2.2.1 : ℂ) * Complex.exp ((p.2.2.2 : ℂ) * Complex.I) ≠ 0} ∧
    ∀ p : ℝ × ℝ × ℝ × ℝ, 0 < p.1 → 0 < p.2.2.1 →
      (p.1 : ℂ) * Complex.exp ((p.2.1 : ℂ) * Complex.I) +
        (p.2.2.1 : ℂ) * Complex.exp ((p.2.2.2 : ℂ) * Complex.I) ≠ 0 →
      IsArg (T p) ((p.1 : ℂ) * Complex.exp ((p.2.1 : ℂ) * Complex.I) +
        (p.2.2.1 : ℂ) * Complex.exp ((p.2.2.2 : ℂ) * Complex.I)) := by
  rintro ⟨T, hc, hT⟩
  -- the closed path `1 + r₂ e^(iΘ₂) = -e^(it)/2`
  let g : ℝ → ℂ := fun t => 1 + Complex.exp ((t : ℂ) * Complex.I) / 2
  have ne : ∀ t : ℝ, ‖Complex.exp ((t : ℂ) * Complex.I) / 2‖ = 1 / 2 := by
    intro t; rw [norm_div, Complex.norm_exp_ofReal_mul_I]; norm_num
  have slit : ∀ t, g t ∈ Complex.slitPlane := by
    intro t
    left
    show 0 < (1 + Complex.exp ((t : ℂ) * Complex.I) / 2).re
    have h := Complex.abs_re_le_norm (Complex.exp ((t : ℂ) * Complex.I) / 2)
    rw [ne] at h
    have := (abs_le.1 h).1
    rw [Complex.add_re, Complex.one_re]; linarith
  have g0 : ∀ t, g t ≠ 0 := fun t => Complex.slitPlane_ne_zero (slit t)
  have gc : Continuous g := by fun_prop
  let c : ℝ → ℝ × ℝ × ℝ × ℝ := fun t => (1, 0, ‖g t‖, Real.pi + Complex.arg (g t))
  have cc : Continuous c := by
    refine continuous_const.prodMk (continuous_const.prodMk (gc.norm.prodMk
      (continuous_const.add ?_)))
    exact continuous_iff_continuousAt.2 fun t =>
      (Complex.continuousAt_arg (slit t)).comp gc.continuousAt
  have sum : ∀ t : ℝ, (((c t).1 : ℝ) : ℂ) * Complex.exp (((c t).2.1 : ℂ) * Complex.I) +
      ((c t).2.2.1 : ℂ) * Complex.exp (((c t).2.2.2 : ℂ) * Complex.I) =
        -(Complex.exp ((t : ℂ) * Complex.I) / 2) := by
    intro t
    show ((1 : ℝ) : ℂ) * Complex.exp (((0 : ℝ) : ℂ) * Complex.I) +
      ((‖g t‖ : ℝ) : ℂ) * Complex.exp (((Real.pi + Complex.arg (g t) : ℝ) : ℂ) * Complex.I) = _
    have e : ((‖g t‖ : ℝ) : ℂ) * Complex.exp (((Real.pi + Complex.arg (g t) : ℝ) : ℂ) * Complex.I) =
        -g t := by
      rw [Complex.ofReal_add, add_mul, Complex.exp_add, Complex.exp_pi_mul_I]
      have := Complex.norm_mul_exp_arg_mul_I (g t)
      linear_combination -this
    rw [e]
    show _ + -(1 + Complex.exp ((t : ℂ) * Complex.I) / 2) = _
    rw [Complex.ofReal_zero, zero_mul, Complex.exp_zero]; push_cast; ring
  have s0 : ∀ t : ℝ, -(Complex.exp ((t : ℂ) * Complex.I) / 2) ≠ 0 := fun t =>
    neg_ne_zero.2 (div_ne_zero (Complex.exp_ne_zero _) two_ne_zero)
  have rp : ∀ t, 0 < (c t).2.2.1 := fun t => norm_pos_iff.2 (g0 t)
  have hcT : Continuous fun t => T (c t) :=
    hc.comp_continuous cc fun t => ⟨one_pos, rp t, by rw [sum]; exact s0 t⟩
  -- `T (c t) - t - π` is `2π` times an integer
  have key : ∀ t : ℝ, ∃ n : ℤ, (T (c t) - t - Real.pi) / (2 * Real.pi) = n := by
    intro t
    have h := hT (c t) one_pos (rp t) (by rw [sum]; exact s0 t)
    unfold IsArg at h
    rw [sum, norm_neg, ne] at h
    have h2 : Complex.exp ((T (c t) : ℂ) * Complex.I) =
        Complex.exp (((t + Real.pi : ℝ) : ℂ) * Complex.I) := by
      rw [Complex.ofReal_add, add_mul, Complex.exp_add, Complex.exp_pi_mul_I]
      push_cast at h
      linear_combination -2 * h
    obtain ⟨n, hn⟩ := Complex.exp_eq_exp_iff_exists_int.1 h2
    refine ⟨n, ?_⟩
    have h3 := congrArg Complex.im hn
    have h4 : T (c t) = t + Real.pi + n * (2 * Real.pi) := by simpa using h3
    rw [h4]; field_simp; ring
  choose n hn using key
  have nc : Continuous n := by
    rw [Int.isClosedEmbedding_coe_real.isInducing.continuous_iff]
    have : (Int.cast ∘ n : ℝ → ℝ) = fun t => (T (c t) - t - Real.pi) / (2 * Real.pi) :=
      funext fun t => (hn t).symm
    rw [this]
    exact ((hcT.sub continuous_id).sub continuous_const).div_const _
  have n0 : n 0 = n (2 * Real.pi) := PreconnectedSpace.constant inferInstance nc
  have c0 : c (2 * Real.pi) = c 0 := by
    have : g (2 * Real.pi) = g 0 := by
      show 1 + Complex.exp (((2 * Real.pi : ℝ) : ℂ) * Complex.I) / 2 =
        1 + Complex.exp (((0 : ℝ) : ℂ) * Complex.I) / 2
      rw [show ((2 * Real.pi : ℝ) : ℂ) * Complex.I = 2 * Real.pi * Complex.I by push_cast; ring,
        Complex.exp_two_pi_mul_I, Complex.ofReal_zero, zero_mul, Complex.exp_zero]
    show (_, _, ‖g (2 * Real.pi)‖, Real.pi + Complex.arg (g (2 * Real.pi))) = _
    rw [this]
  have e1 := hn 0
  have e2 := hn (2 * Real.pi)
  rw [c0, ← n0, ← e1] at e2
  have p := Real.two_pi_pos
  rw [div_left_inj' p.ne'] at e2
  linarith

/-- A sum of ordinary objects in some order and with some grouping. -/
inductive Grp where
  | one : Obj → Grp
  | add : Grp → Grp → Grp

namespace Grp

/-- The terms. -/
def terms : Grp → List Obj
  | one Z => [Z]
  | add s t => terms s ++ terms t

/-- The value of the sum. -/
noncomputable def val : Grp → ℂ
  | one Z => Z.val
  | add s t => val s + val t

/-- The smallest complete angle, carried along. -/
noncomputable def lo : Grp → ℝ
  | one Z => Z.angle
  | add s t => min (lo s) (lo t)

/-- The largest complete angle, carried along. -/
noncomputable def hi : Grp → ℝ
  | one Z => Z.angle
  | add s t => max (hi s) (hi t)

/-- The set `S` of the possible complete angles of the sum. -/
def S (s : Grp) : Set ℝ := {t | IsArg t s.val ∧ s.lo - Real.pi < t ∧ t < s.hi + Real.pi}

theorem val_eq_sum (s : Grp) : s.val = (s.terms.map Obj.val).sum := by
  induction s with
  | one Z => show Z.val = Z.val + 0; rw [add_zero]
  | add s t hs ht => show s.val + t.val = _; rw [hs, ht]; simp [terms]

theorem le_lo_iff (s : Grp) (c : ℝ) : c ≤ s.lo ↔ ∀ Z ∈ s.terms, c ≤ Z.angle := by
  induction s with
  | one Z => simp [lo, terms]
  | add s t hs ht =>
    show c ≤ min _ _ ↔ _
    rw [le_min_iff, hs, ht]; simp only [terms, List.mem_append]
    exact ⟨fun h Z hZ => hZ.elim (h.1 Z) (h.2 Z),
      fun h => ⟨fun Z hZ => h Z (Or.inl hZ), fun Z hZ => h Z (Or.inr hZ)⟩⟩

theorem hi_le_iff (s : Grp) (c : ℝ) : s.hi ≤ c ↔ ∀ Z ∈ s.terms, Z.angle ≤ c := by
  induction s with
  | one Z => simp [hi, terms]
  | add s t hs ht =>
    show max _ _ ≤ c ↔ _
    rw [max_le_iff, hs, ht]; simp only [terms, List.mem_append]
    exact ⟨fun h Z hZ => hZ.elim (h.1 Z) (h.2 Z),
      fun h => ⟨fun Z hZ => h Z (Or.inl hZ), fun Z hZ => h Z (Or.inr hZ)⟩⟩

/-- The set `S` does not depend on the order or on the grouping of the terms. -/
theorem S_eq_of_perm {s t : Grp} (h : s.terms.Perm t.terms) : s.S = t.S := by
  have e1 : s.val = t.val := by rw [val_eq_sum, val_eq_sum]; exact (h.map _).sum_eq
  have e2 : s.lo = t.lo := by
    refine le_antisymm ?_ ?_
    · exact (le_lo_iff t _).2 fun Z hZ => (le_lo_iff s _).1 le_rfl Z (h.mem_iff.2 hZ)
    · exact (le_lo_iff s _).2 fun Z hZ => (le_lo_iff t _).1 le_rfl Z (h.mem_iff.1 hZ)
  have e3 : s.hi = t.hi := by
    refine le_antisymm ?_ ?_
    · exact (hi_le_iff s _).2 fun Z hZ => (hi_le_iff t _).1 le_rfl Z (h.mem_iff.1 hZ)
    · exact (hi_le_iff t _).2 fun Z hZ => (hi_le_iff s _).1 le_rfl Z (h.mem_iff.2 hZ)
  unfold S; rw [e1, e2, e3]

theorem lo_le_hi (s : Grp) : s.lo ≤ s.hi := by
  induction s with
  | one Z => exact le_rfl
  | add s t hs _ => exact (min_le_left _ _).trans (hs.trans (le_max_left _ _))

end Grp

/-- Two positive radii with angles that differ by less than `π` have a sum with an angle
between them. -/
theorem cone_two {R₁ R₂ t₁ t₂ : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (h : t₁ ≤ t₂)
    (h' : t₂ - t₁ < Real.pi) : ∃ R : ℝ, 0 < R ∧ ∃ t : ℝ, t₁ ≤ t ∧ t ≤ t₂ ∧
      (R₁ : ℂ) * Complex.exp ((t₁ : ℂ) * Complex.I) + (R₂ : ℂ) * Complex.exp ((t₂ : ℂ) * Complex.I) =
        (R : ℂ) * Complex.exp ((t : ℂ) * Complex.I) := by
  have hp := Real.pi_pos
  obtain ⟨d, hd⟩ : ∃ d, d = t₂ - t₁ := ⟨_, rfl⟩
  have d0 : 0 ≤ d := by linarith
  have dp : d < Real.pi := by linarith
  have e2 : t₂ = t₁ + d := by linarith
  obtain ⟨w, hw⟩ : ∃ w : ℂ, w = R₁ + R₂ * Complex.exp ((d : ℂ) * Complex.I) := ⟨_, rfl⟩
  have wim : w.im = R₂ * Real.sin d := by
    rw [hw, Complex.add_im, Complex.ofReal_im, zero_add, Complex.im_ofReal_mul,
      Complex.exp_ofReal_mul_I_im]
  have wre : w.re = R₁ + R₂ * Real.cos d := by
    rw [hw, Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.exp_ofReal_mul_I_re]
  have sd : 0 ≤ Real.sin d := Real.sin_nonneg_of_nonneg_of_le_pi d0 dp.le
  have w0 : w ≠ 0 := by
    intro h0
    rw [h0, Complex.zero_im] at wim
    rw [h0, Complex.zero_re] at wre
    rcases d0.lt_or_eq with hlt | heq
    · have := mul_pos h2 (Real.sin_pos_of_pos_of_lt_pi hlt dp); linarith
    · rw [← heq, Real.cos_zero] at wre; linarith
  have a0 : 0 ≤ Complex.arg w := Complex.arg_nonneg_iff.2 (by rw [wim]; positivity)
  have ap := Complex.arg_le_pi w
  have n0 : 0 < ‖w‖ := norm_pos_iff.2 w0
  have ad : Complex.arg w ≤ d := by
    by_contra hc
    push Not at hc
    have s1 : 0 < Real.sin (Complex.arg w - d) :=
      Real.sin_pos_of_pos_of_lt_pi (by linarith) (by
        rcases d0.lt_or_eq with hlt | heq
        · linarith
        · exfalso
          have : 0 ≤ w.re := by rw [wre, ← heq, Real.cos_zero]; linarith
          have i0 : w.im = 0 := by rw [wim, ← heq, Real.sin_zero, mul_zero]
          have := Complex.arg_eq_zero_iff.2 ⟨this, i0⟩
          linarith)
    rw [Real.sin_sub] at s1
    have c1 : ‖w‖ * Real.cos (Complex.arg w) = w.re := Complex.norm_mul_cos_arg w
    have c2 : ‖w‖ * Real.sin (Complex.arg w) = w.im := Complex.norm_mul_sin_arg w
    have s2 := mul_pos n0 s1
    have s3 : ‖w‖ * (Real.sin (Complex.arg w) * Real.cos d - Real.cos (Complex.arg w) * Real.sin d) =
        w.im * Real.cos d - w.re * Real.sin d := by rw [← c1, ← c2]; ring
    rw [s3, wim, wre] at s2
    nlinarith [mul_nonneg h1.le sd]
  refine ⟨‖w‖, n0, t₁ + Complex.arg w, by linarith, by linarith, ?_⟩
  have ew := Complex.norm_mul_exp_arg_mul_I w
  rw [e2, Complex.ofReal_add, Complex.ofReal_add, add_mul, add_mul, Complex.exp_add, Complex.exp_add]
  rw [hw] at ew ⊢
  linear_combination -Complex.exp ((t₁ : ℂ) * Complex.I) * ew

/-- If the angles are in an interval shorter than `π`, the sum is a positive radius with an
angle in the interval. -/
theorem Grp.cone (s : Grp) (h : s.hi - s.lo < Real.pi) : ∃ R : ℝ, 0 < R ∧ ∃ t : ℝ, s.lo ≤ t ∧ t ≤ s.hi ∧
    s.val = (R : ℂ) * Complex.exp ((t : ℂ) * Complex.I) := by
  induction s with
  | one Z => exact ⟨Z.r, Z.r_pos, Z.angle, le_rfl, le_rfl, Z.val_eq⟩
  | add s t hs ht =>
    have h' : max s.hi t.hi - min s.lo t.lo < Real.pi := h
    have a1 := min_le_left s.lo t.lo
    have a2 := min_le_right s.lo t.lo
    have a3 := le_max_left s.hi t.hi
    have a4 := le_max_right s.hi t.hi
    obtain ⟨R₁, r1, t₁, b1, b2, e1⟩ := hs (by linarith)
    obtain ⟨R₂, r2, t₂, b3, b4, e2⟩ := ht (by linarith)
    show ∃ R : ℝ, 0 < R ∧ ∃ u : ℝ, min s.lo t.lo ≤ u ∧ u ≤ max s.hi t.hi ∧ s.val + t.val = _
    rcases le_total t₁ t₂ with hh | hh
    · obtain ⟨R, r, u, c1, c2, e⟩ := cone_two r1 r2 hh (by linarith)
      exact ⟨R, r, u, by linarith, by linarith, by rw [e1, e2, e]⟩
    · obtain ⟨R, r, u, c1, c2, e⟩ := cone_two r2 r1 hh (by linarith)
      exact ⟨R, r, u, by linarith, by linarith, by rw [e1, e2, add_comm, e]⟩

theorem isArg_of_eq {z : ℂ} {R t : ℝ} (hR : 0 < R)
    (h : z = (R : ℂ) * Complex.exp ((t : ℂ) * Complex.I)) : IsArg t z := by
  have : ‖z‖ = R := by
    rw [h, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real,
      Real.norm_of_nonneg hR.le]
  unfold IsArg; rw [this]; exact h

theorem isArg_iff {z : ℂ} (hz : z ≠ 0) {t : ℝ} (ht : IsArg t z) (u : ℝ) :
    IsArg u z ↔ ∃ m : ℤ, u = t + m * (2 * Real.pi) := by
  have n0 : (‖z‖ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 hz)
  constructor
  · intro hu
    have h := mul_left_cancel₀ n0 (hu.symm.trans ht)
    obtain ⟨m, hm⟩ := Complex.exp_eq_exp_iff_exists_int.1 h
    refine ⟨m, ?_⟩
    have := congrArg Complex.im hm
    simpa using this
  · rintro ⟨m, rfl⟩
    refine Eq.trans ht ?_
    congr 1
    exact Complex.exp_eq_exp_iff_exists_int.2 ⟨-m, by push_cast; ring⟩

/-- For a sum with a value that is not 0, `S` is not empty. -/
theorem Grp.S_nonempty (s : Grp) (h : s.val ≠ 0) : s.S.Nonempty := by
  have hp := Real.pi_pos
  rcases s.lo_le_hi.lt_or_eq with hl | hl
  · have hm := toIocMod_mem_Ioc Real.two_pi_pos (s.lo - Real.pi) (Complex.arg s.val)
    have hd := toIocMod_add_toIocDiv_zsmul Real.two_pi_pos (s.lo - Real.pi) (Complex.arg s.val)
    rw [zsmul_eq_mul] at hd
    refine ⟨toIocMod Real.two_pi_pos (s.lo - Real.pi) (Complex.arg s.val), ?_, hm.1, by
      linarith [hm.2]⟩
    refine (isArg_iff h (t := Complex.arg s.val) (Complex.norm_mul_exp_arg_mul_I _).symm _).2
      ⟨-toIocDiv Real.two_pi_pos (s.lo - Real.pi) (Complex.arg s.val), ?_⟩
    push_cast; linarith
  · obtain ⟨R, r, t, c1, c2, e⟩ := s.cone (by linarith)
    exact ⟨t, isArg_of_eq r e, by linarith, by linarith⟩

/-- If the angles are in an interval shorter than `π`, `S` has exactly one element, and it
is in the interval. -/
theorem Grp.S_unique (s : Grp) (h : s.hi - s.lo < Real.pi) :
    s.val ≠ 0 ∧ ∃ t, s.lo ≤ t ∧ t ≤ s.hi ∧ s.S = {t} := by
  have hp := Real.pi_pos
  obtain ⟨R, r, t, c1, c2, e⟩ := s.cone h
  have h0 : s.val ≠ 0 := by
    rw [e]; exact mul_ne_zero (Complex.ofReal_ne_zero.2 r.ne') (Complex.exp_ne_zero _)
  have ht := isArg_of_eq r e
  refine ⟨h0, t, c1, c2, Set.eq_singleton_iff_unique_mem.2
    ⟨⟨ht, by linarith, by linarith⟩, ?_⟩⟩
  rintro u ⟨hu, u1, u2⟩
  obtain ⟨m, hm⟩ := (isArg_iff h0 ht u).1 hu
  have d1 : (m : ℝ) < 1 := by
    by_contra hh; push Not at hh; nlinarith
  have d2 : (-1 : ℝ) < m := by
    by_contra hh; push Not at hh; nlinarith
  have e1 : m < 1 := by exact_mod_cast d1
  have e2 : -1 < m := by exact_mod_cast d2
  have m0 : m = 0 := by omega
  rw [hm, m0]; push_cast; ring

/-! The inversion with turns, with hyperreal data and hyperinteger indices. -/

/-- The objects in whole form with hyperreal data are those for which `v` is a
hyperinteger. -/
theorem star_whole_iff (Z : Star Obj) : (∃ W : Star Whole, Germ.map Subtype.val W = Z) ↔
    ∃ m : Star ℤ, Germ.map Obj.v Z = Germ.map (Int.cast : ℤ → ℝ) m := by
  haveI : Nonempty Whole := ⟨⟨num 1 one_ne_zero, num_whole _ _⟩⟩
  induction Z using Germ.inductionOn with | _ Z
  constructor
  · rintro ⟨W, hW⟩
    induction W using Germ.inductionOn with | _ W
    obtain ⟨m, hm⟩ := ev_exists (r := fun n (m : ℤ) => (W n).1.v = m)
      (Eventually.of_forall fun n => (W n).2)
    refine ⟨(m : Star ℤ), Germ.coe_eq.2 ?_⟩
    filter_upwards [hm, Germ.coe_eq.1 hW] with n a c
    have c' : (W n).1 = Z n := c
    show (Z n).v = _
    rw [← c']; exact a
  · rintro ⟨m, hm⟩
    induction m using Germ.inductionOn with | _ m
    obtain ⟨W, hW⟩ := ev_exists (r := fun n (W : Whole) => W.1 = Z n)
      ((Germ.coe_eq.1 hm).mono fun n h => ⟨⟨Z n, m n, h⟩, rfl⟩)
    exact ⟨(W : Star Whole), Germ.coe_eq.2 hW⟩

/-- The logarithm of an object, with a hyperinteger index. -/
noncomputable def hlogT (b : ℝ) (m : Star ℤ) (Z : Star Obj) : Star ℂ := Germ.map₂ (logT b) m Z

/-- The exponential that adds a hyperinteger number of turns; an object in whole form. -/
noncomputable def hexpT (hb : 0 < b) (m : Star ℤ) (z : Star ℂ) : Star Obj :=
  Germ.map₂ (expT hb) m z

/-- The object without turns with a given value, not 0. -/
noncomputable def hnumT (z : Star ℂ) : Star Obj :=
  open Classical in Germ.map (fun z : ℂ => if h : z = 0 then num 1 one_ne_zero else num z h) z

/-- Being in whole form, with hyperreal data. -/
def HWhole (Z : Star Obj) : Prop := ∃ m : Star ℤ, Germ.map Obj.v Z = Germ.map (Int.cast : ℤ → ℝ) m

theorem hWhole_coe (Z : ℕ → Obj) :
    HWhole (Z : Star Obj) ↔ ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), (Z n).IsWhole := by
  constructor
  · rintro ⟨m, hm⟩
    induction m using Germ.inductionOn with | _ m
    exact (Germ.coe_eq.1 hm).mono fun n h => ⟨m n, h⟩
  · intro h
    obtain ⟨m, hm⟩ := ev_exists h
    exact ⟨(m : Star ℤ), Germ.coe_eq.2 hm⟩

/-- `E (log_b w)` has the value of `w`, for every index. -/
theorem hexpT_hlogT_val (hb : 0 < b) (h1 : b ≠ 1) (m : Star ℤ) (w : Star Obj) :
    Germ.map Obj.val (hexpT hb 0 (hlogT b m w)) = Germ.map Obj.val w := by
  induction m using Germ.inductionOn with | _ m
  induction w using Germ.inductionOn with | _ w
  exact Germ.coe_eq.2 (Eventually.of_forall fun n => expT_logT_val hb h1 (m n) (w n))

/-- `E (log_b w) = w` if and only if `w` is in whole form. -/
theorem hexpT_hlogT_iff (hb : 0 < b) (h1 : b ≠ 1) (w : Star Obj) :
    hexpT hb 0 (hlogT b 0 w) = w ↔ HWhole w := by
  induction w using Germ.inductionOn with | _ w
  rw [hWhole_coe]
  exact Germ.coe_eq.trans (eventually_congr (Eventually.of_forall fun n => expT_logT_iff hb h1 (w n)))

/-- The iterated logarithm with indices, through ordinary objects only. -/
noncomputable def HL (b : ℝ) : Star ℤ → List (Star ℤ) → Star Obj → Option (Star ℂ)
  | m, [], w => some (hlogT b m w)
  | m, m' :: l, w => open Classical in
      if hlogT b m w = 0 then none else HL b m' l (hnumT (hlogT b m w))

/-- `k` exponentials without index, and one that adds `m` turns. -/
noncomputable def HP (hb : 0 < b) (k : Nat) (m : Star ℤ) (z : Star ℂ) : Star Obj :=
  hexpT hb m (iter (fun u => Germ.map Obj.val (hexpT hb 0 u)) k z)

/-- Inversion with turns, with hyperreal data and hyperinteger indices. -/
theorem hinversion_with_turns (hb : 0 < b) (h1 : b ≠ 1) (l : List (Star ℤ)) :
    ∀ (m : Star ℤ) (w : Star Obj) (z : Star ℂ), HWhole w →
      HL b m l w = some z → HP hb l.length (-m) z = w := by
  have undo : ∀ (m : Star ℤ) (w : Star Obj), HWhole w → hexpT hb (-m) (hlogT b m w) = w := by
    intro m w hw
    induction m using Germ.inductionOn with | _ m
    induction w using Germ.inductionOn with | _ w
    refine Germ.coe_eq.2 (((hWhole_coe w).1 hw).mono fun n h => ?_)
    obtain ⟨e1, e2⟩ := expT_logT_angle hb h1 (-m n) (m n) (w n)
    refine whole_ext (expT_whole hb _ _) h e1 ?_
    exact e2.trans (by push_cast; ring)
  have vexp : ∀ (m : Star ℤ) (z : Star ℂ),
      Germ.map Obj.val (hexpT hb m z) = Germ.map Obj.val (hexpT hb 0 z) := by
    intro m z
    induction m using Germ.inductionOn with | _ m
    induction z using Germ.inductionOn with | _ z
    refine Germ.coe_eq.2 (Eventually.of_forall fun n => ?_)
    show (expT hb (m n) (z n)).val = (expT hb 0 (z n)).val
    rw [expT_val, expT_val]
  have vnum : ∀ z : Star ℂ, z ≠ 0 → Germ.map Obj.val (hnumT z) = z ∧ HWhole (hnumT z) := by
    classical
    intro z hz
    induction z using Germ.inductionOn with | _ z
    have h0 : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), z n ≠ 0 := star_ne.1 hz
    constructor
    · refine Germ.coe_eq.2 (h0.mono fun n h => ?_)
      show (dite _ _ _ : Obj).val = z n
      rw [dif_neg h]; exact num_val _ h
    · refine (hWhole_coe _).2 (h0.mono fun n h => ?_)
      show (dite _ _ _ : Obj).IsWhole
      rw [dif_neg h]; exact num_whole _ h
  induction l with
  | nil =>
    intro m w z hw h
    have h' : hlogT b m w = z := Option.some.inj h
    show hexpT hb (-m) z = w
    rw [← h']; exact undo m w hw
  | cons m' l ih =>
    intro m w z hw h
    by_cases h0 : hlogT b m w = 0
    · have : HL b m (m' :: l) w = none := if_pos h0
      rw [this] at h; exact absurd h nofun
    · have e : HL b m (m' :: l) w = HL b m' l (hnumT (hlogT b m w)) := if_neg h0
      rw [e] at h
      obtain ⟨v1, v2⟩ := vnum _ h0
      have e1 := ih m' _ z v2 h
      have e2 : Germ.map Obj.val (hexpT hb 0
          (iter (fun u => Germ.map Obj.val (hexpT hb 0 u)) l.length z)) = hlogT b m w := by
        rw [← vexp (-m')]
        exact (congrArg (Germ.map Obj.val) e1).trans v1
      show hexpT hb (-m) (Germ.map Obj.val (hexpT hb 0
        (iter (fun u => Germ.map Obj.val (hexpT hb 0 u)) l.length z))) = w
      rw [e2]; exact undo m w hw

/-! The layered numbers with hyperreal data. The layers are finite. -/

/-- An element of `Star MC` with an origin. -/
inductive HLay where
  | base : Star MC → HLay
  | over : Star MC → HLay → HLay

namespace HLay

/-- The forms, without the origin. -/
def form : HLay → Star MC
  | base z => z
  | over z _ => z

/-- The number of nested origins. -/
def layer : HLay → Nat
  | base _ => 0
  | over _ o => layer o + 1

/-- An element with real data as an element with hyperreal data. -/
noncomputable def ofLay : Lay → HLay
  | .base z => base (z : Star MC)
  | .over z o => over (z : Star MC) (ofLay o)

end HLay

theorem star_const_inj {α : Type*} {x y : α} : ((x : Star α) = (y : Star α)) ↔ x = y := by
  constructor
  · intro h
    obtain ⟨_, hn⟩ := (Germ.coe_eq.1 (h : ((fun _ : ℕ => x : ℕ → α) : Star α) = (fun _ : ℕ => y : ℕ → α))).exists
    exact hn
  · intro h; rw [h]

theorem HLay.ofLay_injective : Function.Injective HLay.ofLay := by
  intro u v h
  induction u generalizing v with
  | base z =>
    cases v with
    | base z' => rw [star_const_inj.1 (HLay.base.inj h)]
    | over z' o' => exact absurd h nofun
  | over z o ih =>
    cases v with
    | base z' => exact absurd h nofun
    | over z' o' =>
      obtain ⟨h1, h2⟩ := HLay.over.inj h
      rw [star_const_inj.1 h1, ih h2]

theorem HLay.ofLay_layer (u : Lay) : (HLay.ofLay u).layer = u.layer := by
  induction u with
  | base z => rfl
  | over z o ih => show (HLay.ofLay o).layer + 1 = o.layer + 1; rw [ih]

theorem HLay.ofLay_form (u : Lay) : (HLay.ofLay u).form = ((u.form : MC) : Star MC) := by
  cases u <;> rfl

/-- `u` is a zero, with hyperreal data. -/
def HZero (u : Star MC) : Prop := Germ.LiftPred IsZero u

theorem hZero_const (u : MC) : HZero (u : Star MC) ↔ IsZero u := by
  constructor
  · intro h
    have h' : ∀ᶠ _n in (hyperfilter ℕ : Filter ℕ), IsZero u := h
    exact h'.exists.choose_spec
  · intro h; exact (Eventually.of_forall fun _ => h : ∀ᶠ _n in (hyperfilter ℕ : Filter ℕ), IsZero u)

/-- The exponential returns the origin, if there is one. -/
noncomputable def hexpL (hb : 0 < b) : HLay → Set HLay
  | .base z => HLay.base '' hexp hb z
  | .over _ o => {o}

/-- The logarithm without origins. -/
noncomputable def hlogL (b : ℝ) (w : HLay) : Set HLay := HLay.base '' hlog b w.form

/-- The layered logarithm. -/
noncomputable def hlogS (hb : 0 < b) (w : HLay) : Set HLay :=
  open Classical in
  (fun t => if hexpL hb (.base t) = {w} then HLay.base t else HLay.over t w) '' hlog b w.form

/-- Level 0. -/
noncomputable def haddL (u v : HLay) : Set HLay :=
  open Classical in
  if HZero v.form ∧ ¬ HZero u.form then {u}
  else if HZero u.form ∧ ¬ HZero v.form then {v}
  else HLay.base '' hadd u.form v.form

/-- The operation of level `-k` with the logarithm without origins. -/
noncomputable def hopL (hb : 0 < b) (k : Nat) (x y : HLay) : Set HLay :=
  ⋃ u ∈ iterS (hexpL hb) k x, ⋃ v ∈ iterS (hexpL hb) k y, ⋃ s ∈ haddL u v, iterS (hlogL b) k s

/-- The operation of level `-k` with the layered logarithm. -/
noncomputable def hopS (hb : 0 < b) (k : Nat) (x y : HLay) : Set HLay :=
  ⋃ u ∈ iterS (hexpL hb) k x, ⋃ v ∈ iterS (hexpL hb) k y, ⋃ s ∈ haddL u v, iterS (hlogS hb) k s

theorem liftS_nonempty {α β : Type*} [Nonempty β] {f : α → Set β} (hf : ∀ x, (f x).Nonempty)
    (u : Star α) : (liftS f u).Nonempty := by
  induction u using Germ.inductionOn with | _ u
  obtain ⟨v, hv⟩ := ev_exists (r := fun n v => v ∈ f (u n)) (Eventually.of_forall fun n => hf (u n))
  exact ⟨(v : Star β), hv⟩

theorem hexpL_hlogS (hb : 0 < b) {w y : HLay} (h : y ∈ hlogS hb w) : hexpL hb y = {w} := by
  classical
  obtain ⟨t, _, rfl⟩ := h
  show hexpL hb (ite _ _ _) = _
  by_cases e : hexpL hb (.base t) = {w}
  · rw [if_pos e, e]
  · rw [if_neg e]; rfl

theorem hlogS_nonempty (hb : 0 < b) (w : HLay) : (hlogS hb w).Nonempty :=
  (liftS_nonempty (logM_nonempty b) _).image _

/-- `P_k (L*_k (w)) = w`, for every `w`. -/
theorem iterhExpL_iterhLogS (hb : 0 < b) (k : Nat) : ∀ {w y : HLay}, y ∈ iterS (hlogS hb) k w →
    iterS (hexpL hb) k y = {w} := by
  induction k with
  | zero =>
    intro w y h
    have e : y = w := h
    rw [e]; rfl
  | succ k ih =>
    intro w y h
    obtain ⟨t, ht, hy⟩ := mem_iUnion₂.1 h
    rw [iterS_succ, ih hy, biUnion_singleton, hexpL_hlogS hb ht]

/-- A single value with real data stays a single value. -/
theorem liftS_const {α β : Type*} {f : α → Set β} {x : α} {y : β} (h : f x = {y}) :
    liftS f (x : Star α) = {(y : Star β)} := by
  ext w
  induction w using Germ.inductionOn with | _ w
  refine Iff.trans ?_ (Germ.coe_eq (f := w) (g := fun _ => y)).symm
  refine eventually_congr (Eventually.of_forall fun n => ?_)
  show w n ∈ f x ↔ _
  rw [h]; exact Iff.rfl

theorem hexpL_real (hb : 0 < b) (x : ℝ) :
    hexpL hb (.base (hreal x)) = {.base (hreal (b ^ x))} := by
  show HLay.base '' liftS (expM hb) ((ofReal x : MC) : Star MC) = _
  rw [liftS_const (expM_ofReal hb x), image_singleton]; rfl

theorem iterhExpL_real (hb : 0 < b) (k : Nat) : ∀ x : ℝ, iterS (hexpL hb) k (.base (hreal x)) =
    {.base (hreal (iter (fun t : ℝ => b ^ t) k x))} := by
  induction k with
  | zero => intro x; rfl
  | succ k ih => intro x; rw [iterS_of_eq (hexpL_real hb x), ih, iter_add _ k 1 x]; rfl

theorem hlog_real (hb : 0 < b) (h1 : b ≠ 1) (x : ℝ) :
    hlog b (hreal (b ^ x)) = {hreal x} := by
  show liftS (logM b) ((ofReal (b ^ x) : MC) : Star MC) = _
  refine liftS_const ?_
  rw [logM_ofReal hb (Real.rpow_pos_of_pos hb _), Real.logb_rpow hb h1]

theorem iterhLog_real (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (x : ℝ) :
    iterS (hlogL b) k (.base (hreal (iter (fun t : ℝ => b ^ t) k x))) = {.base (hreal x)} ∧
    iterS (hlogS hb) k (.base (hreal (iter (fun t : ℝ => b ^ t) k x))) = {.base (hreal x)} := by
  classical
  induction k with
  | zero => exact ⟨rfl, rfl⟩
  | succ k ih =>
    have e := hlog_real hb h1 (iter (fun t : ℝ => b ^ t) k x)
    constructor
    · have e1 : hlogL b (.base (hreal (iter (fun t : ℝ => b ^ t) (k+1) x))) =
          {.base (hreal (iter (fun t : ℝ => b ^ t) k x))} := by
        show HLay.base '' hlog b (hreal (b ^ iter (fun t : ℝ => b ^ t) k x)) = _
        rw [e, image_singleton]
      rw [iterS_of_eq e1, ih.1]
    · have e1 : hlogS hb (.base (hreal (iter (fun t : ℝ => b ^ t) (k+1) x))) =
          {.base (hreal (iter (fun t : ℝ => b ^ t) k x))} := by
        show _ '' hlog b (hreal (b ^ iter (fun t : ℝ => b ^ t) k x)) = _
        rw [e, image_singleton]
        exact congrArg (fun z : HLay => ({z} : Set HLay)) (if_pos (hexpL_real hb _))
      rw [iterS_of_eq e1, ih.2]

theorem not_hZero_real {r : ℝ} (hr : 0 < r) : ¬ HZero (hreal r) := by
  intro h
  have h' := (hZero_const (ofReal r)).1 h
  rw [ofReal_pos hr] at h'; exact not_isZero_ord _ h'

/-- If `o` is any zero, with hyperreal data, `L*_k (o)` is an exact neutral element for the
reals at level `-k`, for both operations. -/
theorem hlayered_neutral (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) {o h : HLay}
    (ho : HZero o.form) (hh : h ∈ iterS (hlogS hb) k o) (x : ℝ) :
    hopL hb k (.base (hreal x)) h = {.base (hreal x)} ∧
    hopS hb k (.base (hreal x)) h = {.base (hreal x)} := by
  classical
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have pos : 0 < iter (fun t : ℝ => b ^ t) (j+1) x := Real.rpow_pos_of_pos hb _
  have e : haddL (.base (hreal (iter (fun t : ℝ => b ^ t) (j+1) x))) o =
      {.base (hreal (iter (fun t : ℝ => b ^ t) (j+1) x))} :=
    if_pos ⟨ho, not_hZero_real pos⟩
  constructor
  · unfold hopL
    rw [iterhExpL_real, biUnion_singleton, iterhExpL_iterhLogS hb _ hh, biUnion_singleton, e,
      biUnion_singleton, (iterhLog_real hb h1 _ _).1]
  · unfold hopS
    rw [iterhExpL_real, biUnion_singleton, iterhExpL_iterhLogS hb _ hh, biUnion_singleton, e,
      biUnion_singleton, (iterhLog_real hb h1 _ _).2]

/-- The layered neutral elements, with hyperreal data. -/
noncomputable def hIstar (b : ℝ) (k : Nat) : HLay := HLay.ofLay (Istar b k)

/-- An absolute infinity with real part infinite and imaginary part a number has one
exponential. -/
theorem expM_inf_single (hb : 0 < b) (I : AInf) {y : ℝ} (hc : I.c = .num y) :
    ∃ v, expM hb (.inf I) = {v} := by
  refine ⟨polar (radius hb I.a) (Real.log b * y), ?_⟩
  show polar (radius hb I.a) '' angles b I.c = _
  rw [hc]
  show _ '' {Real.log b * y} = _
  rw [image_singleton]

theorem logInfM_c (b y : ℝ) : (logInfM b y).c = .num y := by
  unfold logInfM; split <;> rfl

/-- Each layered neutral element is the layered logarithm of the one above it. -/
theorem hlogS_hIstar (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) :
    hlogS hb (hIstar b k) = {hIstar b (k+1)} := by
  classical
  -- the logarithm of the form is one infinity with a finite imaginary part
  have L : ∃ I : AInf, ∃ y : ℝ, logM b (Istar b k).form = {.inf I} ∧ I.c = .num y := by
    have inf : ∀ J : AInf, (Istar b k).form = .inf J →
        ∃ I : AInf, ∃ y : ℝ, logM b (Istar b k).form = {.inf I} ∧ I.c = .num y := by
      intro J hJ
      rw [hJ]
      exact ⟨_, _, rfl, logInfM_c _ _⟩
    match k with
    | 0 => exact ⟨_, _, rfl, logZeroM_c _ _⟩
    | 1 => exact inf _ rfl
    | 2 => exact inf _ rfl
    | 3 =>
      by_cases hb1 : 1 < b
      · have e : Istar b 3 = .over (.inf (halfP 0)) (Istar b 2) := if_pos hb1
        exact inf (halfP 0) (by rw [e]; rfl)
      · have e : Istar b 3 = .base (.inf (halfN (Real.pi / Real.log b))) := if_neg hb1
        exact inf (halfN (Real.pi / Real.log b)) (by rw [e]; rfl)
    | j+4 => exact inf _ rfl
  obtain ⟨I, y, hI, hc⟩ := L
  obtain ⟨v, hv⟩ := expM_inf_single hb I hc
  have R := logS_Istar hb h1 k
  unfold logS at R
  rw [hI, image_singleton] at R
  have R' : (if expL hb (.base (.inf I)) = {Istar b k} then Lay.base (.inf I)
    else Lay.over (.inf I) (Istar b k)) = Istar b (k+1) := singleton_injective R
  have E1 : expL hb (.base (.inf I)) = {.base v} := by
    show Lay.base '' expM hb (.inf I) = _
    rw [hv, image_singleton]
  have E2 : hexpL hb (.base ((MC.inf I : MC) : Star MC)) = {HLay.ofLay (.base v)} := by
    show HLay.base '' liftS (expM hb) _ = _
    rw [liftS_const hv, image_singleton]; rfl
  unfold hlogS
  have F : hlog b (hIstar b k).form = {((MC.inf I : MC) : Star MC)} := by
    show liftS (logM b) (HLay.ofLay (Istar b k)).form = _
    rw [HLay.ofLay_form]; exact liftS_const hI
  rw [F, image_singleton]
  show {(if hexpL hb (.base ((MC.inf I : MC) : Star MC)) = {hIstar b k} then
    HLay.base ((MC.inf I : MC) : Star MC) else HLay.over ((MC.inf I : MC) : Star MC) (hIstar b k))} = _
  congr 1
  by_cases c : expL hb (.base (.inf I)) = {Istar b k}
  · rw [if_pos c] at R'
    have c' : Lay.base v = Istar b k := singleton_injective (E1.symm.trans c)
    rw [if_pos (by rw [E2, c']; rfl)]
    show _ = HLay.ofLay (Istar b (k+1))
    rw [← R']; rfl
  · rw [if_neg c] at R'
    rw [if_neg (fun h => c (by
      have := HLay.ofLay_injective (singleton_injective (E2.symm.trans h))
      rw [E1, this]))]
    show _ = HLay.ofLay (Istar b (k+1))
    rw [← R']; rfl

theorem iterhLogS_hIstar (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) : ∀ j,
    iterS (hlogS hb) k (hIstar b j) = {hIstar b (j+k)} := by
  induction k with
  | zero => intro j; rfl
  | succ k ih =>
    intro j
    rw [iterS_of_eq (hlogS_hIstar hb h1 j), ih]
    congr 2; omega

/-- `I*_{-k} = L*_k (0_0)`, with hyperreal data. -/
theorem hIstar_eq (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) :
    iterS (hlogS hb) k (.base ((MC.dzero 0 : MC) : Star MC)) = {hIstar b k} := by
  have := iterhLogS_hIstar hb h1 k 0
  rwa [zero_add] at this

theorem hZero_dzero : HZero ((MC.dzero 0 : MC) : Star MC) := (hZero_const _).2 (Or.inr ⟨0, rfl⟩)

/-- `I*_{-k}` is an exact neutral element for the reals at level `-k`, at every negative
level, with hyperreal data. -/
theorem hIstar_neutral (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) (x : ℝ) :
    hopL hb k (.base (hreal x)) (hIstar b k) = {.base (hreal x)} ∧
    hopS hb k (.base (hreal x)) (hIstar b k) = {.base (hreal x)} :=
  hlayered_neutral hb h1 hk (o := .base ((MC.dzero 0 : MC) : Star MC)) hZero_dzero
    (by rw [hIstar_eq hb h1]; rfl) x

/-- The ladder, the layers, and the fact that the elements are all different. -/
theorem hIstar_ladder (hb : 0 < b) (h1 : b ≠ 1) :
    (∀ k, hexpL hb (hIstar b (k+1)) = {hIstar b k}) ∧
    (∀ k, (hIstar b k).layer = (Istar b k).layer) ∧ Function.Injective (hIstar b) :=
  ⟨fun k => hexpL_hlogS hb (by rw [hlogS_hIstar hb h1]; rfl), fun k => HLay.ofLay_layer _,
    fun _ _ h => Istar_injective hb h1 (HLay.ofLay_injective h)⟩

theorem iterhExpL_hIstar (hb : 0 < b) (h1 : b ≠ 1) (k j : Nat) :
    iterS (hexpL hb) k (hIstar b (j+k)) = {hIstar b j} :=
  iterhExpL_iterhLogS hb k (by rw [iterhLogS_hIstar hb h1]; rfl)

theorem hadd_const {u v w : MC} (h : addM u v = {w}) :
    hadd (u : Star MC) (v : Star MC) = {(w : Star MC)} := by
  show liftS (fun p : MC × MC => addM p.1 p.2) (((u, v) : MC × MC) : Star (MC × MC)) = _
  exact liftS_const h

/-- `I*_{-k}` is idempotent at its own level, with hyperreal data. -/
theorem hIstar_idempotent (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) :
    hopS hb k (hIstar b k) (hIstar b k) = {hIstar b k} := by
  classical
  have e := iterhExpL_hIstar hb h1 k 0
  rw [zero_add] at e
  have z : HZero (hIstar b 0).form := hZero_dzero
  have a : haddL (hIstar b 0) (hIstar b 0) = {hIstar b 0} := by
    unfold haddL
    rw [if_neg (fun h => h.2 z), if_neg (fun h => h.2 z)]
    show HLay.base '' hadd ((MC.dzero 0 : MC) : Star MC) ((MC.dzero 0 : MC) : Star MC) = _
    rw [hadd_const (u := .dzero 0) (v := .dzero 0) (w := .dzero 0) (if_pos rfl), image_singleton]; rfl
  unfold hopS
  rw [e, biUnion_singleton, biUnion_singleton, a, biUnion_singleton, iterhLogS_hIstar hb h1, zero_add]

/-- `I*_{-k-1}` is absorbing for the reals at level `-k`, with hyperreal data. -/
theorem hIstar_absorbing (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) (x : ℝ) :
    hopS hb k (.base (hreal x)) (hIstar b (k+1)) = {hIstar b (k+1)} := by
  classical
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have pos : 0 < iter (fun t : ℝ => b ^ t) (j+1) x := Real.rpow_pos_of_pos hb _
  have e := iterhExpL_hIstar hb h1 (j+1) 1
  rw [show 1 + (j+1) = j + 1 + 1 by omega] at e
  have nz : ¬ HZero (hIstar b 1).form := fun h => not_isZero_inf _ ((hZero_const _).1 h)
  have A : addM (ofReal (iter (fun t : ℝ => b ^ t) (j+1) x)) (.inf (logZeroM b 0)) =
      {.inf (logZeroM b 0)} := by
    have h := addL_logZero h1 pos
    unfold addL at h
    rw [if_neg (fun h => not_isZero_inf _ h.1), if_neg (by
      rintro ⟨h, _⟩
      have h' : IsZero (ofReal (iter (fun t : ℝ => b ^ t) (j+1) x)) := h
      rw [ofReal_pos pos] at h'; exact not_isZero_ord _ h')] at h
    have h' : Lay.base '' addM (ofReal (iter (fun t : ℝ => b ^ t) (j+1) x)) (.inf (logZeroM b 0)) =
      Lay.base '' {.inf (logZeroM b 0)} := by rw [image_singleton]; exact h
    exact (Function.Injective.image_injective fun _ _ h => Lay.base.inj h) h'
  have a : haddL (.base (hreal (iter (fun t : ℝ => b ^ t) (j+1) x))) (hIstar b 1) =
      {hIstar b 1} := by
    unfold haddL
    rw [if_neg (fun h => nz h.1), if_neg (fun h => not_hZero_real pos h.1)]
    show HLay.base '' hadd (hreal _) ((MC.inf (logZeroM b 0) : MC) : Star MC) = _
    unfold hreal
    rw [hadd_const A, image_singleton]; rfl
  unfold hopS
  rw [iterhExpL_real, biUnion_singleton, e, biUnion_singleton, a,
    biUnion_singleton, iterhLogS_hIstar hb h1]
  congr 2; omega

/-- The sum of two sets of possible values, with hyperreal data. -/
noncomputable def haddSet (A B : Set HLay) : Set HLay := ⋃ u ∈ A, ⋃ v ∈ B, haddL u v

/-- Associativity of the layered operation, with hyperreal data. -/
theorem hlayered_assoc (hb : 0 < b) (k : Nat) (x y z : HLay)
    (h : haddSet (haddSet (iterS (hexpL hb) k x) (iterS (hexpL hb) k y)) (iterS (hexpL hb) k z) =
      haddSet (iterS (hexpL hb) k x) (haddSet (iterS (hexpL hb) k y) (iterS (hexpL hb) k z))) :
    (⋃ s ∈ hopS hb k x y, hopS hb k s z) = ⋃ s ∈ hopS hb k y z, hopS hb k x s := by
  have form : ∀ x y : HLay, hopS hb k x y =
      ⋃ s ∈ haddSet (iterS (hexpL hb) k x) (iterS (hexpL hb) k y), iterS (hlogS hb) k s := by
    intro x y
    unfold hopS haddSet
    simp only [biUnion_iUnion]
  have pull : ∀ (A : Set HLay) (F : Set HLay → Set HLay),
      (⋃ s ∈ ⋃ a ∈ A, iterS (hlogS hb) k a, F (iterS (hexpL hb) k s)) = ⋃ a ∈ A, F {a} := by
    intro A F
    rw [bind_assoc_set]
    refine iUnion₂_congr fun a _ => ?_
    have e : ∀ s ∈ iterS (hlogS hb) k a, F (iterS (hexpL hb) k s) = F {a} := fun s hs => by
      rw [iterhExpL_iterhLogS hb k hs]
    rw [iUnion₂_congr e]
    exact biUnion_const (iterS_nonempty (hlogS_nonempty hb) k a) _
  have l : (⋃ s ∈ hopS hb k x y, hopS hb k s z) = ⋃ t ∈ haddSet (haddSet (iterS (hexpL hb) k x)
      (iterS (hexpL hb) k y)) (iterS (hexpL hb) k z), iterS (hlogS hb) k t := by
    simp only [form]
    rw [pull _ fun B => ⋃ t ∈ haddSet B (iterS (hexpL hb) k z), iterS (hlogS hb) k t]
    unfold haddSet
    simp only [biUnion_iUnion, biUnion_singleton]
  have r : (⋃ s ∈ hopS hb k y z, hopS hb k x s) = ⋃ t ∈ haddSet (iterS (hexpL hb) k x)
      (haddSet (iterS (hexpL hb) k y) (iterS (hexpL hb) k z)), iterS (hlogS hb) k t := by
    simp only [form]
    rw [pull _ fun B => ⋃ t ∈ haddSet (iterS (hexpL hb) k x) B, iterS (hlogS hb) k t]
    ext w
    unfold haddSet
    simp only [mem_iUnion, mem_singleton_iff, exists_prop]
    constructor
    · rintro ⟨a, ha, t, ⟨u, hu, v, rfl, ht⟩, hw⟩; exact ⟨t, ⟨u, hu, v, ha, ht⟩, hw⟩
    · rintro ⟨t, ⟨u, hu, v, hv, ht⟩, hw⟩; exact ⟨v, hv, t, ⟨u, hu, v, rfl, ht⟩, hw⟩
  rw [l, r, h]

/-- The layered operation of a real number and its opposite: all the results are exact
neutral elements for the reals at level `-k`, for both operations, at every level. -/
theorem hopposite_layered (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) (x : ℝ) :
    ∃ V : ℂ, LT b (List.replicate k 0) (-cP b k x) = some V ∧
      hopS hb k (.base (hreal x)) (.base ((ofNum V : MC) : Star MC)) =
        iterS (hlogS hb) k (.base ((MC.zero : MC) : Star MC)) ∧
      ∀ h ∈ hopS hb k (.base (hreal x)) (.base ((ofNum V : MC) : Star MC)), ∀ y : ℝ,
        hopL hb k (.base (hreal y)) h = {.base (hreal y)} ∧
        hopS hb k (.base (hreal y)) h = {.base (hreal y)} := by
  classical
  obtain ⟨V, hV, _, hP, _⟩ := opposite hb h1 hk x
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have ex : ∀ (k : Nat) (u : MC) (z : ℂ), rect u = ofC z → iterS (hexpL hb) (k+1) (.base (u : Star MC)) =
      {.base ((MC.ord (expT hb 0 (cP b k z)) : MC) : Star MC)} := by
    intro k
    induction k with
    | zero =>
      intro u z hu
      have e : hexpL hb (.base (u : Star MC)) =
          {.base ((MC.ord (expT hb 0 z) : MC) : Star MC)} := by
        show HLay.base '' liftS (expM hb) _ = _
        rw [liftS_const (expM_of_value hb hu), image_singleton]
      rw [iterS_of_eq e]; rfl
    | succ k ih =>
      intro u z hu
      have e : hexpL hb (.base (u : Star MC)) =
          {.base ((MC.ord (expT hb 0 z) : MC) : Star MC)} := by
        show HLay.base '' liftS (expM hb) _ = _
        rw [liftS_const (expM_of_value hb hu), image_singleton]
      rw [iterS_of_eq e, ih _ ((b : ℂ) ^ z) (by
        show ofC (expT hb 0 z).val = _
        rw [expT_val]), cP_succ' k z]
  have a : addM (.ord (expT hb 0 (cP b j (x : ℂ)))) (.ord (expT hb 0 (cP b j V))) = {.zero} := by
    show (ite _ _ _ : Set MC) = _
    rw [if_pos (by rw [ofNum_val_expT, ofNum_val_expT, hP, add_neg_cancel])]
  have E : hopS hb (j+1) (.base (hreal x)) (.base ((ofNum V : MC) : Star MC)) =
      iterS (hlogS hb) (j+1) (.base ((MC.zero : MC) : Star MC)) := by
    unfold hopS hreal
    rw [ex j (ofReal x) (x : ℂ) (rect_ofNum _), ex j (ofNum V) V (rect_ofNum _), biUnion_singleton,
      biUnion_singleton]
    have nz : ∀ Z : Obj, ¬ HZero ((MC.ord Z : MC) : Star MC) := fun Z h =>
      not_isZero_ord Z ((hZero_const _).1 h)
    have e : haddL (.base ((MC.ord (expT hb 0 (cP b j (x : ℂ))) : MC) : Star MC))
        (.base ((MC.ord (expT hb 0 (cP b j V)) : MC) : Star MC)) =
        {.base ((MC.zero : MC) : Star MC)} := by
      unfold haddL
      rw [if_neg (fun h => nz _ h.1), if_neg (fun h => nz _ h.1)]
      show HLay.base '' hadd ((MC.ord (expT hb 0 (cP b j (x : ℂ))) : MC) : Star MC)
        ((MC.ord (expT hb 0 (cP b j V)) : MC) : Star MC) = _
      rw [hadd_const a, image_singleton]
    rw [e, biUnion_singleton]
  refine ⟨V, hV, E, fun h hh y => ?_⟩
  rw [E] at hh
  exact hlayered_neutral hb h1 hk (o := .base ((MC.zero : MC) : Star MC)) ((hZero_const .zero).2 (Or.inl rfl)) hh y

end Marta

/-! ### The other results of Section 6: what two bases keep -/

section TwoBases
open Filter Topology Set

variable {b k : ℝ}

/-- One operand and the value determine the other operand, at every level. -/
theorem keep_operand (hb : 0 < b) (h1 : b ≠ 1) (n : Int) {x y y' A : ℝ}
    (h : RealM hb h1 n x y A) (h' : RealM hb h1 n x y' A) : y = y' :=
  real_cancel hb h1 n ((real_comm hb h1 n x y A).1 h) ((real_comm hb h1 n x y' A).1 h')

/-- At level `m + 1`, with `x = P_m (u)` and `y = P_m (v)`, the value `A = P_m (a)` has
`a = u v`; so `u` and `v` are the roots of `z² - (u + v) z + a`. -/
theorem keep_sum (hb : 0 < b) (h1 : b ≠ 1) (m : Nat) {x y A u v : ℝ}
    (hu : iter (fun t : ℝ => b ^ t) m u = x) (hv : iter (fun t : ℝ => b ^ t) m v = y)
    (h : RealM hb h1 ((m+1 : Nat) : Int) x y A) :
    ∃ a, iter (fun t : ℝ => b ^ t) m a = A ∧ a = u * v ∧
      ∀ z, z ^ 2 - (u + v) * z + a = 0 ↔ z = u ∨ z = v := by
  obtain ⟨u', v', hu', hv', _, _, hA⟩ :=
    ((realBase b hb h1).product_form _ (fun s t => s * t) (real_exp_add hb h1) m x y A).1 h
  have e1 : u' = u := iter_inj_real hb h1 m (hu'.trans hu.symm)
  have e2 : v' = v := iter_inj_real hb h1 m (hv'.trans hv.symm)
  rw [e1, e2] at hA
  refine ⟨u * v, hA, rfl, fun z => ?_⟩
  rw [show z ^ 2 - (u + v) * z + u * v = (z - u) * (z - v) by ring, mul_eq_zero, sub_eq_zero,
    sub_eq_zero]

/-- The value and the sum of the coordinates of level `m` determine the pair, up to its
order. -/
theorem keep_sum_pair (hb : 0 < b) (h1 : b ≠ 1) (m : Nat) {x y x' y' A u v u' v' : ℝ}
    (hu : iter (fun t : ℝ => b ^ t) m u = x) (hv : iter (fun t : ℝ => b ^ t) m v = y)
    (hu' : iter (fun t : ℝ => b ^ t) m u' = x') (hv' : iter (fun t : ℝ => b ^ t) m v' = y')
    (h : RealM hb h1 ((m+1 : Nat) : Int) x y A) (h' : RealM hb h1 ((m+1 : Nat) : Int) x' y' A)
    (hS : u + v = u' + v') : (x = x' ∧ y = y') ∨ (x = y' ∧ y = x') := by
  obtain ⟨a, ha, e, r⟩ := keep_sum hb h1 m hu hv h
  obtain ⟨a', ha', e', r'⟩ := keep_sum hb h1 m hu' hv' h'
  have ea : a = a' := iter_inj_real hb h1 m (ha.trans ha'.symm)
  have hz : u' = u ∨ u' = v := (r u').1 (by rw [hS, ea]; exact (r' u').2 (Or.inl rfl))
  rcases hz with hz | hz
  · have hw : v' = v := by linarith
    left; exact ⟨by rw [← hu, ← hu', hz], by rw [← hv, ← hv', hw]⟩
  · have hw : v' = u := by linarith
    right; exact ⟨by rw [← hu, ← hv', hw], by rw [← hv, ← hu', hz]⟩

/-- The value and that sum determine the value in any other base. -/
theorem keep_sum_value (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (hk1 : k ≠ 1) (m : Nat)
    {x y x' y' A B B' u v u' v' : ℝ}
    (hu : iter (fun t : ℝ => b ^ t) m u = x) (hv : iter (fun t : ℝ => b ^ t) m v = y)
    (hu' : iter (fun t : ℝ => b ^ t) m u' = x') (hv' : iter (fun t : ℝ => b ^ t) m v' = y')
    (h : RealM hb h1 ((m+1 : Nat) : Int) x y A) (h' : RealM hb h1 ((m+1 : Nat) : Int) x' y' A)
    (hS : u + v = u' + v') (hB : RealM hk hk1 ((m+1 : Nat) : Int) x y B)
    (hB' : RealM hk hk1 ((m+1 : Nat) : Int) x' y' B') : B = B' := by
  rcases keep_sum_pair hb h1 m hu hv hu' hv' h h' hS with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact (realBase k hk hk1).M_functional _ _ hB hB'
  · exact (realBase k hk hk1).M_functional _ _ hB ((real_comm hk hk1 _ _ _ _).1 hB')

theorem rpow_base_change (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (t : ℝ) :
    k ^ t = b ^ (Real.logb b k * t) := by
  rw [Real.rpow_mul hb.le, Real.rpow_logb hb h1 hk]

/-- Level 3 with two bases. Let `q = log_b k`, `r = log_b q`, `S = L_{b,2} (x) + L_{b,2} (y)`,
`A = P_{b,2} (a)` and `B = P_{k,2} (β)`. Then `β = (a - r S + r²)/q²`, and `r S = a + r² - q² β`
with `r ≠ 0`. -/
theorem level_three_formula (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (hk1 : k ≠ 1) (hbk : b ≠ k)
    {x y A B u v a β : ℝ} (hu : b ^ (b ^ u) = x) (hv : b ^ (b ^ v) = y)
    (hA : RealM hb h1 3 x y A) (hB : RealM hk hk1 3 x y B) (ha : b ^ (b ^ a) = A)
    (hβ : k ^ (k ^ β) = B) :
    0 < Real.logb b k ∧ Real.logb b (Real.logb b k) ≠ 0 ∧
    β = (a - Real.logb b (Real.logb b k) * (u + v) + Real.logb b (Real.logb b k) ^ 2) /
      Real.logb b k ^ 2 ∧
    u + v = (a + Real.logb b (Real.logb b k) ^ 2 - Real.logb b k ^ 2 * β) /
      Real.logb b (Real.logb b k) := by
  obtain ⟨a', ha', ea, _⟩ := keep_sum hb h1 2 (u := u) (v := v) hu hv hA
  have ea' : a = u * v := by rw [← ea]; exact iter_inj_real hb h1 2 (ha.trans ha'.symm)
  obtain ⟨u', v', hu', hv', _, _, hB'⟩ :=
    ((realBase k hk hk1).product_form _ (fun s t => s * t) (real_exp_add hk hk1) 2 x y B).1 hB
  have hu2 : k ^ (k ^ u') = x := hu'
  have hv2 : k ^ (k ^ v') = y := hv'
  have eβ : β = u' * v' := iter_inj_real hk hk1 2 (hβ.trans hB'.symm)
  obtain ⟨q, hq⟩ : ∃ q, q = Real.logb b k := ⟨_, rfl⟩
  rw [← hq]
  have step : ∀ {s s' w : ℝ}, b ^ (b ^ s) = w → k ^ (k ^ s') = w → b ^ s = q * k ^ s' := by
    intro s s' w h h'
    apply base_rpow_inj hb h1
    rw [h, ← h', rpow_base_change hb h1 hk (k ^ s'), hq]
  have q0 : 0 < q := by
    have h := step hu hu2
    have p1 := Real.rpow_pos_of_pos hb u
    rw [h] at p1
    exact (mul_pos_iff_of_pos_right (Real.rpow_pos_of_pos hk _)).1 p1
  have q1 : q ≠ 1 := by
    intro h
    apply hbk
    have := Real.rpow_logb hb h1 hk
    rw [← hq, h, Real.rpow_one] at this; exact this
  obtain ⟨r, hr⟩ : ∃ r, r = Real.logb b q := ⟨_, rfl⟩
  rw [← hr]
  have br : b ^ r = q := by rw [hr]; exact Real.rpow_logb hb h1 q0
  have r0 : r ≠ 0 := by intro h; rw [h, Real.rpow_zero] at br; exact q1 br.symm
  have lin : ∀ {s s' w : ℝ}, b ^ (b ^ s) = w → k ^ (k ^ s') = w → s = r + q * s' := by
    intro s s' w h h'
    apply base_rpow_inj hb h1
    rw [step h h', Real.rpow_add hb, br, rpow_base_change hb h1 hk s', hq]
  have l1 := lin hu hu2
  have l2 := lin hv hv2
  refine ⟨q0, r0, ?_, ?_⟩
  · rw [eq_div_iff (pow_ne_zero 2 q0.ne'), eβ, ea', l1, l2]; ring
  · rw [eq_div_iff r0, eβ, ea', l1, l2]; ring

/-- At level 3 the two values determine the pair, up to its order. -/
theorem level_three_two_bases (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (hk1 : k ≠ 1) (hbk : b ≠ k)
    {x y x' y' A B : ℝ} (hA : RealM hb h1 3 x y A) (hB : RealM hk hk1 3 x y B)
    (hA' : RealM hb h1 3 x' y' A) (hB' : RealM hk hk1 3 x' y' B) :
    (x = x' ∧ y = y') ∨ (x = y' ∧ y = x') := by
  have coord : ∀ {c : ℝ} (hc : 0 < c) (hc1 : c ≠ 1) {x y A : ℝ}, RealM hc hc1 3 x y A →
      ∃ u v a : ℝ, c ^ (c ^ u) = x ∧ c ^ (c ^ v) = y ∧ c ^ (c ^ a) = A := by
    intro c hc hc1 x y A h
    obtain ⟨u, v, hu, hv, _, _, hA⟩ :=
      ((realBase c hc hc1).product_form _ (fun s t => s * t) (real_exp_add hc hc1) 2 x y A).1 h
    exact ⟨u, v, u * v, hu, hv, hA⟩
  obtain ⟨u, v, a, hu, hv, ha⟩ := coord hb h1 hA
  obtain ⟨u', v', _, hu', hv', _⟩ := coord hb h1 hA'
  obtain ⟨_, _, β, _, _, hβ⟩ := coord hk hk1 hB
  have s1 := (level_three_formula hb h1 hk hk1 hbk hu hv hA hB ha hβ).2.2.2
  have s2 := (level_three_formula hb h1 hk hk1 hbk hu' hv' hA' hB' ha hβ).2.2.2
  exact keep_sum_pair hb h1 2 (u := u) (v := v) (u' := u') (v' := v') hu hv hu' hv' hA hA'
    (s1.trans s2.symm)

/-- Level `-1`: the change of base as a change of scale, `q = log_b k`. -/
theorem level_neg_one_scale (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (hk1 : k ≠ 1) (x y z : ℝ) :
    RealM hk hk1 (-1) x y z ↔ RealM hb h1 (-1) (Real.logb b k * x) (Real.logb b k * y)
      (Real.logb b k * z) := by
  have e1 := real_neg_iff hk hk1 1 x y z
  have e2 := real_neg_iff hb h1 1 (Real.logb b k * x) (Real.logb b k * y) (Real.logb b k * z)
  have e3 : k ^ z = k ^ x + k ^ y ↔ b ^ (Real.logb b k * z) =
      b ^ (Real.logb b k * x) + b ^ (Real.logb b k * y) := by
    rw [rpow_base_change hb h1 hk x, rpow_base_change hb h1 hk y, rpow_base_change hb h1 hk z]
  exact e1.trans (e3.trans e2.symm)

/-- For a strictly convex function, a wider pair with the same sum has a larger sum of
values. -/
theorem convex_pair_lt {f : ℝ → ℝ} (hf : StrictConvexOn ℝ (Ioi 0) f) {a c d e : ℝ} (ha : 0 < a)
    (h1 : a < c) (h2 : c ≤ d) (h : a + e = c + d) : f c + f d < f a + f e := by
  have he : a < e := by linarith
  have p : 0 < e - a := by linarith
  have pn : e - a ≠ 0 := p.ne'
  have mem : ∀ t, a < t → t < e → f t < (e - t) / (e - a) * f a + (t - a) / (e - a) * f e := by
    intro t t1 t2
    have H := hf.2 (show a ∈ Ioi (0 : ℝ) from ha) (show e ∈ Ioi (0 : ℝ) from ha.trans he) he.ne
      (div_pos (by linarith : 0 < e - t) p) (div_pos (by linarith : 0 < t - a) p)
      (by field_simp; ring)
    have et : ((e - t) / (e - a)) • a + ((t - a) / (e - a)) • e = t := by
      simp only [smul_eq_mul]; field_simp; ring
    rw [et] at H
    simpa only [smul_eq_mul] using H
  have m1 := mem c h1 (by linarith)
  have m2 := mem d (by linarith) (by linarith)
  have s : (e - c) / (e - a) * f a + (c - a) / (e - a) * f e +
      ((e - d) / (e - a) * f a + (d - a) / (e - a) * f e) = f a + f e := by
    have hd : d = a + e - c := by linarith
    rw [hd]; field_simp; ring
  linarith

/-- For `q ≠ 0, 1`, either `t^q` or `-t^q` is strictly convex on the positive numbers. -/
theorem rpow_strict_convex {q : ℝ} (h0 : q ≠ 0) (h1 : q ≠ 1) :
    StrictConvexOn ℝ (Ioi 0) (fun t : ℝ => t ^ q) ∨
      StrictConvexOn ℝ (Ioi 0) (fun t : ℝ => -t ^ q) := by
  rcases lt_trichotomy q 0 with hq | hq | hq
  · left
    refine ⟨convex_Ioi 0, fun x hx y hy hxy a c ha hc hac => ?_⟩
    have hx' : 0 < x := hx
    have hy' : 0 < y := hy
    have p : 0 < a * x + c * y := add_pos (mul_pos ha hx') (mul_pos hc hy')
    have l := strictConcaveOn_log_Ioi.2 hx hy hxy ha hc hac
    simp only [smul_eq_mul] at l ⊢
    have e := convexOn_exp.2 (mem_univ (Real.log x * q)) (mem_univ (Real.log y * q)) ha.le hc.le hac
    simp only [smul_eq_mul] at e
    rw [Real.rpow_def_of_pos p, Real.rpow_def_of_pos hx', Real.rpow_def_of_pos hy']
    refine lt_of_lt_of_le (Real.exp_lt_exp.2 ?_) e
    nlinarith
  · exact absurd hq h0
  · rcases lt_or_gt_of_ne h1 with hq1 | hq1
    · right
      exact ((Real.strictConcaveOn_rpow hq hq1).neg).subset Ioi_subset_Ici_self (convex_Ioi 0)
    · left
      exact (strictConvexOn_rpow hq1).subset Ioi_subset_Ici_self (convex_Ioi 0)

/-- A sum and a sum of powers determine two positive numbers, up to their order. -/
theorem pair_of_sums {q U V U' V' : ℝ} (h0 : q ≠ 0) (h1 : q ≠ 1) (hU : 0 < U) (hV : 0 < V)
    (hU' : 0 < U') (hV' : 0 < V') (e1 : U + V = U' + V') (e2 : U ^ q + V ^ q = U' ^ q + V' ^ q) :
    (U = U' ∧ V = V') ∨ (U = V' ∧ V = U') := by
  -- ordered pairs with different first terms are impossible
  have key : ∀ {a c d e : ℝ}, 0 < a → a < c → c ≤ d → a + e = c + d →
      a ^ q + e ^ q ≠ c ^ q + d ^ q := by
    intro a c d e ha hac hcd h hh
    rcases rpow_strict_convex h0 h1 with hf | hf
    · have := convex_pair_lt hf ha hac hcd h
      linarith
    · have := convex_pair_lt hf ha hac hcd h
      linarith
  have ord : ∀ {a e c d : ℝ}, 0 < a → 0 < c → a ≤ e → c ≤ d → a + e = c + d →
      a ^ q + e ^ q = c ^ q + d ^ q → a = c := by
    intro a e c d ha hc hae hcd h hh
    rcases lt_trichotomy a c with h' | h' | h'
    · exact absurd hh (key ha h' hcd h)
    · exact h'
    · exact absurd hh.symm (key hc h' hae h.symm)
  rcases le_total U V with a | a <;> rcases le_total U' V' with c | c
  · have := ord hU hU' a c e1 e2; left; exact ⟨this, by linarith⟩
  · have := ord hU hV' a c (by linarith) (by linarith); right; exact ⟨this, by linarith⟩
  · have := ord hV hU' a c (by linarith) (by linarith); right; exact ⟨by linarith, this⟩
  · have := ord hV hV' a c (by linarith) (by linarith); left; exact ⟨by linarith, this⟩

/-- At level `-1`, the values in two different bases determine the pair, up to its order. -/
theorem level_neg_one_two_bases (hb : 0 < b) (h1 : b ≠ 1) (hk : 0 < k) (hk1 : k ≠ 1) (hbk : b ≠ k)
    {x y x' y' A B : ℝ} (hA : RealM hb h1 (-1) x y A) (hB : RealM hk hk1 (-1) x y B)
    (hA' : RealM hb h1 (-1) x' y' A) (hB' : RealM hk hk1 (-1) x' y' B) :
    (x = x' ∧ y = y') ∨ (x = y' ∧ y = x') := by
  have a1 : b ^ A = b ^ x + b ^ y := (real_neg_iff hb h1 1 x y A).1 hA
  have a2 : b ^ A = b ^ x' + b ^ y' := (real_neg_iff hb h1 1 x' y' A).1 hA'
  have c1 : k ^ B = k ^ x + k ^ y := (real_neg_iff hk hk1 1 x y B).1 hB
  have c2 : k ^ B = k ^ x' + k ^ y' := (real_neg_iff hk hk1 1 x' y' B).1 hB'
  have pw : ∀ t : ℝ, k ^ t = (b ^ t) ^ Real.logb b k := by
    intro t
    rw [rpow_base_change hb h1 hk t, ← Real.rpow_mul hb.le, mul_comm]
  have q0 : Real.logb b k ≠ 0 := by
    intro h
    have := Real.rpow_logb hb h1 hk
    rw [h, Real.rpow_zero] at this; exact hk1 this.symm
  have q1 : Real.logb b k ≠ 1 := by
    intro h
    have := Real.rpow_logb hb h1 hk
    rw [h, Real.rpow_one] at this; exact hbk this
  have p := fun t : ℝ => Real.rpow_pos_of_pos hb t
  rcases pair_of_sums q0 q1 (p x) (p y) (p x') (p y') (a1.symm.trans a2) (by
    rw [← pw, ← pw, ← pw, ← pw]; exact c1.symm.trans c2) with ⟨h, h'⟩ | ⟨h, h'⟩
  · left; exact ⟨base_rpow_inj hb h1 h, base_rpow_inj hb h1 h'⟩
  · right; exact ⟨base_rpow_inj hb h1 h, base_rpow_inj hb h1 h'⟩

/-! Two bases that are not enough. -/

/-- A continuous function on `[0, ∞)` that comes back to its first value at infinity takes
some value twice. -/
theorem not_injective_of_return {g : ℝ → ℝ} (hg : Continuous g)
    (hl : Tendsto g atTop (𝓝 (g 0))) : ∃ s t, 0 ≤ s ∧ s < t ∧ g s = g t := by
  by_cases h : g 1 = g 0
  · exact ⟨0, 1, le_rfl, one_pos, h.symm⟩
  obtain ⟨m, hm⟩ : ∃ m, m = (g 0 + g 1) / 2 := ⟨_, rfl⟩
  rcases lt_or_gt_of_ne h with h | h
  · obtain ⟨N, hN, N1⟩ := ((hl.eventually (lt_mem_nhds (by linarith : m < g 0))).and
      (eventually_ge_atTop 1)).exists
    obtain ⟨s, hs, es⟩ := intermediate_value_Icc' zero_le_one hg.continuousOn
      (show m ∈ Icc (g 1) (g 0) from ⟨by linarith, by linarith⟩)
    obtain ⟨t, ht, et⟩ := intermediate_value_Icc N1 hg.continuousOn
      (show m ∈ Icc (g 1) (g N) from ⟨by linarith, hN.le⟩)
    refine ⟨s, t, hs.1, lt_of_le_of_ne (hs.2.trans ht.1) ?_, es.trans et.symm⟩
    intro e
    have : s = 1 := le_antisymm hs.2 (by rw [e]; exact ht.1)
    rw [this] at es; linarith
  · obtain ⟨N, hN, N1⟩ := ((hl.eventually (gt_mem_nhds (by linarith : g 0 < m))).and
      (eventually_ge_atTop 1)).exists
    obtain ⟨s, hs, es⟩ := intermediate_value_Icc zero_le_one hg.continuousOn
      (show m ∈ Icc (g 0) (g 1) from ⟨by linarith, by linarith⟩)
    obtain ⟨t, ht, et⟩ := intermediate_value_Icc' N1 hg.continuousOn
      (show m ∈ Icc (g N) (g 1) from ⟨hN.le, by linarith⟩)
    refine ⟨s, t, hs.1, lt_of_le_of_ne (hs.2.trans ht.1) ?_, es.trans et.symm⟩
    intro e
    have : s = 1 := le_antisymm hs.2 (by rw [e]; exact ht.1)
    rw [this] at es; linarith

/-- For `0 < b < 1`, every number of `(b, b^b)` is in `D(b,4)`. -/
theorem mem_domain_four (hb : 0 < b) (hb1 : b < 1) {s : ℝ} (h1 : b < s) (h2 : s < b ^ b) :
    ∃ u, iter (fun t : ℝ => b ^ t) 4 u = s := by
  have hne := hb1.ne
  have s0 : 0 < s := hb.trans h1
  have r1 : b ^ Real.logb b s = s := Real.rpow_logb hb hne s0
  -- the first logarithm is in `(b, 1)`
  have a1 : Real.logb b s < 1 := by
    by_contra hc
    push Not at hc
    have := Real.rpow_le_rpow_of_exponent_ge hb hb1.le hc
    rw [r1, Real.rpow_one] at this; linarith
  have a2 : b < Real.logb b s := by
    by_contra hc
    push Not at hc
    have := Real.rpow_le_rpow_of_exponent_ge hb hb1.le hc
    rw [r1] at this; linarith
  have r2 : b ^ Real.logb b (Real.logb b s) = Real.logb b s := Real.rpow_logb hb hne (hb.trans a2)
  -- the second one is in `(0, 1)`
  have b1 : 0 < Real.logb b (Real.logb b s) := by
    by_contra hc
    push Not at hc
    have := Real.rpow_le_rpow_of_exponent_ge hb hb1.le hc
    rw [r2, Real.rpow_zero] at this; linarith
  have b2 : Real.logb b (Real.logb b s) < 1 := by
    by_contra hc
    push Not at hc
    have := Real.rpow_le_rpow_of_exponent_ge hb hb1.le hc
    rw [r2, Real.rpow_one] at this; linarith
  have r3 := Real.rpow_logb hb hne b1
  have c1 : 0 < Real.logb b (Real.logb b (Real.logb b s)) := by
    by_contra hc
    push Not at hc
    have := Real.rpow_le_rpow_of_exponent_ge hb hb1.le hc
    rw [r3, Real.rpow_zero] at this; linarith
  have r4 := Real.rpow_logb hb hne c1
  exact ⟨_, show b ^ (b ^ (b ^ (b ^ Real.logb b (Real.logb b (Real.logb b (Real.logb b s)))))) = s by
    rw [r4, r3, r2, r1]⟩

/-- At level 4, the bases `1/4` and `1/16` are not enough: two different unordered pairs
have the same value in the first base and the same value in the second. -/
theorem level_four_two_bases_fail (hb : (0 : ℝ) < 1 / 4) (h1 : (1 / 4 : ℝ) ≠ 1)
    (hk : (0 : ℝ) < 1 / 16) (hk1 : (1 / 16 : ℝ) ≠ 1) :
    ∃ x y x' y' A B, RealM hb h1 4 x y A ∧ RealM hk hk1 4 x y B ∧ RealM hb h1 4 x' y' A ∧
      RealM hk hk1 4 x' y' B ∧ ¬ (x = x' ∧ y = y') ∧ ¬ (x = y' ∧ y = x') := by
  have b1 : (1 / 4 : ℝ) < 1 := by norm_num
  have k1 : (1 / 16 : ℝ) < 1 := by norm_num
  -- the end of `D(1/4, 4)` is in `D(1/16, 4)`
  have e16 : (1 / 16 : ℝ) = (1 / 4 : ℝ) ^ (2 : ℝ) := by norm_num
  have hend : (1 / 4 : ℝ) ^ (1 / 4 : ℝ) < (1 / 16 : ℝ) ^ (1 / 16 : ℝ) := by
    rw [show (1 / 16 : ℝ) ^ (1 / 16 : ℝ) = (1 / 4 : ℝ) ^ (1 / 8 : ℝ) by
      conv_lhs => rw [show (1 / 16 : ℝ) ^ (1 / 16 : ℝ) = ((1 / 4 : ℝ) ^ (2 : ℝ)) ^ (1 / 16 : ℝ) by
        rw [← e16]]
      rw [← Real.rpow_mul hb.le]; norm_num]
    exact Real.rpow_lt_rpow_of_exponent_gt hb b1 (by norm_num)
  have low : (1 / 4 : ℝ) < (1 / 4 : ℝ) ^ (1 / 4 : ℝ) := by
    have := Real.rpow_lt_rpow_of_exponent_gt hb b1 (by norm_num : (1 / 4 : ℝ) < 1)
    rwa [Real.rpow_one] at this
  have range4 : ∀ t : ℝ, (1 / 4 : ℝ) < iter (fun t : ℝ => (1 / 4 : ℝ) ^ t) 4 t ∧
      iter (fun t : ℝ => (1 / 4 : ℝ) ^ t) 4 t < (1 / 4 : ℝ) ^ (1 / 4 : ℝ) := by
    intro t
    have p1 := Real.rpow_pos_of_pos hb t
    have p2 := Real.rpow_lt_one hb.le b1 p1
    have p2' := Real.rpow_pos_of_pos hb ((1 / 4 : ℝ) ^ t)
    have p3 := Real.rpow_lt_rpow_of_exponent_gt hb b1 p2
    rw [Real.rpow_one] at p3
    have p3' := Real.rpow_lt_one hb.le b1 p2'
    have p4 := Real.rpow_lt_rpow_of_exponent_gt hb b1 p3
    have p4' := Real.rpow_lt_rpow_of_exponent_gt hb b1 p3'
    rw [Real.rpow_one] at p4'
    exact ⟨p4', p4⟩
  have inD : ∀ s : ℝ, 1 / 4 ≤ s → s ≤ (1 / 4 : ℝ) ^ (1 / 4 : ℝ) →
      ∃ u, iter (fun t : ℝ => (1 / 16 : ℝ) ^ t) 4 u = s := fun s h h' =>
    mem_domain_four hk k1 (by linarith) (by linarith)
  -- the transition function
  obtain ⟨T, hTdef⟩ : ∃ T : ℝ → ℝ, T = fun t => iter (Real.logb (1 / 16)) 4
    (iter (fun t : ℝ => (1 / 4 : ℝ) ^ t) 4 t) := ⟨_, rfl⟩
  have hT : ∀ t, iter (fun t : ℝ => (1 / 16 : ℝ) ^ t) 4 (T t) =
      iter (fun t : ℝ => (1 / 4 : ℝ) ^ t) 4 t := by
    intro t
    obtain ⟨u, hu⟩ := inD _ (range4 t).1.le (range4 t).2.le
    have := (iterlog_spec hk hk1 4 u).1
    rw [hTdef]
    show iter (fun t : ℝ => (1 / 16 : ℝ) ^ t) 4 (iter (Real.logb (1 / 16)) 4 _) = _
    rw [← hu, this]
  have cont : ∀ s : ℝ, 1 / 4 ≤ s → s ≤ (1 / 4 : ℝ) ^ (1 / 4 : ℝ) →
      ContinuousAt (iter (Real.logb (1 / 16)) 4) s := by
    intro s h h'
    obtain ⟨u, hu⟩ := inD s h h'
    have := (iterlog_spec hk hk1 4 u).2.1.continuousAt
    rwa [hu] at this
  have Tc : Continuous T := by
    rw [hTdef]
    exact continuous_iff_continuousAt.2 fun t => ContinuousAt.comp
      (g := iter (Real.logb (1 / 16)) 4) (f := iter (fun t : ℝ => (1 / 4 : ℝ) ^ t) 4)
      (cont _ (range4 t).1.le (range4 t).2.le) (iter_continuous hb 4).continuousAt
  -- the two limits
  have L1 : Tendsto (iter (fun t : ℝ => (1 / 4 : ℝ) ^ t) 4) atTop (𝓝 ((1 / 4 : ℝ) ^ (1 / 4 : ℝ))) := by
    have := iter_tendsto_of_zero hb 3 (rpow_tendsto_zero_top hb b1)
    have e : iter (fun t : ℝ => (1 / 4 : ℝ) ^ t) 3 0 = (1 / 4 : ℝ) ^ (1 / 4 : ℝ) := by
      show (1 / 4 : ℝ) ^ ((1 / 4 : ℝ) ^ ((1 / 4 : ℝ) ^ (0 : ℝ))) = _
      rw [Real.rpow_zero, Real.rpow_one]
    rwa [e] at this
  have L2 : Tendsto (iter (fun t : ℝ => (1 / 4 : ℝ) ^ t) 4) atBot (𝓝 (1 / 4 : ℝ)) := by
    have h := (iter_tendsto_of_zero hb 2 (rpow_tendsto_zero_top hb b1)).comp
      (rpow_tendsto_top_bot hb b1)
    have e : iter (fun t : ℝ => (1 / 4 : ℝ) ^ t) 2 0 = 1 / 4 := by
      show (1 / 4 : ℝ) ^ ((1 / 4 : ℝ) ^ (0 : ℝ)) = _
      rw [Real.rpow_zero, Real.rpow_one]
    rw [e] at h
    exact h
  obtain ⟨p, hp⟩ := inD (1 / 4) le_rfl low.le
  obtain ⟨q, hq⟩ := inD _ low.le le_rfl
  have M1 : Tendsto T atTop (𝓝 q) := by
    have := (cont _ low.le le_rfl).tendsto.comp L1
    have i := (iterlog_spec hk hk1 4 q).1
    rw [hq] at i
    rw [i] at this
    rw [hTdef]; exact this
  have M2 : Tendsto T atBot (𝓝 p) := by
    have := (cont _ le_rfl low.le).tendsto.comp L2
    have i := (iterlog_spec hk hk1 4 p).1
    rw [hp] at i
    rw [i] at this
    rw [hTdef]; exact this
  have pq : p ≠ q := by intro h; rw [h, hq] at hp; linarith
  -- the centre
  obtain ⟨s, hs⟩ : ∃ s, T s = (p + q) / 2 := by
    rcases lt_or_gt_of_ne pq with h | h
    · obtain ⟨t1, ht1⟩ := (M2.eventually (gt_mem_nhds (by linarith : p < (p + q) / 2))).exists
      obtain ⟨t2, ht2⟩ := (M1.eventually (lt_mem_nhds (by linarith : (p + q) / 2 < q))).exists
      exact mem_range_of_exists_le_of_exists_ge Tc ⟨t1, ht1.le⟩ ⟨t2, ht2.le⟩
    · obtain ⟨t1, ht1⟩ := (M1.eventually (gt_mem_nhds (by linarith : q < (p + q) / 2))).exists
      obtain ⟨t2, ht2⟩ := (M2.eventually (lt_mem_nhds (by linarith : (p + q) / 2 < p))).exists
      exact mem_range_of_exists_le_of_exists_ge Tc ⟨t1, ht1.le⟩ ⟨t2, ht2.le⟩
  obtain ⟨t1, t2, h0, hlt, hg⟩ := not_injective_of_return (g := fun t => T (s - t) + T (s + t))
    ((Tc.comp (continuous_const.sub continuous_id)).add (Tc.comp (continuous_const.add continuous_id)))
    (by
      have e : T (s - 0) + T (s + 0) = p + q := by
        rw [sub_zero, add_zero, hs]; ring
      rw [e]
      refine Tendsto.add (M2.comp ?_) (M1.comp (tendsto_atTop_add_const_left _ s tendsto_id))
      exact tendsto_atBot_add_const_left _ s tendsto_neg_atTop_atBot)
  have hg' : T (s - t1) + T (s + t1) = T (s - t2) + T (s + t2) := hg
  have val : ∀ {c : ℝ} (hc : 0 < c) (hc1 : c ≠ 1) (u v : ℝ), RealM hc hc1 4
      (iter (fun t : ℝ => c ^ t) 4 u) (iter (fun t : ℝ => c ^ t) 4 v)
      (iter (fun t : ℝ => c ^ t) 4 (u + v)) := by
    intro c hc hc1 u v
    exact ⟨u, v, ((realBase c hc hc1).LInt_nat 4 _ _).2 rfl, ((realBase c hc hc1).LInt_nat 4 _ _).2 rfl,
      ((realBase c hc hc1).LInt_nat 4 _ _).2 rfl⟩
  refine ⟨_, _, iter (fun t : ℝ => (1 / 4 : ℝ) ^ t) 4 (s - t2),
    iter (fun t : ℝ => (1 / 4 : ℝ) ^ t) 4 (s + t2), _,
    iter (fun t : ℝ => (1 / 16 : ℝ) ^ t) 4 (T (s - t1) + T (s + t1)),
    val hb h1 (s - t1) (s + t1), ?_, ?_, ?_, ?_, ?_⟩
  · have := val hk hk1 (T (s - t1)) (T (s + t1))
    rwa [hT, hT] at this
  · have := val hb h1 (s - t2) (s + t2)
    rwa [show s - t2 + (s + t2) = s - t1 + (s + t1) by ring] at this
  · have := val hk hk1 (T (s - t2)) (T (s + t2))
    rwa [hT, hT, ← hg'] at this
  · rintro ⟨h, _⟩
    have := iter_inj_real hb h1 4 h
    linarith
  · rintro ⟨h, _⟩
    have := iter_inj_real hb h1 4 h
    linarith

/-- At level `-2`, the bases `e^32` and `e^64` are not enough. -/
theorem level_neg_two_two_bases_fail (hb : 0 < Real.exp 32) (h1 : Real.exp 32 ≠ 1)
    (hk : 0 < Real.exp 64) (hk1 : Real.exp 64 ≠ 1) :
    ∃ x y x' y' A B, RealM hb h1 (-2) x y A ∧ RealM hk hk1 (-2) x y B ∧
      RealM hb h1 (-2) x' y' A ∧ RealM hk hk1 (-2) x' y' B ∧
      ¬ (x = x' ∧ y = y') ∧ ¬ (x = y' ∧ y = x') := by
  obtain ⟨T, hT⟩ : ∃ T : ℝ → ℝ, T = fun u => Real.exp (Real.log u ^ 2 / 16) := ⟨_, rfl⟩
  have Td : ∀ u : ℝ, 0 < u → HasDerivAt T (T u * (Real.log u / (8 * u))) u := by
    intro u hu
    rw [hT]
    have h := (((Real.hasDerivAt_log hu.ne').pow 2).div_const 16).exp
    refine h.congr_deriv ?_
    show Real.exp (Real.log u ^ 2 / 16) * _ = Real.exp (Real.log u ^ 2 / 16) * _
    congr 1
    push_cast
    field_simp
    ring
  have Tpos : ∀ u, 0 < T u := fun u => by rw [hT]; exact Real.exp_pos _
  -- pairs with sum 64
  obtain ⟨g, hg⟩ : ∃ g : ℝ → ℝ, g = fun u => T u + T (64 - u) := ⟨_, rfl⟩
  have gd : ∀ u : ℝ, 0 < u → u < 64 → HasDerivAt g (T u * (Real.log u / (8 * u)) -
      T (64 - u) * (Real.log (64 - u) / (8 * (64 - u)))) u := by
    intro u h0 h64
    rw [hg]
    have h2 := (Td (64 - u) (by linarith)).comp u ((hasDerivAt_id u).const_sub 64)
    refine ((Td u h0).add h2).congr_deriv ?_
    ring
  have gc : ContinuousOn g (Icc 1 32) := fun u hu =>
    (gd u (by linarith [hu.1]) (by linarith [hu.2])).continuousAt.continuousWithinAt
  have l2 := Real.log_two_gt_d9
  have l2' := Real.log_two_lt_d9
  -- the value at the centre is above the value at the end
  have big : g 1 < g 32 := by
    rw [hg, hT]
    show Real.exp (Real.log 1 ^ 2 / 16) + Real.exp (Real.log (64 - 1) ^ 2 / 16) <
      Real.exp (Real.log 32 ^ 2 / 16) + Real.exp (Real.log (64 - 32) ^ 2 / 16)
    have e32 : Real.log 32 = 5 * Real.log 2 := by
      rw [show (32 : ℝ) = 2 ^ (5 : ℕ) by norm_num, Real.log_pow]; norm_num
    have e64 : Real.log 64 = 6 * Real.log 2 := by
      rw [show (64 : ℝ) = 2 ^ (6 : ℕ) by norm_num, Real.log_pow]; norm_num
    have b63 : Real.log 63 < 6 * Real.log 2 := by
      rw [← e64]; exact Real.log_lt_log (by norm_num) (by norm_num)
    have p63 : 0 < Real.log 63 := Real.log_pos (by norm_num)
    have q1 : Real.log 63 ^ 2 / 16 < 1.0811 := by nlinarith
    have q2 : 0.7507 < Real.log 32 ^ 2 / 16 := by rw [e32]; nlinarith
    have r1 : Real.exp (Real.log 63 ^ 2 / 16) < 2.96 := by
      refine (Real.exp_lt_exp.2 q1).trans ?_
      rw [show (1.0811 : ℝ) = 1 + 0.0811 by norm_num, Real.exp_add]
      have x1 := Real.exp_one_lt_d9
      have x2 : Real.exp 0.0811 ≤ 1 / (1 - 0.0811) := by
        have h := Real.add_one_le_exp (-0.0811 : ℝ)
        rw [Real.exp_neg] at h
        have p := Real.exp_pos 0.0811
        rw [le_div_iff₀ (by norm_num)]
        have := mul_le_mul_of_nonneg_left h p.le
        rw [mul_inv_cancel₀ p.ne'] at this
        linarith
      have x3 : (1 : ℝ) / (1 - 0.0811) < 1.0883 := by norm_num
      have x4 := Real.exp_pos 0.0811
      have x5 := Real.exp_pos 1
      nlinarith
    have r2 : 2.03 < Real.exp (Real.log 32 ^ 2 / 16) := by
      refine lt_trans ?_ (Real.exp_lt_exp.2 q2)
      have := Real.quadratic_le_exp_of_nonneg (show (0 : ℝ) ≤ 0.7507 by norm_num)
      linarith
    rw [Real.log_one, show (64 : ℝ) - 1 = 63 by norm_num, show (64 : ℝ) - 32 = 32 by norm_num,
      show (0 : ℝ) ^ 2 / 16 = 0 by norm_num, Real.exp_zero]
    linarith
  -- near 1 the function decreases
  have neg : ∃ u, 1 < u ∧ u < 32 ∧ g u < g 1 := by
    have d := gd 1 one_pos (by norm_num)
    have dn : T 1 * (Real.log 1 / (8 * 1)) - T (64 - 1) * (Real.log (64 - 1) / (8 * (64 - 1))) < 0 := by
      rw [Real.log_one, zero_div, mul_zero, zero_sub, neg_lt_zero]
      exact mul_pos (Tpos _) (div_pos (Real.log_pos (by norm_num)) (by norm_num))
    have hs := (hasDerivAt_iff_tendsto_slope.1 d).eventually (gt_mem_nhds dn)
    have hs' : ∀ᶠ u in 𝓝[>] (1 : ℝ), slope g 1 u < 0 :=
      hs.filter_mono (nhdsWithin_mono _ fun u (hu : 1 < u) => hu.ne')
    obtain ⟨u, h, hu⟩ := (hs'.and (Ioo_mem_nhdsGT (by norm_num : (1 : ℝ) < 32))).exists
    refine ⟨u, hu.1, hu.2, ?_⟩
    rw [slope_def_field, div_neg_iff] at h
    rcases h with h | h
    · linarith [h.2, hu.1]
    · linarith [h.1]
  obtain ⟨u1, a1, a2, a3⟩ := neg
  -- a point before `u1` with a value between `g u1` and `g 1`
  obtain ⟨u2, hu2, e2⟩ := intermediate_value_Icc' a1.le
    (gc.mono (Icc_subset_Icc_right a2.le))
    (show (g u1 + g 1) / 2 ∈ Icc (g u1) (g 1) from ⟨by linarith, by linarith⟩)
  obtain ⟨u3, hu3, e3⟩ := intermediate_value_Icc a2.le
    (gc.mono (Icc_subset_Icc_left a1.le))
    (show (g u1 + g 1) / 2 ∈ Icc (g u1) (g 32) from ⟨by linarith, by linarith⟩)
  have c1 : 1 < u2 := lt_of_le_of_ne hu2.1 (by rintro rfl; linarith)
  have c2 : u2 < u1 := lt_of_le_of_ne hu2.2 (by rintro rfl; linarith)
  have c3 : u2 < u3 := c2.trans_le hu3.1
  have c4 := hu3.2
  -- the coordinates
  have Lb : ∀ u : ℝ, 1 < u → ∃ x : ℝ, Real.exp 32 ^ (Real.exp 32 ^ x) = u ∧
      Real.exp 64 ^ (Real.exp 64 ^ x) = T u := by
    intro u hu
    have lu : 0 < Real.log u := Real.log_pos hu
    refine ⟨Real.log (Real.log u / 32) / 32, ?_, ?_⟩
    · have i : Real.exp 32 ^ (Real.log (Real.log u / 32) / 32) = Real.log u / 32 := by
        rw [← Real.exp_mul, mul_div_cancel₀ _ (by norm_num : (32 : ℝ) ≠ 0),
          Real.exp_log (by positivity)]
      rw [i, ← Real.exp_mul,
        mul_div_cancel₀ _ (by norm_num : (32 : ℝ) ≠ 0), Real.exp_log (by linarith)]
    · have e : Real.exp 64 ^ (Real.log (Real.log u / 32) / 32) = (Real.log u / 32) ^ 2 := by
        rw [← Real.exp_mul, show 64 * (Real.log (Real.log u / 32) / 32) =
          Real.log (Real.log u / 32) + Real.log (Real.log u / 32) by ring, Real.exp_add,
          Real.exp_log (by positivity)]
        ring
      rw [e, ← Real.exp_mul, hT]
      show _ = Real.exp (Real.log u ^ 2 / 16)
      congr 1; ring
  have Ex : ∀ s : ℝ, 1 < s → ∃ z : ℝ, Real.exp 64 ^ (Real.exp 64 ^ z) = s := by
    intro s hs
    have lb : 0 < Real.logb (Real.exp 64) s :=
      Real.logb_pos (Real.one_lt_exp_iff.2 (by norm_num)) hs
    exact (real_exp_exp_solvable hk hk1 (by linarith)).2 lb
  obtain ⟨x, x1, x2⟩ := Lb u2 c1
  obtain ⟨y, y1, y2⟩ := Lb (64 - u2) (by linarith)
  obtain ⟨x', x1', x2'⟩ := Lb u3 (by linarith)
  obtain ⟨y', y1', y2'⟩ := Lb (64 - u3) (by linarith)
  obtain ⟨A, hA, _⟩ := Lb 64 (by norm_num)
  have T1 : ∀ u, 1 ≤ T u := fun u => by
    rw [hT]; exact Real.one_le_exp (by positivity)
  obtain ⟨B, hB⟩ := Ex (g u2) (by
    rw [hg]; show 1 < T u2 + T (64 - u2)
    linarith [T1 u2, T1 (64 - u2)])
  have gu2 : g u2 = T u2 + T (64 - u2) := by rw [hg]
  have gu3 : g u3 = T u3 + T (64 - u3) := by rw [hg]
  refine ⟨x, y, x', y', A, B, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [real_level_neg_two, hA, x1, y1]; ring
  · rw [real_level_neg_two, hB, x2, y2, gu2]
  · rw [real_level_neg_two, hA, x1', y1']; ring
  · rw [real_level_neg_two, hB, x2', y2', ← gu3, e2, e3]
  · rintro ⟨h, _⟩
    rw [h, x1'] at x1; linarith
  · rintro ⟨h, _⟩
    rw [h, y1'] at x1; linarith

end TwoBases

/-! ### The integer part at the levels `-k`, for `b > 1` (Section 7) -/

section IntegerPart
open Filter Topology

variable {b : ℝ}

/-- The iterated exponential as a function of the base too. -/
noncomputable def Pr (b : ℝ) (j : Nat) (s : ℝ) : ℝ := iter (fun t : ℝ => b ^ t) j s

theorem Pr_succ (b : ℝ) (j : Nat) (s : ℝ) : Pr b (j+1) s = b ^ Pr b j s := rfl

theorem Pr_shift (b : ℝ) (j : Nat) (s : ℝ) : Pr b j (b ^ s) = Pr b (j+1) s :=
  (iter_add (fun t : ℝ => b ^ t) j 1 s).symm

theorem Pr_one (b : ℝ) (j : Nat) : Pr b j 1 = Pr b (j+1) 0 := by
  rw [← Pr_shift, Real.rpow_zero]

/-- The increment `P_j (t+1) - P_j (t)` is positive and does not decrease. -/
theorem gap_mono (hb1 : 1 < b) (j : Nat) : ∀ {s t : ℝ}, s ≤ t →
    0 < Pr b j (s+1) - Pr b j s ∧ Pr b j (s+1) - Pr b j s ≤ Pr b j (t+1) - Pr b j t := by
  have hb : 0 < b := by linarith
  induction j with
  | zero => intro s t _; show 0 < s + 1 - s ∧ s + 1 - s ≤ t + 1 - t; constructor <;> linarith
  | succ j ih =>
    intro s t h
    have e : ∀ r, Pr b (j+1) (r+1) - Pr b (j+1) r =
        b ^ Pr b j r * (b ^ (Pr b j (r+1) - Pr b j r) - 1) := by
      intro r
      rw [Pr_succ, Pr_succ, mul_sub, ← Real.rpow_add hb]; ring_nf
    obtain ⟨p, q⟩ := ih h
    have m : Pr b j s ≤ Pr b j t := (iter_strictMono hb1 j).monotone h
    have a1 : 1 < b ^ (Pr b j (s+1) - Pr b j s) := Real.one_lt_rpow hb1 p
    have a2 := Real.rpow_le_rpow_of_exponent_le hb1.le q
    have a3 := Real.rpow_le_rpow_of_exponent_le hb1.le m
    have a4 := Real.rpow_pos_of_pos hb (Pr b j s)
    rw [e, e]
    exact ⟨mul_pos a4 (by linarith), mul_le_mul a3 (by linarith) (by linarith) (by linarith)⟩

/-- The quotient `P_{j+1} (1) / P_{j+1} (0)`. -/
noncomputable def quo (b : ℝ) (j : Nat) : ℝ := b ^ (Pr b j 1 - Pr b j 0)

/-- At level `-(j+1)` the integer part of the value is the larger operand, for all integers
`x, y ≥ 0`, if and only if `P_{j+1} (1) / P_{j+1} (0) > 2`. -/
theorem floor_rule_iff (hb : 0 < b) (hb1 : 1 < b) (j : Nat) :
    (∀ m n : ℕ, ∃ z, RealM hb hb1.ne' (-((j+1 : Nat) : Int)) m n z ∧ ⌊z⌋ = ((max m n : ℕ) : ℤ)) ↔
      2 < quo b j := by
  have q0 : ∀ r, Pr b (j+1) (r+1) = Pr b (j+1) r * b ^ (Pr b j (r+1) - Pr b j r) := by
    intro r; rw [Pr_succ, Pr_succ, ← Real.rpow_add hb]; ring_nf
  have pos : ∀ r, 0 < Pr b (j+1) r := fun r => Real.rpow_pos_of_pos hb _
  constructor
  · intro H
    obtain ⟨z, hz, hf⟩ := H 0 0
    rw [real_neg_iff] at hz
    have hz' : Pr b (j+1) z = Pr b (j+1) 0 + Pr b (j+1) 0 := by
      have := hz; rw [Nat.cast_zero] at this; exact this
    have z1 : z < 1 := by
      have := Int.lt_floor_add_one z
      rw [hf] at this; simpa using this
    have h : Pr b (j+1) z < Pr b (j+1) 1 := iter_strictMono hb1 (j+1) z1
    have e := q0 0
    rw [zero_add] at e
    rw [hz', e] at h
    have p := pos 0
    unfold quo
    by_contra hc
    push Not at hc
    nlinarith
  · intro H m n
    obtain ⟨z, hz⟩ := real_neg_exists_of_one_lt hb hb1 (j+1) (m : ℝ) n
    refine ⟨z, hz, ?_⟩
    have lo := max_lt_value hb hb1 (by omega : 1 ≤ j + 1) hz
    have hz' : Pr b (j+1) z = Pr b (j+1) m + Pr b (j+1) n := (real_neg_iff hb hb1.ne' (j+1) _ _ z).1 hz
    have M0 : (0 : ℝ) ≤ max (m : ℝ) n := le_max_of_le_left (Nat.cast_nonneg m)
    have hi : z < max (m : ℝ) n + 1 := by
      refine (iter_strictMono hb1 (j+1)).lt_iff_lt.1 ?_
      show Pr b (j+1) z < Pr b (j+1) (max (m : ℝ) n + 1)
      have a1 : Pr b (j+1) m ≤ Pr b (j+1) (max (m : ℝ) n) :=
        (iter_strictMono hb1 (j+1)).monotone (le_max_left _ _)
      have a2 : Pr b (j+1) n ≤ Pr b (j+1) (max (m : ℝ) n) :=
        (iter_strictMono hb1 (j+1)).monotone (le_max_right _ _)
      have g := (gap_mono hb1 j M0).2
      rw [zero_add] at g
      have a3 := Real.rpow_le_rpow_of_exponent_le hb1.le g
      have a4 : 2 < b ^ (Pr b j (max (m : ℝ) n + 1) - Pr b j (max (m : ℝ) n)) := lt_of_lt_of_le H a3
      rw [hz', q0]
      have p := pos (max (m : ℝ) n)
      nlinarith
    rw [Int.floor_eq_iff]
    push_cast
    exact ⟨lo.le, hi⟩

theorem quo_succ (hb : 0 < b) (j : Nat) :
    Pr b (j+1) 1 - Pr b (j+1) 0 = Pr b (j+1) 0 * (quo b j - 1) := by
  unfold quo
  rw [Pr_succ, Pr_succ, mul_sub, ← Real.rpow_add hb]; ring_nf

theorem Pr_zero_nonneg (hb : 0 < b) (j : Nat) : 0 ≤ Pr b j 0 := by
  cases j with
  | zero => exact le_rfl
  | succ j => exact (Real.rpow_pos_of_pos hb _).le

/-- The quotient is a strictly increasing function of the base. -/
theorem quo_strictMono {b c : ℝ} (hb1 : 1 < b) (hbc : b < c) (j : Nat) : quo b j < quo c j := by
  have hb : 0 < b := by linarith
  have hc1 : 1 < c := by linarith
  have hc : 0 < c := by linarith
  have pw : ∀ {x y : ℝ}, 0 ≤ x → x ≤ y → b ^ x ≤ c ^ y := fun h h' =>
    (Real.rpow_le_rpow hb.le hbc.le h).trans (Real.rpow_le_rpow_of_exponent_le hc1.le h')
  have I : ∀ j, Pr b j 0 ≤ Pr c j 0 := by
    intro j
    induction j with
    | zero => exact le_rfl
    | succ j ih => exact pw (Pr_zero_nonneg hb j) ih
  have gp : ∀ {a : ℝ}, 1 < a → ∀ j, 0 < Pr a j 1 - Pr a j 0 := by
    intro a ha j
    have := (gap_mono ha j (le_refl (0 : ℝ))).1
    rwa [zero_add] at this
  have G : Pr b j 1 - Pr b j 0 ≤ Pr c j 1 - Pr c j 0 := by
    induction j with
    | zero => exact le_rfl
    | succ j ih =>
      rw [quo_succ hb, quo_succ hc]
      have q1 : quo b j ≤ quo c j := pw (gp hb1 j).le ih
      have q2 : 1 < quo b j := Real.one_lt_rpow hb1 (gp hb1 j)
      exact mul_le_mul (I (j+1)) (by linarith) (by linarith) (Pr_zero_nonneg hc _)
  exact (Real.rpow_lt_rpow hb.le hbc (gp hb1 j)).trans_le (Real.rpow_le_rpow_of_exponent_le hc1.le G)

theorem Pr_continuousOn (j : Nat) (s : ℝ) : ContinuousOn (fun b => Pr b j s) (Set.Ioi 0) := by
  induction j with
  | zero => exact continuousOn_const
  | succ j ih => exact continuousOn_id.rpow ih fun x hx => Or.inl (ne_of_gt hx)

theorem quo_continuousOn (j : Nat) : ContinuousOn (fun b => quo b j) (Set.Ioi 0) :=
  continuousOn_id.rpow ((Pr_continuousOn j 1).sub (Pr_continuousOn j 0)) fun x hx =>
    Or.inl (ne_of_gt hx)

/-- If the quotient is at least 2, the next one is too. -/
theorem quo_step (hb1 : 1 < b) {j : Nat} (h : 2 ≤ quo b j) :
    Pr b (j+1) 0 ≤ Pr b (j+1) 1 - Pr b (j+1) 0 ∧ 2 ≤ quo b (j+1) := by
  have hb : 0 < b := by linarith
  have p : 0 ≤ Pr b (j+1) 0 := Pr_zero_nonneg hb _
  have e := quo_succ hb j
  have a : Pr b (j+1) 0 ≤ Pr b (j+1) 1 - Pr b (j+1) 0 := by rw [e]; nlinarith
  refine ⟨a, h.trans (Real.rpow_le_rpow_of_exponent_le hb1.le ?_)⟩
  rw [← Pr_one] at a
  have := Pr_zero_nonneg hb j
  rw [← Pr_one]; linarith

theorem quo_two (j : Nat) : 2 ≤ quo 2 j := by
  induction j with
  | zero => show (2 : ℝ) ≤ 2 ^ ((1 : ℝ) - 0); rw [sub_zero, Real.rpow_one]
  | succ j ih => exact (quo_step one_lt_two ih).2

/-- For `1 < b ≤ e^(1/e)` the quotient is always below 2. -/
theorem quo_lt_two (hb1 : 1 < b) (h : b ≤ Real.exp (1 / Real.exp 1)) (j : Nat) : quo b j < 2 := by
  have hb : 0 < b := by linarith
  have he := rpow_e_le hb1 h
  by_contra hc
  push Not at hc
  -- the numbers `P_i (0)` are bounded by `e`
  have bd : ∀ i, Pr b i 0 ≤ Real.exp 1 := by
    intro i
    induction i with
    | zero => exact (Real.exp_pos 1).le
    | succ i ih => exact (Real.rpow_le_rpow_of_exponent_le hb1.le ih).trans he
  have hq : ∀ i, 2 ≤ quo b (j+i) := by
    intro i
    induction i with
    | zero => exact hc
    | succ i ih => exact (quo_step hb1 ih).2
  have dbl : ∀ i, 2 ^ i * Pr b (j+1) 0 ≤ Pr b (j+1+i) 0 := by
    intro i
    induction i with
    | zero => rw [pow_zero, one_mul]
    | succ i ih =>
      have := (quo_step hb1 (hq i)).1
      rw [Pr_one] at this
      rw [pow_succ, show j + 1 + (i + 1) = j + i + 1 + 1 by omega]
      rw [show j + 1 + i = j + i + 1 by omega] at ih
      linarith
  have p : 0 < Pr b (j+1) 0 := Real.rpow_pos_of_pos hb _
  obtain ⟨i, hi⟩ := pow_unbounded_of_one_lt (Real.exp 1 / Pr b (j+1) 0) (one_lt_two : (1 : ℝ) < 2)
  have a := (div_lt_iff₀ p).1 hi
  linarith [dbl i, bd (j+1+i)]

/-- The integer part at the levels `-k`, for `b > 1`. There are numbers `r_k` such that
`⌊x M(b,-k) y⌋ = max(x,y)` for all integers `x, y ≥ 0` if and only if `b > r_k`. Moreover
`r_1 = r_2 = 2`, the sequence decreases strictly from `r_2` on, and it tends to `e^(1/e)`. -/
theorem integer_part_low : ∃ r : ℕ → ℝ, r 1 = 2 ∧ r 2 = 2 ∧ (∀ k, 2 ≤ k → r (k+1) < r k) ∧
    Tendsto r atTop (𝓝 (Real.exp (1 / Real.exp 1))) ∧
    ∀ k : ℕ, 1 ≤ k → ∀ (b : ℝ) (hb : 0 < b) (hb1 : 1 < b),
      (∀ m n : ℕ, ∃ z, RealM hb hb1.ne' (-(k : Int)) m n z ∧ ⌊z⌋ = ((max m n : ℕ) : ℤ)) ↔ r k < b := by
  have e1 : 1 < Real.exp (1 / Real.exp 1) := Real.one_lt_exp_iff.2 (by positivity)
  have e2 : Real.exp (1 / Real.exp 1) ≤ 2 := by
    by_contra hc
    push Not at hc
    have := quo_lt_two one_lt_two hc.le 0
    linarith [quo_two 0]
  have ex : ∀ j, ∃ r, Real.exp (1 / Real.exp 1) < r ∧ quo r j = 2 := by
    intro j
    have c : ContinuousOn (fun b => quo b j) (Set.Icc (Real.exp (1 / Real.exp 1)) 2) :=
      (quo_continuousOn j).mono fun x hx => show 0 < x by linarith [hx.1]
    obtain ⟨r, hr, h⟩ := intermediate_value_Icc e2 c
      (show (2 : ℝ) ∈ Set.Icc _ _ from ⟨(quo_lt_two e1 le_rfl j).le, quo_two j⟩)
    have h' : quo r j = 2 := h
    refine ⟨r, lt_of_le_of_ne hr.1 ?_, h'⟩
    rintro rfl
    have := quo_lt_two e1 le_rfl j
    linarith
  choose r hr hq using ex
  have r1 : ∀ j, 1 < r j := fun j => e1.trans (hr j)
  have uniq : ∀ j (b : ℝ), 1 < b → (2 < quo b j ↔ r j < b) := by
    intro j b hb1
    constructor
    · intro h
      by_contra hc
      push Not at hc
      rcases hc.lt_or_eq with h' | h'
      · have := quo_strictMono hb1 h' j; rw [hq] at this; linarith
      · rw [h', hq] at h; exact lt_irrefl _ h
    · intro h; have := quo_strictMono (r1 j) h j; rwa [hq] at this
  have eq2 : ∀ j, quo 2 j = 2 → r j = 2 := by
    intro j h
    rcases lt_trichotomy (r j) 2 with h' | h' | h'
    · have := (uniq j 2 one_lt_two).2 h'; linarith
    · exact h'
    · have := quo_strictMono one_lt_two h' j; rw [hq, h] at this; exact absurd this (lt_irrefl _)
  refine ⟨fun k => r (k-1), ?_, ?_, ?_, ?_, ?_⟩
  · refine eq2 0 ?_
    show (2 : ℝ) ^ ((1 : ℝ) - 0) = 2
    rw [sub_zero, Real.rpow_one]
  · refine eq2 1 ?_
    show (2 : ℝ) ^ ((2 : ℝ) ^ (1 : ℝ) - (2 : ℝ) ^ (0 : ℝ)) = 2
    rw [Real.rpow_one, Real.rpow_zero]; norm_num
  · intro k hk
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
    show r (j+2) < r (j+1)
    refine (uniq (j+2) _ (r1 (j+1))).1 ?_
    have h0 : 0 < r (j+1) := by linarith [r1 (j+1)]
    have e := quo_succ h0 (j+1)
    rw [hq] at e
    have p : 0 < Pr (r (j+1)) (j+1) 0 := Real.rpow_pos_of_pos h0 _
    have h2 : quo (r (j+1)) (j+1) < quo (r (j+1)) (j+2) := by
      refine Real.rpow_lt_rpow_of_exponent_lt (r1 (j+1)) ?_
      show Pr (r (j+1)) (j+1) 1 - Pr (r (j+1)) (j+1) 0 <
        Pr (r (j+1)) (j+1+1) 1 - Pr (r (j+1)) (j+1+1) 0
      rw [e, Pr_one]; linarith
    rwa [hq] at h2
  · have t : Tendsto r atTop (𝓝 (Real.exp (1 / Real.exp 1))) := by
      rw [Metric.tendsto_atTop]
      intro ε hε
      have hB : Real.exp (1 / Real.exp 1) < Real.exp (1 / Real.exp 1) + ε / 2 := by linarith
      have B1 : 1 < Real.exp (1 / Real.exp 1) + ε / 2 := by linarith
      have B0 : 0 < Real.exp (1 / Real.exp 1) + ε / 2 := by linarith
      obtain ⟨N, hN⟩ := iter_double B1 (by norm_num : (0 : ℝ) < 1 / 2)
        (iter_tendsto_top B1 fun q _ => (lt_rpow_of_large hB q).ne')
      refine ⟨N, fun j hj => ?_⟩
      have a := hN (j+1) (by omega)
      have a' : Pr (Real.exp (1 / Real.exp 1) + ε / 2) (j+1) (1/2) <
          Pr (Real.exp (1 / Real.exp 1) + ε / 2) (j+1) 1 :=
        iter_strictMono B1 (j+1) (by norm_num)
      have b1 : 2 * Pr (Real.exp (1 / Real.exp 1) + ε / 2) (j+1) 0 <
          Pr (Real.exp (1 / Real.exp 1) + ε / 2) (j+1) 1 := lt_of_le_of_lt a a'
      have b2 : 2 < quo (Real.exp (1 / Real.exp 1) + ε / 2) j := by
        have e := quo_succ B0 j
        have p : 0 < Pr (Real.exp (1 / Real.exp 1) + ε / 2) (j+1) 0 := Real.rpow_pos_of_pos B0 _
        by_contra hc
        push Not at hc
        nlinarith
      have c := (uniq j _ B1).1 b2
      rw [Real.dist_eq, abs_lt]
      constructor <;> linarith [hr j]
    refine (tendsto_add_atTop_iff_nat 1).1 ?_
    exact t
  · intro k hk b hb hb1
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    exact (floor_rule_iff hb hb1 j).trans (uniq j b hb1)

end IntegerPart

/-! ### The bases with admissible pairs at level `-k`, for `0 < b < 1` (Section 8) -/

section Intervals
open Filter Topology

variable {b c : ℝ}

/-- Every number strictly between the ends lies in the domain. -/
theorem ends_subset_domain (hb : 0 < b) (hb1 : b < 1) (k : Nat) :
    ∀ s : ℝ, (ends b k).1 < s → s < (ends b k).2 → Domain (fun t : ℝ => b ^ t) (k+2) s := by
  induction k with
  | zero =>
    intro s h0 h1
    have h0' : 0 < s := h0
    have h1' : s < 1 := h1
    have l : 0 < Real.logb b s := Real.logb_pos_of_base_lt_one hb hb1 h0' h1'
    refine ⟨Real.logb b (Real.logb b s), ?_⟩
    show b ^ (b ^ Real.logb b (Real.logb b s)) = s
    rw [Real.rpow_logb hb hb1.ne l, Real.rpow_logb hb hb1.ne h0']
  | succ k ih =>
    intro s h0 h1
    have h0' : b ^ (ends b k).2 < s := h0
    have h1' : s < b ^ (ends b k).1 := h1
    have s0 : 0 < s := (Real.rpow_pos_of_pos hb _).trans h0'
    have e : b ^ Real.logb b s = s := Real.rpow_logb hb hb1.ne s0
    rw [← e] at h0' h1'
    exact (domain_succ _ (k+2) s).2 ⟨_, ih _ ((Real.rpow_lt_rpow_left_iff_of_base_lt_one hb hb1).1 h1')
      ((Real.rpow_lt_rpow_left_iff_of_base_lt_one hb hb1).1 h0'), e⟩

theorem ends_nonneg (hb : 0 < b) (k : Nat) : 0 ≤ (ends b k).1 := by
  cases k with
  | zero => exact le_rfl
  | succ k => exact (Real.rpow_pos_of_pos hb _).le

/-- There are admissible real pairs at level `-(k+2)` if and only if `2u < v`. -/
theorem admissible_iff (hb : 0 < b) (hb1 : b < 1) (k : Nat) :
    (∃ x y z, RealM hb hb1.ne (-((k+2 : Nat) : Int)) x y z) ↔ 2 * (ends b k).1 < (ends b k).2 := by
  constructor
  · rintro ⟨x, y, h⟩
    rw [real_neg_exists] at h
    have hx := domain_subset_ends hb hb1 k _ ⟨x, rfl⟩
    have hy := domain_subset_ends hb hb1 k _ ⟨y, rfl⟩
    have hs := domain_subset_ends hb hb1 k _ h
    linarith [hx.1, hy.1, hs.2]
  · intro h
    have u0 := ends_nonneg hb k
    obtain ⟨s, h1, h2⟩ := exists_between (show (ends b k).1 < (ends b k).2 / 2 by linarith)
    obtain ⟨x, hx⟩ := ends_subset_domain hb hb1 k s h1 (by linarith)
    refine ⟨x, x, (real_neg_exists hb hb1.ne (k+2) x x).2 ?_⟩
    rw [hx]
    exact ends_subset_domain hb hb1 k _ (by linarith) (by linarith)

theorem ends_mono (hb : 0 < b) (hb1 : b < 1) : Monotone fun k => (ends b k).1 :=
  monotone_nat_of_le_succ fun k => (ends_step hb hb1 k).1

theorem ends_anti (hb : 0 < b) (hb1 : b < 1) : Antitone fun k => (ends b k).2 :=
  antitone_nat_of_succ_le fun k => (ends_step hb hb1 k).2

/-- `2u ≤ v` passes to the levels above. -/
theorem wide_mono (hb : 0 < b) (hb1 : b < 1) {j k : Nat} (h : j ≤ k)
    (w : 2 * (ends b k).1 ≤ (ends b k).2) : 2 * (ends b j).1 ≤ (ends b j).2 := by
  have h1 : (ends b j).1 ≤ (ends b k).1 := ends_mono hb hb1 h
  have h2 : (ends b k).2 ≤ (ends b j).2 := ends_anti hb hb1 h
  linarith

/-- The left ends, `0, b, …`: every second iterate of `0`. -/
noncomputable def lo (b : ℝ) : Nat → ℝ
  | 0 => 0
  | i+1 => b ^ (b ^ lo b i)

theorem ends_even (b : ℝ) (i : Nat) : ends b (2*i) = (lo b i, b ^ lo b i) := by
  induction i with
  | zero => show ((0 : ℝ), (1 : ℝ)) = (0, b ^ (0 : ℝ)); rw [Real.rpow_zero]
  | succ i ih =>
    show (b ^ (b ^ (ends b (2*i)).1), b ^ (b ^ (ends b (2*i)).2)) = _
    rw [ih]; rfl

theorem ends_odd (b : ℝ) (i : Nat) : ends b (2*i+1) = (lo b (i+1), b ^ lo b i) := by
  show (b ^ (ends b (2*i)).2, b ^ (ends b (2*i)).1) = _
  rw [ends_even]; rfl

theorem lo_nonneg (hb : 0 < b) (i : Nat) : 0 ≤ lo b i := by
  cases i with
  | zero => exact le_rfl
  | succ i => exact (Real.rpow_pos_of_pos hb _).le

theorem lo_lt_succ (hb : 0 < b) (hb1 : b < 1) (i : Nat) : lo b i < lo b (i+1) := by
  induction i with
  | zero => exact Real.rpow_pos_of_pos hb _
  | succ i ih =>
    exact Real.rpow_lt_rpow_of_exponent_gt hb hb1 (Real.rpow_lt_rpow_of_exponent_gt hb hb1 ih)

/-- If `2u ≤ v` at level `-(2j+4)`, the right end of the level above is at least `1/(-ln c)`. -/
theorem one_le_right (hc : 0 < c) (hc1 : c < 1) {j : Nat}
    (w : 2 * (ends c (2*(j+1))).1 ≤ (ends c (2*(j+1))).2) : 1 ≤ -Real.log c * c ^ lo c j := by
  have key : ∀ i, 2 * (ends c (2*(i+1))).1 ≤ (ends c (2*(i+1))).2 →
      Real.log 2 ≤ -Real.log c * c ^ lo c i - -Real.log c * Real.exp (-(-Real.log c * c ^ lo c i)) := by
    intro i h
    rw [ends_even] at h
    have e1 : lo c (i+1) = Real.exp (-(-Real.log c * c ^ lo c i)) := by
      show c ^ (c ^ lo c i) = _
      rw [Real.rpow_def_of_pos hc (c ^ lo c i)]; congr 1; ring
    have h' : 2 * lo c (i+1) ≤ c ^ lo c (i+1) := h
    have h2 := Real.log_le_log (by rw [e1]; positivity) h'
    rw [Real.log_mul two_ne_zero (by rw [e1]; positivity), Real.log_rpow hc] at h2
    nth_rewrite 1 [e1] at h2
    rw [Real.log_exp, e1] at h2
    linarith
  have ln2 := Real.log_two_gt_d9
  have e3 : (0.3678 : ℝ) < Real.exp (-1) := lt_trans (by norm_num) Real.exp_neg_one_gt_d9
  have small : ∀ t : ℝ, t < 1 → Real.exp (-1) ≤ Real.exp (-t) := fun t h =>
    Real.exp_le_exp.2 (by linarith)
  have mu : 1 ≤ -Real.log c := by
    by_contra h
    push Not at h
    have k0 := key 0 (wide_mono hc hc1 (by omega) w)
    have l0 : lo c 0 = 0 := rfl
    rw [l0, Real.rpow_zero, mul_one] at k0
    have p : 0 < -Real.log c := by linarith [Real.log_neg hc hc1]
    have := small _ h
    nlinarith
  by_contra h
  push Not at h
  have k0 := key j w
  have := small _ h
  nlinarith

/-- Comparison of two bases `b < c`, with `ln b = r ln c`: as long as the right ends of `c` are
at least `1/(-ln c)`, the domain in base `b` is the wider one. -/
theorem lo_compare (hb : 0 < b) (hc : 0 < c) (hc1 : c < 1) {r : ℝ} (hr : 1 ≤ r)
    (hbc : Real.log b = r * Real.log c) (i : Nat) (h : ∀ j < i, 1 ≤ -Real.log c * c ^ lo c j) :
    r * lo b i ≤ lo c i ∧ c ^ lo c i ≤ b ^ lo b i := by
  have hl : Real.log c < 0 := Real.log_neg hc hc1
  have hi : ∀ i, r * lo b i ≤ lo c i → c ^ lo c i ≤ b ^ lo b i := by
    intro i h
    rw [Real.rpow_def_of_pos hc, Real.rpow_def_of_pos hb, hbc]
    refine Real.exp_le_exp.2 ?_
    nlinarith
  induction i with
  | zero =>
    have : r * lo b 0 ≤ lo c 0 := by show r * 0 ≤ 0; rw [mul_zero]
    exact ⟨this, hi 0 this⟩
  | succ i ih =>
    have h1 := (ih fun j hj => h j (by omega)).2
    have h2 := h i (by omega)
    have : r * lo b (i+1) ≤ lo c (i+1) := by
      show r * b ^ (b ^ lo b i) ≤ c ^ (c ^ lo c i)
      rw [Real.rpow_def_of_pos hb (b ^ lo b i), Real.rpow_def_of_pos hc (c ^ lo c i), hbc]
      have a1 : r ≤ Real.exp (r - 1) := by linarith [Real.add_one_le_exp (r - 1)]
      have a2 : Real.exp (r - 1) * Real.exp (r * Real.log c * b ^ lo b i) ≤
          Real.exp (Real.log c * c ^ lo c i) := by
        rw [← Real.exp_add]
        refine Real.exp_le_exp.2 ?_
        have a3 : r * Real.log c * b ^ lo b i ≤ r * Real.log c * c ^ lo c i :=
          mul_le_mul_of_nonpos_left h1 (by nlinarith)
        nlinarith
      exact (mul_le_mul_of_nonneg_right a1 (Real.exp_pos _).le).trans a2
    exact ⟨this, hi _ this⟩

theorem ratio_exists (hb : 0 < b) (hbc : b < c) (hc1 : c < 1) :
    ∃ r : ℝ, 1 < r ∧ Real.log b = r * Real.log c := by
  have hc : 0 < c := by linarith
  have hl : Real.log c < 0 := Real.log_neg hc hc1
  refine ⟨Real.log b / Real.log c, ?_, (div_mul_cancel₀ _ hl.ne).symm⟩
  rw [lt_div_iff_of_neg hl, one_mul]
  exact Real.log_lt_log hb hbc

/-- If `2u ≤ v` in base `c`, then `2u < v` in every smaller base, at the same level. -/
theorem wide_of_lt (hb : 0 < b) (hbc : b < c) (hc1 : c < 1) (k : Nat)
    (w : 2 * (ends c k).1 ≤ (ends c k).2) : 2 * (ends b k).1 < (ends b k).2 := by
  have hc : 0 < c := by linarith
  have hl : Real.log c < 0 := Real.log_neg hc hc1
  obtain ⟨r, hr, e⟩ := ratio_exists hb hbc hc1
  rcases Nat.even_or_odd' k with ⟨i, rfl | rfl⟩
  · obtain ⟨h1, h2⟩ := lo_compare hb hc hc1 hr.le e i fun j hj =>
      one_le_right hc hc1 (wide_mono hc hc1 (by omega) w)
    rw [ends_even] at w ⊢
    have w' : 2 * lo c i ≤ c ^ lo c i := w
    show 2 * lo b i < b ^ lo b i
    have p := lo_nonneg hb i
    rcases p.lt_or_eq with p | p
    · nlinarith
    · rw [← p]; norm_num
  · obtain ⟨h1, h2⟩ := lo_compare hb hc hc1 hr.le e i fun j hj =>
      one_le_right hc hc1 (wide_mono hc hc1 (by omega) w)
    rw [ends_odd] at w ⊢
    have w' : 2 * c ^ (c ^ lo c i) ≤ c ^ lo c i := w
    show 2 * b ^ (b ^ lo b i) < b ^ lo b i
    have pc : 0 < c ^ lo c i := Real.rpow_pos_of_pos hc _
    have pb : 0 < b ^ lo b i := Real.rpow_pos_of_pos hb _
    have l1 := Real.log_le_log (mul_pos two_pos (Real.rpow_pos_of_pos hc _)) w'
    rw [Real.log_mul two_ne_zero (Real.rpow_pos_of_pos hc _).ne', Real.log_rpow hc, Real.log_rpow hc] at l1
    refine (Real.log_lt_log_iff (mul_pos two_pos (Real.rpow_pos_of_pos hb _)) pb).1 ?_
    rw [Real.log_mul two_ne_zero (Real.rpow_pos_of_pos hb _).ne', Real.log_rpow hb, Real.log_rpow hb, e]
    have a1 : lo c i * Real.log c ≤ lo b i * (r * Real.log c) := by nlinarith
    have a2 : b ^ lo b i * (r * Real.log c) < c ^ lo c i * Real.log c := by
      have : c ^ lo c i < r * b ^ lo b i := by nlinarith
      nlinarith
    linarith

theorem ends_continuousOn (k : Nat) : ContinuousOn (fun b => (ends b k).1) (Set.Ioi 0) ∧
    ContinuousOn (fun b => (ends b k).2) (Set.Ioi 0) := by
  induction k with
  | zero => exact ⟨continuousOn_const, continuousOn_const⟩
  | succ k ih => exact ⟨continuousOn_id.rpow ih.2 fun x hx => Or.inl (ne_of_gt hx),
      continuousOn_id.rpow ih.1 fun x hx => Or.inl (ne_of_gt hx)⟩

/-- If `2u = v` at one level, then `2u > v` at the next one. -/
theorem wide_strict (hb : 0 < b) (hb1 : b < 1) (k : Nat) (w : 2 * (ends b k).1 = (ends b k).2) :
    (ends b (k+1)).2 < 2 * (ends b (k+1)).1 := by
  rcases Nat.even_or_odd' k with ⟨i, rfl | rfl⟩
  · rw [ends_even] at w
    rw [ends_odd]
    have w' : 2 * lo b i = b ^ lo b i := w
    show b ^ lo b i < 2 * lo b (i+1)
    linarith [lo_lt_succ hb hb1 i]
  · rw [ends_odd] at w
    rw [show 2*i+1+1 = 2*(i+1) by ring, ends_even]
    have w' : 2 * lo b (i+1) = b ^ lo b i := w
    show b ^ lo b (i+1) < 2 * lo b (i+1)
    have := Real.rpow_lt_rpow_of_exponent_gt hb hb1 (lo_lt_succ hb hb1 i)
    linarith

/-- For `b > 1/16`, some level has no admissible pair, and then none below it. -/
theorem exists_not_wide (h16 : 1 / 16 < b) (hb1 : b < 1) :
    ∃ N, ∀ k, N ≤ k → (ends b k).2 < 2 * (ends b k).1 := by
  have hb : 0 < b := by linarith
  have : ∃ N, ¬ 2 * (ends b N).1 < (ends b N).2 := by
    by_contra h
    push Not at h
    obtain ⟨u, v, hu, h1, h2, h3, _, _⟩ := exists_wide_cycle hb hb1 h
    exact absurd h3 (not_le.2 (no_wide_cycle h16 hb1 hu h1 h2))
  obtain ⟨N, hN⟩ := this
  refine ⟨N+1, fun k hk => ?_⟩
  by_contra h
  push Not at h
  have w := wide_mono hb hb1 hk h
  have w0 := wide_mono hb hb1 (Nat.le_succ N) w
  have := wide_strict hb hb1 N (le_antisymm w0 (not_lt.1 hN))
  linarith

/-- The intervals of bases. For every `k ≥ 3` there is a number `g_k` such that, for `0 < b < 1`,
there are admissible real pairs at level `-k` if and only if `b < g_k`. The sequence starts at
`g_3 = 1/2`, decreases strictly and tends to `1/16`. -/
theorem admissible_intervals : ∃ g : ℕ → ℝ, g 3 = 1 / 2 ∧ (∀ k, 3 ≤ k → g (k+1) < g k) ∧
    Tendsto g atTop (𝓝 (1 / 16)) ∧
    ∀ k : ℕ, 3 ≤ k → ∀ (b : ℝ) (hb : 0 < b) (hb1 : b < 1),
      (∃ x y z, RealM hb hb1.ne (-(k : Int)) x y z) ↔ b < g k := by
  have h16 : ∀ k, 2 * (ends (1/16) k).1 < (ends (1/16) k).2 := by
    intro k
    have p : (0 : ℝ) < 1/16 := by norm_num
    have p1 : (1/16 : ℝ) < 1 := by norm_num
    exact (admissible_iff p p1 k).1 ((real_threshold p p1).2 le_rfl (k+2) (by omega))
  have h2 : ∀ k, 1 ≤ k → (ends (1/2) k).2 ≤ 2 * (ends (1/2) k).1 := by
    intro k hk
    have p : (0 : ℝ) < 1/2 := by norm_num
    have p1 : (1/2 : ℝ) < 1 := by norm_num
    have a : (ends (1/2) 1).1 ≤ (ends (1/2) k).1 := ends_mono p p1 hk
    have b : (ends (1/2) k).2 ≤ (ends (1/2) 1).2 := ends_anti p p1 hk
    have a' : (ends (1/2) 1).1 = 1/2 := Real.rpow_one _
    have b' : (ends (1/2) 1).2 = 1 := Real.rpow_zero _
    linarith
  have ex : ∀ k, ∃ g : ℝ, 1 ≤ k → 1/16 < g ∧ g ≤ 1/2 ∧ 2 * (ends g k).1 = (ends g k).2 := by
    intro k
    by_cases hk : 1 ≤ k
    · have cc : ContinuousOn (fun b => 2 * (ends b k).1 - (ends b k).2) (Set.Icc (1/16) (1/2)) :=
        ((continuousOn_const.mul (ends_continuousOn k).1).sub (ends_continuousOn k).2).mono
          fun x hx => show 0 < x by linarith [hx.1]
      obtain ⟨g, hg, e⟩ := intermediate_value_Icc (by norm_num : (1/16 : ℝ) ≤ 1/2) cc
        (show (0 : ℝ) ∈ Set.Icc _ _ from ⟨by linarith [h16 k], by linarith [h2 k hk]⟩)
      have e' : 2 * (ends g k).1 - (ends g k).2 = 0 := e
      refine ⟨g, fun _ => ⟨lt_of_le_of_ne hg.1 ?_, hg.2, by linarith⟩⟩
      rintro rfl
      linarith [h16 k]
    · exact ⟨0, fun h => absurd h hk⟩
  choose g hg using ex
  have uniq : ∀ k, 1 ≤ k → ∀ b : ℝ, 0 < b → b < 1 → (2 * (ends b k).1 < (ends b k).2 ↔ b < g k) := by
    intro k hk b hb hb1
    obtain ⟨g1, g2, g3⟩ := hg k hk
    constructor
    · intro h
      by_contra hc
      push Not at hc
      rcases hc.lt_or_eq with h' | h'
      · linarith [wide_of_lt (by linarith) h' hb1 k h.le]
      · rw [← h'] at h; linarith
    · intro h; exact wide_of_lt hb h (by linarith) k g3.le
  refine ⟨fun k => g (k-2), ?_, ?_, ?_, ?_⟩
  · obtain ⟨g1, g2, g3⟩ := hg 1 le_rfl
    have a : (ends (g 1) 1).1 = g 1 := Real.rpow_one _
    have b : (ends (g 1) 1).2 = 1 := Real.rpow_zero _
    rw [a, b] at g3
    show g 1 = 1/2
    linarith
  · intro k hk
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 3 := ⟨k - 3, by omega⟩
    show g (j+2) < g (j+1)
    obtain ⟨g1, g2, g3⟩ := hg (j+1) (by omega)
    obtain ⟨f1, f2, f3⟩ := hg (j+2) (by omega)
    have s := wide_strict (by linarith) (by linarith) (j+1) g3
    by_contra hc
    push Not at hc
    rcases hc.lt_or_eq with h' | h'
    · linarith [wide_of_lt (by linarith) h' (by linarith) (j+2) f3.le]
    · rw [← h'] at f3; linarith
  · have t : Tendsto (fun k => g (k+1)) atTop (𝓝 (1/16)) := by
      rw [Metric.tendsto_atTop]
      intro ε hε
      have q1 : 1/16 < min (1/16 + ε/2) (1/2) := lt_min (by linarith) (by norm_num)
      have q2 : min (1/16 + ε/2) (1/2 : ℝ) ≤ 1/2 := min_le_right _ _
      have q3 : min (1/16 + ε/2) (1/2 : ℝ) ≤ 1/16 + ε/2 := min_le_left _ _
      obtain ⟨N, hN⟩ := exists_not_wide q1 (by linarith)
      refine ⟨N, fun k hk => ?_⟩
      have a := hN (k+1) (by omega)
      have b := (uniq (k+1) (by omega) (min (1/16 + ε/2) (1/2)) (by linarith) (by linarith)).not.1 (by linarith)
      push Not at b
      rw [Real.dist_eq, abs_lt]
      constructor <;> linarith [(hg (k+1) (by omega)).1]
    exact (tendsto_add_atTop_iff_nat 3).1 t
  · intro k hk b hb hb1
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 3 := ⟨k - 3, by omega⟩
    exact (admissible_iff hb hb1 (j+1)).trans (uniq (j+1) (by omega) b hb hb1)

end Intervals

/-! ### How fast the last level goes down (Section 8) -/

section Growth
open Filter Topology

/-- `2 (ln 2)^2 = 0.9609…`, the derivative of the second iterate at the cycle of base `1/16`. -/
noncomputable def rho : ℝ := 2 * Real.log 2 ^ 2

theorem rho_bounds : 0.96 < rho ∧ rho * 1.0201 < 1 := by
  have h1 := Real.log_two_gt_d9
  have h2 := Real.log_two_lt_d9
  unfold rho
  constructor <;> nlinarith

theorem log_sixteenth : Real.log (1/16) = -(4 * Real.log 2) := by
  rw [show (1/16 : ℝ) = (2 ^ (4 : ℕ))⁻¹ by norm_num, Real.log_inv, Real.log_pow]; norm_num

/-- The distance from the right end to `1/2`, in base `1/16`. -/
noncomputable def dist16 (i : Nat) : ℝ := (1/16 : ℝ) ^ lo (1/16) i - 1/2

theorem lo16_succ (i : Nat) : lo (1/16) (i+1) = 1/4 * Real.exp (-(4 * Real.log 2 * dist16 i)) := by
  have e : (1/4 : ℝ) = Real.exp (-(2 * Real.log 2)) := by
    rw [Real.exp_neg, two_mul, Real.exp_add, Real.exp_log two_pos]; norm_num
  show (1/16 : ℝ) ^ ((1/16 : ℝ) ^ lo (1/16) i) = _
  rw [Real.rpow_def_of_pos (by norm_num) ((1/16 : ℝ) ^ lo (1/16) i), log_sixteenth, e, ← Real.exp_add]
  congr 1
  unfold dist16; ring

theorem dist16_succ (i : Nat) :
    dist16 (i+1) = 1/2 * (Real.exp (Real.log 2 * (1 - Real.exp (-(4 * Real.log 2 * dist16 i)))) - 1) := by
  have e : (1/2 : ℝ) = Real.exp (-Real.log 2) := by
    rw [Real.exp_neg, Real.exp_log two_pos]; norm_num
  have : (1/16 : ℝ) ^ lo (1/16) (i+1) =
      1/2 * Real.exp (Real.log 2 * (1 - Real.exp (-(4 * Real.log 2 * dist16 i)))) := by
    rw [Real.rpow_def_of_pos (by norm_num), log_sixteenth, lo16_succ]
    nth_rewrite 1 [e]
    rw [← Real.exp_add]; congr 1; ring
  show (1/16 : ℝ) ^ lo (1/16) (i+1) - 1/2 = _
  rw [this]; ring

/-- `e^(l (1 - e^(-x))) ≤ 1 + l x` for `0 ≤ l ≤ 1` and `x ≥ 0`. -/
theorem exp_one_sub_exp_le {l : ℝ} (h0 : 0 ≤ l) (h1 : l ≤ 1) {x : ℝ} (hx : 0 ≤ x) :
    Real.exp (l * (1 - Real.exp (-x))) ≤ 1 + l * x := by
  have d : ∀ x : ℝ, HasDerivAt (fun x => 1 + l * x - Real.exp (l * (1 - Real.exp (-x))))
      (l * 1 - Real.exp (l * (1 - Real.exp (-x))) * (l * (0 - Real.exp (-x) * (-1)))) x := by
    intro x
    exact (((hasDerivAt_id x).const_mul l).const_add 1).sub
      ((((hasDerivAt_const x (1 : ℝ)).sub (hasDerivAt_neg x).exp).const_mul l).exp)
  have m : MonotoneOn (fun x => 1 + l * x - Real.exp (l * (1 - Real.exp (-x)))) (Set.Ici 0) := by
    refine monotoneOn_of_deriv_nonneg (convex_Ici 0)
      (fun x _ => (d x).continuousAt.continuousWithinAt)
      (fun x _ => (d x).differentiableAt.differentiableWithinAt) fun x hx => ?_
    rw [interior_Ici] at hx
    have hx' : 0 < x := hx
    rw [(d x).deriv]
    have a : Real.exp (l * (1 - Real.exp (-x))) * Real.exp (-x) ≤ 1 := by
      rw [← Real.exp_add, Real.exp_le_one_iff]
      have := Real.add_one_le_exp (-x)
      nlinarith
    nlinarith
  have := m (Set.self_mem_Ici) (show x ∈ Set.Ici (0 : ℝ) from hx) hx
  simp only [mul_zero, neg_zero, Real.exp_zero, sub_self, add_zero] at this
  linarith

theorem dist16_step (i : Nat) (h : 0 < dist16 i) :
    dist16 (i+1) ≤ rho * dist16 i ∧
      rho * dist16 i ≤ dist16 (i+1) * (1 + 4 * Real.log 2 * dist16 i) := by
  have l0 : 0 < Real.log 2 := Real.log_pos one_lt_two
  have l1 : Real.log 2 ≤ 1 := by linarith [Real.log_two_lt_d9]
  have x0 : 0 < 4 * Real.log 2 * dist16 i := by positivity
  rw [dist16_succ]
  constructor
  · have := exp_one_sub_exp_le l0.le l1 x0.le
    unfold rho
    linarith
  · have a := Real.add_one_le_exp (Real.log 2 * (1 - Real.exp (-(4 * Real.log 2 * dist16 i))))
    have b : 4 * Real.log 2 * dist16 i ≤
        (1 - Real.exp (-(4 * Real.log 2 * dist16 i))) * (1 + 4 * Real.log 2 * dist16 i) := by
      have h1 := Real.add_one_le_exp (4 * Real.log 2 * dist16 i)
      have h2 : Real.exp (-(4 * Real.log 2 * dist16 i)) * Real.exp (4 * Real.log 2 * dist16 i) = 1 := by
        rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
      have h3 := Real.exp_pos (-(4 * Real.log 2 * dist16 i))
      nlinarith
    have c : rho * dist16 i = 1/2 * (Real.log 2 * (4 * Real.log 2 * dist16 i)) := by unfold rho; ring
    rw [c]
    have d := mul_le_mul_of_nonneg_left b l0.le
    have e : Real.log 2 * (1 - Real.exp (-(4 * Real.log 2 * dist16 i))) * (1 + 4 * Real.log 2 * dist16 i) ≤
        (Real.exp (Real.log 2 * (1 - Real.exp (-(4 * Real.log 2 * dist16 i)))) - 1) *
          (1 + 4 * Real.log 2 * dist16 i) :=
      mul_le_mul_of_nonneg_right (by linarith) (by linarith)
    linarith

theorem dist16_zero : dist16 0 = 1/2 := by
  show (1/16 : ℝ) ^ (0 : ℝ) - 1/2 = 1/2
  rw [Real.rpow_zero]; norm_num

theorem dist16_pos (i : Nat) : 0 < dist16 i := by
  induction i with
  | zero => rw [dist16_zero]; norm_num
  | succ i ih =>
    have := (dist16_step i ih).2
    have r := rho_bounds.1
    have l0 : 0 < Real.log 2 := Real.log_pos one_lt_two
    by_contra h
    push Not at h
    have p : 0 < rho * dist16 i := mul_pos (by linarith) ih
    have q : 0 < 1 + 4 * Real.log 2 * dist16 i := by positivity
    nlinarith

theorem dist16_upper (i : Nat) : dist16 i ≤ 1/2 * rho ^ i := by
  induction i with
  | zero => rw [dist16_zero, pow_zero]; norm_num
  | succ i ih =>
    have r := rho_bounds.1
    have := (dist16_step i (dist16_pos i)).1
    rw [pow_succ]
    nlinarith

theorem dist16_lower : ∃ C : ℝ, 0 < C ∧ ∀ i, rho ^ i ≤ C * dist16 i := by
  obtain ⟨r0, r1⟩ := rho_bounds
  have l0 : 0 < Real.log 2 := Real.log_pos one_lt_two
  have r2 : 0 < 1 - rho := by linarith
  obtain ⟨K, hK⟩ : ∃ K, K = 4 * Real.log 2 / (1 - rho) := ⟨_, rfl⟩
  have K0 : 0 < K := by rw [hK]; positivity
  have K1 : K * (1 - rho) = 4 * Real.log 2 := by rw [hK]; exact div_mul_cancel₀ _ r2.ne'
  -- `(1/d + K) ρ^i` does not increase
  have key : ∀ i, rho ^ i * (1 + K * dist16 i) ≤ (2 + K) * dist16 i := by
    intro i
    induction i with
    | zero => rw [dist16_zero, pow_zero]; linarith
    | succ i ih =>
      have d0 := dist16_pos i
      have d1 := dist16_pos (i+1)
      have s := (dist16_step i d0).2
      have p : 0 < rho ^ i := by positivity
      have a : rho * dist16 i * (1 + K * dist16 (i+1)) ≤ dist16 (i+1) * (1 + K * dist16 i) := by
        have : 4 * Real.log 2 * dist16 i = K * dist16 i - K * rho * dist16 i := by rw [← K1]; ring
        rw [this] at s
        nlinarith
      have b := mul_le_mul_of_nonneg_left a p.le
      have c := mul_le_mul_of_nonneg_left ih d1.le
      rw [pow_succ]
      refine le_of_mul_le_mul_left ?_ d0
      calc dist16 i * (rho ^ i * rho * (1 + K * dist16 (i+1)))
          = rho ^ i * (rho * dist16 i * (1 + K * dist16 (i+1))) := by ring
        _ ≤ rho ^ i * (dist16 (i+1) * (1 + K * dist16 i)) := b
        _ = dist16 (i+1) * (rho ^ i * (1 + K * dist16 i)) := by ring
        _ ≤ dist16 (i+1) * ((2 + K) * dist16 i) := c
        _ = dist16 i * ((2 + K) * dist16 (i+1)) := by ring
  refine ⟨2 + K, by positivity, fun i => ?_⟩
  have := key i
  have p : 0 < rho ^ i := by positivity
  have q := mul_pos p (mul_pos K0 (dist16_pos i))
  nlinarith

theorem lo16_le (i : Nat) : lo (1/16) i ≤ 1/4 := by
  cases i with
  | zero => show (0 : ℝ) ≤ 1/4; norm_num
  | succ i =>
    rw [lo16_succ]
    have : Real.exp (-(4 * Real.log 2 * dist16 i)) ≤ 1 := by
      rw [Real.exp_le_one_iff]
      have := mul_pos (Real.log_pos one_lt_two) (dist16_pos i)
      linarith
    linarith

theorem lo16_ge (i : Nat) : 1/16 ≤ lo (1/16) (i+1) := by
  have h : lo (1/16) 1 = 1/16 := by
    show (1/16 : ℝ) ^ ((1/16 : ℝ) ^ (0 : ℝ)) = 1/16
    rw [Real.rpow_zero, Real.rpow_one]
  have m : Monotone (lo (1/16)) := monotone_nat_of_le_succ fun i =>
    (lo_lt_succ (by norm_num) (by norm_num) i).le
  exact h.symm.le.trans (m (show 1 ≤ i+1 by omega))

/-- If base `c > 1/16` has admissible pairs at level `-(2i+4)`, then `c - 1/16` is at most a
constant times `ρ^i`. -/
theorem growth_upper {c : ℝ} (h16 : 1/16 < c) (hc1 : c < 1) (i : Nat)
    (w : 2 * (ends c (2*(i+1))).1 ≤ (ends c (2*(i+1))).2) : c - 1/16 ≤ 36 * rho ^ i := by
  have hc : 0 < c := by linarith
  have p16 : (0 : ℝ) < 1/16 := by norm_num
  obtain ⟨r, hr, e⟩ := ratio_exists p16 h16 hc1
  obtain ⟨h1, h2⟩ := lo_compare p16 hc hc1 hr.le e (i+1) fun j hj =>
    one_le_right hc hc1 (wide_mono hc hc1 (by omega) w)
  rw [ends_even] at w
  have w' : 2 * lo c (i+1) ≤ c ^ lo c (i+1) := w
  have g1 := lo16_ge i
  have d1 : (1/16 : ℝ) ^ lo (1/16) (i+1) = 1/2 + dist16 (i+1) := by unfold dist16; ring
  rw [d1] at h2
  have d2 := (dist16_step i (dist16_pos i)).1
  have d3 := dist16_upper i
  have r0 := rho_bounds
  have rp : 0 < rho := by linarith [r0.1]
  have l2 := Real.log_two_lt_d9
  have l1 := Real.log_two_gt_d9
  have dp := dist16_pos i
  have a1 : 1/4 - lo (1/16) (i+1) ≤ Real.log 2 * dist16 i := by
    rw [lo16_succ]
    have := Real.add_one_le_exp (-(4 * Real.log 2 * dist16 i))
    linarith
  -- the excess of the ratio
  have b1 : 1 - (16 * c)⁻¹ ≤ Real.log (16 * c) := Real.one_sub_inv_le_log_of_pos (by linarith)
  have b2 : Real.log (16 * c) = Real.log c - Real.log (1/16) := by
    rw [← Real.log_div hc.ne' p16.ne']; congr 1; ring
  have b3 : c - 1/16 ≤ 1 - (16 * c)⁻¹ := by
    have h : c * (1 - (16 * c)⁻¹) = c - 1/16 := by field_simp
    have h' : 0 ≤ 1 - (16 * c)⁻¹ := by
      have : (16 * c)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by linarith)
      linarith
    nlinarith
  have hl := Real.log_neg hc hc1
  have lc : -Real.log c ≤ 4 * Real.log 2 := by
    have := Real.log_le_log p16 h16.le
    rw [log_sixteenth] at this; linarith
  have b4 : c - 1/16 ≤ (r - 1) * (4 * Real.log 2) := by
    have : Real.log c - Real.log (1/16) = (r - 1) * (-Real.log c) := by rw [e]; ring
    have : (r - 1) * (-Real.log c) ≤ (r - 1) * (4 * Real.log 2) :=
      mul_le_mul_of_nonneg_left lc (by linarith)
    linarith
  have b5 : 2 * (r - 1) * (1/16) ≤ 2 * (r - 1) * lo (1/16) (i+1) :=
    mul_le_mul_of_nonneg_left g1 (by linarith)
  have b6 : 2 * (r - 1) * lo (1/16) (i+1) ≤ dist16 (i+1) + 2 * (Real.log 2 * dist16 i) := by linarith
  have b7 : dist16 (i+1) + 2 * (Real.log 2 * dist16 i) ≤ 2.4 * dist16 i := by nlinarith
  have b8 : r - 1 ≤ 9.6 * rho ^ i := by linarith
  have p : 0 < rho ^ i := by positivity
  nlinarith

/-- The base `16^(-e^(-s))`, which is `1/16` for `s = 0`. -/
noncomputable def base16 (s : ℝ) : ℝ := Real.exp (-(4 * Real.log 2 * Real.exp (-s)))

theorem base16_rpow (s x : ℝ) : base16 s ^ x = Real.exp (-(4 * Real.log 2 * Real.exp (-s) * x)) := by
  unfold base16
  rw [← Real.exp_mul]; congr 1; ring

theorem rpow16 (x : ℝ) : (1/16 : ℝ) ^ x = Real.exp (-(4 * Real.log 2 * x)) := by
  rw [Real.rpow_def_of_pos (by norm_num), log_sixteenth]; congr 1; ring

theorem hi16_le (i : Nat) : (1/16 : ℝ) ^ lo (1/16) i ≤ 1 :=
  Real.rpow_le_one (by norm_num) (by norm_num) (lo_nonneg (by norm_num) i)

/-- One step of the comparison with base `1/16`: the left end. -/
theorem lo_drift {s p m : ℝ} {i : Nat}
    (h : (1/16 : ℝ) ^ lo (1/16) i * Real.exp (-(p*s)) ≤ base16 s ^ lo (base16 s) i)
    (hm : 4 * Real.log 2 * (1/16 : ℝ) ^ lo (1/16) i * (1 + p) * s ≤ m * s) :
    lo (base16 s) (i+1) ≤ lo (1/16) (i+1) * Real.exp (m*s) := by
  have l0 : 0 < Real.log 2 := Real.log_pos one_lt_two
  show base16 s ^ (base16 s ^ lo (base16 s) i) ≤ (1/16 : ℝ) ^ ((1/16 : ℝ) ^ lo (1/16) i) * _
  rw [base16_rpow s (base16 s ^ lo (base16 s) i), rpow16 ((1/16 : ℝ) ^ lo (1/16) i), ← Real.exp_add]
  refine Real.exp_le_exp.2 ?_
  have v0 : 0 < (1/16 : ℝ) ^ lo (1/16) i := Real.rpow_pos_of_pos (by norm_num) _
  generalize (1/16 : ℝ) ^ lo (1/16) i = v at h hm v0 ⊢
  generalize base16 s ^ lo (base16 s) i = w at h ⊢
  have a : v * (1 - (1 + p) * s) ≤ Real.exp (-s) * w := by
    have h1 := mul_le_mul_of_nonneg_left h (Real.exp_pos (-s)).le
    have h2 : Real.exp (-s) * (v * Real.exp (-(p*s))) = v * Real.exp (-((1+p)*s)) := by
      rw [show -((1+p)*s) = -s + -(p*s) by ring, Real.exp_add]; ring
    rw [h2] at h1
    have h3 := mul_le_mul_of_nonneg_left (Real.add_one_le_exp (-((1+p)*s))) v0.le
    linarith
  have b := mul_le_mul_of_nonneg_left a (by positivity : 0 ≤ 4 * Real.log 2)
  linarith

/-- One step of the comparison with base `1/16`: the right end. -/
theorem hi_drift {s p m : ℝ} {i : Nat} (hs : 0 ≤ s) (hm : 1 ≤ m)
    (h : lo (base16 s) (i+1) ≤ lo (1/16) (i+1) * Real.exp (m*s))
    (hp : Real.log 2 * (Real.exp ((m-1)*s) - 1) ≤ p * s) :
    (1/16 : ℝ) ^ lo (1/16) (i+1) * Real.exp (-(p*s)) ≤ base16 s ^ lo (base16 s) (i+1) := by
  have l0 : 0 < Real.log 2 := Real.log_pos one_lt_two
  rw [base16_rpow, rpow16, ← Real.exp_add]
  refine Real.exp_le_exp.2 ?_
  have u0 := lo16_ge i
  have u1 := lo16_le (i+1)
  generalize lo (1/16) (i+1) = u at h u0 u1 ⊢
  generalize lo (base16 s) (i+1) = w at h ⊢
  have a : Real.exp (-s) * w ≤ u * Real.exp ((m-1)*s) := by
    have h1 := mul_le_mul_of_nonneg_left h (Real.exp_pos (-s)).le
    have h2 : Real.exp (-s) * (u * Real.exp (m*s)) = u * Real.exp ((m-1)*s) := by
      rw [show (m-1)*s = -s + m*s by ring, Real.exp_add]; ring
    rwa [h2] at h1
  have e1 : 0 ≤ Real.exp ((m-1)*s) - 1 := by
    have := Real.add_one_le_exp ((m-1)*s)
    have := mul_nonneg (by linarith : 0 ≤ m - 1) hs
    linarith
  have b := mul_le_mul_of_nonneg_left a (by positivity : 0 ≤ 4 * Real.log 2)
  have c : u * (Real.exp ((m-1)*s) - 1) ≤ 1/4 * (Real.exp ((m-1)*s) - 1) :=
    mul_le_mul_of_nonneg_right u1 e1
  have d := mul_le_mul_of_nonneg_left c (by positivity : 0 ≤ 4 * Real.log 2)
  linarith

theorem exp_sub_one_bound {z t : ℝ} (z0 : 0 ≤ z) (t0 : 0 ≤ t) (h : z * (1 + t) ≤ t) :
    Real.exp z - 1 ≤ z * (1 + t) := by
  have h1 := Real.add_one_le_exp (-z)
  have h2 : Real.exp (-z) * Real.exp z = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
  have h3 := Real.exp_pos z
  have z1 : z < 1 := by nlinarith
  have h4 : (1 - z) * Real.exp z ≤ 1 := by nlinarith
  have h5 : 1 ≤ (1 - z) * (1 + z * (1 + t)) := by nlinarith
  have h6 : (1 - z) * Real.exp z ≤ (1 - z) * (1 + z * (1 + t)) := h4.trans h5
  have := le_of_mul_le_mul_left h6 (by linarith)
  linarith

/-- The first steps, with constants that depend on the step. -/
theorem drift_finite (i : Nat) : ∃ p s0 : ℝ, 1 ≤ p ∧ 0 < s0 ∧ ∀ s, 0 ≤ s → s < s0 →
    (1/16 : ℝ) ^ lo (1/16) i * Real.exp (-(p*s)) ≤ base16 s ^ lo (base16 s) i := by
  have l2 := Real.log_two_lt_d9
  have l1 := Real.log_two_gt_d9
  induction i with
  | zero =>
    refine ⟨1, 1, le_rfl, one_pos, fun s hs _ => ?_⟩
    show (1/16 : ℝ) ^ (0 : ℝ) * _ ≤ base16 s ^ (0 : ℝ)
    rw [Real.rpow_zero, Real.rpow_zero, one_mul, Real.exp_le_one_iff]; linarith
  | succ i ih =>
    obtain ⟨p, s0, hp, hs0, h⟩ := ih
    refine ⟨5 * (1 + p), min s0 (1 / (6 * (1 + p))), by linarith, lt_min hs0 (by positivity),
      fun s hs hs' => ?_⟩
    have s1 : s < s0 := hs'.trans_le (min_le_left _ _)
    have s2 : s * (6 * (1 + p)) < 1 := (lt_div_iff₀ (by positivity)).1 (hs'.trans_le (min_le_right _ _))
    have hv := hi16_le i
    have v0 : 0 < (1/16 : ℝ) ^ lo (1/16) i := Real.rpow_pos_of_pos (by norm_num) _
    refine hi_drift (m := 3 * (1 + p)) hs (by linarith) (lo_drift (h s hs s1) ?_) ?_
    · refine mul_le_mul_of_nonneg_right ?_ hs
      refine mul_le_mul_of_nonneg_right ?_ (by linarith)
      nlinarith
    · have z0 : 0 ≤ (3 * (1 + p) - 1) * s := mul_nonneg (by linarith) hs
      have z1 := exp_sub_one_bound z0 zero_le_one (by nlinarith)
      have : Real.log 2 * (Real.exp ((3 * (1 + p) - 1) * s) - 1) ≤
          Real.log 2 * ((3 * (1 + p) - 1) * s * (1 + 1)) := mul_le_mul_of_nonneg_left z1 (by linarith)
      have q : 0 ≤ (1 + p) * s := mul_nonneg (by linarith) hs
      nlinarith

/-- From some step on the constants can be the same. -/
theorem drift_uniform : ∃ (i0 : ℕ) (p s0 : ℝ), 1 ≤ p ∧ 0 < s0 ∧ ∀ i, i0 ≤ i → ∀ s, 0 ≤ s → s < s0 →
    (1/16 : ℝ) ^ lo (1/16) i * Real.exp (-(p*s)) ≤ base16 s ^ lo (base16 s) i ∧
    lo (base16 s) (i+1) ≤ lo (1/16) (i+1) * Real.exp (1.41 * (1 + p) * s) := by
  have l2 := Real.log_two_lt_d9
  have l1 := Real.log_two_gt_d9
  obtain ⟨r0, r1⟩ := rho_bounds
  have t : Tendsto (fun i => rho ^ i) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by linarith) (by linarith)
  obtain ⟨i0, hi0⟩ := eventually_atTop.1 (t.eventually (gt_mem_nhds (by norm_num : (0 : ℝ) < 0.01)))
  obtain ⟨p1, s1, hp1, hs1, h1⟩ := drift_finite i0
  obtain ⟨p, hp⟩ : ∃ p, p = p1 + 50 := ⟨_, rfl⟩
  have p50 : 51 ≤ p := by linarith
  refine ⟨i0, p, min s1 (0.009 / (1.41 * (1 + p))), by linarith, lt_min hs1 (by positivity), ?_⟩
  -- the bound of the right end
  have V : ∀ i, i0 ≤ i → 4 * Real.log 2 * (1/16 : ℝ) ^ lo (1/16) i ≤ 1.01 * (2 * Real.log 2) := by
    intro i hi
    have a := hi0 i hi
    have b := dist16_upper i
    have c : (1/16 : ℝ) ^ lo (1/16) i = 1/2 + dist16 i := by unfold dist16; ring
    rw [c]; nlinarith
  have L : ∀ i, i0 ≤ i → ∀ s, 0 ≤ s →
      (1/16 : ℝ) ^ lo (1/16) i * Real.exp (-(p*s)) ≤ base16 s ^ lo (base16 s) i →
      lo (base16 s) (i+1) ≤ lo (1/16) (i+1) * Real.exp (1.01 * (2 * Real.log 2) * (1 + p) * s) := by
    intro i hi s hs h
    exact lo_drift h (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (V i hi) (by linarith)) hs)
  have H : ∀ i, i0 ≤ i → ∀ s, 0 ≤ s → s < min s1 (0.009 / (1.41 * (1 + p))) →
      (1/16 : ℝ) ^ lo (1/16) i * Real.exp (-(p*s)) ≤ base16 s ^ lo (base16 s) i := by
    intro i hi s hs hs'
    have q1 : s < s1 := hs'.trans_le (min_le_left _ _)
    have q2 : s * (1.41 * (1 + p)) < 0.009 :=
      (lt_div_iff₀ (by positivity)).1 (hs'.trans_le (min_le_right _ _))
    induction i, hi using Nat.le_induction with
    | base =>
      refine le_trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_)
        (Real.rpow_pos_of_pos (by norm_num) _).le) (h1 s hs q1)
      rw [hp]; nlinarith
    | succ i hi ih =>
      have m1 : 1 ≤ 1.01 * (2 * Real.log 2) * (1 + p) := by nlinarith
      refine hi_drift hs m1 (L i hi s hs ih) ?_
      have q3 : 0 ≤ (1 + p) * s := mul_nonneg (by linarith) hs
      have z0 : 0 ≤ (1.01 * (2 * Real.log 2) * (1 + p) - 1) * s := mul_nonneg (by linarith) hs
      have z2 : (1.01 * (2 * Real.log 2) * (1 + p) - 1) * s ≤ 0.009 := by
        have := mul_le_mul_of_nonneg_right l2.le q3
        nlinarith
      have z1 := exp_sub_one_bound (t := 0.01) z0 (by norm_num) (by nlinarith)
      have z3 := mul_le_mul_of_nonneg_left z1 (by linarith : 0 ≤ Real.log 2)
      refine z3.trans ?_
      have e : Real.log 2 * ((1.01 * (2 * Real.log 2) * (1 + p) - 1) * s * (1 + 0.01)) =
          (rho * 1.0201 * (1 + p) - 1.01 * Real.log 2) * s := by unfold rho; ring
      rw [e]
      refine mul_le_mul_of_nonneg_right ?_ hs
      have r2 : rho * 1.0201 ≤ 0.9803 := by unfold rho; nlinarith
      nlinarith
  intro i hi s hs hs'
  have h := H i hi s hs hs'
  refine ⟨h, (L i hi s hs h).trans ?_⟩
  refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) (lo_nonneg (by norm_num) _)
  have q3 : 0 ≤ (1 + p) * s := mul_nonneg (by linarith) hs
  have := mul_le_mul_of_nonneg_right l2.le q3
  nlinarith

/-- If base `c > 1/16`, near `1/16`, has no admissible pair at level `-(2i+3)`, then `ρ^i` is at
most a constant times `c - 1/16`. -/
theorem growth_lower : ∃ C η : ℝ, 0 < C ∧ 0 < η ∧ ∀ c : ℝ, 1/16 < c → c < 1/16 + η → ∀ i,
    ¬ 2 * (ends c (2*i+1)).1 < (ends c (2*i+1)).2 → rho ^ i ≤ C * (c - 1/16) := by
  obtain ⟨i0, p, s0, hp, hs0, H⟩ := drift_uniform
  obtain ⟨C0, hC0, D⟩ := dist16_lower
  have l2 := Real.log_two_lt_d9
  have l1 := Real.log_two_gt_d9
  obtain ⟨M, hM⟩ : ∃ M, M = p + 1.41 * (1 + p) := ⟨_, rfl⟩
  have M0 : 0 < M := by rw [hM]; linarith
  have r0 : 0 < rho := by linarith [rho_bounds.1]
  obtain ⟨C, hC⟩ : ∃ C, C = C0 * (M * 16) := ⟨_, rfl⟩
  have C1 : 0 < C := by rw [hC]; positivity
  obtain ⟨η, hη⟩ : ∃ η, η = min (1/8) (min (s0/16) (min (1/(16 * (2 * (1.41 * (1 + p))))) (rho ^ i0 / C))) := ⟨_, rfl⟩
  have e1 : η ≤ 1/8 := by rw [hη]; exact min_le_left _ _
  have e2 : η ≤ s0/16 := by rw [hη]; exact (min_le_right _ _).trans (min_le_left _ _)
  have e3 : η ≤ 1/(16 * (2 * (1.41 * (1 + p)))) := by
    rw [hη]; exact (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
  have e4 : η ≤ rho ^ i0 / C := by
    rw [hη]; exact (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
  refine ⟨C, η, C1, ?_, ?_⟩
  · rw [hη]
    exact lt_min (by norm_num) (lt_min (by linarith) (lt_min (by positivity) (by positivity)))
  intro c c1 c2
  have hc : 0 < c := by linarith
  have hc1 : c < 1 := by linarith
  -- the parameter of the base
  have mu1 : 1 ≤ -Real.log c := by
    have := Real.log_le_log hc (by linarith : c ≤ 1/4)
    rw [show (1/4 : ℝ) = (2 ^ (2 : ℕ))⁻¹ by norm_num, Real.log_inv, Real.log_pow] at this
    push_cast at this; linarith
  have mu2 : -Real.log c ≤ 4 * Real.log 2 := by
    have := Real.log_le_log (by norm_num) c1.le
    rw [log_sixteenth] at this; linarith
  obtain ⟨s, hs⟩ : ∃ s, s = Real.log (4 * Real.log 2 / (-Real.log c)) := ⟨_, rfl⟩
  have q0 : 0 < 4 * Real.log 2 / (-Real.log c) := by positivity
  have es : base16 s = c := by
    unfold base16
    rw [Real.exp_neg s, hs, Real.exp_log q0, inv_div, mul_div_cancel₀ _ (by positivity), neg_neg,
      Real.exp_log hc]
  have s1 : 0 ≤ s := by
    rw [hs]; exact Real.log_nonneg ((one_le_div (by linarith)).2 mu2)
  have s2 : s ≤ 16 * (c - 1/16) := by
    have a := Real.log_le_sub_one_of_pos q0
    rw [← hs] at a
    have b : 4 * Real.log 2 / (-Real.log c) - 1 = Real.log (16 * c) / (-Real.log c) := by
      have : Real.log (16 * c) = 4 * Real.log 2 + Real.log c := by
        rw [Real.log_mul (by norm_num) hc.ne', show (16 : ℝ) = 2 ^ (4 : ℕ) by norm_num, Real.log_pow]
        norm_num
      rw [this, div_sub_one (by linarith)]; congr 1; ring
    rw [b] at a
    have d : 0 ≤ Real.log (16 * c) := Real.log_nonneg (by linarith)
    have e := Real.log_le_sub_one_of_pos (by linarith : 0 < 16 * c)
    have f := div_le_self d mu1
    linarith
  have main : ∀ i, i0 ≤ i → ¬ 2 * (ends c (2*i+1)).1 < (ends c (2*i+1)).2 →
      rho ^ i ≤ C * (c - 1/16) := by
    intro i hi w
    rw [ends_odd] at w
    have w' : c ^ lo c i ≤ 2 * lo c (i+1) := not_lt.1 w
    obtain ⟨h1, h2⟩ := H i hi s s1 (by linarith)
    rw [es] at h1 h2
    have z : 1.41 * (1 + p) * s * (1 + 1) ≤ 1 := by
      have h := (le_div_iff₀ (by positivity)).1 (c2.le.trans (by linarith : 1/16 + η ≤ 1/16 + 1/(16 * (2 * (1.41 * (1 + p)))))
        |> fun h => (by linarith : c - 1/16 ≤ 1/(16 * (2 * (1.41 * (1 + p))))))
      have h' : 2 * (1.41 * (1 + p)) * s ≤ 2 * (1.41 * (1 + p)) * (16 * (c - 1/16)) :=
        mul_le_mul_of_nonneg_left s2 (by positivity)
      linarith
    have a1 := exp_sub_one_bound (t := 1) (by positivity : 0 ≤ 1.41 * (1 + p) * s) zero_le_one z
    have a2 := Real.add_one_le_exp (-(p*s))
    have u0 := lo_nonneg (by norm_num : (0 : ℝ) < 1/16) (i+1)
    have u1 := lo16_le (i+1)
    have v1 := hi16_le i
    have v0 : 0 < (1/16 : ℝ) ^ lo (1/16) i := Real.rpow_pos_of_pos (by norm_num) _
    have d1 : (1/16 : ℝ) ^ lo (1/16) i = 1/2 + dist16 i := by unfold dist16; ring
    have b1 : (1/16 : ℝ) ^ lo (1/16) i - p * s ≤ (1/16 : ℝ) ^ lo (1/16) i * Real.exp (-(p*s)) := by
      have := mul_nonneg (by linarith : 0 ≤ p) s1
      nlinarith
    have b2 : lo (1/16) (i+1) * Real.exp (1.41 * (1 + p) * s) ≤
        lo (1/16) (i+1) + 1/4 * (2 * (1.41 * (1 + p) * s)) := by
      have x0 : 0 ≤ 1.41 * (1 + p) * s := by positivity
      nlinarith
    have b3 : dist16 i ≤ M * s := by rw [hM]; linarith
    have b4 : M * s ≤ M * (16 * (c - 1/16)) := mul_le_mul_of_nonneg_left s2 M0.le
    have b5 := mul_le_mul_of_nonneg_left (b3.trans b4) hC0.le
    have b6 := D i
    rw [hC]; linarith
  intro i w
  rcases le_or_gt i0 i with hi | hi
  · exact main i hi w
  · exfalso
    have w0 : ¬ 2 * (ends c (2*i0+1)).1 < (ends c (2*i0+1)).2 := fun h =>
      w (lt_of_le_of_lt (by have : (ends c (2*i+1)).1 ≤ (ends c (2*i0+1)).1 := ends_mono hc hc1 (by omega)
                            linarith) (h.trans_le (ends_anti hc hc1 (by omega))))
    have a := main i0 le_rfl w0
    have b := (lt_div_iff₀ C1).1 (lt_of_lt_of_le (by linarith : c - 1/16 < η) e4)
    linarith

/-- `K(b)`: the first `k ≥ 2` such that level `-k` has no admissible real pair. -/
noncomputable def firstFail (b : ℝ) (hb : 0 < b) (h1 : b ≠ 1) : ℕ :=
  sInf {k : ℕ | 2 ≤ k ∧ ¬ ∃ x y z, RealM hb h1 (-(k : Int)) x y z}

/-- For `1/16 < b < 1` the levels with admissible real pairs are exactly `-1, …, -(K(b)-1)`. -/
theorem last_level {b : ℝ} (hb : 0 < b) (hb1 : b < 1) (h16 : 1/16 < b) :
    3 ≤ firstFail b hb hb1.ne ∧ ∀ k : ℕ, 1 ≤ k →
      ((∃ x y z, RealM hb hb1.ne (-(k : Int)) x y z) ↔ k < firstFail b hb hb1.ne) := by
  obtain ⟨N, hN⟩ := exists_not_wide h16 hb1
  have ne : {k : ℕ | 2 ≤ k ∧ ¬ ∃ x y z, RealM hb hb1.ne (-(k : Int)) x y z}.Nonempty :=
    ⟨N+2, by omega, fun h => by
      have := (admissible_iff hb hb1 N).1 h
      linarith [hN N le_rfl]⟩
  obtain ⟨m2, m3⟩ := Nat.sInf_mem ne
  change 2 ≤ firstFail b hb hb1.ne at m2
  change ¬ ∃ x y z, RealM hb hb1.ne (-(firstFail b hb hb1.ne : Int)) x y z at m3
  have low : ∀ k : ℕ, 2 ≤ k → k < firstFail b hb hb1.ne →
      ∃ x y z, RealM hb hb1.ne (-(k : Int)) x y z := by
    intro k hk hk'
    by_contra h
    exact absurd (Nat.sInf_le (⟨hk, h⟩ : k ∈ {k : ℕ | 2 ≤ k ∧ ¬ ∃ x y z,
      RealM hb hb1.ne (-(k : Int)) x y z})) (not_le.2 hk')
  have m4 : 3 ≤ firstFail b hb hb1.ne := by
    by_contra h
    have e : firstFail b hb hb1.ne = 0 + 2 := by omega
    rw [e] at m3
    refine m3 ((admissible_iff hb hb1 0).2 ?_)
    show 2 * (0 : ℝ) < 1
    norm_num
  refine ⟨m4, fun k hk => ⟨fun h => ?_, fun h => ?_⟩⟩
  · by_contra hc
    push Not at hc
    refine m3 ?_
    obtain ⟨j, hj⟩ : ∃ j, firstFail b hb hb1.ne = j + 2 := ⟨firstFail b hb hb1.ne - 2, by omega⟩
    obtain ⟨i, rfl⟩ : ∃ i, k = i + 2 := ⟨k - 2, by omega⟩
    rw [hj] at hc ⊢
    have w := (admissible_iff hb hb1 i).1 h
    refine (admissible_iff hb hb1 j).2 ?_
    have a : (ends b j).1 ≤ (ends b i).1 := ends_mono hb hb1 (show j ≤ i by omega)
    have c : (ends b i).2 ≤ (ends b j).2 := ends_anti hb hb1 (show j ≤ i by omega)
    linarith
  · rcases Nat.lt_or_ge k 2 with h2 | h2
    · obtain rfl : k = 1 := by omega
      refine ⟨0, 0, (real_neg_exists hb hb1.ne 1 0 0).2 ⟨Real.logb b 2, ?_⟩⟩
      show b ^ Real.logb b 2 = b ^ (0 : ℝ) + b ^ (0 : ℝ)
      rw [Real.rpow_logb hb hb1.ne two_pos, Real.rpow_zero]; norm_num
    · exact low k h2 h

/-- As `b` decreases to `1/16`, `K(b) = (2 / (-ln ρ)) ln (1/(b - 1/16)) + O(1)`, with
`ρ = 2 (ln 2)^2`. -/
theorem last_level_growth : ∃ M η : ℝ, 0 < η ∧ ∀ (b : ℝ) (hb : 0 < b) (h1 : b ≠ 1),
    1/16 < b → b < 1/16 + η →
    |(firstFail b hb h1 : ℝ) - 2 / (-Real.log rho) * Real.log (1 / (b - 1/16))| ≤ M := by
  obtain ⟨C, η, C0, η0, L⟩ := growth_lower
  obtain ⟨r0, r1⟩ := rho_bounds
  have rp : 0 < rho := by linarith
  have q0 : 0 < -Real.log rho := by linarith [Real.log_neg rp (by linarith)]
  obtain ⟨q, hq⟩ : ∃ q, q = -Real.log rho := ⟨_, rfl⟩
  rw [← hq] at q0
  refine ⟨6 + 2 * (|Real.log C| + Real.log 36) / q, min η (1/2), lt_min η0 (by norm_num),
    fun b hb h1 h16 h2 => ?_⟩
  have b1 : b < 1/16 + η := h2.trans_le (by linarith [min_le_left η (1/2 : ℝ)])
  have b2 : b < 1/16 + 1/2 := h2.trans_le (by linarith [min_le_right η (1/2 : ℝ)])
  have hb1 : b < 1 := by linarith
  have d0 : 0 < b - 1/16 := by linarith
  obtain ⟨T, hT⟩ : ∃ T, T = Real.log (1 / (b - 1/16)) := ⟨_, rfl⟩
  have hT' : Real.log (b - 1/16) = -T := by rw [hT, one_div (b - 1/16), Real.log_inv, neg_neg]
  have T0 : 0 ≤ T := by
    have := Real.log_nonpos d0.le (by linarith : b - 1/16 ≤ 1)
    linarith
  obtain ⟨k3, kk⟩ := last_level hb hb1 h16
  change 3 ≤ firstFail b hb h1 at k3
  change ∀ k : ℕ, 1 ≤ k → ((∃ x y z, RealM hb h1 (-(k : Int)) x y z) ↔ k < firstFail b hb h1) at kk
  rw [← hT, ← hq]
  generalize firstFail b hb h1 = K at k3 kk ⊢
  have l36 : 0 ≤ Real.log 36 := Real.log_nonneg (by norm_num)
  have pw : ∀ i : ℕ, Real.log (rho ^ i) = -(i * q) := by
    intro i; rw [Real.log_pow, hq]; ring
  -- no pair at level `-K`: a lower bound for `K`
  have A : T - |Real.log C| ≤ (K/2 : ℕ) * q := by
    have w : ¬ 2 * (ends b (2*(K/2)+1)).1 < (ends b (2*(K/2)+1)).2 := fun h => by
      have := (kk (2*(K/2)+1+2) (by omega)).1 ((admissible_iff hb hb1 _).2 h)
      omega
    have h := Real.log_le_log (by positivity) (L b h16 b1 (K/2) w)
    rw [pw, Real.log_mul C0.ne' d0.ne', hT'] at h
    linarith [le_abs_self (Real.log C)]
  -- a pair at level `-(K-1)`: an upper bound for `K`
  have B : ((K : ℝ) - 6) / 2 * q ≤ T + Real.log 36 := by
    rcases Nat.lt_or_ge K 5 with h5 | h5
    · have : (K : ℝ) < 5 := by exact_mod_cast h5
      nlinarith
    · obtain ⟨i, hi, hi'⟩ : ∃ i, 2*(i+1)+2 < K ∧ K ≤ 2*(i+1)+4 := ⟨(K-3)/2 - 1, by omega, by omega⟩
      have w := (admissible_iff hb hb1 (2*(i+1))).1 ((kk (2*(i+1)+2) (by omega)).2 hi)
      have h := Real.log_le_log d0 (growth_upper h16 hb1 i w.le)
      rw [Real.log_mul (by norm_num) (by positivity), pw, hT'] at h
      have c : (K : ℝ) ≤ 2*(i+1)+4 := by exact_mod_cast hi'
      nlinarith
  have A' : ((K/2 : ℕ) : ℝ) ≤ K / 2 := Nat.cast_div_le
  have A2 : T - |Real.log C| ≤ K / 2 * q := A.trans (mul_le_mul_of_nonneg_right A' q0.le)
  have a0 := abs_nonneg (Real.log C)
  have x1 : (K : ℝ) * q - 2 * T ≤ 6 * q + 2 * (|Real.log C| + Real.log 36) := by linarith
  have x2 : -(6 * q + 2 * (|Real.log C| + Real.log 36)) ≤ (K : ℝ) * q - 2 * T := by linarith
  have e1 : (K : ℝ) - 2 / q * T = ((K : ℝ) * q - 2 * T) / q := by field_simp
  have e2 : 6 + 2 * (|Real.log C| + Real.log 36) / q =
      (6 * q + 2 * (|Real.log C| + Real.log 36)) / q := by field_simp
  rw [e1, e2, abs_le, ← neg_div]
  exact ⟨div_le_div_of_nonneg_right x2 q0.le, div_le_div_of_nonneg_right x1 q0.le⟩

end Growth

/-! ### Complex bases and levels that are not integers (Section 11) -/

section ComplexBase

/-- The values at the levels `n ≥ 0`, with any choice of the logarithms: `b^z = e^(l z)`,
with `l ≠ 0` complex. Level 0 is the addition, and level `n+1` is `b^(log x M(b,n) log y)`. -/
def cUp (l : ℂ) : Nat → ℂ → ℂ → ℂ → Prop
  | 0, x, y, z => x + y = z
  | n+1, x, y, z => ∃ u v w, Complex.exp (l * u) = x ∧ Complex.exp (l * v) = y ∧ cUp l n u v w ∧
      Complex.exp (l * w) = z

/-- The values at the levels `-k`: at level `-(k+1)`, `z` is a logarithm of a value of level
`-k` at `b^x` and `b^y`. -/
def cDown (l : ℂ) : Nat → ℂ → ℂ → ℂ → Prop
  | 0, x, y, z => x + y = z
  | k+1, x, y, z => cDown l k (Complex.exp (l * x)) (Complex.exp (l * y)) (Complex.exp (l * z))

/-- `z` is a value of `x M(b,n) y`, with suitable choices of the logarithms. -/
def cVal (l : ℂ) : Int → ℂ → ℂ → ℂ → Prop
  | Int.ofNat n => cUp l n
  | Int.negSucc k => cDown l (k+1)

/-- Level 1 is the multiplication of nonzero complex numbers, for every base. -/
theorem cVal_one {l : ℂ} (hl : l ≠ 0) (x y z : ℂ) :
    cVal l 1 x y z ↔ x ≠ 0 ∧ y ≠ 0 ∧ x * y = z := by
  show cUp l 1 x y z ↔ _
  constructor
  · rintro ⟨u, v, w, rfl, rfl, h, rfl⟩
    have h' : u + v = w := h
    exact ⟨Complex.exp_ne_zero _, Complex.exp_ne_zero _, by rw [← h', mul_add, Complex.exp_add]⟩
  · rintro ⟨hx, hy, rfl⟩
    refine ⟨Complex.log x / l, Complex.log y / l, _, ?_, ?_, rfl, ?_⟩
    · rw [mul_div_cancel₀ _ hl, Complex.exp_log hx]
    · rw [mul_div_cancel₀ _ hl, Complex.exp_log hy]
    · rw [mul_add, mul_div_cancel₀ _ hl, mul_div_cancel₀ _ hl, Complex.exp_add, Complex.exp_log hx,
        Complex.exp_log hy]

/-- With suitable choices of the logarithms, 4 is a value of `2 M(b,n) 2` at every integer
level if and only if `b² = 2`. Level `-1` is enough. -/
theorem complex_two_two (l : ℂ) :
    (∀ n : Int, cVal l n 2 2 4) ↔ Complex.exp l ^ 2 = 2 := by
  have p2 : Complex.exp (l * 2) = Complex.exp l ^ 2 := by
    rw [show l * 2 = (2 : ℕ) * l by push_cast; ring, Complex.exp_nat_mul]
  have p4 : Complex.exp (l * 4) = Complex.exp l ^ 4 := by
    rw [show l * 4 = (4 : ℕ) * l by push_cast; ring, Complex.exp_nat_mul]
  constructor
  · intro h
    have h1 : Complex.exp (l * 2) + Complex.exp (l * 2) = Complex.exp (l * 4) := h (Int.negSucc 0)
    rw [p2, p4] at h1
    have h0 : Complex.exp l ^ 2 ≠ 0 := pow_ne_zero 2 (Complex.exp_ne_zero l)
    refine mul_left_cancel₀ h0 ?_
    linear_combination -h1
  · intro h
    have e2 : Complex.exp (l * 2) = 2 := by rw [p2, h]
    have e4 : Complex.exp (l * 4) = 4 := by
      rw [p4, show Complex.exp l ^ 4 = (Complex.exp l ^ 2) ^ 2 by ring, h]; norm_num
    have up : ∀ n, cUp l n 2 2 4 := by
      intro n
      induction n with
      | zero => show (2 : ℂ) + 2 = 4; norm_num
      | succ n ih => exact ⟨2, 2, 4, e2, e2, ih, e4⟩
    have down : ∀ k, cDown l k 2 2 4 := by
      intro k
      induction k with
      | zero => show (2 : ℂ) + 2 = 4; norm_num
      | succ k ih => show cDown l k _ _ _; rw [e2, e4]; exact ih
    intro n
    cases n with
    | ofNat n => exact up n
    | negSucc k => exact down (k+1)

/-- The logarithms `l` of the bases with `b² = 2`: `l = (ln 2)/2 + π i m`. The base is `√2`
for even `m` and `-√2` for odd `m`. -/
theorem complex_two_bases (l : ℂ) : (Complex.exp l ^ 2 = 2 ↔
      ∃ m : ℤ, l = ((Real.log 2 / 2 : ℝ) : ℂ) + m * (Real.pi * Complex.I)) ∧
    ∀ m : ℤ, Complex.exp (((Real.log 2 / 2 : ℝ) : ℂ) + m * (Real.pi * Complex.I)) =
      (-1) ^ m * ((Real.sqrt 2 : ℝ) : ℂ) := by
  constructor
  · have p2 : Complex.exp l ^ 2 = Complex.exp (2 * l) := by
      rw [show 2 * l = (2 : ℕ) * l by push_cast; ring, Complex.exp_nat_mul]
    have e : (2 : ℂ) = Complex.exp ((Real.log 2 : ℝ) : ℂ) := by
      rw [← Complex.ofReal_exp, Real.exp_log two_pos]; norm_num
    have e' : Complex.exp l ^ 2 = 2 ↔ Complex.exp (2 * l) = Complex.exp ((Real.log 2 : ℝ) : ℂ) := by
      rw [p2, ← e]
    rw [e', Complex.exp_eq_exp_iff_exists_int]
    refine exists_congr fun m => ?_
    constructor
    · intro h; push_cast; linear_combination h / 2
    · intro h; rw [h]; push_cast; ring
  · intro m
    rw [Complex.exp_add, ← Complex.ofReal_exp, Complex.exp_int_mul, Complex.exp_pi_mul_I, mul_comm]
    congr 2
    rw [Real.exp_half, Real.exp_log two_pos]

/-- For `0 < b < 1` no continuous function `f` on the real line has `f (f x) = b^x`. -/
theorem no_half_iterate {b : ℝ} (hb : 0 < b) (hb1 : b < 1) :
    ¬ ∃ f : ℝ → ℝ, Continuous f ∧ ∀ x, f (f x) = b ^ x := by
  rintro ⟨f, hf, h⟩
  have inj : Function.Injective f := fun x y e =>
    base_rpow_inj hb hb1.ne (by rw [← h, ← h, e])
  have lt : b ^ (1 : ℝ) < b ^ (0 : ℝ) := Real.rpow_lt_rpow_of_exponent_gt hb hb1 one_pos
  rw [← h, ← h] at lt
  rcases hf.strictMono_of_inj inj with m | m
  · exact absurd lt (not_lt.2 (m (m one_pos)).le)
  · exact absurd lt (not_lt.2 (m (m one_pos)).le)

end ComplexBase

/-! ### The other results of Section 7 -/

section MartaLevel
open Filter Topology

variable {b : ℝ}

/-- The laws of level `-1`: continuous, strictly increasing in each operand, the diagonal, no
neutral element, the translation and the reflection. -/
theorem marta_laws (hb : 0 < b) (h1 : b ≠ 1) :
    (Continuous fun p : ℝ × ℝ => Real.logb b (b ^ p.1 + b ^ p.2)) ∧
    (∀ y : ℝ, StrictMono fun x : ℝ => Real.logb b (b ^ x + b ^ y)) ∧
    (∀ x z, RealM hb h1 (-1) x x z ↔ z = x + Real.logb b 2) ∧
    (¬ ∃ w, ∀ x, RealM hb h1 (-1) x w x) ∧
    (¬ ∃ w, ∀ x, RealM hb h1 (-1) x w w) ∧
    (∀ a x y z, RealM hb h1 (-1) x y z → RealM hb h1 (-1) (a + x) (a + y) (a + z)) := by
  have pp : ∀ x y : ℝ, 0 < b ^ x + b ^ y := fun x y =>
    add_pos (Real.rpow_pos_of_pos hb x) (Real.rpow_pos_of_pos hb y)
  have l2 : Real.logb b 2 ≠ 0 := by
    have : Real.log b ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hb h1
    exact div_ne_zero (Real.log_pos one_lt_two).ne' this
  have diag : ∀ x z, RealM hb h1 (-1) x x z ↔ z = x + Real.logb b 2 := by
    intro x z
    rw [real_level_neg_one, ← mul_two, Real.logb_mul (Real.rpow_pos_of_pos hb x).ne' two_ne_zero,
      Real.logb_rpow hb h1]
    exact eq_comm
  refine ⟨?_, ?_, diag, ?_, ?_, ?_⟩
  · unfold Real.logb
    refine Continuous.div_const (Continuous.log ?_ fun p => (pp _ _).ne') _
    exact ((Real.continuous_const_rpow hb.ne').comp continuous_fst).add
      ((Real.continuous_const_rpow hb.ne').comp continuous_snd)
  · intro y x x' h
    show Real.logb b (b ^ x + b ^ y) < Real.logb b (b ^ x' + b ^ y)
    rcases lt_or_gt_of_ne h1 with hb1 | hb1
    · have := Real.rpow_lt_rpow_of_exponent_gt hb hb1 h
      exact (Real.logb_lt_logb_iff_of_base_lt_one hb hb1 (pp _ _) (pp _ _)).2 (by linarith)
    · have := Real.rpow_lt_rpow_of_exponent_lt hb1 h
      exact (Real.logb_lt_logb_iff hb1 (pp _ _) (pp _ _)).2 (by linarith)
  · rintro ⟨w, h⟩
    have := (diag w w).1 (h w)
    exact l2 (by linarith)
  · rintro ⟨w, h⟩
    have := (diag w w).1 (h w)
    exact l2 (by linarith)
  · intro a x y z h
    rw [real_level_neg_one] at h ⊢
    rw [Real.rpow_add hb, Real.rpow_add hb, ← mul_add,
      Real.logb_mul (Real.rpow_pos_of_pos hb a).ne' (pp _ _).ne', Real.logb_rpow hb h1, h]

/-- `x M(1/b,-1) y = -((-x) M(b,-1) (-y))`. -/
theorem marta_reflection (b x y : ℝ) (hb : 0 < b) :
    Real.logb b⁻¹ (b⁻¹ ^ x + b⁻¹ ^ y) = -Real.logb b (b ^ (-x) + b ^ (-y)) := by
  rw [Real.logb_inv_base, Real.inv_rpow hb.le, Real.inv_rpow hb.le, Real.rpow_neg hb.le,
    Real.rpow_neg hb.le]

/-- The increment `g (d) = log_b (1 + b^(-d))`. -/
noncomputable def inc (b d : ℝ) : ℝ := Real.logb b (1 + b ^ (-d))

theorem level_neg_one_shift (hb : 0 < b) (h1 : b ≠ 1) (x y : ℝ) :
    Real.logb b (b ^ x + b ^ y) = x + Real.logb b (1 + b ^ (y - x)) := by
  have p := Real.rpow_pos_of_pos hb (y - x)
  have e : b ^ x + b ^ y = b ^ x * (1 + b ^ (y - x)) := by
    rw [mul_add, mul_one, ← Real.rpow_add hb, add_sub_cancel]
  rw [e, Real.logb_mul (Real.rpow_pos_of_pos hb x).ne' (by positivity : (1 : ℝ) + b ^ (y - x) ≠ 0),
    Real.logb_rpow hb h1]

/-- For `b > 1`, `x M(b,-1) y = max(x,y) + g(|x - y|)`. -/
theorem increment (hb : 0 < b) (hb1 : 1 < b) (x y z : ℝ) :
    RealM hb hb1.ne' (-1) x y z ↔ z = max x y + inc b |x - y| := by
  rw [real_level_neg_one]
  have : Real.logb b (b ^ x + b ^ y) = max x y + inc b |x - y| := by
    unfold inc
    rcases le_total y x with h | h
    · rw [level_neg_one_shift hb hb1.ne', max_eq_left h, abs_of_nonneg (by linarith), neg_sub]
    · rw [add_comm, level_neg_one_shift hb hb1.ne', max_eq_right h, abs_of_nonpos (by linarith),
        neg_neg]
  rw [this]; exact eq_comm

/-- For `0 < b < 1`, `x M(b,-1) y = min(x,y) - log_(1/b) (1 + b^|x - y|)`. -/
theorem increment_lt_one (hb : 0 < b) (hb1 : b < 1) (x y z : ℝ) :
    RealM hb hb1.ne (-1) x y z ↔ z = min x y - Real.logb b⁻¹ (1 + b ^ |x - y|) := by
  rw [real_level_neg_one, Real.logb_inv_base, sub_neg_eq_add]
  have : Real.logb b (b ^ x + b ^ y) = min x y + Real.logb b (1 + b ^ |x - y|) := by
    rcases le_total y x with h | h
    · rw [add_comm, level_neg_one_shift hb hb1.ne, min_eq_right h, abs_of_nonneg (by linarith)]
    · rw [level_neg_one_shift hb hb1.ne, min_eq_left h, abs_of_nonpos (by linarith), neg_sub]
  rw [this]; exact eq_comm

/-- `g` decreases strictly, `g(0) = log_b 2` and `0 < g(d) < b^(-d) / ln b`. -/
theorem inc_bounds (hb1 : 1 < b) : StrictAnti (inc b) ∧ inc b 0 = Real.logb b 2 ∧
    ∀ d, 0 < inc b d ∧ inc b d < b ^ (-d) / Real.log b := by
  have hb : 0 < b := by linarith
  have pp : ∀ d : ℝ, 0 < b ^ (-d) := fun d => Real.rpow_pos_of_pos hb _
  refine ⟨fun d e h => ?_, ?_, fun d => ⟨?_, ?_⟩⟩
  · have := Real.rpow_lt_rpow_of_exponent_lt hb1 (neg_lt_neg h)
    exact (Real.logb_lt_logb_iff hb1 (by linarith [pp e]) (by linarith [pp d])).2 (by linarith)
  · show Real.logb b (1 + b ^ (-(0 : ℝ))) = _
    rw [neg_zero, Real.rpow_zero]; norm_num
  · exact Real.logb_pos hb1 (by linarith [pp d])
  · refine div_lt_div_of_pos_right ?_ (Real.log_pos hb1)
    have := Real.log_lt_sub_one_of_pos (by linarith [pp d] : 0 < 1 + b ^ (-d)) (by linarith [pp d])
    linarith

/-- The limits of level `-1` in the base. -/
theorem base_limits (x y : ℝ) :
    Tendsto (fun b : ℝ => Real.logb b (b ^ x + b ^ y)) atTop (𝓝 (max x y)) ∧
    Tendsto (fun b : ℝ => Real.logb b (b ^ x + b ^ y)) (𝓝[>] 0) (𝓝 (min x y)) ∧
    Tendsto (fun b : ℝ => Real.logb b (b ^ x + b ^ y)) (𝓝[>] 1) atTop ∧
    Tendsto (fun b : ℝ => Real.logb b (b ^ x + b ^ y)) (𝓝[<] 1) atBot := by
  have top : ∀ x y : ℝ, Tendsto (fun b : ℝ => Real.logb b (b ^ x + b ^ y)) atTop (𝓝 (max x y)) := by
    intro x y
    have t : Tendsto (fun b : ℝ => max x y + Real.log 2 / Real.log b) atTop (𝓝 (max x y + 0)) :=
      tendsto_const_nhds.add (tendsto_const_nhds.div_atTop Real.tendsto_log_atTop)
    rw [add_zero] at t
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds t ?_ ?_
    all_goals
      filter_upwards [eventually_gt_atTop (1 : ℝ)] with b hb1
      have hb : 0 < b := by linarith
      have e := (increment hb hb1 x y _).1 ((real_level_neg_one hb hb1.ne' x y _).2 rfl)
      obtain ⟨m, z, bd⟩ := inc_bounds hb1
      rw [e]
    · linarith [(bd |x - y|).1]
    · have := m.antitone (abs_nonneg (x - y))
      rw [z] at this
      have e2 : Real.logb b 2 = Real.log 2 / Real.log b := rfl
      linarith
  have num : Tendsto (fun b : ℝ => Real.log (b ^ x + b ^ y)) (𝓝 1) (𝓝 (Real.log 2)) := by
    have c : ContinuousAt (fun b : ℝ => Real.log (b ^ x + b ^ y)) 1 :=
      ((Real.continuousAt_rpow_const 1 x (Or.inl one_ne_zero)).add
        (Real.continuousAt_rpow_const 1 y (Or.inl one_ne_zero))).log
        (by show (1 : ℝ) ^ x + 1 ^ y ≠ 0; rw [Real.one_rpow, Real.one_rpow]; norm_num)
    have := c.tendsto
    rw [Real.one_rpow, Real.one_rpow, one_add_one_eq_two] at this
    exact this
  have den : Tendsto Real.log (𝓝 1) (𝓝 0) := by
    have := (Real.continuousAt_log one_ne_zero).tendsto
    rwa [Real.log_one] at this
  refine ⟨top x y, ?_, ?_, ?_⟩
  · have t := ((top (-x) (-y)).comp tendsto_inv_nhdsGT_zero).neg
    rw [max_neg_neg, neg_neg] at t
    refine t.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with b hb
    have hb' : 0 < b := hb
    have := marta_reflection b⁻¹ x y (inv_pos.2 hb')
    rw [inv_inv] at this
    exact this.symm
  · have d : Tendsto Real.log (𝓝[>] 1) (𝓝[>] 0) :=
      tendsto_nhdsWithin_iff.2 ⟨den.mono_left nhdsWithin_le_nhds, by
        filter_upwards [self_mem_nhdsWithin] with b hb using Real.log_pos hb⟩
    exact (num.mono_left nhdsWithin_le_nhds).pos_mul_atTop (Real.log_pos one_lt_two)
      (tendsto_inv_nhdsGT_zero.comp d)
  · have d : Tendsto Real.log (𝓝[<] 1) (𝓝[<] 0) :=
      tendsto_nhdsWithin_iff.2 ⟨den.mono_left nhdsWithin_le_nhds, by
        filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (lt_mem_nhds one_pos)] with b hb h0
          using Real.log_neg h0 hb⟩
    exact (num.mono_left nhdsWithin_le_nhds).pos_mul_atBot (Real.log_pos one_lt_two)
      (tendsto_inv_nhdsLT_zero.comp d)

/-- The integer part at level `-1`, for two integers of any sign. -/
theorem integer_part_two (hb : 0 < b) (hb1 : 1 < b) :
    ((∀ x y : ℤ, ⌊Real.logb b (b ^ (x : ℝ) + b ^ (y : ℝ))⌋ = max x y) ↔ 2 < b) ∧
    ((∀ x y : ℤ, x ≠ y → ⌊Real.logb b (b ^ (x : ℝ) + b ^ (y : ℝ))⌋ = max x y) ↔
      (1 + Real.sqrt 5) / 2 < b) := by
  obtain ⟨m, z, bd⟩ := inc_bounds hb1
  have key : ∀ x y : ℤ, ⌊Real.logb b (b ^ (x : ℝ) + b ^ (y : ℝ))⌋ = max x y ↔
      inc b |(x : ℝ) - y| < 1 := by
    intro x y
    have e := (increment hb hb1 (x : ℝ) y _).1 ((real_level_neg_one hb hb1.ne' _ _ _).2 rfl)
    rw [e, Int.floor_eq_iff]
    push_cast
    constructor
    · intro h; linarith [h.2]
    · intro h; exact ⟨by linarith [(bd |(x : ℝ) - y|).1], by linarith⟩
  constructor
  · constructor
    · intro h
      have := (key 0 0).1 (h 0 0)
      rw [sub_self, abs_zero, z] at this
      exact (Real.logb_lt_iff_lt_rpow hb1 two_pos).1 this |>.trans_eq (Real.rpow_one b)
    · intro h x y
      refine (key x y).2 (lt_of_le_of_lt (m.antitone (abs_nonneg _)) ?_)
      rw [z]
      exact (Real.logb_lt_iff_lt_rpow hb1 two_pos).2 (by rwa [Real.rpow_one])
  · have g1 : inc b 1 < 1 ↔ (1 + Real.sqrt 5) / 2 < b := by
      show Real.logb b (1 + b ^ (-(1 : ℝ))) < 1 ↔ _
      rw [Real.logb_lt_iff_lt_rpow hb1 (by positivity), Real.rpow_one, Real.rpow_neg_one]
      have s0 := Real.sqrt_nonneg 5
      have s1 := Real.sq_sqrt (show (0 : ℝ) ≤ 5 by norm_num)
      have e : b * b⁻¹ = 1 := mul_inv_cancel₀ hb.ne'
      have i0 : 0 < b⁻¹ := inv_pos.2 hb
      constructor
      · intro h
        have h2 : b * (1 + b⁻¹) < b * b := mul_lt_mul_of_pos_left h hb
        by_contra hc
        push Not at hc
        nlinarith
      · intro h
        have h2 : b + 1 < b * b := by nlinarith
        have h3 : b * (1 + b⁻¹) < b * b := by rw [mul_add, e]; linarith
        exact lt_of_mul_lt_mul_left h3 hb.le
    rw [← g1]
    constructor
    · intro h
      have := (key 1 0).1 (h 1 0 one_ne_zero)
      push_cast at this
      rwa [sub_zero, abs_one] at this
    · intro h x y hxy
      refine (key x y).2 (lt_of_le_of_lt (m.antitone ?_) h)
      have : 1 ≤ |x - y| := Int.one_le_abs (sub_ne_zero.2 hxy)
      exact_mod_cast this

end MartaLevel

/-! ### Several operands (Sections 7 and 8) -/

section Several
open Filter Topology

variable {b : ℝ}

/-- `z` is the value of `x₁ M(b,n) x₂ M(b,n) … M(b,n) x_N`, computed from the right. -/
def NVal (hb : 0 < b) (h1 : b ≠ 1) (n : Int) : List ℝ → ℝ → Prop
  | [], _ => False
  | [x], z => x = z
  | x :: y :: l, z => ∃ w, NVal hb h1 n (y :: l) w ∧ RealM hb h1 n x w z

theorem lint_neg (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (s u : ℝ) :
    (realBase b hb h1).LInt (-(k : Int)) s u ↔ Pr b k s = u := by
  have h := (realBase b hb h1).LInt_iter k 0 s u
  rw [zero_sub] at h
  exact h.symm

/-- At level `-k` the coordinates `P_k` are added. -/
theorem nval_neg_sum (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) : ∀ (l : List ℝ) (z : ℝ),
    NVal hb h1 (-(k : Int)) l z → Pr b k z = (l.map (Pr b k)).sum
  | [], _, h => h.elim
  | [x], z, h => by
    have h' : x = z := h
    rw [h', List.map_singleton, List.sum_singleton]
  | x :: y :: l, z, h => by
    obtain ⟨w, hw, hz⟩ := h
    have := nval_neg_sum hb h1 k (y :: l) w hw
    rw [List.map_cons, List.sum_cons, ← this]
    exact (real_neg_iff hb h1 k x w z).1 hz

theorem domain_between (hb : 0 < b) (k : Nat) {r s t : ℝ}
    (hr : Domain (fun t : ℝ => b ^ t) k r) (ht : Domain (fun t : ℝ => b ^ t) k t)
    (h1 : r ≤ s) (h2 : s ≤ t) : Domain (fun t : ℝ => b ^ t) k s :=
  (isPreconnected_range (iter_continuous hb k)).ordConnected.out hr ht ⟨h1, h2⟩

/-- The operation with several operands exists at level `-(j+1)` exactly when the sum of the
coordinates lies in the domain. -/
theorem nval_neg_exists (hb : 0 < b) (h1 : b ≠ 1) (j : Nat) : ∀ l : List ℝ, l ≠ [] →
    ((∃ z, NVal hb h1 (-((j+1 : Nat) : Int)) l z) ↔
      Domain (fun t : ℝ => b ^ t) (j+1) (l.map (Pr b (j+1))).sum)
  | [], h => (h rfl).elim
  | [x], _ => by
    refine ⟨fun _ => ?_, fun _ => ⟨x, rfl⟩⟩
    rw [List.map_singleton, List.sum_singleton]; exact ⟨x, rfl⟩
  | x :: y :: l, _ => by
    constructor
    · rintro ⟨z, hz⟩
      exact ⟨z, nval_neg_sum hb h1 (j+1) _ z hz⟩
    · intro h
      have p : ∀ t, 0 < Pr b (j+1) t := fun t => Real.rpow_pos_of_pos hb _
      rw [List.map_cons, List.sum_cons] at h
      have a : Pr b (j+1) y ≤ ((y :: l).map (Pr b (j+1))).sum := by
        rw [List.map_cons, List.sum_cons]
        have : 0 ≤ (l.map (Pr b (j+1))).sum := List.sum_nonneg fun t ht => by
          obtain ⟨s, _, rfl⟩ := List.mem_map.1 ht; exact (p s).le
        linarith
      obtain ⟨w, hw⟩ := (nval_neg_exists hb h1 j (y :: l) (List.cons_ne_nil _ _)).2
        (domain_between hb (j+1) ⟨y, rfl⟩ h a (by linarith [p x]))
      have e := nval_neg_sum hb h1 (j+1) _ w hw
      rw [← e] at h
      obtain ⟨z, hz⟩ := h
      exact ⟨z, w, hw, (real_neg_iff hb h1 (j+1) x w z).2 hz⟩

/-- The integer part at level `-1` with `N` operands is the largest operand, for all integers,
if and only if `N < b`. -/
theorem integer_part_many (hb : 0 < b) (hb1 : 1 < b) (N : ℕ) (hN : 1 ≤ N) :
    (∀ (l : List ℤ) (m : ℤ), l.length = N → m ∈ l → (∀ x ∈ l, x ≤ m) →
      ∃ z, NVal hb hb1.ne' (-1) (l.map fun x : ℤ => (x : ℝ)) z ∧ ⌊z⌋ = m) ↔ (N : ℝ) < b := by
  have P1 : ∀ t, Pr b 1 t = b ^ t := fun t => rfl
  constructor
  · intro H
    obtain ⟨z, hz, hf⟩ := H (List.replicate N 0) 0 List.length_replicate
      (List.mem_replicate.2 ⟨by omega, rfl⟩) fun x hx => (List.mem_replicate.1 hx).2.le
    have e := nval_neg_sum hb hb1.ne' 1 _ z hz
    rw [List.map_replicate, List.map_replicate, List.sum_replicate, P1, P1, Int.cast_zero,
      Real.rpow_zero, nsmul_eq_mul, mul_one] at e
    have z1 : z < 1 := by
      have := Int.lt_floor_add_one z
      rw [hf] at this; simpa using this
    have := Real.rpow_lt_rpow_of_exponent_lt hb1 z1
    rwa [e, Real.rpow_one] at this
  · intro H l m hl hm hx
    have ne : l.map (fun x : ℤ => (x : ℝ)) ≠ [] := by
      intro h; rw [List.map_eq_nil_iff] at h; rw [h] at hm; exact List.not_mem_nil hm
    have pos : ∀ t ∈ (l.map (fun x : ℤ => (x : ℝ))).map (Pr b 1), 0 ≤ t := by
      intro t ht
      obtain ⟨s, _, rfl⟩ := List.mem_map.1 ht
      exact (Real.rpow_pos_of_pos hb _).le
    have lo : b ^ (m : ℝ) ≤ ((l.map (fun x : ℤ => (x : ℝ))).map (Pr b 1)).sum :=
      List.single_le_sum pos _ (List.mem_map.2 ⟨m, List.mem_map.2 ⟨m, hm, rfl⟩, rfl⟩)
    have hi : ((l.map (fun x : ℤ => (x : ℝ))).map (Pr b 1)).sum ≤ N * b ^ (m : ℝ) := by
      have := List.sum_le_card_nsmul ((l.map (fun x : ℤ => (x : ℝ))).map (Pr b 1)) (b ^ (m : ℝ)) (by
        intro t ht
        obtain ⟨s, hs, rfl⟩ := List.mem_map.1 ht
        obtain ⟨x, hx', rfl⟩ := List.mem_map.1 hs
        exact Real.rpow_le_rpow_of_exponent_le hb1.le (show (x : ℝ) ≤ m by exact_mod_cast hx x hx'))
      rwa [List.length_map, List.length_map, hl, nsmul_eq_mul] at this
    have pm := Real.rpow_pos_of_pos hb (m : ℝ)
    obtain ⟨z, hz⟩ := (nval_neg_exists hb hb1.ne' 0 _ ne).2
      ⟨Real.logb b _, Real.rpow_logb hb hb1.ne' (pm.trans_le lo)⟩
    refine ⟨z, hz, ?_⟩
    have e : b ^ z = _ := nval_neg_sum hb hb1.ne' 1 _ z hz
    rw [Int.floor_eq_iff]
    constructor
    · refine (Real.rpow_le_rpow_left_iff hb1).1 ?_
      rw [e]; exact lo
    · refine (Real.rpow_lt_rpow_left_iff hb1).1 ?_
      rw [e, Real.rpow_add hb, Real.rpow_one]
      nlinarith

/-- `N` operands equal to `x` give the value `N x` at every integer level, if `x` and `N x` are
fixed by `t ↦ b^t`. -/
theorem invariance_all_levels (hb : 0 < b) (h1 : b ≠ 1) (N : ℕ) (hN : 1 ≤ N) {x : ℝ}
    (hx : b ^ x = x) (hNx : b ^ ((N : ℝ) * x) = N * x) (n : Int) :
    NVal hb h1 n (List.replicate N x) (N * x) := by
  have x0 : 0 < x := by rw [← hx]; exact Real.rpow_pos_of_pos hb x
  have key : ∀ i : ℕ, i + 1 ≤ N → ∃ w, NVal hb h1 n (List.replicate (i+1) x) w ∧
      (realBase b hb h1).LInt n w (((i+1 : ℕ) : ℝ) * x) := by
    intro i
    induction i with
    | zero =>
      intro _
      refine ⟨x, rfl, ?_⟩
      have := LInt_fixed hb h1 hx n
      rwa [zero_add, Nat.cast_one, one_mul]
    | succ i ih =>
      intro hi
      obtain ⟨w, hw, hw'⟩ := ih (by omega)
      have ex : ∃ z, (realBase b hb h1).LInt n z (((i+1+1 : ℕ) : ℝ) * x) := by
        rcases Int.eq_nat_or_neg n with ⟨k, rfl | rfl⟩
        · exact ⟨_, ((realBase b hb h1).LInt_nat k _ _).2 rfl⟩
        · have fx : ∀ t : ℝ, b ^ t = t → Domain (fun t : ℝ => b ^ t) k t := by
            intro t ht
            refine ⟨t, ?_⟩
            clear * - ht
            induction k with
            | zero => rfl
            | succ k ih => show b ^ iter (fun t : ℝ => b ^ t) k t = t; rw [ih, ht]
          have c : ((i+1+1 : ℕ) : ℝ) ≤ N := by exact_mod_cast hi
          have c' : (1 : ℝ) ≤ ((i+1+1 : ℕ) : ℝ) := by exact_mod_cast (by omega : 1 ≤ i+1+1)
          obtain ⟨z, hz⟩ := domain_between hb k (fx x hx) (fx _ hNx)
            (by nlinarith : x ≤ ((i+1+1 : ℕ) : ℝ) * x) (by nlinarith)
          exact ⟨z, (lint_neg hb h1 k _ _).2 hz⟩
      obtain ⟨z, hz⟩ := ex
      refine ⟨z, ⟨w, hw, x, _, LInt_fixed hb h1 hx n, hw', ?_⟩, hz⟩
      have : x + ((i+1 : ℕ) : ℝ) * x = ((i+1+1 : ℕ) : ℝ) * x := by push_cast; ring
      show (realBase b hb h1).LInt n z (x + ((i+1 : ℕ) : ℝ) * x)
      rw [this]; exact hz
  obtain ⟨i, rfl⟩ : ∃ i, N = i + 1 := ⟨N - 1, by omega⟩
  obtain ⟨w, hw, hw'⟩ := key i le_rfl
  have := (realBase b hb h1).LInt_injective n hw' (LInt_fixed hb h1 hNx n)
  rwa [this] at hw

/-- The two conditions hold if and only if `x = N^(1/(N-1))` and `b = x^(1/x)`. -/
theorem invariance_iff (hb : 0 < b) (N : ℕ) (hN : 2 ≤ N) (x : ℝ) :
    (b ^ x = x ∧ b ^ ((N : ℝ) * x) = N * x) ↔
      x = (N : ℝ) ^ (1 / ((N : ℝ) - 1)) ∧ b = x ^ (1 / x) := by
  have n2 : (2 : ℝ) ≤ N := by exact_mod_cast hN
  have n1 : (N : ℝ) - 1 ≠ 0 := by linarith
  have n0 : (0 : ℝ) < N := by linarith
  have pw : ∀ x : ℝ, 0 < x → (x ^ (N : ℝ) = N * x ↔ x ^ ((N : ℝ) - 1) = N) := by
    intro x x0
    rw [show x ^ (N : ℝ) = x ^ ((N : ℝ) - 1) * x by
      rw [← Real.rpow_add_one x0.ne', sub_add_cancel]]
    exact mul_left_inj' x0.ne'
  constructor
  · rintro ⟨h, h'⟩
    have x0 : 0 < x := by rw [← h]; exact Real.rpow_pos_of_pos hb x
    constructor
    · have e : x ^ (N : ℝ) = N * x := by
        rw [← h', mul_comm, Real.rpow_mul hb.le, h]
      have g := congrArg (fun t : ℝ => t ^ (1 / ((N : ℝ) - 1))) ((pw x x0).1 e)
      have g' : (x ^ ((N : ℝ) - 1)) ^ (1 / ((N : ℝ) - 1)) = (N : ℝ) ^ (1 / ((N : ℝ) - 1)) := g
      rwa [← Real.rpow_mul x0.le, mul_one_div_cancel n1, Real.rpow_one] at g'
    · nth_rewrite 1 [← h]
      rw [← Real.rpow_mul hb.le, mul_one_div_cancel x0.ne', Real.rpow_one]
  · rintro ⟨h, h'⟩
    have x0 : 0 < x := by rw [h]; exact Real.rpow_pos_of_pos n0 _
    have f : b ^ x = x := by
      rw [h', ← Real.rpow_mul x0.le, one_div_mul_cancel x0.ne', Real.rpow_one]
    refine ⟨f, ?_⟩
    rw [mul_comm, Real.rpow_mul hb.le, f, mul_comm]
    refine (pw x x0).2 ?_
    rw [h, ← Real.rpow_mul n0.le, one_div_mul_cancel n1, Real.rpow_one]

/-- If `N` equal operands have the same value at the levels 0, 1 and 2, the two conditions
hold. -/
theorem invariance_three_levels (hb : 0 < b) (h1 : b ≠ 1) (N : ℕ) (hN : 2 ≤ N) {x z : ℝ}
    (h0 : NVal hb h1 0 (List.replicate N x) z) (h1' : NVal hb h1 1 (List.replicate N x) z)
    (h2 : NVal hb h1 2 (List.replicate N x) z) : b ^ x = x ∧ b ^ ((N : ℝ) * x) = N * x := by
  have l0 : ∀ i z, NVal hb h1 0 (List.replicate (i+1) x) z → z = ((i+1 : ℕ) : ℝ) * x := by
    intro i
    induction i with
    | zero => intro z h; have h' : x = z := h; rw [← h']; push_cast; ring
    | succ i ih =>
      rintro z ⟨w, hw, hz⟩
      rw [← (real_level_zero hb h1 x w z).1 hz, ih w hw]; push_cast; ring
  have l1 : ∀ i z, NVal hb h1 1 (List.replicate (i+1) x) z → z = x ^ (i+1) := by
    intro i
    induction i with
    | zero => intro z h; have h' : x = z := h; rw [← h', zero_add, pow_one]
    | succ i ih =>
      rintro z ⟨w, hw, hz⟩
      rw [← ((real_level_one hb h1 x w z).1 hz).2.2, ih w hw, pow_succ' x (i+1)]
  have l2 : ∀ i z, 0 < x → NVal hb h1 2 (List.replicate (i+1) x) z →
      z = b ^ (Real.logb b x ^ (i+1)) := by
    intro i
    induction i with
    | zero =>
      intro z x0 h; have h' : x = z := h
      rw [← h', zero_add, pow_one, Real.rpow_logb hb h1 x0]
    | succ i ih =>
      rintro z x0 ⟨w, hw, hz⟩
      rw [← ((real_level_two hb h1 x w z).1 hz).2.2.2.2, ih w x0 hw, Real.logb_rpow hb h1,
        pow_succ' _ (i+1)]
  obtain ⟨i, rfl⟩ : ∃ i, N = i + 1 + 1 := ⟨N - 2, by omega⟩
  obtain ⟨x0, X0⟩ : 0 < x ∧ 0 < Real.logb b x := by
    obtain ⟨w, _, hz⟩ := h2
    have := (real_level_two hb h1 x w z).1 hz
    exact ⟨this.1, this.2.2.1⟩
  have e0 := l0 _ z h0
  have e1 := l1 _ z h1'
  have e2 := l2 _ z x0 h2
  have a1 : x ^ (i+1) = ((i+1+1 : ℕ) : ℝ) := by
    refine mul_right_cancel₀ x0.ne' ?_
    rw [← pow_succ, ← e1, e0]
  have a2 : Real.logb b x ^ (i+1+1) = ((i+1+1 : ℕ) : ℝ) * Real.logb b x := by
    rw [← Real.logb_pow, ← e1, e2, Real.logb_rpow hb h1]
  have a3 : Real.logb b x ^ (i+1) = ((i+1+1 : ℕ) : ℝ) := by
    refine mul_right_cancel₀ X0.ne' ?_
    rw [← pow_succ, a2]
  have a4 : Real.logb b x = x := (pow_left_inj₀ X0.le x0.le (Nat.succ_ne_zero i)).1 (a3.trans a1.symm)
  have f : b ^ x = x := by
    nth_rewrite 1 [← a4]; exact Real.rpow_logb hb h1 x0
  refine ⟨f, ?_⟩
  rw [mul_comm, Real.rpow_mul hb.le, f, Real.rpow_natCast, ← e1, e0, mul_comm]

/-- For every `x > 1`, the same value at the levels 0, 1 and 2 means `y = x/(x-1)` and
`ln b = ln x ln y / ln (x y)`; and that base is greater than 1. -/
theorem three_levels {x : ℝ} (hx : 1 < x) :
    (∀ (b : ℝ) (hb : 0 < b) (h1 : b ≠ 1) (y : ℝ),
      (∃ z, RealM hb h1 0 x y z ∧ RealM hb h1 1 x y z ∧ RealM hb h1 2 x y z) ↔
        y = x / (x - 1) ∧ Real.log b = Real.log x * Real.log y / Real.log (x * y)) ∧
    0 < Real.log x * Real.log (x / (x - 1)) / Real.log (x * (x / (x - 1))) := by
  have x0 : 0 < x := by linarith
  have x1 : 0 < x - 1 := by linarith
  have lx := Real.log_pos hx
  have y1 : 1 < x / (x - 1) := by rw [lt_div_iff₀ x1]; linarith
  have ly := Real.log_pos y1
  have lxy : 0 < Real.log (x * (x / (x - 1))) := Real.log_pos (by nlinarith)
  refine ⟨fun b hb h1 y => ?_, by positivity⟩
  have lb : Real.log b ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hb h1
  constructor
  · rintro ⟨z, h0, h1', h2⟩
    have e0 := (real_level_zero hb h1 x y z).1 h0
    obtain ⟨_, y0, e1⟩ := (real_level_one hb h1 x y z).1 h1'
    have e2 := ((real_level_two hb h1 x y z).1 h2).2.2.2.2
    have ey : y = x / (x - 1) := by rw [eq_div_iff x1.ne']; linarith
    refine ⟨ey, ?_⟩
    have := congrArg Real.log e2
    rw [Real.log_rpow hb, ← e1] at this
    unfold Real.logb at this
    rw [← ey] at lxy
    rw [eq_div_iff lxy.ne', ← this]
    field_simp
  · rintro ⟨ey, e⟩
    have y0 : 0 < y := by rw [ey]; linarith
    have lb0 : 0 < Real.log b := by rw [e, ey]; positivity
    refine ⟨x + y, (real_level_zero hb h1 x y _).2 rfl, (real_level_one hb h1 x y _).2 ⟨x0, y0, ?_⟩,
      (real_level_two hb h1 x y _).2 ⟨x0, y0, div_pos lx lb0, ?_, ?_⟩⟩
    · rw [ey]; field_simp; ring
    · rw [ey]; exact div_pos ly lb0
    · have exy : x * y = x + y := by rw [ey]; field_simp; ring
      rw [← exy, Real.rpow_def_of_pos hb]
      rw [← ey] at lxy
      have : Real.log b * (Real.logb b x * Real.logb b y) = Real.log (x * y) := by
        unfold Real.logb
        rw [eq_div_iff lxy.ne'] at e
        have : Real.log b * (Real.log x / Real.log b * (Real.log y / Real.log b)) =
          Real.log x * Real.log y / Real.log b := by field_simp
        rw [this, ← e]; field_simp
      rw [this, Real.exp_log (mul_pos x0 y0)]

end Several

/-! ### The values at the levels `-k`, for `b > 1` (Section 7) -/

section LowValues
open Filter Topology

variable {b : ℝ}

/-- For `b > 1`, `D(b,j+1)` is the half-line above `P_j (0)`. -/
theorem domain_of_one_lt (hb1 : 1 < b) (j : Nat) (s : ℝ) :
    (∃ u, Pr b (j+1) u = s) ↔ Pr b j 0 < s := by
  have hb : 0 < b := by linarith
  constructor
  · rintro ⟨u, rfl⟩
    rw [← Pr_shift]
    exact iter_strictMono hb1 j (Real.rpow_pos_of_pos hb u)
  · induction j generalizing s with
    | zero => intro h; exact ⟨Real.logb b s, Real.rpow_logb hb hb1.ne' h⟩
    | succ j ih =>
      intro h
      have s0 : 0 < s := lt_of_le_of_lt (Pr_zero_nonneg hb (j+1)) h
      have e : b ^ Real.logb b s = s := Real.rpow_logb hb hb1.ne' s0
      obtain ⟨u, hu⟩ := ih (Real.logb b s) ((Real.lt_logb_iff_rpow_lt hb1 s0).2 h)
      exact ⟨u, by rw [Pr_succ, hu, e]⟩

/-- `m < x M(b,-k) y ≤ m M(b,-k) m` with `m = max(x,y)`, and equality only if `x = y`. -/
theorem low_values_bound (hb : 0 < b) (hb1 : 1 < b) {k : Nat} (hk : 1 ≤ k) {x y z w : ℝ}
    (hz : RealM hb hb1.ne' (-(k : Int)) x y z)
    (hw : RealM hb hb1.ne' (-(k : Int)) (max x y) (max x y) w) :
    max x y < z ∧ z ≤ w ∧ (z = w → x = y) := by
  have sm : StrictMono (Pr b k) := iter_strictMono hb1 k
  have e1 : Pr b k z = Pr b k x + Pr b k y := (real_neg_iff hb hb1.ne' k x y z).1 hz
  have e2 : Pr b k w = Pr b k (max x y) + Pr b k (max x y) := (real_neg_iff hb hb1.ne' k _ _ w).1 hw
  have a1 := sm.monotone (le_max_left x y)
  have a2 := sm.monotone (le_max_right x y)
  refine ⟨max_lt_value hb hb1 hk hz, sm.le_iff_le.1 (by linarith), ?_⟩
  rintro rfl
  have b1 : Pr b k x = Pr b k (max x y) := by linarith
  have b2 : Pr b k y = Pr b k (max x y) := by linarith
  exact sm.injective (b1.trans b2.symm)

/-- The values of level `-1` fill the line; those of level `-(j+2)` fill `(c, ∞)`, where
`P_{j+2} (c) = 2 P_{j+1} (0)`. -/
theorem low_values_range (hb : 0 < b) (hb1 : 1 < b) :
    (∀ z, ∃ x y, RealM hb hb1.ne' (-1) x y z) ∧
    ∀ j : ℕ, ∃ c, Pr b (j+2) c = 2 * Pr b (j+1) 0 ∧
      ∀ z, (∃ x y, RealM hb hb1.ne' (-((j+2 : ℕ) : Int)) x y z) ↔ c < z := by
  constructor
  · intro z
    refine ⟨z - Real.logb b 2, z - Real.logb b 2, ?_⟩
    exact ((marta_laws hb hb1.ne').2.2.1 _ z).2 (by ring)
  · intro j
    have p : 0 < Pr b (j+1) 0 := Real.rpow_pos_of_pos hb _
    obtain ⟨c, hc⟩ := (domain_of_one_lt hb1 (j+1) (2 * Pr b (j+1) 0)).2 (by linarith)
    have sm : StrictMono (Pr b (j+2)) := iter_strictMono hb1 (j+2)
    refine ⟨c, hc, fun z => ?_⟩
    have ri := real_neg_iff hb hb1.ne' (j+2)
    constructor
    · rintro ⟨x, y, h⟩
      have e : Pr b (j+2) z = Pr b (j+2) x + Pr b (j+2) y := (ri x y z).1 h
      have h1 := (domain_of_one_lt hb1 (j+1) _).1 ⟨x, rfl⟩
      have h2 := (domain_of_one_lt hb1 (j+1) _).1 ⟨y, rfl⟩
      exact sm.lt_iff_lt.1 (by rw [hc, e]; linarith)
    · intro h
      have h' := sm h
      rw [hc] at h'
      obtain ⟨x, hx⟩ := (domain_of_one_lt hb1 (j+1) (Pr b (j+2) z / 2)).2 (by linarith)
      refine ⟨x, x, (ri x x z).2 ?_⟩
      show Pr b (j+2) z = Pr b (j+2) x + Pr b (j+2) x
      rw [hx]; ring

/-- The increment on the diagonal: `x M(b,-k) x = x + D_k (x)`. -/
noncomputable def Del (b : ℝ) : Nat → ℝ → ℝ
  | 0, x => x
  | k+1, x => Real.logb b (1 + Del b k (b ^ x) * b ^ (-x))

/-- `Del` is the increment on the diagonal; its definition is the recurrence. -/
theorem Del_spec (hb : 0 < b) (hb1 : 1 < b) (k : Nat) : ∀ x, 0 < x ∨ 1 ≤ k →
    (0 < Del b k x) ∧ ∀ z, RealM hb hb1.ne' (-(k : Int)) x x z ↔ z = x + Del b k x := by
  have ex : ∀ (k : Nat) (x D : ℝ), Pr b k (x + D) = Pr b k x + Pr b k x →
      ∀ z, RealM hb hb1.ne' (-(k : Int)) x x z ↔ z = x + D := by
    intro k x D h z
    rw [real_neg_iff]
    constructor
    · intro h'; exact (iter_strictMono hb1 k).injective (h'.trans h.symm)
    · rintro rfl; exact h
  have key : ∀ (k : Nat) (x : ℝ), 0 < x ∨ 1 ≤ k → 0 < Del b k x ∧
      Pr b k (x + Del b k x) = Pr b k x + Pr b k x := by
    intro k
    induction k with
    | zero => intro x h; exact ⟨h.resolve_right (by norm_num), rfl⟩
    | succ k ih =>
      intro x _
      have px := Real.rpow_pos_of_pos hb x
      have pn := Real.rpow_pos_of_pos hb (-x)
      obtain ⟨d, e⟩ := ih (b ^ x) (Or.inl px)
      have q : 0 < Del b k (b ^ x) * b ^ (-x) := mul_pos d pn
      refine ⟨Real.logb_pos hb1 (by linarith), ?_⟩
      rw [← Pr_shift, ← Pr_shift, ← e, Real.rpow_add hb]
      congr 1
      show b ^ x * b ^ Real.logb b (1 + Del b k (b ^ x) * b ^ (-x)) = _
      rw [Real.rpow_logb hb hb1.ne' (by linarith), mul_add, mul_one]
      have : b ^ x * b ^ (-x) = 1 := by rw [← Real.rpow_add hb, add_neg_cancel, Real.rpow_zero]
      linear_combination Del b k (b ^ x) * this
  intro x h
  exact ⟨(key k x h).1, ex k x _ (key k x h).2⟩

theorem Del_one (hb : 0 < b) (x : ℝ) : Del b 1 x = Real.logb b 2 := by
  show Real.logb b (1 + b ^ x * b ^ (-x)) = _
  rw [← Real.rpow_add hb, add_neg_cancel, Real.rpow_zero, one_add_one_eq_two]

/-- From level `-2` on, the increment on the diagonal decreases strictly, from `+∞` to `0`. -/
theorem Del_limits (hb : 0 < b) (hb1 : 1 < b) (j : Nat) : StrictAnti (Del b (j+2)) ∧
    Tendsto (Del b (j+2)) atBot atTop ∧ Tendsto (Del b (j+2)) atTop (𝓝 0) := by
  have pos : ∀ j x, 0 < Del b (j+1) x := fun j x => (Del_spec hb hb1 (j+1) x (Or.inr (by omega))).1
  have step : ∀ j, Antitone (Del b (j+1)) → StrictAnti (Del b (j+2)) := by
    intro j h x y hxy
    have a := h (Real.rpow_lt_rpow_of_exponent_lt hb1 hxy).le
    have c := Real.rpow_lt_rpow_of_exponent_lt hb1 (neg_lt_neg hxy)
    have d := Real.rpow_pos_of_pos hb (-y)
    have p := mul_pos (pos j (b ^ y)) d
    have q : Del b (j+1) (b ^ y) * b ^ (-y) < Del b (j+1) (b ^ x) * b ^ (-x) :=
      mul_lt_mul' a c d.le (pos j _)
    exact (Real.logb_lt_logb_iff hb1 (by linarith) (by linarith)).2 (by linarith)
  have anti : ∀ j, Antitone (Del b (j+1)) := by
    intro j
    induction j with
    | zero => intro x y _; rw [Del_one hb, Del_one hb]
    | succ j ih => exact (step j ih).antitone
  have lt : Tendsto (Real.logb b) atTop atTop := Real.tendsto_logb_atTop hb1
  refine ⟨step j (anti j), ?_, ?_⟩
  · have t1 : Tendsto (fun x : ℝ => b ^ (-x)) atBot atTop :=
      (tendsto_rpow_atTop_of_base_gt_one b hb1).comp tendsto_neg_atBot_atTop
    have t2 : Tendsto (fun x : ℝ => Del b (j+1) 1 * b ^ (-x)) atBot atTop :=
      t1.const_mul_atTop (pos j 1)
    refine lt.comp (tendsto_atTop_mono' _ ?_ t2)
    filter_upwards [eventually_le_atBot (0 : ℝ)] with x hx
    have a := anti j (Real.rpow_le_one_of_one_le_of_nonpos hb1.le hx)
    have := mul_le_mul_of_nonneg_right a (Real.rpow_pos_of_pos hb (-x)).le
    linarith
  · have t1 : Tendsto (fun x : ℝ => b ^ (-x)) atTop (𝓝 0) :=
      (tendsto_rpow_atBot_of_base_gt_one b hb1).comp tendsto_neg_atTop_atBot
    have t2 : Tendsto (fun x : ℝ => Del b (j+1) 0 * b ^ (-x)) atTop (𝓝 0) := by
      have := t1.const_mul (Del b (j+1) 0); rwa [mul_zero] at this
    have t3 : Tendsto (fun x : ℝ => Del b (j+1) (b ^ x) * b ^ (-x)) atTop (𝓝 0) := by
      refine squeeze_zero (fun x => (mul_pos (pos j _) (Real.rpow_pos_of_pos hb _)).le) (fun x => ?_) t2
      exact mul_le_mul_of_nonneg_right (anti j (Real.rpow_pos_of_pos hb x).le)
        (Real.rpow_pos_of_pos hb _).le
    have t4 := (t3.const_add 1).log (by norm_num)
    rw [add_zero, Real.log_one] at t4
    have t5 := t4.div_const (Real.log b)
    rwa [zero_div] at t5

/-- `D_(j+1) (m) < 1 / (λ^(j+1) P_1(m) ⋯ P_j(m))`, with `λ = ln b`. -/
theorem Del_bound (hb : 0 < b) (hb1 : 1 < b) (j : Nat) : ∀ m,
    Del b (j+1) m < 1 / (Real.log b ^ (j+1) * ∏ i ∈ Finset.range j, Pr b (i+1) m) := by
  have l0 := Real.log_pos hb1
  have lin : ∀ u, 0 < u → Real.logb b (1 + u) < u / Real.log b := by
    intro u hu
    refine div_lt_div_of_pos_right ?_ l0
    have := Real.log_lt_sub_one_of_pos (by linarith : 0 < 1 + u) (by linarith)
    linarith
  induction j with
  | zero =>
    intro m
    rw [Del_one hb, Finset.prod_range_zero, zero_add, pow_one, mul_one, ← one_add_one_eq_two]
    exact lin 1 one_pos
  | succ j ih =>
    intro m
    have px := Real.rpow_pos_of_pos hb m
    have pn := Real.rpow_pos_of_pos hb (-m)
    have d := (Del_spec hb hb1 (j+1) (b ^ m) (Or.inr (by omega))).1
    refine (lin _ (mul_pos d pn)).trans ?_
    have pr : 0 < ∏ i ∈ Finset.range j, Pr b (i+1) (b ^ m) :=
      Finset.prod_pos fun i _ => Real.rpow_pos_of_pos hb _
    have a := mul_lt_mul_of_pos_right (ih (b ^ m)) pn
    refine (div_lt_div_of_pos_right a l0).trans_eq ?_
    rw [Finset.prod_range_succ', Real.rpow_neg hb.le]
    have e1 : Pr b (0+1) m = b ^ m := rfl
    have e2 : ∏ i ∈ Finset.range j, Pr b (i+1+1) m = ∏ i ∈ Finset.range j, Pr b (i+1) (b ^ m) :=
      Finset.prod_congr rfl fun i _ => (Pr_shift b (i+1) m).symm
    rw [e1, e2, pow_succ _ (j+1)]
    field_simp

/-- The bound of the increment at level `-(j+1)`, for all real operands. -/
theorem low_increment (hb : 0 < b) (hb1 : 1 < b) (j : Nat) {x y z : ℝ}
    (hz : RealM hb hb1.ne' (-((j+1 : ℕ) : Int)) x y z) :
    0 < z - max x y ∧ z - max x y ≤ Del b (j+1) (max x y) ∧ Del b (j+1) (max x y) <
      1 / (Real.log b ^ (j+1) * ∏ i ∈ Finset.range j, Pr b (i+1) (max x y)) := by
  obtain ⟨h1, h2, _⟩ := low_values_bound hb hb1 (by omega) hz
    (((Del_spec hb hb1 (j+1) (max x y) (Or.inr (by omega))).2 _).2 rfl)
  exact ⟨by linarith, by linarith, Del_bound hb hb1 j _⟩

end LowValues

/-! ### The first levels, `N` operands, and the bases below `1/16` (Section 8) -/

section Below
open Filter Topology

variable {b : ℝ}

/-- For `0 < b < 1`: pairs at level `-2` always, at level `-3` if and only if `b < 1/2`, and at
level `-4` if and only if `b < c`, where `c^c = 2c` and `0 < c < 1`. -/
theorem first_levels (hb : 0 < b) (hb1 : b < 1) {c : ℝ} (hc0 : 0 < c) (hc1 : c < 1)
    (hc : c ^ c = 2 * c) :
    (∃ x y z, RealM hb hb1.ne (-((2 : ℕ) : Int)) x y z) ∧
    ((∃ x y z, RealM hb hb1.ne (-((3 : ℕ) : Int)) x y z) ↔ b < 1 / 2) ∧
    ((∃ x y z, RealM hb hb1.ne (-((4 : ℕ) : Int)) x y z) ↔ b < c) := by
  have e1 : ∀ b : ℝ, (ends b 1).1 = b ∧ (ends b 1).2 = 1 := fun b =>
    ⟨Real.rpow_one b, Real.rpow_zero b⟩
  have e2 : ∀ b : ℝ, (ends b 2).1 = b ∧ (ends b 2).2 = b ^ b := by
    intro b
    refine ⟨?_, ?_⟩
    · show b ^ (ends b 1).2 = b; rw [(e1 b).2, Real.rpow_one]
    · show b ^ (ends b 1).1 = b ^ b; rw [(e1 b).1]
  refine ⟨(admissible_iff hb hb1 0).2 ?_, (admissible_iff hb hb1 1).trans ?_,
    (admissible_iff hb hb1 2).trans ?_⟩
  · show 2 * (0 : ℝ) < 1; norm_num
  · rw [(e1 b).1, (e1 b).2]; constructor <;> intro h <;> linarith
  · have wc : 2 * (ends c 2).1 = (ends c 2).2 := by rw [(e2 c).1, (e2 c).2, hc]
    constructor
    · intro h
      by_contra hcb
      push Not at hcb
      rcases hcb.lt_or_eq with h' | h'
      · linarith [wide_of_lt hc0 h' hb1 2 h.le]
      · rw [← h'] at h; linarith
    · intro h; exact wide_of_lt hb h hc1 2 wc.le

/-- A cycle lies strictly inside all the domains. -/
theorem cycle_in_ends (hb : 0 < b) (hb1 : b < 1) {u v : ℝ} (hu : 0 < u) (huv : b ^ u = v)
    (hvu : b ^ v = u) (k : Nat) : (ends b k).1 < u ∧ v < (ends b k).2 := by
  induction k with
  | zero => exact ⟨hu, by rw [← huv]; exact Real.rpow_lt_one hb.le hb1 hu⟩
  | succ k ih =>
    constructor
    · show b ^ (ends b k).2 < u
      rw [← hvu]; exact Real.rpow_lt_rpow_of_exponent_gt hb hb1 ih.2
    · show v < b ^ (ends b k).1
      rw [← huv]; exact Real.rpow_lt_rpow_of_exponent_gt hb hb1 ih.1

/-- The fixed point lies between the two points of a cycle. -/
theorem fixed_in_cycle (hb : 0 < b) (hb1 : b < 1) {p u v : ℝ} (hp : b ^ p = p) (huv : b ^ u = v)
    (hvu : b ^ v = u) (h : u < v) : u < p ∧ p < v := by
  constructor
  · by_contra hc
    push Not at hc
    have := Real.rpow_le_rpow_of_exponent_ge hb hb1.le hc
    rw [huv, hp] at this; linarith
  · by_contra hc
    push Not at hc
    have := Real.rpow_le_rpow_of_exponent_ge hb hb1.le hc
    rw [hvu, hp] at this; linarith

/-- Above the upper point `v` of the cycle, `b^(b^r) < r`. -/
theorem exp_exp_lt (hb : 0 < b) (h16 : b ≤ 1 / 16) {p u v r : ℝ} (hp : b ^ p = p)
    (huv : b ^ u = v) (hvu : b ^ v = u) (hpv : p < v) (h : v < r) : b ^ (b ^ r) < r := by
  have hb1 : b < 1 := by linarith
  by_contra hc
  push Not at hc
  have r1 : r < 1 := hc.trans_lt (Real.rpow_lt_one hb.le hb1 (Real.rpow_pos_of_pos hb _))
  have cF : Continuous fun t : ℝ => b ^ (b ^ t) - t :=
    ((Real.continuous_const_rpow hb.ne').comp (Real.continuous_const_rpow hb.ne')).sub continuous_id
  obtain ⟨w, hw, e⟩ := intermediate_value_Icc' r1.le cF.continuousOn
    (show (0 : ℝ) ∈ Set.Icc _ _ from
      ⟨by linarith [Real.rpow_lt_one hb.le hb1 (Real.rpow_pos_of_pos hb (1 : ℝ))], by linarith⟩)
  have e' : b ^ (b ^ w) = w := by
    have : b ^ (b ^ w) - w = 0 := e
    linarith
  have := lt_exp_exp hb h16 hp (Real.rpow_pos_of_pos hb w) e' rfl hpv (h.trans_le hw.1)
  rw [hvu, huv] at this
  exact lt_irrefl _ this

/-- For `b ≤ 1/16` the cycle is unique. -/
theorem cycle_unique (hb : 0 < b) (h16 : b ≤ 1 / 16) {u v u' v' : ℝ} (hu : 0 < u) (huv : b ^ u = v)
    (hvu : b ^ v = u) (h : u < v) (hu' : 0 < u') (huv' : b ^ u' = v') (hvu' : b ^ v' = u')
    (h' : u' < v') : u = u' ∧ v = v' := by
  have hb1 : b < 1 := by linarith
  obtain ⟨p, hp, _⟩ := fixed_exists_unique hb hb1
  have a := (fixed_in_cycle hb hb1 hp huv hvu h).2
  have a' := (fixed_in_cycle hb hb1 hp huv' hvu' h').2
  have e : v = v' := by
    rcases lt_trichotomy v v' with c | c | c
    · have := lt_exp_exp hb h16 hp hu' huv' hvu' a c
      rw [hvu, huv] at this; exact absurd this (lt_irrefl _)
    · exact c
    · have := lt_exp_exp hb h16 hp hu huv hvu a' c
      rw [hvu', huv'] at this; exact absurd this (lt_irrefl _)
  exact ⟨by rw [← hvu, ← hvu', e], e⟩

/-- The base `b_N = N^(-N^(N/(N-1)) / (N-1))`. -/
noncomputable def baseN (N : ℕ) : ℝ :=
  (N : ℝ) ^ (-((N : ℝ) ^ ((N : ℝ) / ((N : ℝ) - 1)) / ((N : ℝ) - 1)))

/-- In base `b_N` the cycle is `u, N u`. -/
theorem baseN_cycle (N : ℕ) (hN : 2 ≤ N) : ∃ u : ℝ, 0 < u ∧ baseN N ^ u = N * u ∧
    baseN N ^ ((N : ℝ) * u) = u := by
  have n2 : (2 : ℝ) ≤ N := by exact_mod_cast hN
  have n0 : (0 : ℝ) < N := by linarith
  have n1 : (N : ℝ) - 1 ≠ 0 := by linarith
  obtain ⟨e, he⟩ : ∃ e, e = (N : ℝ) / ((N : ℝ) - 1) := ⟨_, rfl⟩
  have a : (N : ℝ) ^ e * (N : ℝ) ^ (-e) = 1 := by
    rw [← Real.rpow_add n0, add_neg_cancel, Real.rpow_zero]
  refine ⟨(N : ℝ) ^ (-e), Real.rpow_pos_of_pos n0 _, ?_, ?_⟩
  · unfold baseN
    rw [← he, ← Real.rpow_mul n0.le]
    have : -((N : ℝ) ^ e / ((N : ℝ) - 1)) * (N : ℝ) ^ (-e) = 1 + -e := by
      rw [show -((N : ℝ) ^ e / ((N : ℝ) - 1)) * (N : ℝ) ^ (-e) =
        -(((N : ℝ) ^ e * (N : ℝ) ^ (-e)) / ((N : ℝ) - 1)) by ring, a, he]
      field_simp; ring
    rw [this, Real.rpow_add n0, Real.rpow_one]
  · unfold baseN
    rw [← he, ← Real.rpow_mul n0.le]
    congr 1
    rw [show -((N : ℝ) ^ e / ((N : ℝ) - 1)) * ((N : ℝ) * (N : ℝ) ^ (-e)) =
      -(((N : ℝ) ^ e * (N : ℝ) ^ (-e)) * N / ((N : ℝ) - 1)) by ring, a, he, one_mul]

/-- `N` real operands exist at level `-(j+2)` if and only if `N u < v`. -/
theorem admissible_many (hb : 0 < b) (hb1 : b < 1) (N : ℕ) (hN : 1 ≤ N) (j : Nat) :
    (∃ l : List ℝ, l.length = N ∧ ∃ z, NVal hb hb1.ne (-((j+2 : ℕ) : Int)) l z) ↔
      N * (ends b j).1 < (ends b j).2 := by
  have n1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
  constructor
  · rintro ⟨l, hl, h⟩
    have ne : l ≠ [] := by rintro rfl; rw [List.length_nil] at hl; omega
    have hs := domain_subset_ends hb hb1 j _ ((nval_neg_exists hb hb1.ne (j+1) l ne).1 h)
    have lo := List.card_nsmul_le_sum (l.map (Pr b (j+1+1))) (ends b j).1 (by
      intro t ht
      obtain ⟨s, _, rfl⟩ := List.mem_map.1 ht
      exact (domain_subset_ends hb hb1 j _ ⟨s, rfl⟩).1.le)
    rw [List.length_map, hl, nsmul_eq_mul] at lo
    exact lo.trans_lt hs.2
  · intro h
    have u0 := ends_nonneg hb j
    obtain ⟨s, h1, h2⟩ := exists_between
      (show (ends b j).1 < (ends b j).2 / N by rw [lt_div_iff₀ (by linarith)]; linarith)
    have h3 : s * N < (ends b j).2 := (lt_div_iff₀ (by linarith)).1 h2
    have s0 : 0 < s := by linarith
    obtain ⟨x, hx⟩ := ends_subset_domain hb hb1 j s h1 (by nlinarith)
    refine ⟨List.replicate N x, List.length_replicate, (nval_neg_exists hb hb1.ne (j+1) _ ?_).2 ?_⟩
    · intro e
      have := congrArg List.length e
      rw [List.length_replicate, List.length_nil] at this; omega
    · have hx' : Pr b (j+1+1) x = s := hx
      rw [List.map_replicate, List.sum_replicate, hx', nsmul_eq_mul]
      exact ends_subset_domain hb hb1 j _ (by nlinarith) (by linarith)

/-- `N ≥ 2` operands: at every negative level there are `N` real operands for which the
operation is defined if and only if `b ≤ b_N`. -/
theorem threshold_many (hb : 0 < b) (hb1 : b < 1) (N : ℕ) (hN : 2 ≤ N) :
    (∀ k : ℕ, 1 ≤ k → ∃ l : List ℝ, l.length = N ∧ ∃ z, NVal hb hb1.ne (-(k : Int)) l z) ↔
      b ≤ baseN N := by
  have n2 : (2 : ℝ) ≤ N := by exact_mod_cast hN
  have n0 : (0 : ℝ) < N := by linarith
  obtain ⟨u, u0, huv, hvu⟩ := baseN_cycle N hN
  have B0 : 0 < baseN N := Real.rpow_pos_of_pos n0 _
  have B1 : baseN N < 1 := by
    refine Real.rpow_lt_one_of_one_lt_of_neg (by linarith) (neg_lt_zero.2 ?_)
    exact div_pos (Real.rpow_pos_of_pos n0 _) (by linarith)
  have B16 : baseN N ≤ 1 / 16 := by
    by_contra h
    push Not at h
    have := no_wide_cycle h B1 u0 huv hvu
    nlinarith
  generalize baseN N = B at *
  have uv : u < N * u := by nlinarith
  -- in base `B` all the domains are wide
  have wB : ∀ k, N * (ends B k).1 < (ends B k).2 := by
    intro k
    obtain ⟨h1, h2⟩ := cycle_in_ends B0 B1 u0 huv hvu k
    nlinarith
  have w2 : ∀ {c : ℝ}, 0 < c → ∀ k, N * (ends c k).1 < (ends c k).2 →
      2 * (ends c k).1 < (ends c k).2 := by
    intro c hc k h
    have := ends_nonneg hc k
    nlinarith
  constructor
  · intro H
    have wb : ∀ k, N * (ends b k).1 < (ends b k).2 := fun k =>
      (admissible_many hb hb1 N (by omega) k).1 (H (k+2) (by omega))
    by_contra hc
    push Not at hc
    obtain ⟨r, hr, e⟩ := ratio_exists B0 hc hb1
    obtain ⟨u', v', hu', h1, h2, h3, t1, t2⟩ := exists_wide_cycle B0 B1 fun k => w2 B0 k (wB k)
    obtain ⟨e1, e2⟩ := cycle_unique B0 B16 u0 huv hvu uv hu' h1 h2 (by linarith)
    have ev : Tendsto (fun i : ℕ => 2 * i) atTop atTop :=
      tendsto_atTop_mono (fun i => show i ≤ 2 * i by omega) tendsto_id
    have q1 := (t1.comp ev).const_mul (N * r)
    have q2 := t2.comp ev
    have := le_of_tendsto_of_tendsto' q1 q2 fun i => by
      obtain ⟨c1, c2⟩ := lo_compare B0 hb hb1 hr.le e i fun j _ =>
        one_le_right hb hb1 (w2 hb _ (wb _)).le
      have w := wb (2*i)
      rw [ends_even] at w
      have w' : N * lo b i < b ^ lo b i := w
      show N * r * (ends B (2*i)).1 ≤ (ends B (2*i)).2
      rw [ends_even]
      show N * r * lo B i ≤ B ^ lo B i
      nlinarith
    rw [← e1, ← e2] at this
    have : 0 < N * u := by positivity
    nlinarith
  · intro h
    have wb : ∀ i, N * lo b i < b ^ lo b i := by
      intro i
      have w := wB (2*i)
      rw [ends_even] at w
      have w' : N * lo B i < B ^ lo B i := w
      rcases h.lt_or_eq with h' | h'
      · obtain ⟨r, hr, e⟩ := ratio_exists hb h' B1
        obtain ⟨c1, c2⟩ := lo_compare hb B0 B1 hr.le e i fun j _ =>
          one_le_right B0 B1 (w2 B0 _ (wB _)).le
        have p := lo_nonneg hb i
        have : lo b i ≤ lo B i := by nlinarith
        nlinarith
      · rw [h']; exact w'
    intro k hk
    rcases Nat.lt_or_ge k 2 with h2 | h2
    · obtain rfl : k = 1 := by omega
      refine ⟨List.replicate N 0, List.length_replicate, (nval_neg_exists hb hb1.ne 0 _ ?_).2 ?_⟩
      · intro e
        have := congrArg List.length e
        rw [List.length_replicate, List.length_nil] at this; omega
      · rw [List.map_replicate, List.sum_replicate, nsmul_eq_mul]
        refine ⟨Real.logb b _, Real.rpow_logb hb hb1.ne ?_⟩
        exact mul_pos n0 (Real.rpow_pos_of_pos hb _)
    · obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
      refine (admissible_many hb hb1 N (by omega) j).2 ?_
      have w := wb j
      have a : (ends b j).1 ≤ (ends b (2*j)).1 := ends_mono hb hb1 (show j ≤ 2*j by omega)
      have c : (ends b (2*j)).2 ≤ (ends b j).2 := ends_anti hb hb1 (show j ≤ 2*j by omega)
      rw [ends_even] at a c
      have a' : (ends b j).1 ≤ lo b j := a
      have c' : b ^ lo b j ≤ (ends b j).2 := c
      nlinarith

/-- The second iterate `F (t) = b^(b^t)`. -/
theorem iter_second (b : ℝ) (m : Nat) (t : ℝ) :
    iter (fun t : ℝ => b ^ (b ^ t)) m t = Pr b (2*m) t := by
  induction m with
  | zero => rfl
  | succ m ih => show b ^ (b ^ iter (fun t : ℝ => b ^ (b ^ t)) m t) = _; rw [ih]; rfl

theorem even_strictMono (hb : 0 < b) (hb1 : b < 1) (m : Nat) : StrictMono (Pr b (2*m)) := by
  induction m with
  | zero => exact fun _ _ h => h
  | succ m ih =>
    intro s t h
    exact Real.rpow_lt_rpow_of_exponent_gt hb hb1 (Real.rpow_lt_rpow_of_exponent_gt hb hb1 (ih h))

theorem Pr_fixed {p : ℝ} (hp : b ^ p = p) (k : Nat) : Pr b k p = p := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Pr_succ, ih, hp]

/-- For `b ≤ 1/16` the even iterates tend to `v` from the points above `p`, and to `u` from the
points below `p`. -/
theorem even_tendsto (hb : 0 < b) (h16 : b ≤ 1 / 16) {p u v : ℝ} (hp : b ^ p = p) (hu : 0 < u)
    (huv : b ^ u = v) (hvu : b ^ v = u) (h : u < v) :
    (∀ t, p < t → Tendsto (fun m => Pr b (2*m) t) atTop (𝓝 v)) ∧
    (∀ t, t < p → Tendsto (fun m => Pr b (2*m) t) atTop (𝓝 u)) := by
  have hb1 : b < 1 := by linarith
  obtain ⟨h1, h2⟩ := fixed_in_cycle hb hb1 hp huv hvu h
  have hfv : b ^ (b ^ v) = v := by rw [hvu, huv]
  have st : ∀ m t, Pr b (2*(m+1)) t = b ^ (b ^ Pr b (2*m) t) := fun _ _ => rfl
  have cF : Continuous fun t : ℝ => b ^ (b ^ t) :=
    (Real.continuous_const_rpow hb.ne').comp (Real.continuous_const_rpow hb.ne')
  have fv : ∀ m, Pr b (2*m) v = v := by
    intro m
    induction m with
    | zero => rfl
    | succ m ih => rw [st, ih, hfv]
  have up : ∀ t, p < t → Tendsto (fun m => Pr b (2*m) t) atTop (𝓝 v) := by
    intro t ht
    -- an upper bound from the points above `v`
    have top : ∀ t, v ≤ t → Tendsto (fun m => Pr b (2*m) t) atTop (𝓝 v) := by
      intro t ht
      have ge : ∀ m, v ≤ Pr b (2*m) t := fun m => by
        have := (even_strictMono hb hb1 m).monotone ht
        rwa [fv] at this
      have an : Antitone fun m => Pr b (2*m) t := antitone_nat_of_succ_le fun m => by
        rw [st]
        rcases (ge m).lt_or_eq with c | c
        · exact (exp_exp_lt hb h16 hp huv hvu h2 c).le
        · rw [← c, hfv]
      have l := tendsto_atTop_ciInf an ⟨v, by rintro _ ⟨m, rfl⟩; exact ge m⟩
      generalize (⨅ m, Pr b (2*m) t) = q at l
      have q1 : v ≤ q := ge_of_tendsto' l ge
      have q2 : b ^ (b ^ q) = q :=
        tendsto_nhds_unique ((cF.tendsto q).comp l) ((tendsto_add_atTop_iff_nat 1).2 l)
      rcases q1.lt_or_eq with c | c
      · have := exp_exp_lt hb h16 hp huv hvu h2 c
        rw [q2] at this; exact absurd this (lt_irrefl _)
      · rwa [c]
    have T := top (max t v) (le_max_right _ _)
    rw [Metric.tendsto_atTop] at T ⊢
    intro e he
    obtain ⟨N, hN⟩ := T e he
    obtain ⟨N', hN'⟩ := even_iter_large hb h16 hp hu huv hvu ht he
    refine ⟨max N N', fun m hm => ?_⟩
    have a := hN m ((le_max_left _ _).trans hm)
    have c : v - e < Pr b (2*m) t := hN' m ((le_max_right _ _).trans hm)
    have d := (even_strictMono hb hb1 m).monotone (le_max_left t v)
    rw [Real.dist_eq, abs_lt] at a ⊢
    constructor <;> linarith
  refine ⟨up, fun t ht => ?_⟩
  have a := up (b ^ t) (by
    have := Real.rpow_lt_rpow_of_exponent_gt hb hb1 ht
    rwa [hp] at this)
  have v0 : v ≠ 0 := by linarith
  have c := (a.log v0).div_const (Real.log b)
  have e : Real.log v / Real.log b = u := by
    show Real.logb b v = u
    rw [← huv, Real.logb_rpow hb hb1.ne]
  rw [e] at c
  refine c.congr fun m => ?_
  show Real.logb b (Pr b (2*m) (b ^ t)) = _
  rw [Pr_shift, Pr_succ, Real.logb_rpow hb hb1.ne]

/-- Below `1/16` the deep levels forget the operands: for `x, y < p` the pair is admissible at
level `-2m` for all large `m`, and the value tends to `p`. -/
theorem forget_below (hb : 0 < b) (h1 : b ≠ 1) (h16 : b < 1 / 16) {p x y : ℝ} (hp : b ^ p = p)
    (hx : x < p) (hy : y < p) : ∃ (N : ℕ) (z : ℕ → ℝ),
      (∀ m, N ≤ m → RealM hb h1 (-((2*m : ℕ) : Int)) x y (z m)) ∧ Tendsto z atTop (𝓝 p) := by
  have hb1 : b < 1 := by linarith
  have wide : ∀ k, 2 * (ends b k).1 < (ends b k).2 := fun k =>
    (admissible_iff hb hb1 k).1 ((real_threshold hb hb1).2 h16.le (k+2) (by omega))
  obtain ⟨u, v, hu, huv, hvu, h2, _, _⟩ := exists_wide_cycle hb hb1 wide
  -- `2u < v`, because `v = 2u` only in base `1/16`
  have h2' : 2 * u < v := by
    refine lt_of_le_of_ne h2 fun e => ?_
    have a : u = 4 * u ^ 2 := by
      have := Real.rpow_mul hb.le u 2
      rw [huv, mul_comm u 2, e, hvu] at this
      rw [Real.rpow_two] at this
      rw [← e] at this; linarith
    have b4 : u = 1 / 4 := by
      have : u * (4 * u - 1) = 0 := by linarith
      rcases mul_eq_zero.1 this with c | c <;> linarith
    have c : b = 1 / 16 := by
      have : (b ^ u) ^ (4 : ℝ) = b := by
        rw [← Real.rpow_mul hb.le, b4]; norm_num
      rw [huv, ← e, b4] at this
      rw [← this]; norm_num
    linarith
  have uv : u < v := by linarith
  obtain ⟨p1, p2⟩ := fixed_in_cycle hb hb1 hp huv hvu uv
  obtain ⟨U, D⟩ := even_tendsto hb h16.le hp hu huv hvu uv
  have s := (D x hx).add (D y hy)
  have ev := (s.eventually (lt_mem_nhds (by linarith : u < u + u))).and
    (s.eventually (gt_mem_nhds (by linarith : u + u < v)))
  obtain ⟨N, hN⟩ := eventually_atTop.1 ev
  have ex : ∀ m, ∃ z, N + 1 ≤ m → Pr b (2*m) z = Pr b (2*m) x + Pr b (2*m) y := by
    intro m
    by_cases hm : N + 1 ≤ m
    · obtain ⟨a1, a2⟩ := hN m (by omega)
      obtain ⟨c1, c2⟩ := cycle_in_ends hb hb1 hu huv hvu (2*m-2)
      obtain ⟨z, hz⟩ := ends_subset_domain hb hb1 (2*m-2) _ (c1.trans a1) (a2.trans c2)
      rw [show 2*m-2+2 = 2*m by omega] at hz
      exact ⟨z, fun _ => hz⟩
    · exact ⟨0, fun h => absurd h hm⟩
  choose z hz using ex
  refine ⟨N+1, z, fun m hm => (real_neg_iff hb h1 (2*m) x y (z m)).2 (hz m hm), ?_⟩
  rw [Metric.tendsto_atTop]
  intro e he
  obtain ⟨N1, h1'⟩ := eventually_atTop.1 (((D (p - e) (by linarith)).eventually
    (gt_mem_nhds (by linarith : u < (3 * u) / 2))).and
      (s.eventually (lt_mem_nhds (by linarith : (3 * u) / 2 < u + u))))
  obtain ⟨N2, h2''⟩ := eventually_atTop.1 (((U (p + e) (by linarith)).eventually
    (lt_mem_nhds (by linarith : (2 * u + v) / 2 < v))).and
      (s.eventually (gt_mem_nhds (by linarith : u + u < (2 * u + v) / 2))))
  refine ⟨N + 1 + N1 + N2, fun m hm => ?_⟩
  have q := hz m (by omega)
  obtain ⟨c1, c2⟩ := h1' m (by omega)
  obtain ⟨c3, c4⟩ := h2'' m (by omega)
  have sm := even_strictMono hb hb1 m
  have r1 : p - e < z m := sm.lt_iff_lt.1 (by rw [q]; linarith)
  have r2 : z m < p + e := sm.lt_iff_lt.1 (by rw [q]; linarith)
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith

end Below

/-! ### The theorem of Koenigs, as far as it is needed -/

section Koenigs
open Filter Topology

/-- The linearization near an attracting fixed point `0`, with multiplier `ρ`, `0 < ρ < 1`. -/
theorem koenigs_local {f f' : ℝ → ℝ} {ρ : ℝ} (f0 : f 0 = 0) (hd : ∀ x, HasDerivAt f (f' x) x)
    (d0 : f' 0 = ρ) (dd : DifferentiableAt ℝ f' 0) (r0 : 0 < ρ) (r1 : ρ < 1) :
    ∃ (δ K : ℝ) (Ψ : ℝ → ℝ), 0 < δ ∧ 0 < K ∧ K * δ ≤ 1 / 2 ∧
      (∀ x, |x| ≤ δ → |f x| ≤ |x| ∧ Tendsto (fun m => iter f m x / ρ ^ m) atTop (𝓝 (Ψ x))) ∧
      ∀ s x y, s ≤ δ → |x| ≤ s → |y| ≤ s → |(Ψ y - Ψ x) - (y - x)| ≤ K * s * |y - x| := by
  -- the derivative differs from `ρ` by at most `C |x|`
  obtain ⟨C, C0, hC⟩ := dd.hasDerivAt.isBigO_sub.exists_pos
  rw [Asymptotics.IsBigOWith] at hC
  obtain ⟨δ0, hδ0, hC'⟩ := Metric.eventually_nhds_iff.1 hC
  have hC2 : ∀ x, |x| < δ0 → |f' x - ρ| ≤ C * |x| := by
    intro x hx
    have := hC' (show dist x 0 < δ0 by rwa [Real.dist_eq, sub_zero])
    rwa [d0, sub_zero, Real.norm_eq_abs, Real.norm_eq_abs] at this
  -- the rate `R`, with `R² < ρ`
  obtain ⟨R, hR1, hR2⟩ := exists_between (show ρ < Real.sqrt ρ from
    Real.lt_sqrt_of_sq_lt (by nlinarith))
  have R0 : 0 < R := by linarith
  have hR3 : R ^ 2 < ρ := (Real.lt_sqrt R0.le).1 hR2
  have R1 : R < 1 := by nlinarith
  obtain ⟨q, hq⟩ : ∃ q, q = R ^ 2 / ρ := ⟨_, rfl⟩
  have q0 : 0 < q := by rw [hq]; positivity
  have q1 : q < 1 := by rw [hq]; exact (div_lt_one r0).2 hR3
  obtain ⟨K, hK⟩ : ∃ K, K = C / ρ / (1 - q) := ⟨_, rfl⟩
  have K0 : 0 < K := by rw [hK]; have : 0 < 1 - q := by linarith
                        positivity
  obtain ⟨δ, hδ⟩ : ∃ δ, δ = min (δ0 / 2) (min ((R - ρ) / C) (1 / (2 * K))) := ⟨_, rfl⟩
  have δp : 0 < δ := by
    rw [hδ]; have : 0 < R - ρ := by linarith
    exact lt_min (by linarith) (lt_min (by positivity) (by positivity))
  have δ1 : δ < δ0 := by
    have : δ ≤ δ0 / 2 := by rw [hδ]; exact min_le_left _ _
    linarith
  have δ2 : C * δ ≤ R - ρ := by
    have : δ ≤ (R - ρ) / C := by rw [hδ]; exact (min_le_right _ _).trans (min_le_left _ _)
    have := (le_div_iff₀ C0).1 this
    linarith
  have δ3 : K * δ ≤ 1 / 2 := by
    have : δ ≤ 1 / (2 * K) := by rw [hδ]; exact (min_le_right _ _).trans (min_le_right _ _)
    have := (le_div_iff₀ (by positivity)).1 this
    linarith
  -- the nonlinear part is Lipschitz with a small constant
  have hh : ∀ s x y, s ≤ δ → |x| ≤ s → |y| ≤ s →
      |(f y - f x) - ρ * (y - x)| ≤ C * s * |y - x| := by
    intro s x y hs hx hy
    have := Convex.norm_image_sub_le_of_norm_hasDerivWithin_le (f := fun t => f t - ρ * t)
      (f' := fun t => f' t - ρ * 1) (C := C * s) (s := Set.Icc (-s) s) (x := x) (y := y)
      (fun t _ => ((hd t).sub ((hasDerivAt_id t).const_mul ρ)).hasDerivWithinAt)
      (fun t ht => by
        have ht' : |t| ≤ s := abs_le.2 ht
        rw [mul_one, Real.norm_eq_abs]
        exact (hC2 t (by linarith)).trans (mul_le_mul_of_nonneg_left ht' C0.le))
      (convex_Icc _ _) (abs_le.1 hx) (abs_le.1 hy)
    rw [Real.norm_eq_abs, Real.norm_eq_abs] at this
    rwa [show f y - f x - ρ * (y - x) = f y - ρ * y - (f x - ρ * x) by ring]
  have lip : ∀ x y, |x| ≤ δ → |y| ≤ δ → |f y - f x| ≤ R * |y - x| := by
    intro x y hx hy
    have a := hh δ x y le_rfl hx hy
    have b : |f y - f x| ≤ |(f y - f x) - ρ * (y - x)| + |ρ * (y - x)| := by
      have := abs_add_le ((f y - f x) - ρ * (y - x)) (ρ * (y - x))
      rwa [sub_add_cancel] at this
    rw [abs_mul, abs_of_pos r0] at b
    have := mul_le_mul_of_nonneg_right δ2 (abs_nonneg (y - x))
    linarith
  have sm : ∀ x, |x| ≤ δ → |f x| ≤ R * |x| := by
    intro x hx
    have := lip 0 x (by rw [abs_zero]; exact δp.le) hx
    rwa [f0, sub_zero, sub_zero] at this
  have it : ∀ m x, |x| ≤ δ → |iter f m x| ≤ R ^ m * |x| := by
    intro m
    induction m with
    | zero => intro x _; rw [pow_zero, one_mul]; exact le_rfl
    | succ m ih =>
      intro x hx
      have a := ih x hx
      have b : R ^ m * |x| ≤ |x| := mul_le_of_le_one_left (abs_nonneg x) (pow_le_one₀ R0.le R1.le)
      have c := sm (iter f m x) (a.trans (b.trans hx))
      show |f (iter f m x)| ≤ _
      rw [pow_succ', mul_assoc]
      exact c.trans (mul_le_mul_of_nonneg_left a R0.le)
  have it2 : ∀ m x y, |x| ≤ δ → |y| ≤ δ → |iter f m y - iter f m x| ≤ R ^ m * |y - x| := by
    intro m
    induction m with
    | zero => intro x y _ _; rw [pow_zero, one_mul]; exact le_rfl
    | succ m ih =>
      intro x y hx hy
      have small : ∀ x, |x| ≤ δ → |iter f m x| ≤ δ := fun x hx => (it m x hx).trans
        ((mul_le_of_le_one_left (abs_nonneg x) (pow_le_one₀ R0.le R1.le)).trans hx)
      show |f (iter f m y) - f (iter f m x)| ≤ _
      rw [pow_succ', mul_assoc]
      exact (lip _ _ (small x hx) (small y hy)).trans (mul_le_mul_of_nonneg_left (ih x y hx hy) R0.le)
  -- the quotients form a Cauchy sequence, with geometric steps
  have stp : ∀ s x y, s ≤ δ → |x| ≤ s → |y| ≤ s → ∀ m,
      dist (iter f m y / ρ ^ m - iter f m x / ρ ^ m)
        (iter f (m+1) y / ρ ^ (m+1) - iter f (m+1) x / ρ ^ (m+1)) ≤ C * s * |y - x| / ρ * q ^ m := by
    intro s x y hs hx hy m
    have s0 : 0 ≤ s := (abs_nonneg x).trans hx
    have pm : 0 < ρ ^ m := by positivity
    have Rm : R ^ m ≤ 1 := pow_le_one₀ R0.le R1.le
    have Rm0 : 0 < R ^ m := by positivity
    have a := hh (R ^ m * s) (iter f m x) (iter f m y)
      ((mul_le_of_le_one_left s0 Rm).trans hs)
      ((it m x (hx.trans hs)).trans (mul_le_mul_of_nonneg_left hx Rm0.le))
      ((it m y (hy.trans hs)).trans (mul_le_mul_of_nonneg_left hy Rm0.le))
    have b := it2 m x y (hx.trans hs) (hy.trans hs)
    have c := mul_le_mul_of_nonneg_left b (by positivity : 0 ≤ C * (R ^ m * s))
    rw [dist_comm, Real.dist_eq]
    have e : iter f (m+1) y / ρ ^ (m+1) - iter f (m+1) x / ρ ^ (m+1) -
        (iter f m y / ρ ^ m - iter f m x / ρ ^ m) =
        ((f (iter f m y) - f (iter f m x)) - ρ * (iter f m y - iter f m x)) / ρ ^ (m+1) := by
      show f (iter f m y) / ρ ^ (m+1) - f (iter f m x) / ρ ^ (m+1) - _ = _
      rw [pow_succ]; field_simp
    rw [e, abs_div, abs_of_pos (by positivity : 0 < ρ ^ (m+1)), div_le_iff₀ (by positivity)]
    refine (a.trans c).trans_eq ?_
    rw [hq, div_pow, pow_succ ρ m, ← pow_mul, mul_comm 2 m, pow_mul]
    field_simp
  have it0 : ∀ m, iter f m 0 = 0 := by
    intro m
    induction m with
    | zero => rfl
    | succ m ih => show f (iter f m 0) = 0; rw [ih, f0]
  have conv : ∀ x, |x| ≤ δ → ∃ L, Tendsto (fun m => iter f m x / ρ ^ m) atTop (𝓝 L) := by
    intro x hx
    have c := cauchySeq_of_le_geometric q _ q1 (stp δ 0 x le_rfl (by rw [abs_zero]; exact δp.le) hx)
    obtain ⟨L, hL⟩ := cauchySeq_tendsto_of_complete c
    refine ⟨L, hL.congr fun m => ?_⟩
    rw [it0, zero_div, sub_zero]
  choose Ψ hΨ using fun x : ℝ => show ∃ L, |x| ≤ δ →
      Tendsto (fun m => iter f m x / ρ ^ m) atTop (𝓝 L) from by
    by_cases hx : |x| ≤ δ
    · obtain ⟨L, hL⟩ := conv x hx; exact ⟨L, fun _ => hL⟩
    · exact ⟨0, fun h => absurd h hx⟩
  refine ⟨δ, K, Ψ, δp, K0, δ3, fun x hx => ⟨(sm x hx).trans
    (mul_le_of_le_one_left (abs_nonneg x) R1.le), hΨ x hx⟩, ?_⟩
  intro s x y hs hx hy
  have t := (hΨ y (hy.trans hs)).sub (hΨ x (hx.trans hs))
  have := dist_le_of_le_geometric_of_tendsto₀ q _ q1 (stp s x y hs hx hy) t
  rw [dist_comm, Real.dist_eq] at this
  have e : iter f 0 y / ρ ^ 0 - iter f 0 x / ρ ^ 0 = y - x := by
    show y / ρ ^ 0 - x / ρ ^ 0 = _
    rw [pow_zero, div_one, div_one]
  rw [e] at this
  refine this.trans_eq ?_
  rw [hK]; field_simp

/-- The linearization on a whole set `S` of points attracted by the fixed point `a`. -/
theorem koenigs {F F' : ℝ → ℝ} {a ρ : ℝ} {S : Set ℝ} (hF : StrictMono F) (Fa : F a = a)
    (hd : ∀ x, HasDerivAt F (F' x) x) (da : F' a = ρ) (dd : DifferentiableAt ℝ F' a)
    (r0 : 0 < ρ) (r1 : ρ < 1) (hS : IsOpen S) (haS : a ∈ S) (hFS : ∀ t ∈ S, F t ∈ S)
    (hT : ∀ t ∈ S, Tendsto (fun m => iter F m t) atTop (𝓝 a)) :
    ∃ ψ : ℝ → ℝ, (∀ t ∈ S, Tendsto (fun m => (iter F m t - a) / ρ ^ m) atTop (𝓝 (ψ t))) ∧
      StrictMonoOn ψ S ∧ ContinuousOn ψ S ∧ (∀ t ∈ S, ψ (F t) = ρ * ψ t) ∧ ψ a = 0 ∧
      ∃ δ K : ℝ, 0 < δ ∧ 0 < K ∧ ∀ d, |d| ≤ δ → a + d ∈ S ∧ |F (a + d) - a| ≤ |d| ∧
        |ψ (a + d) - d| ≤ K * |d| * |d| := by
  -- move the fixed point to `0`
  have tr : ∀ m d, iter (fun d => F (a + d) - a) m d = iter F m (a + d) - a := by
    intro m
    induction m with
    | zero => intro d; show d = a + d - a; ring
    | succ m ih =>
      intro d
      show F (a + iter (fun d => F (a + d) - a) m d) - a = F (iter F m (a + d)) - a
      rw [ih, add_sub_cancel]
  have hd' : ∀ x, HasDerivAt (fun d => F (a + d) - a) (F' (a + x)) x := fun x =>
    ((hd (a + x)).comp_const_add a x).sub_const a
  obtain ⟨δ, K, Ψ, δp, K0, δ3, h1, h2⟩ := koenigs_local (f := fun d => F (a + d) - a)
    (f' := fun d => F' (a + d)) (ρ := ρ) (by show F (a + 0) - a = 0; rw [add_zero, Fa, sub_self])
    hd' (by show F' (a + 0) = ρ; rw [add_zero, da])
    (by
      have : DifferentiableAt ℝ F' (a + 0) := by rwa [add_zero]
      exact (this.hasDerivAt.comp_const_add a 0).differentiableAt) r0 r1
  have im : ∀ m, StrictMono (iter F m) := by
    intro m
    induction m with
    | zero => exact fun _ _ h => h
    | succ m ih => exact fun _ _ h => hF (ih h)
  have ic : ∀ m, Continuous (iter F m) := by
    intro m
    induction m with
    | zero => exact continuous_id
    | succ m ih => exact (continuous_iff_continuousAt.2 fun x => (hd x).continuousAt).comp ih
  -- from a step `M` on, the orbit is in the small interval
  have key : ∀ M t, |iter F M t - a| ≤ δ →
      Tendsto (fun m => (iter F m t - a) / ρ ^ m) atTop (𝓝 (Ψ (iter F M t - a) / ρ ^ M)) := by
    intro M t h
    have := ((h1 _ h).2).div_const (ρ ^ M)
    refine (tendsto_add_atTop_iff_nat M).1 (this.congr fun m => ?_)
    rw [tr, add_sub_cancel, iter_add F m M t, div_div, ← pow_add]
  have ev : ∀ t ∈ S, ∃ M, |iter F M t - a| < δ := by
    intro t ht
    obtain ⟨M, hM⟩ := (Metric.tendsto_atTop.1 (hT t ht)) δ δp
    have := hM M le_rfl
    rw [Real.dist_eq] at this
    exact ⟨M, this⟩
  have ev' : ∀ t ∈ S, ∃ M, ∀ m, M ≤ m → |iter F m t - a| < δ := by
    intro t ht
    obtain ⟨M, hM⟩ := (Metric.tendsto_atTop.1 (hT t ht)) δ δp
    exact ⟨M, fun m hm => by have := hM m hm; rwa [Real.dist_eq] at this⟩
  choose ψ hψ using fun t : ℝ => show ∃ L, t ∈ S →
      Tendsto (fun m => (iter F m t - a) / ρ ^ m) atTop (𝓝 L) from by
    by_cases ht : t ∈ S
    · obtain ⟨M, hM⟩ := ev t ht; exact ⟨_, fun _ => key M t hM.le⟩
    · exact ⟨0, fun h => absurd h ht⟩
  have val : ∀ M, ∀ t ∈ S, |iter F M t - a| ≤ δ → ψ t = Ψ (iter F M t - a) / ρ ^ M :=
    fun M t ht h => tendsto_nhds_unique (hψ t ht) (key M t h)
  have Lip : ∀ x y, |x| ≤ δ → |y| ≤ δ → |(Ψ y - Ψ x) - (y - x)| ≤ 1 / 2 * |y - x| :=
    fun x y hx hy => (h2 δ x y le_rfl hx hy).trans
      (mul_le_mul_of_nonneg_right δ3 (abs_nonneg _))
  have FS : ∀ t ∈ S, Tendsto (fun m => (iter F m (F t) - a) / ρ ^ m) atTop (𝓝 (ρ * ψ t)) := by
    intro t ht
    have := ((tendsto_add_atTop_iff_nat 1).2 (hψ t ht)).const_mul ρ
    refine this.congr fun m => ?_
    rw [iter_add F m 1 t, pow_succ]
    show ρ * ((iter F m (F t) - a) / (ρ ^ m * ρ)) = _
    field_simp
  have Ψ0 : ψ a = 0 := by
    have e : ∀ m, iter F m a = a := by
      intro m
      induction m with
      | zero => rfl
      | succ m ih => show F (iter F m a) = a; rw [ih, Fa]
    refine tendsto_nhds_unique (hψ a haS) (tendsto_const_nhds.congr fun m => ?_)
    rw [e, sub_self, zero_div]
  obtain ⟨δS, δS0, hδS⟩ := Metric.isOpen_iff.1 hS a haS
  refine ⟨ψ, hψ, ?_, ?_, ?_, Ψ0, min δ (δS / 2), K, lt_min δp (by linarith), K0, ?_⟩
  · intro s hs t ht hst
    obtain ⟨M, hM⟩ := ev' s hs
    obtain ⟨M', hM'⟩ := ev' t ht
    have a1 := (hM (max M M') (le_max_left _ _)).le
    have a2 := (hM' (max M M') (le_max_right _ _)).le
    generalize max M M' = N at a1 a2
    rw [val N s hs a1, val N t ht a2]
    refine div_lt_div_of_pos_right ?_ (by positivity)
    have l := Lip _ _ a1 a2
    have o := im N hst
    rw [abs_of_pos (show 0 < iter F N t - a - (iter F N s - a) by linarith), abs_le] at l
    linarith [l.1]
  · intro t ht
    obtain ⟨M, hM⟩ := ev t ht
    have cΨ : ContinuousAt Ψ (iter F M t - a) := by
      rw [Metric.continuousAt_iff]
      intro e he
      refine ⟨min (e / 2) (δ - |iter F M t - a|), lt_min (by linarith) (by linarith), fun x hx => ?_⟩
      rw [Real.dist_eq] at hx ⊢
      have x1 := hx.trans_le (min_le_left _ _)
      have x2 := hx.trans_le (min_le_right _ _)
      have x3 : |x| ≤ δ := by
        have := abs_sub_abs_le_abs_sub x (iter F M t - a)
        linarith
      have l := Lip _ _ hM.le x3
      have := abs_sub_abs_le_abs_sub (Ψ x - Ψ (iter F M t - a)) (x - (iter F M t - a))
      linarith
    have c : ContinuousAt (fun s => Ψ (iter F M s - a) / ρ ^ M) t :=
      ((ContinuousAt.comp (f := fun s => iter F M s - a) (g := Ψ) cΨ
        ((ic M).continuousAt.sub continuousAt_const))).div_const _
    refine (c.congr ?_).continuousWithinAt
    have o : ∀ᶠ s in 𝓝 t, |iter F M s - a| < δ :=
      (((ic M).continuousAt.sub continuousAt_const).abs).eventually (gt_mem_nhds hM)
    filter_upwards [o, hS.mem_nhds ht] with s hs hs'
    exact (val M s hs' hs.le).symm
  · intro t ht
    exact tendsto_nhds_unique (hψ _ (hFS t ht)) (FS t ht)
  · intro d hd
    have d1 := hd.trans (min_le_left _ _)
    have d2 := hd.trans (min_le_right _ _)
    have mS : a + d ∈ S := hδS (by
      rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left]; linarith)
    refine ⟨mS, (h1 d d1).1, ?_⟩
    have e := val 0 (a + d) mS (by
      show |a + d - a| ≤ δ; rwa [add_sub_cancel_left])
    have e' : ψ (a + d) = Ψ d := by
      rw [e]; show Ψ (a + d - a) / ρ ^ 0 = Ψ d
      rw [add_sub_cancel_left, pow_zero, div_one]
    have z : Ψ 0 = 0 := by
      have e0 := val 0 a haS (by show |a - a| ≤ δ; rw [sub_self, abs_zero]; exact δp.le)
      have e1 : ψ a = Ψ (a - a) / ρ ^ 0 := e0
      rw [Ψ0, sub_self, pow_zero, div_one] at e1; exact e1.symm
    have := h2 |d| 0 d d1 (by rw [abs_zero]; exact abs_nonneg d) le_rfl
    rwa [z, sub_zero, sub_zero, ← e'] at this

end Koenigs

/-! ### The deep levels in base `1/16` (Section 8) -/

section Deep
open Filter Topology

/-- The second iterate in base `1/16`. -/
noncomputable def F16 (t : ℝ) : ℝ := (1/16 : ℝ) ^ ((1/16 : ℝ) ^ t)

theorem quarter_half : (1/16 : ℝ) ^ (1/4 : ℝ) = 1/2 ∧ (1/16 : ℝ) ^ (1/2 : ℝ) = 1/4 := by
  constructor
  · rw [show (1 / 16 : ℝ) = (1 / 2 : ℝ) ^ (4 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]
    norm_num
  · rw [show (1 / 16 : ℝ) = (1 / 4 : ℝ) ^ (2 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]
    norm_num

/-- Example: at the even levels `1/4 M(1/16,-2m) 1/4 = 1/2`, and at the odd ones
`1/2 M(1/16,-(2m+1)) 1/2 = 1/4`. -/
theorem sixteenth_example (h : (0 : ℝ) < 1/16) (h1 : (1/16 : ℝ) ≠ 1) (m : ℕ) :
    RealM h h1 (-((2*m : ℕ) : Int)) (1/4) (1/4) (1/2) ∧
    RealM h h1 (-((2*m+1 : ℕ) : Int)) (1/2) (1/2) (1/4) := by
  obtain ⟨q1, q2⟩ := quarter_half
  have a : ∀ m, Pr (1/16) (2*m) (1/4) = 1/4 := by
    intro m
    induction m with
    | zero => rfl
    | succ m ih => show (1/16 : ℝ) ^ ((1/16 : ℝ) ^ Pr (1/16) (2*m) (1/4)) = _; rw [ih, q1, q2]
  have c : ∀ m, Pr (1/16) (2*m) (1/2) = 1/2 := by
    intro m
    induction m with
    | zero => rfl
    | succ m ih => show (1/16 : ℝ) ^ ((1/16 : ℝ) ^ Pr (1/16) (2*m) (1/2)) = _; rw [ih, q2, q1]
  constructor
  · refine (real_neg_iff h h1 _ _ _ _).2 ?_
    show Pr (1/16) (2*m) (1/2) = Pr (1/16) (2*m) (1/4) + Pr (1/16) (2*m) (1/4)
    rw [a, c]; norm_num
  · refine (real_neg_iff h h1 _ _ _ _).2 ?_
    show Pr (1/16) (2*m+1) (1/4) = Pr (1/16) (2*m+1) (1/2) + Pr (1/16) (2*m+1) (1/2)
    rw [Pr_succ, Pr_succ, a, c, q1, q2]; norm_num

theorem sixteenth_deriv (t : ℝ) :
    HasDerivAt (fun t : ℝ => (1/16 : ℝ) ^ t) (Real.log (1/16) * (1/16 : ℝ) ^ t) t := by
  have e : (fun t : ℝ => (1/16 : ℝ) ^ t) = fun t => Real.exp (Real.log (1/16) * t) :=
    funext fun t => Real.rpow_def_of_pos (by norm_num) t
  have := ((hasDerivAt_id t).const_mul (Real.log (1/16))).exp
  rw [e, Real.rpow_def_of_pos (by norm_num) t]
  refine this.congr_deriv ?_
  simp only [id_eq]; ring

theorem F16_deriv (t : ℝ) : HasDerivAt F16
    (Real.log (1/16) ^ 2 * (1/16 : ℝ) ^ t * (1/16 : ℝ) ^ ((1/16 : ℝ) ^ t)) t := by
  have := HasDerivAt.comp t (sixteenth_deriv ((1/16 : ℝ) ^ t)) (sixteenth_deriv t)
  refine this.congr_deriv ?_
  ring

theorem F16_mono : StrictMono F16 := fun _ _ h =>
  Real.rpow_lt_rpow_of_exponent_gt (by norm_num) (by norm_num)
    (Real.rpow_lt_rpow_of_exponent_gt (by norm_num) (by norm_num) h)

/-- The two linearizations of `F16`: at `1/4`, on the points below `p`, and at `1/2`, on the
points above `p`. -/
theorem koenigs16 {p : ℝ} (hp : (1/16 : ℝ) ^ p = p) :
    (∃ ψ : ℝ → ℝ, (∀ t ∈ Set.Iio p, Tendsto (fun m => (iter F16 m t - 1/4) / rho ^ m) atTop (𝓝 (ψ t))) ∧
      StrictMonoOn ψ (Set.Iio p) ∧ ContinuousOn ψ (Set.Iio p) ∧
      (∀ t ∈ Set.Iio p, ψ (F16 t) = rho * ψ t) ∧ ψ (1/4) = 0 ∧
      ∃ δ K : ℝ, 0 < δ ∧ 0 < K ∧ ∀ d, |d| ≤ δ → 1/4 + d ∈ Set.Iio p ∧ |F16 (1/4 + d) - 1/4| ≤ |d| ∧
        |ψ (1/4 + d) - d| ≤ K * |d| * |d|) ∧
    (∃ ψ : ℝ → ℝ, (∀ t ∈ Set.Ioi p, Tendsto (fun m => (iter F16 m t - 1/2) / rho ^ m) atTop (𝓝 (ψ t))) ∧
      StrictMonoOn ψ (Set.Ioi p) ∧ ContinuousOn ψ (Set.Ioi p) ∧
      (∀ t ∈ Set.Ioi p, ψ (F16 t) = rho * ψ t) ∧ ψ (1/2) = 0 ∧
      ∃ δ K : ℝ, 0 < δ ∧ 0 < K ∧ ∀ d, |d| ≤ δ → 1/2 + d ∈ Set.Ioi p ∧ |F16 (1/2 + d) - 1/2| ≤ |d| ∧
        |ψ (1/2 + d) - d| ≤ K * |d| * |d|) := by
  have p0 : (0 : ℝ) < 1/16 := by norm_num
  have p1 : (1/16 : ℝ) < 1 := by norm_num
  obtain ⟨q1, q2⟩ := quarter_half
  obtain ⟨b1, b2⟩ := fixed_in_cycle p0 p1 hp q1 q2 (by norm_num)
  obtain ⟨U, D⟩ := even_tendsto p0 le_rfl hp (by norm_num) q1 q2 (by norm_num)
  have r := rho_bounds
  have it : ∀ m t, iter F16 m t = Pr (1/16) (2*m) t := iter_second (1/16)
  have Fp : F16 p = p := by show (1/16 : ℝ) ^ ((1/16 : ℝ) ^ p) = p; rw [hp, hp]
  have dd : ∀ t, DifferentiableAt ℝ (fun t : ℝ => Real.log (1/16) ^ 2 * (1/16 : ℝ) ^ t *
      (1/16 : ℝ) ^ ((1/16 : ℝ) ^ t)) t := by
    intro t
    have a : DifferentiableAt ℝ (fun t : ℝ => (1/16 : ℝ) ^ t) t :=
      (sixteenth_deriv t).differentiableAt
    exact (a.const_mul _).mul (F16_deriv t).differentiableAt
  constructor
  · refine koenigs F16_mono ?_ F16_deriv ?_ (dd _) (by linarith) (by linarith) isOpen_Iio b1 ?_ ?_
    · show (1/16 : ℝ) ^ ((1/16 : ℝ) ^ (1/4 : ℝ)) = 1/4; rw [q1, q2]
    · show Real.log (1/16) ^ 2 * (1/16 : ℝ) ^ (1/4 : ℝ) * (1/16 : ℝ) ^ ((1/16 : ℝ) ^ (1/4 : ℝ)) = rho
      rw [q1, q2, log_sixteenth]; unfold rho; ring
    · intro t ht; have := F16_mono ht; rwa [Fp] at this
    · intro t ht; exact (D t ht).congr fun m => (it m t).symm
  · refine koenigs F16_mono ?_ F16_deriv ?_ (dd _) (by linarith) (by linarith) isOpen_Ioi b2 ?_ ?_
    · show (1/16 : ℝ) ^ ((1/16 : ℝ) ^ (1/2 : ℝ)) = 1/2; rw [q2, q1]
    · show Real.log (1/16) ^ 2 * (1/16 : ℝ) ^ (1/2 : ℝ) * (1/16 : ℝ) ^ ((1/16 : ℝ) ^ (1/2 : ℝ)) = rho
      rw [q2, q1, log_sixteenth]; unfold rho; ring
    · intro t ht; have := F16_mono ht; rwa [Fp] at this
    · intro t ht; exact (U t ht).congr fun m => (it m t).symm

/-- `Ψ_α` and `Ψ_β`: the coordinates of Koenigs, as limits. -/
noncomputable def psiA (t : ℝ) : ℝ := limUnder atTop fun m => (iter F16 m t - 1/4) / rho ^ m
noncomputable def psiB (t : ℝ) : ℝ := limUnder atTop fun m => (iter F16 m t - 1/2) / rho ^ m

theorem psiA_spec {p : ℝ} (hp : (1/16 : ℝ) ^ p = p) :
    (∀ t < p, Tendsto (fun m => (iter F16 m t - 1/4) / rho ^ m) atTop (𝓝 (psiA t))) ∧
      StrictMonoOn psiA (Set.Iio p) ∧ ContinuousOn psiA (Set.Iio p) ∧
      (∀ t < p, psiA (F16 t) = rho * psiA t) ∧ psiA (1/4) = 0 ∧
      ∃ δ K : ℝ, 0 < δ ∧ 0 < K ∧ ∀ d, |d| ≤ δ → 1/4 + d < p ∧ |F16 (1/4 + d) - 1/4| ≤ |d| ∧
        |psiA (1/4 + d) - d| ≤ K * |d| * |d| := by
  obtain ⟨⟨ψ, h1, h2, h3, h4, h5, δ, K, h6, h7, h8⟩, _⟩ := koenigs16 hp
  have e : Set.EqOn psiA ψ (Set.Iio p) := fun t ht => (h1 t ht).limUnder_eq
  have q := (fixed_in_cycle (by norm_num) (by norm_num) hp quarter_half.1 quarter_half.2 (by norm_num)).1
  have m : ∀ t ∈ Set.Iio p, F16 t ∈ Set.Iio p := by
    intro t ht
    have := F16_mono ht
    rwa [show F16 p = p by show (1/16 : ℝ) ^ ((1/16 : ℝ) ^ p) = p; rw [hp, hp]] at this
  refine ⟨fun t ht => by rw [e ht]; exact h1 t ht, h2.congr e.symm, h3.congr e, ?_, ?_, δ, K, h6, h7, ?_⟩
  · intro t ht; rw [e ht, e (m t ht)]; exact h4 t ht
  · rw [e q]; exact h5
  · intro d hd
    obtain ⟨a, c, f⟩ := h8 d hd
    exact ⟨a, c, by rw [e a]; exact f⟩

theorem psiB_spec {p : ℝ} (hp : (1/16 : ℝ) ^ p = p) :
    (∀ t, p < t → Tendsto (fun m => (iter F16 m t - 1/2) / rho ^ m) atTop (𝓝 (psiB t))) ∧
      StrictMonoOn psiB (Set.Ioi p) ∧ ContinuousOn psiB (Set.Ioi p) ∧
      (∀ t, p < t → psiB (F16 t) = rho * psiB t) ∧ psiB (1/2) = 0 ∧
      ∃ δ K : ℝ, 0 < δ ∧ 0 < K ∧ ∀ d, |d| ≤ δ → p < 1/2 + d ∧ |F16 (1/2 + d) - 1/2| ≤ |d| ∧
        |psiB (1/2 + d) - d| ≤ K * |d| * |d| := by
  obtain ⟨_, ⟨ψ, h1, h2, h3, h4, h5, δ, K, h6, h7, h8⟩⟩ := koenigs16 hp
  have e : Set.EqOn psiB ψ (Set.Ioi p) := fun t ht => (h1 t ht).limUnder_eq
  have q := (fixed_in_cycle (by norm_num) (by norm_num) hp quarter_half.1 quarter_half.2 (by norm_num)).2
  have m : ∀ t ∈ Set.Ioi p, F16 t ∈ Set.Ioi p := by
    intro t ht
    have := F16_mono ht
    rwa [show F16 p = p by show (1/16 : ℝ) ^ ((1/16 : ℝ) ^ p) = p; rw [hp, hp]] at this
  refine ⟨fun t ht => by rw [e ht]; exact h1 t ht, h2.congr e.symm, h3.congr e, ?_, ?_, δ, K, h6, h7, ?_⟩
  · intro t ht; rw [e ht, e (m t ht)]; exact h4 t ht
  · rw [e q]; exact h5
  · intro d hd
    obtain ⟨a, c, f⟩ := h8 d hd
    exact ⟨a, c, by rw [e a]; exact f⟩

/-- The two functions have derivative 1 at their fixed points. -/
theorem psi_deriv {p : ℝ} (hp : (1/16 : ℝ) ^ p = p) :
    HasDerivAt psiA 1 (1/4) ∧ HasDerivAt psiB 1 (1/2) := by
  have g : ∀ (ψ : ℝ → ℝ) (a δ K : ℝ), ψ a = 0 → 0 < δ →
      (∀ d, |d| ≤ δ → |ψ (a + d) - d| ≤ K * |d| * |d|) → HasDerivAt ψ 1 a := by
    intro ψ a δ K h0 hδ h
    rw [hasDerivAt_iff_isLittleO_nhds_zero]
    have o : (fun d : ℝ => |d| * |d|) =o[𝓝 0] fun d => d := by
      have : (fun d : ℝ => d * |d|) =o[𝓝 0] fun d : ℝ => d * 1 := by
        refine (Asymptotics.isBigO_refl _ _).mul_isLittleO ?_
        rw [Asymptotics.isLittleO_one_iff]
        have := continuous_abs.tendsto (0 : ℝ)
        rwa [abs_zero] at this
      refine (Asymptotics.IsBigO.of_bound 1 (Eventually.of_forall fun d => ?_)).trans_isLittleO
        (this.trans_eventuallyEq (Eventually.of_forall fun d => mul_one d))
      rw [one_mul, norm_mul, norm_mul, norm_abs_eq_norm]
    refine Asymptotics.IsBigO.trans_isLittleO (Asymptotics.IsBigO.of_bound K ?_) o
    filter_upwards [Metric.ball_mem_nhds (0 : ℝ) hδ] with d hd
    rw [Metric.mem_ball, Real.dist_eq, sub_zero] at hd
    have := h d hd.le
    rw [h0, sub_zero, smul_eq_mul, mul_one, Real.norm_eq_abs, Real.norm_eq_abs, abs_mul, abs_abs,
      ← mul_assoc]
    exact this
  constructor
  · obtain ⟨_, _, _, _, h5, δ, K, h6, _, h8⟩ := psiA_spec hp
    exact g _ _ δ K h5 h6 fun d hd => (h8 d hd).2.2
  · obtain ⟨_, _, _, _, h5, δ, K, h6, _, h8⟩ := psiB_spec hp
    exact g _ _ δ K h5 h6 fun d hd => (h8 d hd).2.2

/-- `B = Ψ_β (1) / ρ`. -/
noncomputable def endB : ℝ := psiB 1 / rho

theorem F16_facts {p : ℝ} (hp : (1/16 : ℝ) ^ p = p) : 1/4 < p ∧ p < 1/2 ∧ F16 p = p ∧
    (∀ m, iter F16 m p = p) ∧ (∀ m, StrictMono (iter F16 m)) ∧ (∀ m, Continuous (iter F16 m)) ∧
    (∀ t, F16 t < 1) ∧ F16 (1/2) = 1/2 ∧ F16 (1/4) = 1/4 := by
  obtain ⟨q1, q2⟩ := quarter_half
  obtain ⟨b1, b2⟩ := fixed_in_cycle (by norm_num) (by norm_num) hp q1 q2 (by norm_num)
  have it : ∀ m, iter F16 m = Pr (1/16) (2*m) := fun m => funext (iter_second (1/16) m)
  refine ⟨b1, b2, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (1/16 : ℝ) ^ ((1/16 : ℝ) ^ p) = p; rw [hp, hp]
  · intro m; rw [it]; exact Pr_fixed hp _
  · intro m; rw [it]; exact even_strictMono (by norm_num) (by norm_num) m
  · intro m; rw [it]; exact iter_continuous (by norm_num) _
  · intro t
    exact Real.rpow_lt_one (by norm_num) (by norm_num) (Real.rpow_pos_of_pos (by norm_num) _)
  · show (1/16 : ℝ) ^ ((1/16 : ℝ) ^ (1/2 : ℝ)) = 1/2; rw [q2, q1]
  · show (1/16 : ℝ) ^ ((1/16 : ℝ) ^ (1/4 : ℝ)) = 1/4; rw [q1, q2]

theorem psi_iter {p : ℝ} (hp : (1/16 : ℝ) ^ p = p) (m : ℕ) :
    (∀ t < p, psiA (iter F16 m t) = rho ^ m * psiA t) ∧
    (∀ t, p < t → psiB (iter F16 m t) = rho ^ m * psiB t) := by
  obtain ⟨_, _, _, fp, im, _, _, _, _⟩ := F16_facts hp
  induction m with
  | zero => exact ⟨fun t _ => by rw [pow_zero, one_mul]; rfl, fun t _ => by rw [pow_zero, one_mul]; rfl⟩
  | succ m ih =>
    constructor
    · intro t ht
      have h : iter F16 m t < p := by have := im m ht; rwa [fp] at this
      show psiA (F16 (iter F16 m t)) = _
      rw [(psiA_spec hp).2.2.2.1 _ h, ih.1 t ht, pow_succ]; ring
    · intro t ht
      have h : p < iter F16 m t := by have := im m ht; rwa [fp] at this
      show psiB (F16 (iter F16 m t)) = _
      rw [(psiB_spec hp).2.2.2.1 _ h, ih.2 t ht, pow_succ]; ring

/-- `Ψ_β` is an increasing bijection of `(p, ∞)` onto `(-∞, B)`, and `Ψ_α → +∞` at `p`. -/
theorem psi_range {p : ℝ} (hp : (1/16 : ℝ) ^ p = p) :
    0 < endB ∧ Set.BijOn psiB (Set.Ioi p) (Set.Iio endB) ∧ Tendsto psiA (𝓝[<] p) atTop := by
  obtain ⟨b1, b2, Fp, fp, im, ic, F1, Fh, Fq⟩ := F16_facts hp
  obtain ⟨_, mB, cB, eB, zB, _⟩ := psiB_spec hp
  obtain ⟨_, mA, cA, eA, zA, _⟩ := psiA_spec hp
  obtain ⟨r0, r1⟩ := rho_bounds
  have rp : 0 < rho := by linarith
  have rl : rho < 1 := by linarith
  have big : ∀ M c : ℝ, 0 < c → ∃ j : ℕ, M * rho ^ j < c := by
    intro M c hc
    have t : Tendsto (fun j : ℕ => M * rho ^ j) atTop (𝓝 (M * 0)) :=
      (tendsto_pow_atTop_nhds_zero_of_lt_one rp.le rl).const_mul M
    rw [mul_zero] at t
    exact (t.eventually (gt_mem_nhds hc)).exists
  have p1 : p < 1 := by linarith
  have B0 : 0 < endB := by
    refine div_pos ?_ rp
    rw [← zB]; exact mB b2 p1 (by norm_num)
  refine ⟨B0, ⟨?_, mB.injOn, ?_⟩, ?_⟩
  · intro t ht
    have h : p < F16 t := by have := F16_mono ht; rwa [Fp] at this
    have := mB h p1 (F1 t)
    rw [eB t ht] at this
    show psiB t < psiB 1 / rho
    rw [lt_div_iff₀ rp]; linarith
  · intro s hs
    have hs' : s < endB := hs
    -- a point with a larger value
    obtain ⟨t2, h2, v2⟩ : ∃ t, p < t ∧ s < psiB t := by
      have c1 : Tendsto F16 atTop (𝓝 1) := by
        have := (Real.continuous_const_rpow (by norm_num : (1/16 : ℝ) ≠ 0)).tendsto 0 |>.comp
          (tendsto_rpow_atTop_of_base_lt_one (1/16) (by norm_num) (by norm_num))
        rwa [Real.rpow_zero] at this
      have c2 := ((cB.continuousAt (isOpen_Ioi.mem_nhds p1)).tendsto.comp c1).div_const rho
      obtain ⟨t, h1, h2⟩ := ((c2.eventually (lt_mem_nhds hs')).and (eventually_gt_atTop p)).exists
      refine ⟨t, h2, ?_⟩
      have h1' : s < psiB (F16 t) / rho := h1
      rwa [eB t h2, mul_div_cancel_left₀ _ rp.ne'] at h1'
    -- a point with a smaller value
    obtain ⟨t1, h1, v1⟩ : ∃ t, p < t ∧ psiB t < s := by
      obtain ⟨t0, g1, g2⟩ := exists_between b2
      have n0 : psiB t0 < 0 := by rw [← zB]; exact mB g1 b2 g2
      obtain ⟨j, hj⟩ := big (-s) (-psiB t0) (by linarith)
      have f2 : iter F16 j (1/2) = 1/2 := by
        clear hj
        induction j with
        | zero => rfl
        | succ j ih => show F16 (iter F16 j (1/2)) = 1/2; rw [ih, Fh]
      obtain ⟨t, ht, e⟩ := intermediate_value_Icc b2.le (ic j).continuousOn
        (show t0 ∈ Set.Icc _ _ from ⟨by rw [fp]; exact g1.le, by rw [f2]; exact g2.le⟩)
      have hpt : p < t := by
        rcases ht.1.lt_or_eq with c | c
        · exact c
        · rw [← c, fp] at e; linarith
      refine ⟨t, hpt, ?_⟩
      have := (psi_iter hp j).2 t hpt
      rw [e] at this
      have q : 0 < rho ^ j := by positivity
      nlinarith
    have h12 : t1 < t2 := (mB.lt_iff_lt h1 h2).1 (v1.trans v2)
    obtain ⟨t, ht, e⟩ := intermediate_value_Icc h12.le
      (cB.mono fun x hx => lt_of_lt_of_le h1 hx.1) (show s ∈ Set.Icc _ _ from ⟨v1.le, v2.le⟩)
    exact ⟨t, lt_of_lt_of_le h1 ht.1, e⟩
  · rw [tendsto_atTop]
    intro M
    obtain ⟨t0, g1, g2⟩ := exists_between b1
    have n0 : 0 < psiA t0 := by rw [← zA]; exact mA b1 g2 g1
    obtain ⟨j, hj⟩ := big M (psiA t0) n0
    have f2 : iter F16 j (1/4) = 1/4 := by
      clear hj
      induction j with
      | zero => rfl
      | succ j ih => show F16 (iter F16 j (1/4)) = 1/4; rw [ih, Fq]
    obtain ⟨t, ht, e⟩ := intermediate_value_Icc b1.le (ic j).continuousOn
      (show t0 ∈ Set.Icc _ _ from ⟨by rw [f2]; exact g1.le, by rw [fp]; exact g2.le⟩)
    have hpt : t < p := by
      rcases ht.2.lt_or_eq with c | c
      · exact c
      · rw [c, fp] at e; linarith
    have v := (psi_iter hp j).1 t hpt
    rw [e] at v
    have q : 0 < rho ^ j := by positivity
    have : M < psiA t := by
      by_contra h
      push Not at h
      nlinarith
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (lt_mem_nhds hpt)] with s hs hs'
    exact this.le.trans (mA hpt hs hs').le

/-- For `s > p`, `s` is a value of `P_{2m}` exactly when `Ψ_β (s) < ρ^m B`. -/
theorem mem_range_iff {p : ℝ} (hp : (1/16 : ℝ) ^ p = p) (m : ℕ) {s : ℝ} (hs : p < s) :
    ((∃ t, iter F16 m t = s) ↔ psiB s < rho ^ m * endB) ∧
      ∀ t, iter F16 m t = s ↔ p < t ∧ psiB t = psiB s / rho ^ m := by
  obtain ⟨_, _, _, fp, im, _, _, _, _⟩ := F16_facts hp
  obtain ⟨_, mB, _⟩ := psiB_spec hp
  obtain ⟨_, bij, _⟩ := psi_range hp
  have q : 0 < rho ^ m := by have := rho_bounds.1; have : 0 < rho := by linarith
                             positivity
  have up : ∀ t, p < t → p < iter F16 m t := fun t h => by have := im m h; rwa [fp] at this
  have key : ∀ t, iter F16 m t = s ↔ p < t ∧ psiB t = psiB s / rho ^ m := by
    intro t
    constructor
    · intro h
      have ht : p < t := (im m).lt_iff_lt.1 (by rw [fp, h]; exact hs)
      refine ⟨ht, ?_⟩
      rw [← h, (psi_iter hp m).2 t ht, mul_div_cancel_left₀ _ q.ne']
    · rintro ⟨ht, h⟩
      refine mB.injOn (up t ht) hs ?_
      rw [(psi_iter hp m).2 t ht, h, mul_div_cancel₀ _ q.ne']
  refine ⟨?_, key⟩
  constructor
  · rintro ⟨t, h⟩
    obtain ⟨ht, e⟩ := (key t).1 h
    have : psiB t < endB := bij.mapsTo ht
    rw [e, div_lt_iff₀ q] at this; linarith
  · intro h
    obtain ⟨t, ht, e⟩ := bij.surjOn (show psiB s / rho ^ m ∈ Set.Iio endB from by
      show psiB s / rho ^ m < endB; rw [div_lt_iff₀ q]; linarith)
    exact ⟨t, (key t).2 ⟨ht, e⟩⟩

theorem level_iter (h : (0 : ℝ) < 1/16) (h1 : (1/16 : ℝ) ≠ 1) (m : ℕ) (x y z : ℝ) :
    RealM h h1 (-((2*m : ℕ) : Int)) x y z ↔ iter F16 m z = iter F16 m x + iter F16 m y := by
  have it : ∀ t, iter F16 m t = Pr (1/16) (2*m) t := iter_second (1/16) m
  rw [it, it, it]; exact real_neg_iff h h1 (2*m) x y z

/-- The sum `s_m` of the coordinates at level `-2m`: it tends to `1/2`, and
`Ψ_β (s_m) / ρ^m → Ψ_α (x) + Ψ_α (y)`. -/
theorem sum_asymp {p x y : ℝ} (hp : (1/16 : ℝ) ^ p = p) (hx : x < p) (hy : y < p) :
    Tendsto (fun m => iter F16 m x + iter F16 m y) atTop (𝓝 (1/2)) ∧
    Tendsto (fun m => psiB (iter F16 m x + iter F16 m y) / rho ^ m) atTop (𝓝 (psiA x + psiA y)) := by
  obtain ⟨lA, _⟩ := psiA_spec hp
  obtain ⟨_, _, _, _, _, δ, K, δ0, K0, h8⟩ := psiB_spec hp
  obtain ⟨r0, r1⟩ := rho_bounds
  have rp : 0 < rho := by linarith
  have t0 : Tendsto (fun m : ℕ => rho ^ m) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one rp.le (by linarith)
  have q : Tendsto (fun m => (iter F16 m x + iter F16 m y - 1/2) / rho ^ m) atTop
      (𝓝 (psiA x + psiA y)) :=
    ((lA x hx).add (lA y hy)).congr fun m => by rw [← add_div]; congr 1; ring
  have z : Tendsto (fun m => iter F16 m x + iter F16 m y - 1/2) atTop (𝓝 0) := by
    have := q.mul t0
    rw [mul_zero] at this
    exact this.congr fun m => div_mul_cancel₀ _ (pow_pos rp m).ne'
  have a := z.abs
  rw [abs_zero] at a
  refine ⟨?_, ?_⟩
  · have := z.add_const (1/2); rw [zero_add] at this
    exact this.congr fun m => sub_add_cancel _ _
  · have err : Tendsto (fun m => psiB (iter F16 m x + iter F16 m y) / rho ^ m -
        (iter F16 m x + iter F16 m y - 1/2) / rho ^ m) atTop (𝓝 0) := by
      have bd := (a.const_mul K).mul q.abs
      rw [mul_zero, zero_mul] at bd
      refine squeeze_zero_norm' ?_ bd
      filter_upwards [a.eventually (gt_mem_nhds δ0)] with m hm
      have := (h8 _ hm.le).2.2
      rw [add_sub_cancel] at this
      rw [← sub_div, Real.norm_eq_abs, abs_div, abs_div, abs_of_pos (pow_pos rp m), ← mul_div_assoc]
      exact div_le_div_of_nonneg_right this (pow_pos rp m).le
    have := err.add q
    rw [zero_add] at this
    exact this.congr fun m => sub_add_cancel _ _

/-- Deep levels in base `1/16`, part (a), first half. If `x, y < p` and
`σ = Ψ_α (x) + Ψ_α (y) < B`, the pair is admissible at level `-2m` for all large `m`, and the
value tends to the number `t > p` with `Ψ_β (t) = σ`. -/
theorem deep_limit (h : (0 : ℝ) < 1/16) (h1 : (1/16 : ℝ) ≠ 1) {p x y : ℝ}
    (hp : (1/16 : ℝ) ^ p = p) (hx : x < p) (hy : y < p) (hs : psiA x + psiA y < endB) :
    ∃ t, p < t ∧ psiB t = psiA x + psiA y ∧ ∃ (N : ℕ) (z : ℕ → ℝ),
      (∀ m, N ≤ m → RealM h h1 (-((2*m : ℕ) : Int)) x y (z m)) ∧ Tendsto z atTop (𝓝 t) := by
  obtain ⟨_, b2, _⟩ := F16_facts hp
  obtain ⟨_, mB, _⟩ := psiB_spec hp
  obtain ⟨_, bij, _⟩ := psi_range hp
  obtain ⟨a1, a2⟩ := sum_asymp hp hx hy
  have rp : 0 < rho := by linarith [rho_bounds.1]
  obtain ⟨t, ht, et⟩ := bij.surjOn (show _ ∈ Set.Iio endB from hs)
  have ht' : p < t := ht
  refine ⟨t, ht, et, ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1
    ((a1.eventually (lt_mem_nhds b2)).and (a2.eventually (gt_mem_nhds hs)))
  have ex : ∀ m, ∃ z, N ≤ m → iter F16 m z = iter F16 m x + iter F16 m y := by
    intro m
    by_cases hm : N ≤ m
    · obtain ⟨c1, c2⟩ := hN m hm
      rw [div_lt_iff₀ (pow_pos rp m)] at c2
      obtain ⟨z, hz⟩ := (mem_range_iff hp m c1).1.2 (by linarith)
      exact ⟨z, fun _ => hz⟩
    · exact ⟨0, fun h => absurd h hm⟩
  choose z hz using ex
  refine ⟨N, z, fun m hm => (level_iter h h1 m x y _).2 (hz m hm), ?_⟩
  rw [tendsto_order]
  constructor
  · intro a ha
    have m1 : max a ((p + t) / 2) < t := max_lt ha (by linarith)
    have m2 : p < max a ((p + t) / 2) := lt_max_of_lt_right (by linarith)
    have v := mB m2 ht m1
    rw [et] at v
    filter_upwards [a2.eventually (lt_mem_nhds v), eventually_ge_atTop N] with m g1 g2
    obtain ⟨w1, w2⟩ := ((mem_range_iff hp m (hN m g2).1).2 (z m)).1 (hz m g2)
    rw [← w2] at g1
    exact (le_max_left _ _).trans_lt ((mB.lt_iff_lt m2 w1).1 g1)
  · intro a ha
    have m2 : p < a := ht'.trans ha
    have v := mB ht m2 ha
    rw [et] at v
    filter_upwards [a2.eventually (gt_mem_nhds v), eventually_ge_atTop N] with m g1 g2
    obtain ⟨w1, w2⟩ := ((mem_range_iff hp m (hN m g2).1).2 (z m)).1 (hz m g2)
    rw [← w2] at g1
    exact (mB.lt_iff_lt w1 m2).1 g1

/-- Part (a), second half: if `σ > B`, the pair is not admissible at level `-2m` for large `m`. -/
theorem deep_none (h : (0 : ℝ) < 1/16) (h1 : (1/16 : ℝ) ≠ 1) {p x y : ℝ}
    (hp : (1/16 : ℝ) ^ p = p) (hx : x < p) (hy : y < p) (hs : endB < psiA x + psiA y) :
    ∃ N : ℕ, ∀ m, N ≤ m → ¬ ∃ z, RealM h h1 (-((2*m : ℕ) : Int)) x y z := by
  obtain ⟨_, b2, _⟩ := F16_facts hp
  obtain ⟨a1, a2⟩ := sum_asymp hp hx hy
  have rp : 0 < rho := by linarith [rho_bounds.1]
  obtain ⟨N, hN⟩ := eventually_atTop.1
    ((a1.eventually (lt_mem_nhds b2)).and (a2.eventually (lt_mem_nhds hs)))
  refine ⟨N, fun m hm => ?_⟩
  rintro ⟨z, hz⟩
  obtain ⟨c1, c2⟩ := hN m hm
  have := (mem_range_iff hp m c1).1.1 ⟨z, (level_iter h h1 m x y z).1 hz⟩
  rw [lt_div_iff₀ (pow_pos rp m)] at c2
  linarith

/-- Part (b): if `x ≥ p`, the pair is not admissible at level `-2m` for large `m`. -/
theorem deep_above (h : (0 : ℝ) < 1/16) (h1 : (1/16 : ℝ) ≠ 1) {p x y : ℝ}
    (hp : (1/16 : ℝ) ^ p = p) (hx : p ≤ x) :
    ∃ N : ℕ, ∀ m, N ≤ m → ¬ ∃ z, RealM h h1 (-((2*m : ℕ) : Int)) x y z := by
  obtain ⟨b1, b2, _, fp, im, _, F1, _, _⟩ := F16_facts hp
  obtain ⟨U, D⟩ := even_tendsto h le_rfl hp (by norm_num) quarter_half.1 quarter_half.2 (by norm_num)
  have it : ∀ m t, iter F16 m t = Pr (1/16) (2*m) t := iter_second (1/16)
  have U1 : Tendsto (fun m => iter F16 m 1) atTop (𝓝 (1/2)) :=
    (U 1 (by linarith)).congr fun m => (it m 1).symm
  have low : ∀ᶠ m in atTop, 1/4 - (p - 1/4) / 3 < iter F16 m y := by
    rcases lt_or_ge y p with c | c
    · have := (D y c).congr fun m => (it m y).symm
      exact this.eventually (lt_mem_nhds (by linarith))
    · refine Eventually.of_forall fun m => ?_
      have := (im m).monotone c
      rw [fp] at this; linarith
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (low.and (U1.eventually (gt_mem_nhds (by linarith : (1/2 : ℝ) < 1/2 + (p - 1/4) / 3))))
  refine ⟨N+1, fun m hm => ?_⟩
  rintro ⟨z, hz⟩
  have e := (level_iter h h1 m x y z).1 hz
  obtain ⟨j, rfl⟩ : ∃ j, m = j + 1 := ⟨m - 1, by omega⟩
  have c1 := (hN (j+1) (by omega)).1
  have c2 := (hN j (by omega)).2
  have c3 := (im (j+1)).monotone hx
  rw [fp] at c3
  have c4 : iter F16 (j+1) z < iter F16 j 1 := by
    rw [iter_add F16 j 1 z]; exact im j (F1 z)
  linarith

theorem exp_lt_one_of_neg {x : ℝ} (h : x < 0) : Real.exp x < 1 := by
  rw [← Real.exp_zero]; exact Real.exp_lt_exp.2 h

/-- For `κ < 1`, `e^(κ (1 - e^(-x))) - 1 < κ x` near 0, and for `κ > 1` the opposite. -/
theorem second_order {κ : ℝ} (k0 : 0 < κ) (k1 : κ ≠ 1) : ∃ η : ℝ, 0 < η ∧ ∀ x, |x| ≤ η → x ≠ 0 →
    (κ < 1 → Real.exp (κ * (1 - Real.exp (-x))) - 1 < κ * x) ∧
    (1 < κ → κ * x < Real.exp (κ * (1 - Real.exp (-x))) - 1) := by
  obtain ⟨g, hg⟩ : ∃ g : ℝ → ℝ, g = fun x => Real.exp (κ * (1 - Real.exp (-x))) - 1 - κ * x := ⟨_, rfl⟩
  have d : ∀ x, HasDerivAt g (κ * (Real.exp (κ * (1 - Real.exp (-x)) - x) - 1)) x := by
    intro x
    rw [hg]
    have := ((((hasDerivAt_const x (1 : ℝ)).sub (hasDerivAt_neg x).exp).const_mul κ).exp.sub_const 1).sub
      ((hasDerivAt_id x).const_mul κ)
    refine this.congr_deriv ?_
    simp only [Pi.sub_apply]
    rw [sub_eq_add_neg (κ * _) x, Real.exp_add]; ring
  have gc : Continuous g := continuous_iff_continuousAt.2 fun x => (d x).continuousAt
  have g0 : g 0 = 0 := by rw [hg]; simp
  have sgn : ∀ x, g x < 0 → Real.exp (κ * (1 - Real.exp (-x))) - 1 < κ * x := by
    intro x h; rw [hg] at h; linarith
  have sgn' : ∀ x, 0 < g x → κ * x < Real.exp (κ * (1 - Real.exp (-x))) - 1 := by
    intro x h; rw [hg] at h; linarith
  rcases lt_or_gt_of_ne k1 with hk | hk
  · -- `κ < 1`
    obtain ⟨T, hT⟩ : ∃ T, T = 1 / κ - 1 := ⟨_, rfl⟩
    have T0 : 0 < T := by rw [hT]; have := (one_lt_div k0).2 hk; linarith
    have T1 : κ * (1 + T) = 1 := by rw [hT]; field_simp; ring
    refine ⟨T / (1 + T), by positivity, fun x hx hx0 => ⟨fun _ => ?_, fun h => by linarith⟩⟩
    refine sgn x ?_
    rcases lt_or_gt_of_ne hx0 with c | c
    · have m : StrictMonoOn g (Set.Icc x 0) := by
        refine strictMonoOn_of_deriv_pos (convex_Icc _ _) gc.continuousOn fun t ht => ?_
        rw [interior_Icc] at ht
        rw [(d t).deriv]
        refine mul_pos k0 (sub_pos.2 (Real.one_lt_exp_iff.2 ?_))
        have t1 : -t * (1 + T) < T := by
          have : -t < T / (1 + T) := by
            rw [abs_of_neg c] at hx; linarith [ht.1]
          exact (lt_div_iff₀ (by linarith)).1 this
        -- strict version of the bound for the exponential
        have e2 : Real.exp (-t) - 1 < -t * (1 + T) := by
          have e3 := Real.add_one_lt_exp (show t ≠ 0 from ht.2.ne)
          have e4 : Real.exp t * Real.exp (-t) = 1 := by
            rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
          have e5 := Real.exp_pos (-t)
          have ht2 : t < 0 := ht.2
          have t2 : -t < 1 := by nlinarith
          have e6 : (t + 1) * Real.exp (-t) < 1 := by nlinarith
          have e7 : 1 ≤ (t + 1) * (1 + -t * (1 + T)) := by nlinarith
          have := lt_of_mul_lt_mul_left (e6.trans_le e7) (by linarith)
          linarith
        have := mul_lt_mul_of_pos_left e2 k0
        nlinarith
      have := m (Set.left_mem_Icc.2 c.le) (Set.right_mem_Icc.2 c.le) c
      rwa [g0] at this
    · have m : StrictAntiOn g (Set.Icc 0 x) := by
        refine strictAntiOn_of_deriv_neg (convex_Icc _ _) gc.continuousOn fun t ht => ?_
        rw [interior_Icc] at ht
        rw [(d t).deriv]
        refine mul_neg_of_pos_of_neg k0 (sub_neg.2 (exp_lt_one_of_neg ?_))
        have := Real.add_one_le_exp (-t)
        nlinarith [ht.1]
      have := m (Set.left_mem_Icc.2 c.le) (Set.right_mem_Icc.2 c.le) c
      rwa [g0] at this
  · -- `κ > 1`
    refine ⟨κ - 1, by linarith, fun x hx hx0 => ⟨fun h => by linarith, fun _ => ?_⟩⟩
    refine sgn' x ?_
    rcases lt_or_gt_of_ne hx0 with c | c
    · have m : StrictAntiOn g (Set.Icc x 0) := by
        refine strictAntiOn_of_deriv_neg (convex_Icc _ _) gc.continuousOn fun t ht => ?_
        rw [interior_Icc] at ht
        rw [(d t).deriv]
        refine mul_neg_of_pos_of_neg k0 (sub_neg.2 (exp_lt_one_of_neg ?_))
        have := Real.add_one_le_exp (-t)
        nlinarith [ht.2]
      have := m (Set.left_mem_Icc.2 c.le) (Set.right_mem_Icc.2 c.le) c
      rwa [g0] at this
    · have m : StrictMonoOn g (Set.Icc 0 x) := by
        refine strictMonoOn_of_deriv_pos (convex_Icc _ _) gc.continuousOn fun t ht => ?_
        rw [interior_Icc] at ht
        rw [(d t).deriv]
        refine mul_pos k0 (sub_pos.2 (Real.one_lt_exp_iff.2 ?_))
        have t1 : t < κ - 1 := by rw [abs_of_pos c] at hx; linarith [ht.2]
        have t0 : 0 < t := ht.1
        have e3 := Real.add_one_le_exp t
        have e4 : Real.exp t * Real.exp (-t) = 1 := by
          rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
        have e5 := Real.exp_pos (-t)
        have e6 : (1 + t) * Real.exp (-t) ≤ 1 := by nlinarith
        have e7 : t ≤ (1 + t) * (1 - Real.exp (-t)) := by linarith
        have e8 : 0 < 1 - Real.exp (-t) := by nlinarith
        have : (1 + t) * (1 - Real.exp (-t)) < κ * (1 - Real.exp (-t)) :=
          mul_lt_mul_of_pos_right (by linarith) e8
        linarith
      have := m (Set.left_mem_Icc.2 c.le) (Set.right_mem_Icc.2 c.le) c
      rwa [g0] at this

/-- Near the fixed points, `Ψ_β (1/2 + d) ≤ d` and `d ≤ Ψ_α (1/4 + d)`, with equality only for
`d = 0`. -/
theorem psi_second_order {p : ℝ} (hp : (1/16 : ℝ) ^ p = p) : ∃ η : ℝ, 0 < η ∧ ∀ d, |d| ≤ η →
    d ≠ 0 → psiB (1/2 + d) < d ∧ d < psiA (1/4 + d) := by
  have l1 := Real.log_two_gt_d9
  have l2 := Real.log_two_lt_d9
  obtain ⟨q1, q2⟩ := quarter_half
  obtain ⟨lA, _, _, _, _, δ1, _, δ10, _, h1⟩ := psiA_spec hp
  obtain ⟨lB, _, _, _, _, δ2, _, δ20, _, h2⟩ := psiB_spec hp
  have rp : 0 < rho := by linarith [rho_bounds.1]
  obtain ⟨η1, η10, g1⟩ := second_order (κ := Real.log 2) (by linarith) (by linarith)
  obtain ⟨η2, η20, g2⟩ := second_order (κ := 2 * Real.log 2) (by linarith) (by linarith)
  have FB : ∀ d, F16 (1/2 + d) - 1/2 =
      1/2 * (Real.exp (Real.log 2 * (1 - Real.exp (-(4 * Real.log 2 * d)))) - 1) := by
    intro d
    have e1 : (1/16 : ℝ) ^ (1/2 + d) = 1/4 * Real.exp (-(4 * Real.log 2 * d)) := by
      rw [Real.rpow_add (by norm_num), q2, rpow16 d]
    have e : (1/2 : ℝ) = Real.exp (-Real.log 2) := by
      rw [Real.exp_neg, Real.exp_log two_pos]; norm_num
    have : F16 (1/2 + d) = 1/2 * Real.exp (Real.log 2 * (1 - Real.exp (-(4 * Real.log 2 * d)))) := by
      show (1/16 : ℝ) ^ ((1/16 : ℝ) ^ (1/2 + d)) = _
      rw [e1, rpow16]
      conv_rhs => rw [e]
      rw [← Real.exp_add]; congr 1; ring
    rw [this]; ring
  have FA : ∀ d, F16 (1/4 + d) - 1/4 =
      1/4 * (Real.exp (2 * Real.log 2 * (1 - Real.exp (-(4 * Real.log 2 * d)))) - 1) := by
    intro d
    have e1 : (1/16 : ℝ) ^ (1/4 + d) = 1/2 * Real.exp (-(4 * Real.log 2 * d)) := by
      rw [Real.rpow_add (by norm_num), q1, rpow16 d]
    have e : (1/4 : ℝ) = Real.exp (-(2 * Real.log 2)) := by
      rw [Real.exp_neg, two_mul, Real.exp_add, Real.exp_log two_pos]; norm_num
    have : F16 (1/4 + d) = 1/4 * Real.exp (2 * Real.log 2 * (1 - Real.exp (-(4 * Real.log 2 * d)))) := by
      show (1/16 : ℝ) ^ ((1/16 : ℝ) ^ (1/4 + d)) = _
      rw [e1, rpow16]
      conv_rhs => rw [e]
      rw [← Real.exp_add]; congr 1; ring
    rw [this]; ring
  obtain ⟨η, hη⟩ : ∃ η, η = min (min δ1 δ2) (min (η1 / 4) (η2 / 4)) := ⟨_, rfl⟩
  have o1 : η ≤ δ1 := by rw [hη]; exact (min_le_left _ _).trans (min_le_left _ _)
  have o2 : η ≤ δ2 := by rw [hη]; exact (min_le_left _ _).trans (min_le_right _ _)
  have o3 : η ≤ η1 / 4 := by rw [hη]; exact (min_le_right _ _).trans (min_le_left _ _)
  have o4 : η ≤ η2 / 4 := by rw [hη]; exact (min_le_right _ _).trans (min_le_right _ _)
  have xb : ∀ d, |d| ≤ η → |4 * Real.log 2 * d| ≤ η1 ∧ |4 * Real.log 2 * d| ≤ η2 := by
    intro d hd
    have : |4 * Real.log 2 * d| = 4 * Real.log 2 * |d| := by
      rw [abs_mul, abs_of_pos (by linarith : 0 < 4 * Real.log 2)]
    rw [this]
    have := abs_nonneg d
    constructor <;> nlinarith
  have xn : ∀ d, d ≠ 0 → 4 * Real.log 2 * d ≠ 0 := fun d hd => mul_ne_zero (by linarith) hd
  have sB : ∀ d, |d| ≤ η → d ≠ 0 → F16 (1/2 + d) - 1/2 < rho * d := by
    intro d hd h0
    have := (g1 _ (xb d hd).1 (xn d h0)).1 (by linarith)
    rw [FB]; unfold rho; nlinarith
  have sA : ∀ d, |d| ≤ η → d ≠ 0 → rho * d < F16 (1/4 + d) - 1/4 := by
    intro d hd h0
    have := (g2 _ (xb d hd).2 (xn d h0)).2 (by linarith)
    rw [FA]; unfold rho; nlinarith
  have wB : ∀ d, |d| ≤ η → F16 (1/2 + d) - 1/2 ≤ rho * d := by
    intro d hd
    rcases eq_or_ne d 0 with rfl | h0
    · rw [add_zero, mul_zero, (F16_facts hp).2.2.2.2.2.2.2.1, sub_self]
    · exact (sB d hd h0).le
  have wA : ∀ d, |d| ≤ η → rho * d ≤ F16 (1/4 + d) - 1/4 := by
    intro d hd
    rcases eq_or_ne d 0 with rfl | h0
    · rw [add_zero, mul_zero, (F16_facts hp).2.2.2.2.2.2.2.2, sub_self]
    · exact (sA d hd h0).le
  -- the first step bounds the limit
  have cB : ∀ d, |d| ≤ η → ∀ m, |iter F16 m (1/2 + d) - 1/2| ≤ η ∧
      iter F16 (m+1) (1/2 + d) - 1/2 ≤ rho ^ m * (F16 (1/2 + d) - 1/2) := by
    intro d hd m
    induction m with
    | zero =>
      refine ⟨by show |1/2 + d - 1/2| ≤ η; rwa [add_sub_cancel_left], ?_⟩
      rw [pow_zero, one_mul]; exact le_rfl
    | succ m ih =>
      have a := (h2 _ (ih.1.trans o2)).2.1
      rw [add_sub_cancel] at a
      have a' : |iter F16 (m+1) (1/2 + d) - 1/2| ≤ η := a.trans ih.1
      refine ⟨a', ?_⟩
      have w := wB _ a'
      rw [add_sub_cancel] at w
      show F16 (iter F16 (m+1) (1/2 + d)) - 1/2 ≤ _
      rw [pow_succ]
      have := mul_le_mul_of_nonneg_left ih.2 rp.le
      linarith
  have cA : ∀ d, |d| ≤ η → ∀ m, |iter F16 m (1/4 + d) - 1/4| ≤ η ∧
      rho ^ m * (F16 (1/4 + d) - 1/4) ≤ iter F16 (m+1) (1/4 + d) - 1/4 := by
    intro d hd m
    induction m with
    | zero =>
      refine ⟨by show |1/4 + d - 1/4| ≤ η; rwa [add_sub_cancel_left], ?_⟩
      rw [pow_zero, one_mul]; exact le_rfl
    | succ m ih =>
      have a := (h1 _ (ih.1.trans o1)).2.1
      rw [add_sub_cancel] at a
      have a' : |iter F16 (m+1) (1/4 + d) - 1/4| ≤ η := a.trans ih.1
      refine ⟨a', ?_⟩
      have w := wA _ a'
      rw [add_sub_cancel] at w
      show _ ≤ F16 (iter F16 (m+1) (1/4 + d)) - 1/4
      rw [pow_succ]
      have := mul_le_mul_of_nonneg_left ih.2 rp.le
      linarith
  refine ⟨η, by rw [hη]; exact lt_min (lt_min δ10 δ20) (lt_min (by linarith) (by linarith)),
    fun d hd h0 => ⟨?_, ?_⟩⟩
  · have t := (tendsto_add_atTop_iff_nat 1).2 (lB _ (h2 d (hd.trans o2)).1)
    have := le_of_tendsto' (b := (F16 (1/2 + d) - 1/2) / rho) t fun m => by
      rw [div_le_div_iff₀ (pow_pos rp _) rp, pow_succ]
      have := mul_le_mul_of_nonneg_right (cB d hd m).2 rp.le
      linarith
    refine this.trans_lt ?_
    rw [div_lt_iff₀ rp]; linarith [sB d hd h0]
  · have t := (tendsto_add_atTop_iff_nat 1).2 (lA _ (h1 d (hd.trans o1)).1)
    have := ge_of_tendsto' (b := (F16 (1/4 + d) - 1/4) / rho) t fun m => by
      rw [div_le_div_iff₀ rp (pow_pos rp _), pow_succ]
      have := mul_le_mul_of_nonneg_right (cA d hd m).2 rp.le
      linarith
    refine lt_of_lt_of_le ?_ this
    rw [lt_div_iff₀ rp]; linarith [sA d hd h0]

/-- Part (c): if `σ = B`, the pair is admissible at level `-2m` for all large `m`, and the value
tends to `+∞`. -/
theorem deep_critical (h : (0 : ℝ) < 1/16) (h1 : (1/16 : ℝ) ≠ 1) {p x y : ℝ}
    (hp : (1/16 : ℝ) ^ p = p) (hx : x < p) (hy : y < p) (hs : psiA x + psiA y = endB) :
    ∃ (N : ℕ) (z : ℕ → ℝ),
      (∀ m, N ≤ m → RealM h h1 (-((2*m : ℕ) : Int)) x y (z m)) ∧ Tendsto z atTop atTop := by
  obtain ⟨_, b2, _⟩ := F16_facts hp
  obtain ⟨_, mB, _, _, zB, _⟩ := psiB_spec hp
  obtain ⟨lA, _, _, _, zA, _⟩ := psiA_spec hp
  obtain ⟨B0, bij, _⟩ := psi_range hp
  obtain ⟨a1, a2⟩ := sum_asymp hp hx hy
  have rp : 0 < rho := by linarith [rho_bounds.1]
  obtain ⟨η, η0, so⟩ := psi_second_order hp
  have t0 : Tendsto (fun m : ℕ => rho ^ m) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one rp.le (by linarith [rho_bounds.2])
  have sm : ∀ t < p, Tendsto (fun m => |iter F16 m t - 1/4|) atTop (𝓝 0) := by
    intro t ht
    have := ((lA t ht).mul t0).abs
    rw [mul_zero, abs_zero] at this
    exact this.congr fun m => by rw [div_mul_cancel₀ _ (pow_pos rp m).ne']
  obtain ⟨N, hN⟩ := eventually_atTop.1 ((a1.eventually (lt_mem_nhds b2)).and
    (((sm x hx).eventually (gt_mem_nhds (half_pos η0))).and
      ((sm y hy).eventually (gt_mem_nhds (half_pos η0)))))
  have ex : ∀ m, ∃ z, N ≤ m → iter F16 m z = iter F16 m x + iter F16 m y := by
    intro m
    by_cases hm : N ≤ m
    · obtain ⟨c1, c2, c3⟩ := hN m hm
      suffices psiB (iter F16 m x + iter F16 m y) < rho ^ m * endB by
        obtain ⟨z, hz⟩ := (mem_range_iff hp m c1).1.2 this
        exact ⟨z, fun _ => hz⟩
      have q : rho ^ m * endB = psiA (iter F16 m x) + psiA (iter F16 m y) := by
        rw [(psi_iter hp m).1 x hx, (psi_iter hp m).1 y hy, ← hs]; ring
      have q0 : 0 < rho ^ m * endB := mul_pos (pow_pos rp m) B0
      rw [q] at q0 ⊢
      obtain ⟨d, hd⟩ : ∃ d, d = iter F16 m x - 1/4 := ⟨_, rfl⟩
      obtain ⟨e, he⟩ : ∃ e, e = iter F16 m y - 1/4 := ⟨_, rfl⟩
      rw [← hd] at c2
      rw [← he] at c3
      rw [show iter F16 m x = 1/4 + d by rw [hd]; ring,
        show iter F16 m y = 1/4 + e by rw [he]; ring] at q0 ⊢
      rw [show 1/4 + d + (1/4 + e) = 1/2 + (d + e) by ring]
      have wA : ∀ d, |d| < η / 2 → d ≤ psiA (1/4 + d) := by
        intro d hd
        rcases eq_or_ne d 0 with rfl | h0
        · rw [add_zero, zA]
        · exact (so d (by linarith) h0).2.le
      have de : |d + e| ≤ η := (abs_add_le d e).trans (by linarith)
      rcases eq_or_ne (d + e) 0 with h0 | h0
      · rw [h0, add_zero, zB]; exact q0
      · linarith [(so (d+e) de h0).1, wA d c2, wA e c3]
    · exact ⟨0, fun h => absurd h hm⟩
  choose z hz using ex
  refine ⟨N, z, fun m hm => (level_iter h h1 m x y _).2 (hz m hm), ?_⟩
  rw [tendsto_atTop]
  intro M
  have m2 : p < max M (p + 1) := lt_max_of_lt_right (by linarith)
  have v : psiB (max M (p + 1)) < endB := bij.mapsTo m2
  rw [hs] at a2
  filter_upwards [a2.eventually (lt_mem_nhds v), eventually_ge_atTop N] with m g1 g2
  obtain ⟨w1, w2⟩ := ((mem_range_iff hp m (hN m g2).1).2 (z m)).1 (hz m g2)
  rw [← w2] at g1
  exact (le_max_left _ _).trans ((mB.lt_iff_lt m2 w1).1 g1).le

/-- The odd levels: for `x, y > p` and `τ = Ψ_α (b^x) + Ψ_α (b^y)`, with `b = 1/16`, the value at
level `-(2m+1)` tends to `log_b t` with `Ψ_β (t) = τ`, a number below `p`, if `τ < B`, and to
`-∞` if `τ = B`. -/
theorem deep_odd (h : (0 : ℝ) < 1/16) (h1 : (1/16 : ℝ) ≠ 1) {p x y : ℝ}
    (hp : (1/16 : ℝ) ^ p = p) (hx : p < x) (hy : p < y) :
    (psiA ((1/16 : ℝ) ^ x) + psiA ((1/16 : ℝ) ^ y) < endB →
      ∃ t, p < t ∧ psiB t = psiA ((1/16 : ℝ) ^ x) + psiA ((1/16 : ℝ) ^ y) ∧
        Real.logb (1/16) t < p ∧ ∃ (N : ℕ) (z : ℕ → ℝ),
        (∀ m, N ≤ m → RealM h h1 (-((2*m+1 : ℕ) : Int)) x y (z m)) ∧
          Tendsto z atTop (𝓝 (Real.logb (1/16) t))) ∧
    (psiA ((1/16 : ℝ) ^ x) + psiA ((1/16 : ℝ) ^ y) = endB → ∃ (N : ℕ) (z : ℕ → ℝ),
        (∀ m, N ≤ m → RealM h h1 (-((2*m+1 : ℕ) : Int)) x y (z m)) ∧ Tendsto z atTop atBot) := by
  have l1 : (1/16 : ℝ) < 1 := by norm_num
  have p0 : 0 < p := by rw [← hp]; exact Real.rpow_pos_of_pos h p
  have dn : ∀ x, p < x → (1/16 : ℝ) ^ x < p := fun x hx => by
    have := Real.rpow_lt_rpow_of_exponent_gt h l1 hx
    rwa [hp] at this
  have step : ∀ m w, 0 < w → RealM h h1 (-((2*m : ℕ) : Int)) ((1/16 : ℝ) ^ x) ((1/16 : ℝ) ^ y) w →
      RealM h h1 (-((2*m+1 : ℕ) : Int)) x y (Real.logb (1/16) w) := by
    intro m w hw hr
    have a : Pr (1/16) (2*m) w = Pr (1/16) (2*m) ((1/16 : ℝ) ^ x) + Pr (1/16) (2*m) ((1/16 : ℝ) ^ y) :=
      (real_neg_iff h h1 _ _ _ _).1 hr
    refine (real_neg_iff h h1 _ _ _ _).2 ?_
    show Pr (1/16) (2*m+1) (Real.logb (1/16) w) = Pr (1/16) (2*m+1) x + Pr (1/16) (2*m+1) y
    rw [← Pr_shift, ← Pr_shift, ← Pr_shift, Real.rpow_logb h h1 hw]; exact a
  have fix : ∀ (N : ℕ) (z : ℕ → ℝ), (∀ᶠ m in atTop, 0 < z m) → (∀ m, N ≤ m →
      RealM h h1 (-((2*m : ℕ) : Int)) ((1/16 : ℝ) ^ x) ((1/16 : ℝ) ^ y) (z m)) →
      ∃ N', ∀ m, N' ≤ m → RealM h h1 (-((2*m+1 : ℕ) : Int)) x y (Real.logb (1/16) (z m)) := by
    intro N z ev hz
    obtain ⟨N', hN'⟩ := eventually_atTop.1 ev
    exact ⟨max N N', fun m hm => step m _ (hN' m ((le_max_right _ _).trans hm))
      (hz m ((le_max_left _ _).trans hm))⟩
  constructor
  · intro hs
    obtain ⟨t, ht, et, N, z, hz, lz⟩ := deep_limit h h1 hp (dn x hx) (dn y hy) hs
    have t0 : 0 < t := p0.trans ht
    obtain ⟨N', hN'⟩ := fix N z (lz.eventually (lt_mem_nhds t0)) hz
    refine ⟨t, ht, et, ?_, N', _, hN', (lz.log t0.ne').div_const _⟩
    have := Real.logb_lt_logb_of_base_lt_one h l1 p0 ht
    have e : Real.logb (1/16) p = p := by
      have := Real.logb_rpow (x := p) h h1
      rwa [hp] at this
    rwa [e] at this
  · intro hs
    obtain ⟨N, z, hz, lz⟩ := deep_critical h h1 hp (dn x hx) (dn y hy) hs
    obtain ⟨N', hN'⟩ := fix N z (lz.eventually_gt_atTop 0) hz
    refine ⟨N', _, hN', ?_⟩
    exact (Real.tendsto_log_atTop.comp lz).atTop_div_const_of_neg (Real.log_neg h l1)

end Deep

/-! ### Domains, groups and fields for the real numbers (Sections 2, 3, 4 and 5) -/

section RealAlgebra
open Filter Topology

variable {b : ℝ}

/-- The natural domain `D(b,n)`, the set of the values of `P_n`. -/
def Dn (b : ℝ) (n : Nat) : Set ℝ := Set.range (Pr b n)

/-- The iterated logarithm as a function; it is the inverse of `P_n` on `D(b,n)`. -/
noncomputable def cL (b : ℝ) (n : Nat) (x : ℝ) : ℝ := iter (Real.logb b) n x

theorem cL_Pr (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) (u : ℝ) : cL b n (Pr b n u) = u :=
  (iterlog_spec hb h1 n u).1

theorem Pr_cL (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) {x : ℝ} (hx : x ∈ Dn b n) : Pr b n (cL b n x) = x := by
  obtain ⟨u, rfl⟩ := hx; rw [cL_Pr hb h1]

theorem Pr_inj (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) : Function.Injective (Pr b n) := fun _ _ h =>
  iter_inj_real hb h1 n h

theorem odd_strictAnti (hb : 0 < b) (hb1 : b < 1) (m : Nat) : StrictAnti (Pr b (2*m+1)) :=
  fun _ _ h => Real.rpow_lt_rpow_of_exponent_gt hb hb1 (even_strictMono hb hb1 m h)

theorem Pr_mono_or_anti (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) :
    StrictMono (Pr b n) ∨ StrictAnti (Pr b n) := by
  rcases lt_or_gt_of_ne h1 with h | h
  · rcases Nat.even_or_odd' n with ⟨m, rfl | rfl⟩
    · exact Or.inl (even_strictMono hb h m)
    · exact Or.inr (odd_strictAnti hb h m)
  · exact Or.inl (iter_strictMono h n)

theorem lo_eq (b : ℝ) (i : Nat) : lo b i = Pr b (2*i) 0 := by
  induction i with
  | zero => rfl
  | succ i ih => show b ^ (b ^ lo b i) = _; rw [ih]; rfl

/-- The domains, with the numbers `I_n = P_n (0)` as endpoints. -/
theorem domains (hb : 0 < b) : Dn b 0 = Set.univ ∧ (b ≠ 1 → Dn b 1 = Set.Ioi 0) ∧
    (1 < b → ∀ n, Dn b (n+1) = Set.Ioi (Pr b n 0)) ∧
    (b < 1 → ∀ m, Dn b (2*m+2) = Set.Ioo (Pr b (2*m) 0) (Pr b (2*m+1) 0) ∧
      Dn b (2*m+3) = Set.Ioo (Pr b (2*m+2) 0) (Pr b (2*m+1) 0)) := by
  refine ⟨Set.range_id, ?_, ?_, ?_⟩
  · intro h1
    ext s
    exact ⟨fun ⟨u, hu⟩ => by rw [← hu]; exact Real.rpow_pos_of_pos hb u,
      fun hs => ⟨Real.logb b s, Real.rpow_logb hb h1 hs⟩⟩
  · intro hb1 n; ext s; exact domain_of_one_lt hb1 n s
  · intro hb1 m
    have key : ∀ k, Dn b (k+2) = Set.Ioo (ends b k).1 (ends b k).2 := fun k => by
      ext s
      exact ⟨fun h => domain_subset_ends hb hb1 k s h,
        fun h => ends_subset_domain hb hb1 k s h.1 h.2⟩
    constructor
    · rw [key, ends_even, lo_eq]; rfl
    · rw [show 2*m+3 = 2*m+1+2 by ring, key, ends_odd, lo_eq, lo_eq]; rfl

/-- The order of the numbers `I_n`. -/
theorem order_of_I (hb : 0 < b) : (1 < b → StrictMono fun n => Pr b n 0) ∧
    (b < 1 → (StrictMono fun m => Pr b (2*m) 0) ∧ (StrictAnti fun m => Pr b (2*m+1) 0) ∧
      ∀ i j, Pr b (2*i) 0 < Pr b (2*j+1) 0) := by
  constructor
  · intro hb1
    refine strictMono_nat_of_lt_succ fun n => ?_
    rw [← Pr_one]; exact iter_strictMono hb1 n one_pos
  · intro hb1
    have e : StrictMono fun m => Pr b (2*m) 0 := strictMono_nat_of_lt_succ fun m => by
      have := lo_lt_succ hb hb1 m
      rwa [lo_eq, lo_eq] at this
    refine ⟨e, fun i j h => Real.rpow_lt_rpow_of_exponent_gt hb hb1 (e h), fun i j => ?_⟩
    obtain ⟨p, hp, _⟩ := fixed_exists_unique hb hb1
    have hp' : b ^ p = p := hp
    have p0 : 0 < p := by rw [← hp']; exact Real.rpow_pos_of_pos hb p
    have a := even_strictMono hb hb1 i p0
    have c := odd_strictAnti hb hb1 j p0
    rw [Pr_fixed hp'] at a c
    exact a.trans c

/-- The operation of level `n ≥ 0` in the coordinates of level `n`. -/
theorem nat_level_iff (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) (x y z : ℝ) :
    RealM hb h1 (n : Int) x y z ↔ ∃ u v, Pr b n u = x ∧ Pr b n v = y ∧ Pr b n (u + v) = z := by
  constructor
  · rintro ⟨u, v, hu, hv, hz⟩
    exact ⟨u, v, ((realBase b hb h1).LInt_nat n _ _).1 hu, ((realBase b hb h1).LInt_nat n _ _).1 hv,
      ((realBase b hb h1).LInt_nat n _ _).1 hz⟩
  · rintro ⟨u, v, hu, hv, hz⟩
    exact ⟨u, v, ((realBase b hb h1).LInt_nat n _ _).2 hu, ((realBase b hb h1).LInt_nat n _ _).2 hv,
      ((realBase b hb h1).LInt_nat n _ _).2 hz⟩

/-- `x M(b,n) y` as a function on `D(b,n)`, for `n ≥ 0`. -/
noncomputable def opM (b : ℝ) (n : Nat) (x y : ℝ) : ℝ := Pr b n (cL b n x + cL b n y)

/-- For `n ≥ 0` the operation exists exactly for operands in `D(b,n)`; it is `opM`, and its value
is in `D(b,n)`. -/
theorem opM_spec (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) (x y z : ℝ) :
    RealM hb h1 (n : Int) x y z ↔ x ∈ Dn b n ∧ y ∈ Dn b n ∧ opM b n x y = z := by
  rw [nat_level_iff]
  constructor
  · rintro ⟨u, v, rfl, rfl, rfl⟩
    exact ⟨⟨u, rfl⟩, ⟨v, rfl⟩, by unfold opM; rw [cL_Pr hb h1, cL_Pr hb h1]⟩
  · rintro ⟨hx, hy, rfl⟩
    exact ⟨_, _, Pr_cL hb h1 n hx, Pr_cL hb h1 n hy, rfl⟩

theorem opM_Pr (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) (u v : ℝ) :
    opM b n (Pr b n u) (Pr b n v) = Pr b n (u + v) := by
  unfold opM; rw [cL_Pr hb h1, cL_Pr hb h1]

/-- The sets `D_2` and `D_3`. -/
theorem second_domains (hb : 0 < b) : (1 < b → Dn b 2 = Set.Ioi 1 ∧ Dn b 3 = Set.Ioi b) ∧
    (b < 1 → Dn b 2 = Set.Ioo 0 1 ∧ Dn b 3 = Set.Ioo b 1) := by
  have i1 : Pr b 1 0 = 1 := Real.rpow_zero b
  have i2 : Pr b 2 0 = b := by show b ^ Pr b 1 0 = b; rw [i1, Real.rpow_one]
  constructor
  · intro h
    have := (domains hb).2.2.1 h
    exact ⟨by rw [this 1, i1], by rw [this 2, i2]⟩
  · intro h
    have := (domains hb).2.2.2 h 0
    refine ⟨?_, ?_⟩
    · have e := this.1
      rw [i1] at e; exact e
    · have e := this.2
      rw [show Pr b (2*0+1) 0 = 1 from i1, show Pr b (2*0+2) 0 = b from i2] at e; exact e

/-- Level 3: `b^(b^(log_b log_b x · log_b log_b y))`, for operands in `D_3`. -/
theorem real_level_three (hb : 0 < b) (h1 : b ≠ 1) (x y z : ℝ) : RealM hb h1 3 x y z ↔
    x ∈ Dn b 3 ∧ y ∈ Dn b 3 ∧
      b ^ (b ^ (Real.logb b (Real.logb b x) * Real.logb b (Real.logb b y))) = z := by
  have key : ∀ u, Real.logb b (Real.logb b (Pr b 3 u)) = b ^ u := by
    intro u
    show Real.logb b (Real.logb b (b ^ (b ^ (b ^ u)))) = _
    rw [Real.logb_rpow hb h1, Real.logb_rpow hb h1]
  have h := opM_spec hb h1 3 x y z
  refine h.trans (and_congr_right fun hx => and_congr_right fun hy => ?_)
  obtain ⟨u, rfl⟩ := hx
  obtain ⟨v, rfl⟩ := hy
  rw [opM_Pr hb h1, key, key, ← Real.rpow_add hb]
  exact Iff.rfl

/-- Level 2 and the ordinary power. -/
theorem symmetric_power (hb : 0 < b) (h1 : b ≠ 1) {x : ℝ} (hx : x ∈ Dn b 2) :
    (∀ y ∈ Dn b 2, opM b 2 x y = x ^ Real.logb b y ∧ opM b 2 x y = y ^ Real.logb b x) ∧
    (∀ y : ℝ, 0 < y → b ^ y ∈ Dn b 2 ∧ x ^ y = opM b 2 x (b ^ y)) := by
  obtain ⟨u, rfl⟩ := hx
  have lg : ∀ u, Real.logb b (Pr b 2 u) = b ^ u := fun u => Real.logb_rpow hb h1
  have key : ∀ u v, opM b 2 (Pr b 2 u) (Pr b 2 v) = (Pr b 2 u) ^ Real.logb b (Pr b 2 v) := by
    intro u v
    rw [opM_Pr hb h1, lg]
    show b ^ (b ^ (u + v)) = (b ^ (b ^ u)) ^ (b ^ v)
    rw [← Real.rpow_mul hb.le, Real.rpow_add hb]
  refine ⟨?_, ?_⟩
  · rintro _ ⟨v, rfl⟩
    refine ⟨key u v, ?_⟩
    rw [← key v u]; unfold opM; rw [add_comm]
  · intro y hy
    have e : Pr b 2 (Real.logb b y) = b ^ y := by
      show b ^ (b ^ Real.logb b y) = _; rw [Real.rpow_logb hb h1 hy]
    refine ⟨⟨_, e⟩, ?_⟩
    rw [← e, key, lg, Real.rpow_logb hb h1 hy]

/-- For `0 < b < 1` and `k ≥ 2`, level `-k` is not defined for all real operands. -/
theorem not_total (hb : 0 < b) (hb1 : b < 1) (j : Nat) :
    ∃ x, ¬ ∃ z, RealM hb hb1.ne (-((j+2 : ℕ) : Int)) x x z := by
  obtain ⟨p, hp, _⟩ := fixed_exists_unique hb hb1
  have hp' : b ^ p = p := hp
  have p0 : 0 < p := by rw [← hp']; exact Real.rpow_pos_of_pos hb p
  obtain ⟨c1, c2⟩ := cycle_in_ends hb hb1 p0 hp' hp' j
  obtain ⟨s, s1, s2⟩ := exists_between
    (show max (ends b j).1 ((ends b j).2 / 2) < (ends b j).2 from max_lt (c1.trans c2) (by linarith))
  obtain ⟨x, hx⟩ := ends_subset_domain hb hb1 j s ((le_max_left _ _).trans_lt s1) s2
  refine ⟨x, fun h => ?_⟩
  rw [real_neg_exists, hx] at h
  have := (domain_subset_ends hb hb1 j _ h).2
  have := (le_max_right (ends b j).1 _).trans_lt s1
  linarith

/-- With one more logarithm, level `n` becomes the Marta operation. -/
theorem marta_everywhere (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) {x y : ℝ} (hx : x ∈ Dn b (n+1))
    (hy : y ∈ Dn b (n+1)) : opM b n x y ∈ Dn b (n+1) ∧
      RealM hb h1 (-1) (cL b (n+1) x) (cL b (n+1) y) (cL b (n+1) (opM b n x y)) := by
  obtain ⟨u, rfl⟩ := hx
  obtain ⟨v, rfl⟩ := hy
  have p : 0 < b ^ u + b ^ v := add_pos (Real.rpow_pos_of_pos hb u) (Real.rpow_pos_of_pos hb v)
  have e : opM b n (Pr b (n+1) u) (Pr b (n+1) v) = Pr b (n+1) (Real.logb b (b ^ u + b ^ v)) := by
    rw [← Pr_shift, ← Pr_shift, ← Pr_shift, opM_Pr hb h1, Real.rpow_logb hb h1 p]
  rw [e, cL_Pr hb h1, cL_Pr hb h1, cL_Pr hb h1]
  exact ⟨⟨_, rfl⟩, (real_level_neg_one hb h1 _ _ _).2 rfl⟩

theorem cL_continuousOn (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) : ContinuousOn (cL b n) (Dn b n) := by
  rintro _ ⟨u, rfl⟩
  exact (iterlog_spec hb h1 n u).2.1.continuousAt.continuousWithinAt

/-- For `n ≥ 0` the operation is continuous, and strictly increasing in each operand. -/
theorem laws_monotone (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) :
    ContinuousOn (fun p : ℝ × ℝ => opM b n p.1 p.2) (Dn b n ×ˢ Dn b n) ∧
    ∀ y ∈ Dn b n, StrictMonoOn (fun x => opM b n x y) (Dn b n) := by
  constructor
  · refine (iter_continuous hb n).comp_continuousOn (ContinuousOn.add ?_ ?_)
    · exact (cL_continuousOn hb h1 n).comp continuousOn_fst fun p hp => hp.1
    · exact (cL_continuousOn hb h1 n).comp continuousOn_snd fun p hp => hp.2
  · rintro _ ⟨v, rfl⟩ _ ⟨u, rfl⟩ _ ⟨u', rfl⟩ h
    show opM b n _ _ < opM b n _ _
    rw [opM_Pr hb h1, opM_Pr hb h1]
    rcases Pr_mono_or_anti hb h1 n with m | m
    · exact m (by linarith [m.lt_iff_lt.1 h])
    · exact m (by linarith [m.lt_iff_gt.1 h])

/-- `P_n` as an equivalence between `ℝ` and `D(b,n)`. -/
noncomputable def coordEquiv (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) : Dn b n ≃ ℝ :=
  (Equiv.ofInjective (Pr b n) (Pr_inj hb h1 n)).symm

theorem coord_eq (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) (x : Dn b n) :
    coordEquiv hb h1 n x = cL b n x := by
  refine Pr_inj hb h1 n ?_
  rw [Pr_cL hb h1 n x.2]
  exact Equiv.apply_ofInjective_symm (Pr_inj hb h1 n) x

theorem coord_symm (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) (u : ℝ) :
    ((coordEquiv hb h1 n).symm u : ℝ) = Pr b n u := rfl

/-- For `n ≥ 0`, `D(b,n)` with `M(b,n)` is an abelian group, `L_n` is an isomorphism onto the
additive group of the real numbers, the neutral element is `P_n (0)` and the inverse of `x` is
`P_n (-L_n (x))`. -/
theorem group_structure (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) :
    ∃ G : AddCommGroup (Dn b n), letI := G
      (∀ x y : Dn b n, RealM hb h1 (n : Int) x y (x + y : Dn b n)) ∧
      ((0 : Dn b n) : ℝ) = Pr b n 0 ∧
      (∀ x : Dn b n, ((-x : Dn b n) : ℝ) = Pr b n (-cL b n x)) ∧
      ∃ f : Dn b n ≃+ ℝ, ∀ x, f x = cL b n x := by
  refine ⟨(coordEquiv hb h1 n).addCommGroup, ?_, rfl, ?_, ?_⟩
  · intro x y
    refine (opM_spec hb h1 n _ _ _).2 ⟨x.2, y.2, ?_⟩
    show Pr b n (cL b n x + cL b n y) = Pr b n (coordEquiv hb h1 n x + coordEquiv hb h1 n y)
    rw [coord_eq, coord_eq]
  · intro x
    show Pr b n (-coordEquiv hb h1 n x) = _
    rw [coord_eq]
  · letI := (coordEquiv hb h1 n).addCommGroup
    exact ⟨(coordEquiv hb h1 n).addEquiv, fun x => coord_eq hb h1 n x⟩

/-- The extended operation of level `n+1`, on `D(b,n)`. -/
noncomputable def opE (b : ℝ) (n : Nat) (x y : ℝ) : ℝ := Pr b n (cL b n x * cL b n y)

theorem opE_Pr (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) (u v : ℝ) :
    opE b n (Pr b n u) (Pr b n v) = Pr b n (u * v) := by
  unfold opE; rw [cL_Pr hb h1, cL_Pr hb h1]

/-- On `D(b,n+1)` the extended operation is `M(b,n+1)`. -/
theorem opE_eq (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) {x y : ℝ} (hx : x ∈ Dn b (n+1))
    (hy : y ∈ Dn b (n+1)) : opE b n x y = opM b (n+1) x y := by
  obtain ⟨u, rfl⟩ := hx
  obtain ⟨v, rfl⟩ := hy
  rw [opM_Pr hb h1, ← Pr_shift, ← Pr_shift, opE_Pr hb h1, ← Pr_shift, Real.rpow_add hb]

/-- `D(b,n)`, with `M(b,n)` as addition and the extended operation of level `n+1` as
multiplication, is a field isomorphic to `ℝ` by `L_n`; its zero is `I_n` and its unit is
`I_(n+1)`. -/
theorem field_structure (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) :
    ∃ F : Field (Dn b n), letI := F
      (∀ x y : Dn b n, ((x + y : Dn b n) : ℝ) = opM b n x y) ∧
      (∀ x y : Dn b n, ((x * y : Dn b n) : ℝ) = opE b n x y) ∧
      ((0 : Dn b n) : ℝ) = Pr b n 0 ∧ ((1 : Dn b n) : ℝ) = Pr b (n+1) 0 ∧
      ∃ f : Dn b n ≃+* ℝ, ∀ x, f x = cL b n x := by
  refine ⟨(coordEquiv hb h1 n).field, ?_, ?_, rfl, Pr_one b n, ?_⟩
  · intro x y
    show Pr b n (coordEquiv hb h1 n x + coordEquiv hb h1 n y) = _
    rw [coord_eq, coord_eq]; rfl
  · intro x y
    show Pr b n (coordEquiv hb h1 n x * coordEquiv hb h1 n y) = _
    rw [coord_eq, coord_eq]; rfl
  · letI := (coordEquiv hb h1 n).field
    exact ⟨(coordEquiv hb h1 n).ringEquiv, fun x => coord_eq hb h1 n x⟩

/-- `P_n (0)` is in `D(b,n)` and not in `D(b,n+1)`. -/
theorem I_not_mem (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) : Pr b n 0 ∉ Dn b (n+1) := by
  rintro ⟨u, hu⟩
  rw [← Pr_shift] at hu
  exact (Real.rpow_pos_of_pos hb u).ne' (Pr_inj hb h1 n hu)

theorem Dn_anti (b : ℝ) : Antitone (Dn b) := antitone_nat_of_succ_le fun n => by
  rintro _ ⟨u, rfl⟩
  exact ⟨b ^ u, Pr_shift b n u⟩

/-- No set of real numbers is a group for two levels `m < n`. It is enough that the set has a
neutral element for level `m` and that level `n` is defined on it. -/
theorem no_common_group (hb : 0 < b) (h1 : b ≠ 1) {m n : Nat} (hmn : m < n) : ¬ ∃ S : Set ℝ,
    (∃ e ∈ S, ∀ x ∈ S, RealM hb h1 (m : Int) x e x) ∧
    ∀ x ∈ S, ∀ y ∈ S, ∃ z ∈ S, RealM hb h1 (n : Int) x y z := by
  rintro ⟨S, ⟨e, he, hn⟩, H⟩
  obtain ⟨u, v, e1, e2, e3⟩ := (nat_level_iff hb h1 m e e e).1 (hn e he)
  have a1 := Pr_inj hb h1 m (e1.trans e2.symm)
  have a2 := Pr_inj hb h1 m (e3.trans e1.symm)
  have v0 : v = 0 := by linarith
  obtain ⟨z, _, hz⟩ := H e he e he
  have q := Dn_anti b hmn ((opM_spec hb h1 n e e z).1 hz).1
  rw [← e2, v0] at q
  exact I_not_mem hb h1 m q

/-- Associativity at the negative levels: one side exists if and only if the other does, and
then they are equal. -/
theorem neg_assoc (hb : 0 < b) (h1 : b ≠ 1) (j : Nat) (x y z t : ℝ) :
    (∃ w, RealM hb h1 (-((j+1 : ℕ) : Int)) x y w ∧ RealM hb h1 (-((j+1 : ℕ) : Int)) w z t) ↔
      (∃ w, RealM hb h1 (-((j+1 : ℕ) : Int)) y z w ∧ RealM hb h1 (-((j+1 : ℕ) : Int)) x w t) := by
  have r : ∀ x y z, RealM hb h1 (-((j+1 : ℕ) : Int)) x y z ↔ Pr b (j+1) z = Pr b (j+1) x + Pr b (j+1) y :=
    real_neg_iff hb h1 (j+1)
  have p : ∀ x, 0 < Pr b (j+1) x := fun x => Real.rpow_pos_of_pos hb _
  constructor
  · rintro ⟨w, h, h'⟩
    rw [r] at h h'
    obtain ⟨w', hw'⟩ := domain_between hb (j+1) (s := Pr b (j+1) y + Pr b (j+1) z) ⟨y, rfl⟩ ⟨t, rfl⟩
      (by show Pr b (j+1) y ≤ _; linarith [p z]) (by show _ ≤ Pr b (j+1) t; linarith [p x])
    have hw : Pr b (j+1) w' = Pr b (j+1) y + Pr b (j+1) z := hw'
    exact ⟨w', (r _ _ _).2 hw, (r _ _ _).2 (by linarith)⟩
  · rintro ⟨w, h, h'⟩
    rw [r] at h h'
    obtain ⟨w', hw'⟩ := domain_between hb (j+1) (s := Pr b (j+1) x + Pr b (j+1) y) ⟨x, rfl⟩ ⟨t, rfl⟩
      (by show Pr b (j+1) x ≤ _; linarith [p y]) (by show _ ≤ Pr b (j+1) t; linarith [p z])
    have hw : Pr b (j+1) w' = Pr b (j+1) x + Pr b (j+1) y := hw'
    exact ⟨w', (r _ _ _).2 hw, (r _ _ _).2 (by linarith)⟩

/-- Distributivity at the negative levels, when both sides exist. -/
theorem neg_distrib (hb : 0 < b) (h1 : b ≠ 1) (j : Nat) {x y z w t p q t' : ℝ}
    (h1' : RealM hb h1 (-((j+1 : ℕ) : Int)) y z w) (h2 : RealM hb h1 (-(j : Int)) x w t)
    (h3 : RealM hb h1 (-(j : Int)) x y p) (h4 : RealM hb h1 (-(j : Int)) x z q)
    (h5 : RealM hb h1 (-((j+1 : ℕ) : Int)) p q t') : t = t' := by
  have r1 : ∀ x y z, RealM hb h1 (-((j+1 : ℕ) : Int)) x y z → Pr b (j+1) z = Pr b (j+1) x + Pr b (j+1) y :=
    fun x y z h => (real_neg_iff hb h1 (j+1) x y z).1 h
  have r0 : ∀ x y z, RealM hb h1 (-(j : Int)) x y z → Pr b (j+1) z = Pr b (j+1) x * Pr b (j+1) y := by
    intro x y z h
    have e : Pr b j z = Pr b j x + Pr b j y := (real_neg_iff hb h1 j x y z).1 h
    rw [Pr_succ, e, Real.rpow_add hb]; rfl
  refine Pr_inj hb h1 (j+1) ?_
  rw [r0 _ _ _ h2, r1 _ _ _ h1', r1 _ _ _ h5, r0 _ _ _ h3, r0 _ _ _ h4]; ring

/-- For `b > 1` both sides always exist, and for `b = 1/2` one side can exist alone: with
`x = 0`, `y = z = 1`, levels `-1` and `-2`, the right-hand side is 1 and the left-hand side does
not exist. -/
theorem neg_distrib_one_side (h : (0 : ℝ) < 1/2) (h1 : (1/2 : ℝ) ≠ 1) :
    (∃ p, RealM h h1 (-1) 0 1 p ∧ RealM h h1 (-2) p p 1) ∧ ¬ ∃ w, RealM h h1 (-2) 1 1 w := by
  have e1 : (1/2 : ℝ) ^ (1 : ℝ) = 1/2 := Real.rpow_one _
  constructor
  · refine ⟨_, (real_level_neg_one h h1 0 1 _).2 rfl, (real_level_neg_two h h1 _ _ _).2 ?_⟩
    rw [Real.rpow_logb h h1 (by positivity), e1, Real.rpow_zero, ← two_mul, Real.rpow_add h, e1]
    ring
  · rintro ⟨w, hw⟩
    rw [real_level_neg_two, e1] at hw
    have a : (1/2 : ℝ) ^ ((1/2 : ℝ) ^ w) < 1 :=
      Real.rpow_lt_one h.le (by norm_num) (Real.rpow_pos_of_pos h w)
    have c : (1/2 : ℝ) ^ (1 : ℝ) < (1/2 : ℝ) ^ (1/2 : ℝ) :=
      Real.rpow_lt_rpow_of_exponent_gt h (by norm_num) (by norm_num)
    rw [e1] at c
    linarith

/-- `x W(b,n) y`, the solution `z` of `z M(b,n) y = x`, at every integer level: the formula with
a difference. There is at most one solution. -/
theorem inverse_all_levels (hb : 0 < b) (h1 : b ≠ 1) (n : Int) (x y : ℝ) :
    (∀ z, RealM hb h1 n z y x ↔ ∃ u v, (realBase b hb h1).LInt n x u ∧
      (realBase b hb h1).LInt n y v ∧ (realBase b hb h1).LInt n z (u - v)) ∧
    ∀ z z', RealM hb h1 n z y x → RealM hb h1 n z' y x → z = z' := by
  refine ⟨fun z => ?_, fun z z' h h' => real_cancel hb h1 n h h'⟩
  constructor
  · rintro ⟨u, v, hu, hv, hz⟩
    have hz' : (realBase b hb h1).LInt n x (u + v) := hz
    exact ⟨u + v, v, hz', hv, by rwa [add_sub_cancel_right]⟩
  · rintro ⟨u, v, hu, hv, hz⟩
    refine ⟨u - v, v, hz, hv, ?_⟩
    show (realBase b hb h1).LInt n x (u - v + v)
    rwa [sub_add_cancel]

/-- At the negative levels: `z M(b,-k) y = x` has a solution if and only if
`P_k (x) - P_k (y)` is in `D(b,k)`. -/
theorem inverse_neg (hb : 0 < b) (h1 : b ≠ 1) (k : Nat) (x y : ℝ) :
    (∃ z, RealM hb h1 (-(k : Int)) z y x) ↔ Pr b k x - Pr b k y ∈ Dn b k := by
  have r : ∀ z, RealM hb h1 (-(k : Int)) z y x ↔ Pr b k x = Pr b k z + Pr b k y :=
    fun z => real_neg_iff hb h1 k z y x
  constructor
  · rintro ⟨z, hz⟩; exact ⟨z, by linarith [(r z).1 hz]⟩
  · rintro ⟨z, hz⟩; exact ⟨z, (r z).2 (by linarith)⟩

/-- `x W(b,n) y` as a function on `D(b,n)`, for `n ≥ 0`. -/
noncomputable def opW (b : ℝ) (n : Nat) (x y : ℝ) : ℝ := Pr b n (cL b n x - cL b n y)

theorem opW_Pr (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) (u v : ℝ) :
    opW b n (Pr b n u) (Pr b n v) = Pr b n (u - v) := by
  unfold opW; rw [cL_Pr hb h1, cL_Pr hb h1]

theorem opW_spec (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) {x y : ℝ} (hx : x ∈ Dn b n) (hy : y ∈ Dn b n)
    (z : ℝ) : RealM hb h1 (n : Int) z y x ↔ z = opW b n x y := by
  obtain ⟨u, rfl⟩ := hx
  obtain ⟨v, rfl⟩ := hy
  rw [opW_Pr hb h1, nat_level_iff]
  constructor
  · rintro ⟨s, t, rfl, e2, e3⟩
    have a := Pr_inj hb h1 n e2
    have c := Pr_inj hb h1 n e3
    rw [show s = u - v by linarith]
  · rintro rfl
    exact ⟨_, v, rfl, rfl, by rw [sub_add_cancel]⟩

/-- The recurrence of the inverse operation. -/
theorem opW_succ (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) {x y : ℝ} (hx : x ∈ Dn b n) (hy : y ∈ Dn b n) :
    opW b (n+1) (b ^ x) (b ^ y) = b ^ opW b n x y := by
  obtain ⟨u, rfl⟩ := hx
  obtain ⟨v, rfl⟩ := hy
  rw [opW_Pr hb h1, ← Pr_succ, ← Pr_succ, opW_Pr hb h1]; rfl

/-- The laws of the inverse operation. -/
theorem opW_laws (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) {x y z : ℝ} (hx : x ∈ Dn b n)
    (hy : y ∈ Dn b n) (hz : z ∈ Dn b n) :
    (opW b n (opM b n x y) y = x ∧ opM b n (opW b n x y) y = x) ∧
    (opW b n x x = Pr b n 0 ∧ opW b n x (Pr b n 0) = x) ∧
    opW b n (opW b n x y) z = opW b n x (opM b n y z) ∧
    (opW b n x y = opW b n y x ↔ x = y) ∧
    (opW b n (opW b n x y) z = opW b n x (opW b n y z) ↔ z = Pr b n 0) ∧
    (∀ x' ∈ Dn b n, x < x' → opW b n x y < opW b n x' y) ∧
    (∀ y' ∈ Dn b n, y < y' → opW b n x y' < opW b n x y) := by
  obtain ⟨u, rfl⟩ := hx
  obtain ⟨v, rfl⟩ := hy
  obtain ⟨w, rfl⟩ := hz
  have i : ∀ s t, Pr b n s = Pr b n t ↔ s = t := fun s t => (Pr_inj hb h1 n).eq_iff
  simp only [opW_Pr hb h1, opM_Pr hb h1, i]
  refine ⟨⟨by ring, by ring⟩, ⟨by ring, by ring⟩, by ring, ?_, ?_, ?_, ?_⟩
  · constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
  · rintro _ ⟨t, rfl⟩ h
    rw [opW_Pr hb h1]
    rcases Pr_mono_or_anti hb h1 n with m | m
    · exact m (by linarith [m.lt_iff_lt.1 h])
    · exact m (by linarith [m.lt_iff_gt.1 h])
  · rintro _ ⟨t, rfl⟩ h
    rw [opW_Pr hb h1]
    rcases Pr_mono_or_anti hb h1 n with m | m
    · exact m (by linarith [m.lt_iff_lt.1 h])
    · exact m (by linarith [m.lt_iff_gt.1 h])

/-- The inverse of `x` at level `n ≥ 0`. -/
noncomputable def invV (b : ℝ) (n : Nat) (x : ℝ) : ℝ := Pr b n (-cL b n x)

theorem invV_Pr (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) (u : ℝ) : invV b n (Pr b n u) = Pr b n (-u) := by
  unfold invV; rw [cL_Pr hb h1]

theorem invV_laws (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) {x y : ℝ} (hx : x ∈ Dn b n) (hy : y ∈ Dn b n) :
    invV b n x = opW b n (Pr b n 0) x ∧ opM b n x (invV b n x) = Pr b n 0 ∧
    opW b n x y = opM b n x (invV b n y) ∧ invV b n (invV b n x) = x ∧
    invV b n (opM b n x y) = opM b n (invV b n x) (invV b n y) ∧
    (invV b n x = x ↔ x = Pr b n 0) ∧ invV b (n+1) (b ^ x) = b ^ invV b n x := by
  obtain ⟨u, rfl⟩ := hx
  obtain ⟨v, rfl⟩ := hy
  have i : ∀ s t, Pr b n s = Pr b n t ↔ s = t := fun s t => (Pr_inj hb h1 n).eq_iff
  rw [← Pr_succ, invV_Pr hb h1 (n+1)]
  simp only [invV_Pr hb h1, opW_Pr hb h1, opM_Pr hb h1, i]
  refine ⟨by ring, by ring, by ring, by ring, by ring, ?_, rfl⟩
  constructor <;> intro h <;> linarith

/-- The root and the logarithm come from `W(b,2)`. -/
theorem root_and_log (hb : 0 < b) (h1 : b ≠ 1) {x : ℝ} (hx : x ∈ Dn b 2) :
    (∀ y : ℝ, 0 < y → opW b 2 x (b ^ y) = x ^ (1 / y)) ∧
    ∀ w ∈ Dn b 2, Real.logb b (opW b 2 x w) = Real.logb w x := by
  obtain ⟨u, rfl⟩ := hx
  constructor
  · intro y hy
    have e : Pr b 2 (Real.logb b y) = b ^ y := by
      show b ^ (b ^ Real.logb b y) = _; rw [Real.rpow_logb hb h1 hy]
    rw [← e, opW_Pr hb h1]
    show b ^ (b ^ (u - Real.logb b y)) = (b ^ (b ^ u)) ^ (1 / y)
    rw [← Real.rpow_mul hb.le, Real.rpow_sub hb, Real.rpow_logb hb h1 hy, mul_one_div]
  · rintro _ ⟨v, rfl⟩
    rw [opW_Pr hb h1]
    show Real.logb b (b ^ (b ^ (u - v))) = Real.logb (b ^ (b ^ v)) (b ^ (b ^ u))
    have l : Real.log b ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hb h1
    have p := (Real.rpow_pos_of_pos hb v).ne'
    rw [Real.logb_rpow hb h1, Real.rpow_sub hb]
    unfold Real.logb
    rw [Real.log_rpow hb, Real.log_rpow hb]
    field_simp

/-- The extended operation of level `n+1` has exactly one absorbing element, `I_n`. -/
theorem absorbing_iff (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) {A : ℝ} (hA : A ∈ Dn b n) :
    (∀ x ∈ Dn b n, opE b n x A = A) ↔ A = Pr b n 0 := by
  obtain ⟨a, rfl⟩ := hA
  constructor
  · intro h
    have := h _ ⟨0, rfl⟩
    rw [opE_Pr hb h1, zero_mul] at this; exact this.symm
  · intro h
    rintro _ ⟨u, rfl⟩
    rw [h, opE_Pr hb h1, mul_zero]

/-- The consequences of the field structure for the extended operation of level `n+1`. -/
theorem field_laws (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) {x y : ℝ} (hx : x ∈ Dn b n) (hy : y ∈ Dn b n) :
    (y ≠ Pr b n 0 → ∀ z ∈ Dn b n, opE b n z y = x ↔ z = Pr b n (cL b n x / cL b n y)) ∧
    (y = Pr b n 0 → ∀ z ∈ Dn b n, opE b n z y = x ↔ x = Pr b n 0) ∧
    (∀ z ∈ Dn b n, opE b n z z = Pr b (n+1) 0 ↔ z = Pr b (n+1) 0 ∨ z = Pr b n (-1)) ∧
    opE b n (invV b n x) (invV b n y) = opE b n x y := by
  obtain ⟨u, rfl⟩ := hx
  obtain ⟨v, rfl⟩ := hy
  have i : ∀ s t, Pr b n s = Pr b n t ↔ s = t := fun s t => (Pr_inj hb h1 n).eq_iff
  rw [← Pr_one, cL_Pr hb h1, cL_Pr hb h1, invV_Pr hb h1, invV_Pr hb h1, opE_Pr hb h1, opE_Pr hb h1]
  refine ⟨?_, ?_, ?_, by rw [neg_mul_neg]⟩
  · intro h
    have v0 : v ≠ 0 := fun e => h (by rw [e])
    rintro _ ⟨w, rfl⟩
    rw [opE_Pr hb h1, i, i, eq_div_iff v0]
  · intro h
    rw [i] at h
    rintro _ ⟨w, rfl⟩
    rw [opE_Pr hb h1, i, i, h, mul_zero]; exact eq_comm
  · rintro _ ⟨w, rfl⟩
    rw [opE_Pr hb h1, i, i, i]
    exact mul_self_eq_one_iff

/-- The sum of the orders does not depend on their order; so the value of a composition does not either (`path_value`). -/
theorem total_perm (l : List Int) : ∀ l', l.Perm l' → total l = total l' := by
  intro l' h
  induction h with
  | nil => rfl
  | cons x _ ih => show x + total _ = x + total _; rw [ih]
  | swap x y l => show y + (x + total l) = x + (y + total l); omega
  | trans _ _ h1 h2 => exact h1.trans h2

/-- The sum of the positive orders. -/
def posTotal : List Int → Nat
  | [] => 0
  | k :: l => k.toNat + posTotal l

theorem posTotal_perm {l l' : List Int} (h : l.Perm l') : posTotal l = posTotal l' := by
  induction h with
  | nil => rfl
  | cons x _ ih => show x.toNat + posTotal _ = x.toNat + posTotal _; rw [ih]
  | swap x y l => show y.toNat + (x.toNat + posTotal l) = x.toNat + (y.toNat + posTotal l); omega
  | trans _ _ h1 h2 => exact h1.trans h2

/-- Changing the order of a composition: the height is between `s⁺`, where `s` is the sum of the
orders, and the sum of the positive orders. The first is attained with the negative orders first,
the second with the positive orders first. -/
theorem reorder (l : List Int) : ((total l).toNat ≤ height l ∧ height l ≤ posTotal l) ∧
    ∀ A B : List Int, (∀ k ∈ A, k ≤ 0) → (∀ k ∈ B, 0 ≤ k) →
      height (A ++ B) = (total (A ++ B)).toNat ∧ height (B ++ A) = posTotal (B ++ A) := by
  have hle := total_le_height l
  refine ⟨⟨by omega, ?_⟩, ?_⟩
  · clear hle
    induction l with
    | nil => exact le_rfl
    | cons k l ih => show (k + height l).toNat ≤ k.toNat + posTotal l; omega
  · intro A B hA hB
    constructor
    · induction A with
      | nil =>
        show height B = (total B).toNat
        have : (height B : Int) = total B := by
          induction B with
          | nil => rfl
          | cons k B ih =>
            have a := ih fun k hk => hB k (List.mem_cons_of_mem _ hk)
            have c := hB k List.mem_cons_self
            show ((k + height B).toNat : Int) = k + total B
            omega
        omega
      | cons k A ih =>
        have a := ih fun k hk => hA k (List.mem_cons_of_mem _ hk)
        have c := hA k List.mem_cons_self
        show (k + height (A ++ B)).toNat = (k + total (A ++ B)).toNat
        omega
    · induction B with
      | nil =>
        show height A = posTotal A
        induction A with
        | nil => rfl
        | cons k A ih =>
          have a := ih fun k hk => hA k (List.mem_cons_of_mem _ hk)
          have c := hA k List.mem_cons_self
          have z : ∀ A : List Int, (∀ k ∈ A, k ≤ 0) → posTotal A = 0 := by
            intro A
            induction A with
            | nil => intro _; rfl
            | cons k A ih =>
              intro h
              have a := ih fun k hk => h k (List.mem_cons_of_mem _ hk)
              have c := h k List.mem_cons_self
              show k.toNat + posTotal A = 0; omega
          have d := z A fun k hk => hA k (List.mem_cons_of_mem _ hk)
          show (k + height A).toNat = k.toNat + posTotal A
          omega
      | cons k B ih =>
        have a := ih fun k hk => hB k (List.mem_cons_of_mem _ hk)
        have c := hB k List.mem_cons_self
        show (k + height (B ++ A)).toNat = k.toNat + posTotal (B ++ A)
        omega

end RealAlgebra

/-! ### Derivatives, limits and shape of the iterated functions (Section 3) -/

section Shape
open Filter Topology

variable {b : ℝ}

theorem rpow_deriv (hb : 0 < b) (t : ℝ) : HasDerivAt (fun t : ℝ => b ^ t) (Real.log b * b ^ t) t := by
  have e : (fun t : ℝ => b ^ t) = fun t => Real.exp (Real.log b * t) :=
    funext fun t => Real.rpow_def_of_pos hb t
  have := ((hasDerivAt_id t).const_mul (Real.log b)).exp
  rw [e, Real.rpow_def_of_pos hb t]
  refine this.congr_deriv ?_
  simp only [id_eq]; ring

/-- The product `P_1 (x) ⋯ P_n (x)`. -/
noncomputable def Aprod (b : ℝ) (n : Nat) (x : ℝ) : ℝ := ∏ i ∈ Finset.range n, Pr b (i+1) x

theorem Aprod_pos (hb : 0 < b) (n : Nat) (x : ℝ) : 0 < Aprod b n x :=
  Finset.prod_pos fun _ _ => Real.rpow_pos_of_pos hb _

/-- `P_n' = λ^n P_1 ⋯ P_n`, with `λ = ln b`. -/
theorem Pr_deriv (hb : 0 < b) (n : Nat) (x : ℝ) :
    HasDerivAt (Pr b n) (Real.log b ^ n * Aprod b n x) x := by
  induction n with
  | zero =>
    have : Real.log b ^ 0 * Aprod b 0 x = 1 := by unfold Aprod; simp
    rw [this]; exact hasDerivAt_id x
  | succ n ih =>
    have := HasDerivAt.comp x (rpow_deriv hb (Pr b n x)) ih
    refine this.congr_deriv ?_
    unfold Aprod
    rw [Finset.prod_range_succ, pow_succ, Pr_succ]; ring

/-- `L_n' = 1 / (λ^n L_0 ⋯ L_(n-1))` on `D(b,n)`. -/
theorem cL_deriv (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) {x : ℝ} (hx : x ∈ Dn b n) :
    HasDerivAt (cL b n) (1 / (Real.log b ^ n * ∏ k ∈ Finset.range n, cL b k x)) x := by
  induction n with
  | zero =>
    have : (1 : ℝ) / (Real.log b ^ 0 * ∏ k ∈ Finset.range 0, cL b k x) = 1 := by simp
    rw [this]; exact hasDerivAt_id x
  | succ n ih =>
    have i := ih (Dn_anti b (Nat.le_succ n) hx)
    have p : 0 < cL b n x := by
      obtain ⟨u, rfl⟩ := hx
      rw [← Pr_shift, cL_Pr hb h1]; exact Real.rpow_pos_of_pos hb u
    have := (i.log p.ne').div_const (Real.log b)
    refine this.congr_deriv ?_
    rw [Finset.prod_range_succ, pow_succ]
    simp only [one_div, div_eq_mul_inv, mul_inv]
    ring

/-- The limits of `P_n` at the two ends of the line. No finite limit is attained. -/
theorem Pr_limits (hb : 0 < b) (n : Nat) :
    (1 < b → Tendsto (Pr b (n+1)) atBot (𝓝 (Pr b n 0)) ∧ Tendsto (Pr b (n+1)) atTop atTop) ∧
    (b < 1 → Tendsto (Pr b (n+1)) atTop (𝓝 (Pr b n 0)) ∧ Tendsto (Pr b (n+2)) atBot (𝓝 (Pr b n 0)) ∧
      Tendsto (Pr b 1) atBot atTop) ∧
    (b ≠ 1 → ∀ x, Pr b (n+1) x ≠ Pr b n 0 ∧ Pr b (n+2) x ≠ Pr b n 0) := by
  have c : Tendsto (Pr b n) (𝓝 0) (𝓝 (Pr b n 0)) := (iter_continuous hb n).tendsto 0
  have e1 : Pr b (n+1) = fun x => Pr b n (b ^ x) := funext fun x => (Pr_shift b n x).symm
  have e2 : Pr b (n+2) = fun x => Pr b n (b ^ (b ^ x)) := funext fun x => by
    rw [Pr_shift, Pr_shift]
  refine ⟨fun hb1 => ⟨?_, ?_⟩, fun hb1 => ⟨?_, ?_, ?_⟩, fun h1 x => ⟨?_, ?_⟩⟩
  · rw [e1]; exact c.comp (tendsto_rpow_atBot_of_base_gt_one b hb1)
  · induction n with
    | zero => exact tendsto_rpow_atTop_of_base_gt_one b hb1
    | succ n ih =>
      exact (tendsto_rpow_atTop_of_base_gt_one b hb1).comp
        (ih ((iter_continuous hb n).tendsto 0) (funext fun x => (Pr_shift b n x).symm)
          (funext fun x => by rw [Pr_shift, Pr_shift]))
  · rw [e1]; exact c.comp (tendsto_rpow_atTop_of_base_lt_one b (by linarith) hb1)
  · rw [e2]
    exact c.comp ((tendsto_rpow_atTop_of_base_lt_one b (by linarith) hb1).comp
      (tendsto_rpow_atBot_of_base_lt_one b hb hb1))
  · exact tendsto_rpow_atBot_of_base_lt_one b hb hb1
  · rw [← Pr_shift]; exact fun h => (Real.rpow_pos_of_pos hb x).ne' (Pr_inj hb h1 n h)
  · rw [← Pr_shift, ← Pr_shift]
    exact fun h => (Real.rpow_pos_of_pos hb _).ne' (Pr_inj hb h1 n h)

/-- The speed of approach to the finite limits. The constant is `P_n' (0) = λ^n I_1 ⋯ I_n`. -/
theorem Pr_speed (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) : Real.log b ^ n * Aprod b n 0 ≠ 0 ∧
    (1 < b → Tendsto (fun x => (Pr b (n+1) x - Pr b n 0) / b ^ x) atBot (𝓝 (Real.log b ^ n * Aprod b n 0))) ∧
    (b < 1 → Tendsto (fun x => (Pr b (n+1) x - Pr b n 0) / b ^ x) atTop (𝓝 (Real.log b ^ n * Aprod b n 0)) ∧
      Tendsto (fun x => (Pr b (n+2) x - Pr b n 0) / b ^ (b ^ x)) atBot
        (𝓝 (Real.log b ^ n * Aprod b n 0))) := by
  have key : ∀ (l : Filter ℝ) (g : ℝ → ℝ), Tendsto g l (𝓝 0) → (∀ x, 0 < g x) →
      Tendsto (fun x => (Pr b n (g x) - Pr b n 0) / g x) l (𝓝 (Real.log b ^ n * Aprod b n 0)) := by
    intro l g hg pg
    have s := (hasDerivAt_iff_tendsto_slope.1 (Pr_deriv hb n 0)).comp
      (tendsto_nhdsWithin_iff.2 ⟨hg, Eventually.of_forall fun x => (pg x).ne'⟩)
    refine s.congr fun x => ?_
    show slope (Pr b n) 0 (g x) = _
    rw [slope_def_field, sub_zero]
  refine ⟨mul_ne_zero (pow_ne_zero _ (Real.log_ne_zero_of_pos_of_ne_one hb h1)) (Aprod_pos hb n 0).ne',
    fun hb1 => ?_, fun hb1 => ⟨?_, ?_⟩⟩
  · refine (key _ _ (tendsto_rpow_atBot_of_base_gt_one b hb1) fun x => Real.rpow_pos_of_pos hb x).congr
      fun x => ?_
    rw [Pr_shift]
  · refine (key _ _ (tendsto_rpow_atTop_of_base_lt_one b (by linarith) hb1)
      fun x => Real.rpow_pos_of_pos hb x).congr fun x => ?_
    rw [Pr_shift]
  · refine (key _ _ ((tendsto_rpow_atTop_of_base_lt_one b (by linarith) hb1).comp
      (tendsto_rpow_atBot_of_base_lt_one b hb hb1)) fun x => Real.rpow_pos_of_pos hb _).congr fun x => ?_
    show (Pr b n (b ^ (b ^ x)) - _) / _ = _
    rw [Pr_shift, Pr_shift]; rfl

/-- `P_n'' / P_n' = λ (P_0' + ⋯ + P_(n-1)')`. -/
noncomputable def qsum (b : ℝ) (n : Nat) (x : ℝ) : ℝ :=
  ∑ i ∈ Finset.range n, Real.log b ^ (i+1) * Aprod b i x

theorem Aprod_deriv (hb : 0 < b) (n : Nat) (x : ℝ) :
    HasDerivAt (Aprod b n) (Aprod b n x * qsum b n x) x := by
  induction n with
  | zero =>
    have e : Aprod b 0 = fun _ => 1 := funext fun x => by unfold Aprod; simp
    have : Aprod b 0 x * qsum b 0 x = 0 := by unfold qsum; simp
    rw [this, e]; exact hasDerivAt_const x 1
  | succ n ih =>
    have e : Aprod b (n+1) = fun x => Aprod b n x * Pr b (n+1) x :=
      funext fun x => Finset.prod_range_succ _ _
    have := ih.mul (Pr_deriv hb (n+1) x)
    have q : qsum b (n+1) x = qsum b n x + Real.log b ^ (n+1) * Aprod b n x := Finset.sum_range_succ _ _
    rw [e]
    refine this.congr_deriv ?_
    rw [q]
    show Aprod b n x * qsum b n x * Pr b (n+1) x + Aprod b n x * (Real.log b ^ (n+1) * Aprod b (n+1) x) = _
    rw [show Aprod b (n+1) x = Aprod b n x * Pr b (n+1) x from Finset.prod_range_succ _ _]
    ring

/-- The second derivative of `P_n`. -/
theorem Pr_deriv2 (hb : 0 < b) (n : Nat) (x : ℝ) :
    deriv^[2] (Pr b n) x = Real.log b ^ n * (Aprod b n x * qsum b n x) := by
  have e : deriv (Pr b n) = fun x => Real.log b ^ n * Aprod b n x :=
    funext fun x => (Pr_deriv hb n x).deriv
  show deriv (deriv (Pr b n)) x = _
  rw [e]; exact ((Aprod_deriv hb n x).const_mul _).deriv

/-- The function `qsum` satisfies `q' - q²/2 < 0` (a negative Schwarzian derivative). -/
theorem qsum_deriv (hb : 0 < b) (h1 : b ≠ 1) (n : Nat) (x : ℝ) : ∃ d,
    HasDerivAt (qsum b (n+1)) d x ∧ d - qsum b (n+1) x ^ 2 / 2 < 0 := by
  have l0 : Real.log b ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hb h1
  have key : ∀ n, ∃ d, HasDerivAt (qsum b n) d x ∧ d - qsum b n x ^ 2 / 2 =
      -(∑ i ∈ Finset.range n, (Real.log b ^ (i+1) * Aprod b i x) ^ 2) / 2 := by
    intro n
    induction n with
    | zero =>
      have e : qsum b 0 = fun _ => 0 := funext fun x => by unfold qsum; simp
      refine ⟨0, by rw [e]; exact hasDerivAt_const x 0, ?_⟩
      rw [e]; simp
    | succ n ih =>
      obtain ⟨d, hd, e⟩ := ih
      have e' : qsum b (n+1) = fun x => qsum b n x + Real.log b ^ (n+1) * Aprod b n x :=
        funext fun x => Finset.sum_range_succ _ _
      refine ⟨d + Real.log b ^ (n+1) * (Aprod b n x * qsum b n x), ?_, ?_⟩
      · rw [e']; exact hd.add ((Aprod_deriv hb n x).const_mul _)
      · rw [Finset.sum_range_succ, e']
        show d + _ - (qsum b n x + Real.log b ^ (n+1) * Aprod b n x) ^ 2 / 2 = _
        linear_combination e
  obtain ⟨d, hd, e⟩ := key (n+1)
  refine ⟨d, hd, ?_⟩
  rw [e]
  have : 0 < ∑ i ∈ Finset.range (n+1), (Real.log b ^ (i+1) * Aprod b i x) ^ 2 :=
    Finset.sum_pos (fun i _ => by
      have := (Aprod_pos hb i x).ne'
      have := pow_ne_zero (i+1) l0
      positivity) ⟨0, Finset.mem_range.2 (by omega)⟩
  linarith

/-- `P_n` is strictly convex if `b > 1` and `n ≥ 1`, and if `n = 1` for every base. -/
theorem Pr_convex (hb : 0 < b) (h1 : b ≠ 1) : StrictConvexOn ℝ Set.univ (Pr b 1) ∧
    (1 < b → ∀ n, StrictConvexOn ℝ Set.univ (Pr b (n+1))) := by
  have l0 : Real.log b ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hb h1
  constructor
  · refine strictConvexOn_of_deriv2_pos' convex_univ (iter_continuous hb 1).continuousOn fun x _ => ?_
    rw [Pr_deriv2 hb]
    have : qsum b 1 x = Real.log b := by unfold qsum Aprod; simp
    rw [this]
    have p := mul_pos (Aprod_pos hb 1 x) (mul_self_pos.2 l0)
    linarith
  · intro hb1 n
    have l1 := Real.log_pos hb1
    refine strictConvexOn_of_deriv2_pos' convex_univ (iter_continuous hb (n+1)).continuousOn fun x _ => ?_
    rw [Pr_deriv2 hb]
    have : 0 < qsum b (n+1) x := Finset.sum_pos (fun i _ => by
      have := Aprod_pos hb i x
      positivity) ⟨0, Finset.mem_range.2 (by omega)⟩
    have := Aprod_pos hb (n+1) x
    positivity

/-- `u b^u → 0` as `u → ∞`, for `0 < b < 1`. -/
theorem mul_rpow_tendsto (hb : 0 < b) (hb1 : b < 1) :
    Tendsto (fun u : ℝ => u * b ^ u) atTop (𝓝 0) := by
  have c0 : 0 < -Real.log b := by linarith [Real.log_neg hb hb1]
  have := ((Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).comp
    (tendsto_id.const_mul_atTop c0)).div_const (-Real.log b)
  rw [zero_div] at this
  refine this.congr fun u => ?_
  show (-Real.log b * u) ^ 1 * Real.exp (-(-Real.log b * u)) / -Real.log b = _
  rw [Real.rpow_def_of_pos hb, pow_one, show -(-Real.log b * u) = Real.log b * u by ring]
  have l0 : Real.log b ≠ 0 := (neg_pos.1 c0).ne
  field_simp

/-- For `0 < b < 1` and `n ≥ 2`, `P_n` has exactly one inflection point: the second derivative
has opposite signs on its two sides. -/
theorem Pr_inflection (hb : 0 < b) (hb1 : b < 1) (m : Nat) : ∃ x₀ : ℝ,
    (∀ x, deriv^[2] (Pr b (m+2)) x = 0 ↔ x = x₀) ∧
    (∀ x, x < x₀ → 0 < Real.log b ^ (m+2) * deriv^[2] (Pr b (m+2)) x) ∧
    ∀ x, x₀ < x → Real.log b ^ (m+2) * deriv^[2] (Pr b (m+2)) x < 0 := by
  have l0 : Real.log b < 0 := Real.log_neg hb hb1
  -- a strictly decreasing function with the sign of `qsum`
  obtain ⟨r, hr⟩ : ∃ r : ℝ → ℝ, r = fun x => qsum b (m+2) x * Real.exp (-(Real.log (Aprod b (m+2) x)) / 2) :=
    ⟨_, rfl⟩
  have dr : ∀ x, ∃ d, HasDerivAt r d x ∧ d < 0 := by
    intro x
    obtain ⟨d, hd, e⟩ := qsum_deriv hb hb1.ne (m+1) x
    have p := (Aprod_pos hb (m+2) x).ne'
    have a := (((Aprod_deriv hb (m+2) x).log p).neg.div_const 2).exp
    refine ⟨_, by rw [hr]; exact hd.mul a, ?_⟩
    have E := Real.exp_pos (-(Real.log (Aprod b (m+2) x)) / 2)
    have : d * Real.exp (-(Real.log (Aprod b (m+2) x)) / 2) + qsum b (m+1+1) x *
        (Real.exp (-(Real.log (Aprod b (m+2) x)) / 2) *
          (-(Aprod b (m+2) x * qsum b (m+2) x / Aprod b (m+2) x) / 2)) =
        (d - qsum b (m+2) x ^ 2 / 2) * Real.exp (-(Real.log (Aprod b (m+2) x)) / 2) := by
      rw [mul_div_cancel_left₀ _ p]; ring
    exact this.trans_lt (mul_neg_of_neg_of_pos e E)
  have ra : StrictAnti r := strictAnti_of_deriv_neg fun x => by
    obtain ⟨d, hd, e⟩ := dr x; rwa [hd.deriv]
  have rc : Continuous r := continuous_iff_continuousAt.2 fun x => by
    obtain ⟨d, hd, _⟩ := dr x; exact hd.continuousAt
  have sg : ∀ x, (0 < r x ↔ 0 < qsum b (m+2) x) ∧ (r x < 0 ↔ qsum b (m+2) x < 0) ∧
      (r x = 0 ↔ qsum b (m+2) x = 0) := by
    intro x
    have E := Real.exp_pos (-(Real.log (Aprod b (m+2) x)) / 2)
    rw [hr]
    exact ⟨mul_pos_iff_of_pos_right E, ⟨fun h => neg_of_mul_neg_left h E.le,
      fun h => mul_neg_of_neg_of_pos h E⟩, mul_eq_zero_iff_right E.ne'⟩
  -- the terms of the sum
  have lt1 : ∀ i x, Pr b (i+2) x < 1 := fun i x =>
    Real.rpow_lt_one hb.le hb1 (Real.rpow_pos_of_pos hb _)
  have pp : ∀ i x, 0 < Pr b (i+1) x := fun i x => Real.rpow_pos_of_pos hb _
  have bound : ∀ i x, Aprod b (i+2) x ≤ b ^ x * b ^ (b ^ x) := by
    intro i x
    induction i with
    | zero =>
      unfold Aprod
      rw [Finset.prod_range_succ, Finset.prod_range_succ, Finset.prod_range_zero, one_mul]; exact le_rfl
    | succ i ih =>
      have e : Aprod b (i+1+2) x = Aprod b (i+2) x * Pr b (i+2+1) x := Finset.prod_range_succ _ _
      rw [e]
      exact (mul_le_of_le_one_right (Aprod_pos hb _ x).le (lt1 (i+1) x).le).trans ih
  have split : ∀ x, qsum b (m+2) x = ∑ i ∈ Finset.range m, Real.log b ^ (i+3) * Aprod b (i+2) x +
      Real.log b ^ 2 * b ^ x + Real.log b := by
    intro x
    unfold qsum
    rw [Finset.sum_range_succ', Finset.sum_range_succ']
    have e0 : Aprod b 0 x = 1 := by unfold Aprod; simp
    have e1 : Aprod b (0+1) x = b ^ x := by unfold Aprod; simp; rfl
    rw [e0, e1]; ring_nf
  have tail : ∀ l : Filter ℝ, Tendsto (fun x : ℝ => b ^ x * b ^ (b ^ x)) l (𝓝 0) →
      Tendsto (fun x => ∑ i ∈ Finset.range m, Real.log b ^ (i+3) * Aprod b (i+2) x) l (𝓝 0) := by
    intro l hl
    have := tendsto_finsetSum (Finset.range m) fun i _ =>
      (squeeze_zero (fun x => (Aprod_pos hb (i+2) x).le) (bound i) hl).const_mul (Real.log b ^ (i+3))
    simpa using this
  have T1 : Tendsto (fun x : ℝ => b ^ x) atTop (𝓝 0) :=
    tendsto_rpow_atTop_of_base_lt_one b (by linarith) hb1
  have T2 : Tendsto (fun x : ℝ => b ^ x) atBot atTop := tendsto_rpow_atBot_of_base_lt_one b hb hb1
  obtain ⟨xr, hxr⟩ : ∃ x, r x < 0 := by
    have a : Tendsto (fun x : ℝ => b ^ x * b ^ (b ^ x)) atTop (𝓝 0) := by
      have := T1.mul (((Real.continuous_const_rpow hb.ne').tendsto 0).comp T1)
      rwa [zero_mul] at this
    have s := ((tail _ a).add (T1.const_mul (Real.log b ^ 2))).add_const (Real.log b)
    rw [mul_zero, add_zero, zero_add] at s
    obtain ⟨x, hx⟩ := (s.eventually (gt_mem_nhds l0)).exists
    exact ⟨x, ((sg x).2.1).2 (by rw [split]; exact hx)⟩
  obtain ⟨xl, hxl⟩ : ∃ x, 0 < r x := by
    have a : Tendsto (fun x : ℝ => b ^ x * b ^ (b ^ x)) atBot (𝓝 0) := (mul_rpow_tendsto hb hb1).comp T2
    have s := tendsto_atTop_add_const_right _ (Real.log b)
      ((tail _ a).add_atTop (T2.const_mul_atTop (by have := mul_self_pos.2 l0.ne; nlinarith : 0 < Real.log b ^ 2)))
    obtain ⟨x, hx⟩ := (s.eventually_gt_atTop 0).exists
    exact ⟨x, ((sg x).1).2 (by rw [split]; exact hx)⟩
  obtain ⟨x₀, _, h0⟩ := intermediate_value_Icc' (ra.lt_iff_gt.1 (hxr.trans hxl)).le rc.continuousOn
    (show (0 : ℝ) ∈ Set.Icc _ _ from ⟨hxr.le, hxl.le⟩)
  have L2 : 0 < Real.log b ^ (m+2) * Real.log b ^ (m+2) := mul_self_pos.2 (pow_ne_zero _ l0.ne)
  have form : ∀ x, Real.log b ^ (m+2) * deriv^[2] (Pr b (m+2)) x =
      Real.log b ^ (m+2) * Real.log b ^ (m+2) * Aprod b (m+2) x * qsum b (m+2) x := fun x => by
    rw [Pr_deriv2 hb]; ring
  refine ⟨x₀, fun x => ?_, fun x hx => ?_, fun x hx => ?_⟩
  · rw [Pr_deriv2 hb, mul_eq_zero_iff_left (pow_ne_zero _ l0.ne),
      mul_eq_zero_iff_left (Aprod_pos hb (m+2) x).ne', ← (sg x).2.2, ← h0]
    exact ra.injective.eq_iff
  · rw [form]
    have := ra hx
    rw [h0] at this
    exact mul_pos (mul_pos L2 (Aprod_pos hb _ x)) ((sg x).1.1 this)
  · rw [form]
    have := ra hx
    rw [h0] at this
    exact mul_neg_of_pos_of_neg (mul_pos L2 (Aprod_pos hb _ x)) ((sg x).2.1.1 this)

/-- The inflection point of `P_2` is at height `1/e`, for every base `0 < b < 1`. -/
theorem inflection_height (hb : 0 < b) (hb1 : b < 1) {x : ℝ} (h : deriv^[2] (Pr b 2) x = 0) :
    Pr b 2 x = 1 / Real.exp 1 := by
  have l0 : Real.log b ≠ 0 := (Real.log_neg hb hb1).ne
  rw [Pr_deriv2 hb, mul_eq_zero_iff_left (pow_ne_zero _ l0),
    mul_eq_zero_iff_left (Aprod_pos hb 2 x).ne'] at h
  have e : qsum b 2 x = Real.log b * (1 + Real.log b * b ^ x) := by
    unfold qsum Aprod
    rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_zero, Finset.prod_range_zero,
      Finset.prod_range_succ, Finset.prod_range_zero]
    show 0 + Real.log b ^ (0+1) * 1 + Real.log b ^ (1+1) * (1 * b ^ x) = _
    ring
  rw [e, mul_eq_zero_iff_left l0] at h
  show b ^ (b ^ x) = _
  rw [Real.rpow_def_of_pos hb, show Real.log b * b ^ x = -1 by linarith, Real.exp_neg, one_div]

end Shape

/-! ### Fixed points, the cycle of order two, the iterates and `D(b,∞)` (Section 3) -/

section Dynamics
open Filter Topology

variable {b : ℝ}

theorem lt_one_of_small (h : b < Real.exp (-Real.exp 1)) : b < 1 :=
  h.trans (Real.exp_lt_one_iff.2 (neg_lt_zero.2 (Real.exp_pos 1)))

/-- For `b < e^(-e)`: between the fixed point `p` and the upper end `v` of the cycle, `b^(b^r) > r`. -/
theorem lt_exp_exp_general (hb : 0 < b) (hS : b < Real.exp (-Real.exp 1)) {p u v r : ℝ} (hp : b ^ p = p)
    (hu : 0 < u) (huv : b ^ u = v) (hvu : b ^ v = u) (h1 : p < r) (h2 : r < v) :
    r < b ^ (b ^ r) := by
  have hp0 : 0 < p := by rw [← hp]; exact Real.rpow_pos_of_pos hb p
  have hr0 : 0 < r := hp0.trans h1
  have hv0 : 0 < v := hr0.trans h2
  obtain ⟨l, hl⟩ : ∃ l, l = -Real.log b := ⟨_, rfl⟩
  have hE : ∀ t : ℝ, b ^ t = Real.exp (-(l * t)) := by
    intro t; rw [Real.rpow_def_of_pos hb, hl]; congr 1; ring
  have hl4 : Real.exp 1 < l := by
    have h := Real.log_lt_log hb hS
    rw [Real.log_exp] at h; linarith
  have hl0 : 0 < l := (Real.exp_pos 1).trans hl4
  have hlp : Real.log p = -(l * p) := by
    have := congrArg Real.log hp
    rw [hE, Real.log_exp] at this; exact this.symm
  have hlv : Real.log v = -(l * u) := by rw [← huv, hE, Real.log_exp]
  -- `l p ≥ 1`
  have hw : 1 ≤ l * p := by
    by_contra h
    push Not at h
    have h3 : Real.exp (l * p) < Real.exp 1 := Real.exp_lt_exp.2 h
    have h4 : p * Real.exp (l * p) = 1 := by
      have : p = Real.exp (-(l * p)) := by rw [← hE]; exact hp.symm
      calc p * Real.exp (l * p) = Real.exp (-(l * p)) * Real.exp (l * p) := by rw [← this]
        _ = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
    have h5 : l = l * p * Real.exp (l * p) := by rw [mul_assoc, h4, mul_one]
    have h6 : l * p * Real.exp (l * p) ≤ Real.exp (l * p) := by
      nlinarith [Real.exp_pos (l * p)]
    have := Real.exp_one_lt_d9
    have := Real.log_two_gt_d9
    linarith
  have hmem : -Real.log l ≤ Real.log p := by
    have h := Real.log_nonneg hw
    rw [Real.log_mul hl0.ne' hp0.ne'] at h; linarith
  have q1 : Real.log p < Real.log r := Real.log_lt_log hp0 h1
  have q2 : Real.log r < Real.log v := Real.log_lt_log hr0 h2
  have hseg : Real.log r ∈ openSegment ℝ (Real.log p) (Real.log v) := by
    rw [openSegment_eq_Ioo (q1.trans q2)]; exact ⟨q1, q2⟩
  have hc := (strictConvexOn_aux hl0).lt_on_openSegment (Set.mem_Ici.2 hmem)
    (Set.mem_Ici.2 (hmem.trans (q1.trans q2).le)) (q1.trans q2).ne hseg
  have vp : Real.log p + l * Real.exp (-(l * Real.exp (Real.log p))) = 0 := by
    rw [Real.exp_log hp0, ← hE, hp, hlp]; ring
  have vv : Real.log v + l * Real.exp (-(l * Real.exp (Real.log v))) = 0 := by
    rw [Real.exp_log hv0, ← hE, hvu, hlv]; ring
  simp only [vp, vv, max_self] at hc
  rw [Real.exp_log hr0, ← hE] at hc
  rw [hE (b ^ r), ← Real.log_lt_iff_lt_exp hr0]
  linarith

/-- From a point above `p`, the even iterates come up to `v` or stay above it. -/
theorem even_iter_large_general (hb : 0 < b) (hE : b < Real.exp (-Real.exp 1)) {p u v t : ℝ} (hp : b ^ p = p)
    (hu : 0 < u) (huv : b ^ u = v) (hvu : b ^ v = u) (ht : p < t) {e : ℝ} (he : 0 < e) :
    ∃ N : Nat, ∀ j, N ≤ j → v - e < iter (fun r : ℝ => b ^ r) (2 * j) t := by
  have hb1 : b < 1 := lt_one_of_small hE
  have hs : ∀ j : Nat, iter (fun r : ℝ => b ^ r) (2 * (j+1)) t =
      b ^ (b ^ iter (fun r : ℝ => b ^ r) (2 * j) t) := fun j => rfl
  have hfv : b ^ (b ^ v) = v := by rw [hvu, huv]
  rcases le_or_gt v t with h | h
  · refine ⟨0, fun j _ => ?_⟩
    have : v ≤ iter (fun r : ℝ => b ^ r) (2 * j) t := by
      induction j with
      | zero => exact h
      | succ j ih => rw [hs, ← hfv]; exact exp_exp_mono hb hb1 (ih (Nat.zero_le _))
    linarith
  · have hle : ∀ j : Nat, t ≤ iter (fun r : ℝ => b ^ r) (2 * j) t ∧
        iter (fun r : ℝ => b ^ r) (2 * j) t ≤ v := by
      intro j
      induction j with
      | zero => exact ⟨le_refl _, h.le⟩
      | succ j ih =>
        rw [hs]
        exact ⟨(lt_exp_exp_general hb hE hp hu huv hvu ht h).le.trans (exp_exp_mono hb hb1 ih.1),
          by conv_rhs => rw [← hfv]
             exact exp_exp_mono hb hb1 ih.2⟩
    have hm : Monotone fun j : Nat => iter (fun r : ℝ => b ^ r) (2 * j) t := by
      refine monotone_nat_of_le_succ fun j => ?_
      show iter (fun r : ℝ => b ^ r) (2 * j) t ≤ iter (fun r : ℝ => b ^ r) (2 * (j+1)) t
      rw [hs]
      rcases (hle j).2.lt_or_eq with h' | h'
      · exact (lt_exp_exp_general hb hE hp hu huv hvu (ht.trans_le (hle j).1) h').le
      · rw [h', hfv]
    have hbd : BddAbove (Set.range fun j : Nat => iter (fun r : ℝ => b ^ r) (2 * j) t) :=
      ⟨v, by rintro _ ⟨j, rfl⟩; exact (hle j).2⟩
    have tq := tendsto_atTop_ciSup hm hbd
    generalize (⨆ j : Nat, iter (fun r : ℝ => b ^ r) (2 * j) t) = q at tq
    have hcE : Continuous fun r : ℝ => b ^ r := Real.continuous_const_rpow hb.ne'
    have hq : b ^ (b ^ q) = q :=
      tendsto_nhds_unique (((hcE.comp hcE).tendsto q).comp tq)
        ((Filter.tendsto_add_atTop_iff_nat 1).2 tq)
    have q1 : t ≤ q := ge_of_tendsto' tq fun j => (hle j).1
    have q2 : q ≤ v := le_of_tendsto' tq fun j => (hle j).2
    have q3 : q = v := by
      rcases q2.lt_or_eq with h' | h'
      · have := lt_exp_exp_general hb hE hp hu huv hvu (ht.trans_le q1) h'
        rw [hq] at this; exact absurd this (lt_irrefl _)
      · exact h'
    rw [q3] at tq
    exact Filter.eventually_atTop.1 (tq.eventually (lt_mem_nhds (by linarith : v - e < v)))

/-- Above the upper point `v` of the cycle, `b^(b^r) < r`. -/
theorem exp_exp_lt_general (hb : 0 < b) (hE : b < Real.exp (-Real.exp 1)) {p u v r : ℝ} (hp : b ^ p = p)
    (huv : b ^ u = v) (hvu : b ^ v = u) (hpv : p < v) (h : v < r) : b ^ (b ^ r) < r := by
  have hb1 : b < 1 := lt_one_of_small hE
  by_contra hc
  push Not at hc
  have r1 : r < 1 := hc.trans_lt (Real.rpow_lt_one hb.le hb1 (Real.rpow_pos_of_pos hb _))
  have cF : Continuous fun t : ℝ => b ^ (b ^ t) - t :=
    ((Real.continuous_const_rpow hb.ne').comp (Real.continuous_const_rpow hb.ne')).sub continuous_id
  obtain ⟨w, hw, e⟩ := intermediate_value_Icc' r1.le cF.continuousOn
    (show (0 : ℝ) ∈ Set.Icc _ _ from
      ⟨by linarith [Real.rpow_lt_one hb.le hb1 (Real.rpow_pos_of_pos hb (1 : ℝ))], by linarith⟩)
  have e' : b ^ (b ^ w) = w := by
    have : b ^ (b ^ w) - w = 0 := e
    linarith
  have := lt_exp_exp_general hb hE hp (Real.rpow_pos_of_pos hb w) e' rfl hpv (h.trans_le hw.1)
  rw [hvu, huv] at this
  exact lt_irrefl _ this

/-- For `b < e^(-e)` the cycle is unique. -/
theorem cycle_unique_general (hb : 0 < b) (hE : b < Real.exp (-Real.exp 1)) {u v u' v' : ℝ} (hu : 0 < u) (huv : b ^ u = v)
    (hvu : b ^ v = u) (h : u < v) (hu' : 0 < u') (huv' : b ^ u' = v') (hvu' : b ^ v' = u')
    (h' : u' < v') : u = u' ∧ v = v' := by
  have hb1 : b < 1 := lt_one_of_small hE
  obtain ⟨p, hp, _⟩ := fixed_exists_unique hb hb1
  have a := (fixed_in_cycle hb hb1 hp huv hvu h).2
  have a' := (fixed_in_cycle hb hb1 hp huv' hvu' h').2
  have e : v = v' := by
    rcases lt_trichotomy v v' with c | c | c
    · have := lt_exp_exp_general hb hE hp hu' huv' hvu' a c
      rw [hvu, huv] at this; exact absurd this (lt_irrefl _)
    · exact c
    · have := lt_exp_exp_general hb hE hp hu huv hvu a' c
      rw [hvu', huv'] at this; exact absurd this (lt_irrefl _)
  exact ⟨by rw [← hvu, ← hvu', e], e⟩

/-- For `b < e^(-e)` the even iterates tend to `v` from the points above `p`, and to `u` from the
points below `p`. -/
theorem even_tendsto_general (hb : 0 < b) (hE : b < Real.exp (-Real.exp 1)) {p u v : ℝ} (hp : b ^ p = p) (hu : 0 < u)
    (huv : b ^ u = v) (hvu : b ^ v = u) (h : u < v) :
    (∀ t, p < t → Tendsto (fun m => Pr b (2*m) t) atTop (𝓝 v)) ∧
    (∀ t, t < p → Tendsto (fun m => Pr b (2*m) t) atTop (𝓝 u)) := by
  have hb1 : b < 1 := lt_one_of_small hE
  obtain ⟨h1, h2⟩ := fixed_in_cycle hb hb1 hp huv hvu h
  have hfv : b ^ (b ^ v) = v := by rw [hvu, huv]
  have st : ∀ m t, Pr b (2*(m+1)) t = b ^ (b ^ Pr b (2*m) t) := fun _ _ => rfl
  have cF : Continuous fun t : ℝ => b ^ (b ^ t) :=
    (Real.continuous_const_rpow hb.ne').comp (Real.continuous_const_rpow hb.ne')
  have fv : ∀ m, Pr b (2*m) v = v := by
    intro m
    induction m with
    | zero => rfl
    | succ m ih => rw [st, ih, hfv]
  have up : ∀ t, p < t → Tendsto (fun m => Pr b (2*m) t) atTop (𝓝 v) := by
    intro t ht
    -- an upper bound from the points above `v`
    have top : ∀ t, v ≤ t → Tendsto (fun m => Pr b (2*m) t) atTop (𝓝 v) := by
      intro t ht
      have ge : ∀ m, v ≤ Pr b (2*m) t := fun m => by
        have := (even_strictMono hb hb1 m).monotone ht
        rwa [fv] at this
      have an : Antitone fun m => Pr b (2*m) t := antitone_nat_of_succ_le fun m => by
        rw [st]
        rcases (ge m).lt_or_eq with c | c
        · exact (exp_exp_lt_general hb hE hp huv hvu h2 c).le
        · rw [← c, hfv]
      have l := tendsto_atTop_ciInf an ⟨v, by rintro _ ⟨m, rfl⟩; exact ge m⟩
      generalize (⨅ m, Pr b (2*m) t) = q at l
      have q1 : v ≤ q := ge_of_tendsto' l ge
      have q2 : b ^ (b ^ q) = q :=
        tendsto_nhds_unique ((cF.tendsto q).comp l) ((tendsto_add_atTop_iff_nat 1).2 l)
      rcases q1.lt_or_eq with c | c
      · have := exp_exp_lt_general hb hE hp huv hvu h2 c
        rw [q2] at this; exact absurd this (lt_irrefl _)
      · rwa [c]
    have T := top (max t v) (le_max_right _ _)
    rw [Metric.tendsto_atTop] at T ⊢
    intro e he
    obtain ⟨N, hN⟩ := T e he
    obtain ⟨N', hN'⟩ := even_iter_large_general hb hE hp hu huv hvu ht he
    refine ⟨max N N', fun m hm => ?_⟩
    have a := hN m ((le_max_left _ _).trans hm)
    have c : v - e < Pr b (2*m) t := hN' m ((le_max_right _ _).trans hm)
    have d := (even_strictMono hb hb1 m).monotone (le_max_left t v)
    rw [Real.dist_eq, abs_lt] at a ⊢
    constructor <;> linarith
  refine ⟨up, fun t ht => ?_⟩
  have a := up (b ^ t) (by
    have := Real.rpow_lt_rpow_of_exponent_gt hb hb1 ht
    rwa [hp] at this)
  have v0 : v ≠ 0 := by linarith
  have c := (a.log v0).div_const (Real.log b)
  have e : Real.log v / Real.log b = u := by
    show Real.logb b v = u
    rw [← huv, Real.logb_rpow hb hb1.ne]
  rw [e] at c
  refine c.congr fun m => ?_
  show Real.logb b (Pr b (2*m) (b ^ t)) = _
  rw [Pr_shift, Pr_succ, Real.logb_rpow hb hb1.ne]

/-- The real fixed points of `t ↦ b^t`. -/
theorem fixed_points : (∀ b : ℝ, 0 < b → b < 1 → ∃ p, 0 < p ∧ p < 1 ∧ ∀ q, b ^ q = q ↔ q = p) ∧
    (∀ b : ℝ, 1 < b → b < Real.exp (1 / Real.exp 1) → ∃ α β, 1 < α ∧ α < Real.exp 1 ∧ Real.exp 1 < β ∧
      (∀ q, b ^ q = q ↔ q = α ∨ q = β) ∧ (∀ s, s < α → s < b ^ s) ∧
      (∀ s, α < s → s < β → b ^ s < s) ∧ ∀ s, β < s → s < b ^ s) ∧
    (∀ q, Real.exp (1 / Real.exp 1) ^ q = q ↔ q = Real.exp 1) ∧
    (∀ b : ℝ, Real.exp (1 / Real.exp 1) < b → ∀ q, b ^ q ≠ q) := by
  have e0 := Real.exp_pos 1
  refine ⟨?_, ?_, ?_, fun b hb q => (lt_rpow_of_large hb q).ne'⟩
  · intro b hb hb1
    obtain ⟨p, hp, u⟩ := fixed_exists_unique hb hb1
    have hp' : b ^ p = p := hp
    have p0 : 0 < p := by rw [← hp']; exact Real.rpow_pos_of_pos hb p
    exact ⟨p, p0, by rw [← hp']; exact Real.rpow_lt_one hb.le hb1 p0, fun q => ⟨u q, fun h => by rw [h, hp']⟩⟩
  · intro b hb1 hE
    have hb : 0 < b := by linarith
    obtain ⟨β, hβ, mβ⟩ := exists_largest_fixed hb1 hE.le
    obtain ⟨α, a0, ab, hα, lo, mid⟩ := exists_smallest_fixed hb1 hE.le hβ mβ
    have he : b ^ Real.exp 1 < Real.exp 1 := by
      rw [Real.rpow_def_of_pos hb]
      refine Real.exp_lt_exp.2 ?_
      have := (Real.log_lt_iff_lt_exp hb).2 hE
      rwa [lt_div_iff₀ e0] at this
    have hi : ∀ s, β < s → s < b ^ s := by
      intro s hs
      by_contra h
      push Not at h
      obtain ⟨q, q1, q2⟩ := exists_fixed_above hb1 h
      linarith [mβ q q2]
    have ne1 : α < Real.exp 1 := by
      rcases lt_trichotomy α (Real.exp 1) with h | h | h
      · exact h
      · rw [← h, hα] at he; exact absurd he (lt_irrefl _)
      · linarith [lo _ h]
    have ne2 : Real.exp 1 < β := by
      rcases lt_trichotomy (Real.exp 1) β with h | h | h
      · exact h
      · rw [h, hβ] at he; exact absurd he (lt_irrefl _)
      · linarith [hi _ h]
    have a1 : 1 < α := by
      have o : b ^ (1 : ℝ) = b := Real.rpow_one b
      have : (1 : ℝ) < Real.exp 1 := Real.one_lt_exp_iff.2 one_pos
      rcases lt_trichotomy 1 α with h | h | h
      · exact h
      · rw [← h, o] at hα; linarith
      · have := mid 1 h (by linarith)
        rw [o] at this; linarith
    refine ⟨α, β, a1, ne1, ne2, fun q => ⟨fun h => ?_, ?_⟩, lo, mid, hi⟩
    · rcases lt_trichotomy q α with c | c | c
      · linarith [lo q c]
      · exact Or.inl c
      · rcases lt_trichotomy q β with d | d | d
        · linarith [mid q c d]
        · exact Or.inr d
        · linarith [hi q d]
    · rintro (rfl | rfl) <;> assumption
  · intro q
    have f : Real.exp (1 / Real.exp 1) ^ q = Real.exp (q / Real.exp 1) := by
      rw [← Real.exp_mul]; congr 1; ring
    rw [f]
    constructor
    · intro h
      by_contra hq
      have n : q / Real.exp 1 - 1 ≠ 0 := by
        intro c; exact hq (by field_simp at c; linarith)
      have a := Real.add_one_lt_exp n
      rw [Real.exp_sub, h, sub_add_cancel] at a
      exact lt_irrefl _ a
    · rintro rfl; rw [div_self e0.ne']

/-- The derivative of the second iterate `E²`. -/
theorem second_deriv (hb : 0 < b) (x : ℝ) : HasDerivAt (fun t : ℝ => b ^ (b ^ t))
    (Real.log b ^ 2 * b ^ x * b ^ (b ^ x)) x := by
  have := HasDerivAt.comp x (rpow_deriv hb (b ^ x)) (rpow_deriv hb x)
  exact this.congr_deriv (by ring)

/-- For `e^(-e) ≤ b < 1` there is no cycle of order two. -/
theorem small_of_cycle (hb : 0 < b) (hb1 : b < 1) {u v : ℝ} (huv : b ^ u = v) (hvu : b ^ v = u)
    (h : u < v) : b < Real.exp (-Real.exp 1) := by
  by_contra hc
  push Not at hc
  obtain ⟨p, hp, _⟩ := fixed_exists_unique hb hb1
  have hp' : b ^ p = p := hp
  obtain ⟨h1, h2⟩ := fixed_in_cycle hb hb1 hp' huv hvu h
  obtain ⟨l, hl⟩ : ∃ l, l = -Real.log b := ⟨_, rfl⟩
  have l0 : 0 < l := by rw [hl]; linarith [Real.log_neg hb hb1]
  have le : l ≤ Real.exp 1 := by
    have := Real.log_le_log (Real.exp_pos _) hc
    rw [Real.log_exp] at this; linarith
  -- at a point with derivative 1, `λ b^ξ = 1`
  have key : ∀ x : ℝ, Real.log b ^ 2 * b ^ x * b ^ (b ^ x) = 1 → l * b ^ x = 1 := by
    intro x hx
    have px := Real.rpow_pos_of_pos hb x
    rw [Real.rpow_def_of_pos hb (b ^ x), show Real.log b = -l by rw [hl]; ring] at hx
    by_contra ne
    have a := Real.add_one_lt_exp (sub_ne_zero.2 ne)
    rw [sub_add_cancel, Real.exp_sub] at a
    have c := (lt_div_iff₀ (Real.exp_pos 1)).1 a
    have d : Real.exp (-l * b ^ x) * Real.exp (l * b ^ x) = 1 := by
      rw [← Real.exp_add, neg_mul, neg_add_cancel, Real.exp_zero]
    have w0 : 0 < l * b ^ x := mul_pos l0 px
    have E := Real.exp_pos (-l * b ^ x)
    have f : l * b ^ x * Real.exp 1 * Real.exp (-l * b ^ x) < 1 := by
      have := mul_lt_mul_of_pos_right c E
      rw [mul_comm (Real.exp (l * b ^ x)), d] at this; exact this
    have g : l * (l * b ^ x * Real.exp (-l * b ^ x)) ≤ Real.exp 1 * (l * b ^ x * Real.exp (-l * b ^ x)) :=
      mul_le_mul_of_nonneg_right le (by positivity)
    nlinarith
  have cF : Continuous fun t : ℝ => b ^ (b ^ t) :=
    continuous_iff_continuousAt.2 fun x => (second_deriv hb x).continuousAt
  have mv : ∀ s t, s < t → b ^ (b ^ s) = s → b ^ (b ^ t) = t → ∃ x, s < x ∧ x < t ∧ l * b ^ x = 1 := by
    intro s t hst hs ht
    obtain ⟨x, hx, e⟩ := exists_hasDerivAt_eq_slope _ _ hst cF.continuousOn fun x _ => second_deriv hb x
    rw [hs, ht, div_self (by linarith)] at e
    exact ⟨x, hx.1, hx.2, key x e⟩
  obtain ⟨x, x1, x2, ex⟩ := mv u p h1 (by rw [huv, hvu]) (by rw [hp', hp'])
  obtain ⟨y, y1, y2, ey⟩ := mv p v h2 (by rw [hp', hp']) (by rw [hvu, huv])
  have := base_rpow_inj hb hb1.ne (mul_left_cancel₀ l0.ne' (ex.trans ey.symm))
  linarith

/-- For `b < e^(-e)`, `-p ln b > 1` at the fixed point. -/
theorem one_lt_at_fixed (hb : 0 < b) (hE : b < Real.exp (-Real.exp 1)) {p : ℝ} (hp : b ^ p = p) :
    1 < -Real.log b * p := by
  have p0 : 0 < p := by rw [← hp]; exact Real.rpow_pos_of_pos hb p
  have l1 : Real.exp 1 < -Real.log b := by
    have := Real.log_lt_log hb hE
    rw [Real.log_exp] at this; linarith
  by_contra h
  push Not at h
  have a : p * Real.exp (-Real.log b * p) = 1 := by
    have : p = Real.exp (Real.log b * p) := by rw [← Real.rpow_def_of_pos hb]; exact hp.symm
    nth_rewrite 1 [this]
    rw [← Real.exp_add, show Real.log b * p + -Real.log b * p = 0 by ring, Real.exp_zero]
  have c := Real.exp_le_exp.2 h
  have d := mul_le_mul_of_nonneg_left c p0.le
  rw [a] at d
  have := mul_lt_mul_of_pos_right l1 p0
  linarith

/-- For `b < e^(-e)` there is a cycle of order two. -/
theorem cycle_exists (hb : 0 < b) (hE : b < Real.exp (-Real.exp 1)) :
    ∃ u v : ℝ, 0 < u ∧ u < v ∧ b ^ u = v ∧ b ^ v = u := by
  have hb1 := lt_one_of_small hE
  obtain ⟨p, hp, _⟩ := fixed_exists_unique hb hb1
  have hp' : b ^ p = p := hp
  have k := one_lt_at_fixed hb hE hp'
  have d := second_deriv hb p
  rw [hp', hp'] at d
  have d1 : 1 < Real.log b ^ 2 * p * p := by nlinarith
  have s := hasDerivAt_iff_tendsto_slope.1 d
  have s' : Tendsto (slope (fun t : ℝ => b ^ (b ^ t)) p) (𝓝[>] p) (𝓝 (Real.log b ^ 2 * p * p)) :=
    s.mono_left (nhdsWithin_mono _ fun x hx => (ne_of_gt hx))
  obtain ⟨t, ht, ht'⟩ := ((s'.eventually (lt_mem_nhds d1)).and self_mem_nhdsWithin).exists
  have pt : p < t := ht'
  rw [slope_def_field, hp', hp', lt_div_iff₀ (by linarith)] at ht
  have t1 : t < 1 := by
    have := Real.rpow_lt_one hb.le hb1 (Real.rpow_pos_of_pos hb t)
    linarith
  have cF : Continuous fun t : ℝ => b ^ (b ^ t) - t :=
    (continuous_iff_continuousAt.2 fun x => (second_deriv hb x).continuousAt).sub continuous_id
  obtain ⟨v, hv, e⟩ := intermediate_value_Icc' t1.le cF.continuousOn
    (show (0 : ℝ) ∈ Set.Icc _ _ from
      ⟨by linarith [Real.rpow_lt_one hb.le hb1 (Real.rpow_pos_of_pos hb (1 : ℝ))], by linarith⟩)
  have e' : b ^ (b ^ v) = v := by have : b ^ (b ^ v) - v = 0 := e; linarith
  have pv : p < v := pt.trans_le hv.1
  have := Real.rpow_lt_rpow_of_exponent_gt hb hb1 pv
  rw [hp'] at this
  exact ⟨b ^ v, v, Real.rpow_pos_of_pos hb v, by linarith, e', rfl⟩

/-- The fixed points of `E²`, for `0 < b < 1`. -/
theorem fixed_second (hb : 0 < b) (hb1 : b < 1) {p : ℝ} (hp : b ^ p = p) :
    (Real.exp (-Real.exp 1) ≤ b → ∀ t, b ^ (b ^ t) = t ↔ t = p) ∧
    (∀ u v, u < v → b ^ u = v → b ^ v = u → ∀ t, b ^ (b ^ t) = t ↔ t = u ∨ t = p ∨ t = v) := by
  obtain ⟨p', _, un⟩ := fixed_exists_unique hb hb1
  have uq : ∀ t, b ^ t = t → t = p := fun t ht => (un t ht).trans (un p hp).symm
  have cyc : ∀ t, b ^ (b ^ t) = t → t ≠ p → ∃ u v, 0 < u ∧ u < v ∧ b ^ u = v ∧ b ^ v = u ∧ (t = u ∨ t = v) := by
    intro t ht hne
    have t0 : 0 < t := by rw [← ht]; exact Real.rpow_pos_of_pos hb _
    rcases lt_trichotomy t (b ^ t) with c | c | c
    · exact ⟨t, _, t0, c, rfl, ht, Or.inl rfl⟩
    · exact absurd (uq t c.symm) hne
    · exact ⟨_, t, Real.rpow_pos_of_pos hb t, c, ht, rfl, Or.inr rfl⟩
  constructor
  · intro hE t
    constructor
    · intro ht
      by_contra hne
      obtain ⟨u, v, _, h1, h2, h3, _⟩ := cyc t ht hne
      linarith [small_of_cycle hb hb1 h2 h3 h1]
    · rintro rfl; rw [hp, hp]
  · intro u v h huv hvu t
    constructor
    · intro ht
      by_cases hne : t = p
      · exact Or.inr (Or.inl hne)
      · obtain ⟨u', v', u0', h1, h2, h3, h4⟩ := cyc t ht hne
        have hE := small_of_cycle hb hb1 huv hvu h
        have u0 : 0 < u := by rw [← hvu]; exact Real.rpow_pos_of_pos hb v
        obtain ⟨e1, e2⟩ := cycle_unique_general hb hE u0 huv hvu h u0' h2 h3 h1
        rw [← e1, ← e2] at h4
        rcases h4 with h4 | h4
        · exact Or.inl h4
        · exact Or.inr (Or.inr h4)
    · rintro (rfl | rfl | rfl)
      · rw [huv, hvu]
      · rw [hp, hp]
      · rw [hvu, huv]

/-- The limits of the ends of the domains, for `0 < b < 1`. -/
theorem ends_limits (hb : 0 < b) (hb1 : b < 1) :
    (∀ u v, u < v → b ^ u = v → b ^ v = u → Tendsto (fun k => (ends b k).1) atTop (𝓝 u) ∧
      Tendsto (fun k => (ends b k).2) atTop (𝓝 v)) ∧
    (Real.exp (-Real.exp 1) ≤ b → ∀ p, b ^ p = p → Tendsto (fun k => (ends b k).1) atTop (𝓝 p) ∧
      Tendsto (fun k => (ends b k).2) atTop (𝓝 p)) := by
  obtain ⟨p, hp, _⟩ := fixed_exists_unique hb hb1
  have hp' : b ^ p = p := hp
  have p0 : 0 < p := by rw [← hp']; exact Real.rpow_pos_of_pos hb p
  have pin := cycle_in_ends hb hb1 p0 hp' hp'
  have t1 := tendsto_atTop_ciSup (ends_mono hb hb1) ⟨p, by rintro _ ⟨k, rfl⟩; exact (pin k).1.le⟩
  have t2 := tendsto_atTop_ciInf (ends_anti hb hb1) ⟨p, by rintro _ ⟨k, rfl⟩; exact (pin k).2.le⟩
  generalize (⨆ k, (ends b k).1) = u at t1
  generalize (⨅ k, (ends b k).2) = v at t2
  have c := fun t : ℝ => (Real.continuous_const_rpow hb.ne').tendsto t
  have huv : b ^ u = v := tendsto_nhds_unique ((c u).comp t1) ((tendsto_add_atTop_iff_nat 1).2 t2)
  have hvu : b ^ v = u := tendsto_nhds_unique ((c v).comp t2) ((tendsto_add_atTop_iff_nat 1).2 t1)
  have up : u ≤ p := le_of_tendsto' t1 fun k => (pin k).1.le
  have pv : p ≤ v := ge_of_tendsto' t2 fun k => (pin k).2.le
  constructor
  · intro u' v' h h1 h2
    have u0' : 0 < u' := by rw [← h2]; exact Real.rpow_pos_of_pos hb v'
    have i := cycle_in_ends hb hb1 u0' h1 h2
    have a1 : u ≤ u' := le_of_tendsto' t1 fun k => (i k).1.le
    have a2 : v' ≤ v := ge_of_tendsto' t2 fun k => (i k).2.le
    have u0 : 0 < u := by rw [← hvu]; exact Real.rpow_pos_of_pos hb v
    obtain ⟨e1, e2⟩ := cycle_unique_general hb (small_of_cycle hb hb1 h1 h2 h) u0 huv hvu (by linarith)
      u0' h1 h2 h
    rw [← e1, ← e2]; exact ⟨t1, t2⟩
  · intro hE q hq
    have e : u = v := by
      by_contra ne
      linarith [small_of_cycle hb hb1 huv hvu (lt_of_le_of_ne (up.trans pv) ne)]
    have : q = u := by
      obtain ⟨_, _, un⟩ := fixed_exists_unique hb hb1
      exact (un q hq).trans (un u (show b ^ u = u by rw [huv]; exact e.symm)).symm
    rw [this]
    exact ⟨t1, by rw [e]; exact t2⟩

/-- The cycle of order two exists if and only if `b < e^(-e)`; it is unique and contains the
fixed point in its interior. -/
theorem cycle_iff (hb : 0 < b) (hb1 : b < 1) :
    ((∃ u v : ℝ, u < v ∧ b ^ u = v ∧ b ^ v = u) ↔ b < Real.exp (-Real.exp 1)) ∧
    (∀ u v u' v' : ℝ, u < v → b ^ u = v → b ^ v = u → u' < v' → b ^ u' = v' → b ^ v' = u' →
      u = u' ∧ v = v') ∧
    ∀ u v p : ℝ, u < v → b ^ u = v → b ^ v = u → b ^ p = p → u < p ∧ p < v := by
  refine ⟨⟨?_, ?_⟩, ?_, fun u v p h h1 h2 hp => fixed_in_cycle hb hb1 hp h1 h2 h⟩
  · rintro ⟨u, v, h, h1, h2⟩; exact small_of_cycle hb hb1 h1 h2 h
  · intro h
    obtain ⟨u, v, _, h0, h1, h2⟩ := cycle_exists hb h
    exact ⟨u, v, h0, h1, h2⟩
  · intro u v u' v' h h1 h2 h' h1' h2'
    exact cycle_unique_general hb (small_of_cycle hb hb1 h1 h2 h)
      (by rw [← h2]; exact Real.rpow_pos_of_pos hb v) h1 h2 h
      (by rw [← h2']; exact Real.rpow_pos_of_pos hb v') h1' h2' h'

/-- The formulas of the cycle, with `z = v / u`. -/
theorem cycle_formulas (hb : 0 < b) (hb1 : b < 1) {u v z : ℝ} (h : u < v) (huv : b ^ u = v)
    (hvu : b ^ v = u) (hz : z = v / u) : 1 < z ∧ v = z ^ (-(1 / (z - 1))) ∧ u = z ^ (-(z / (z - 1))) ∧
      -Real.log b = Real.log z / (z - 1) * z ^ (z / (z - 1)) := by
  have u0 : 0 < u := by rw [← hvu]; exact Real.rpow_pos_of_pos hb v
  have v0 : 0 < v := u0.trans h
  have z1 : 1 < z := by rw [hz, lt_div_iff₀ u0]; linarith
  have z0 : 0 < z := by linarith
  have zz : z - 1 ≠ 0 := by linarith
  have vz : v = z * u := by rw [hz, div_mul_cancel₀ _ u0.ne']
  have a1 : Real.log v = u * Real.log b := by rw [← huv, Real.log_rpow hb]
  have a2 : Real.log u = v * Real.log b := by
    have := congrArg Real.log hvu
    rw [Real.log_rpow hb] at this; exact this.symm
  have a3 : Real.log v = Real.log z + Real.log u := by rw [vz, Real.log_mul z0.ne' u0.ne']
  have a4 : -Real.log b * u * (z - 1) = Real.log z := by
    rw [vz] at a2; linear_combination a3 - a1 + a2
  have lu : Real.log u = Real.log z * -(z / (z - 1)) := by
    rw [a2, vz, ← a4]; field_simp
  have lv : Real.log v = Real.log z * -(1 / (z - 1)) := by
    rw [a1, ← a4]; field_simp
  have eu : u = z ^ (-(z / (z - 1))) := by
    rw [Real.rpow_def_of_pos z0, ← lu, Real.exp_log u0]
  refine ⟨z1, ?_, eu, ?_⟩
  · rw [Real.rpow_def_of_pos z0, ← lv, Real.exp_log v0]
  · have : z ^ (z / (z - 1)) * u = 1 := by
      nth_rewrite 1 [eu]
      rw [← Real.rpow_add z0, add_neg_cancel, Real.rpow_zero]
    refine mul_right_cancel₀ u0.ne' ?_
    rw [mul_assoc, this, mul_one, eq_div_iff zz, a4]

/-- Conversely, every `z > 1` gives a cycle. -/
theorem cycle_of_ratio {z : ℝ} (hz : 1 < z) : ∃ b u v : ℝ, 0 < b ∧ b < 1 ∧ u < v ∧ b ^ u = v ∧
    b ^ v = u ∧ v / u = z := by
  have z0 : 0 < z := by linarith
  have zz : z - 1 ≠ 0 := by linarith
  have lz := Real.log_pos hz
  obtain ⟨u, hu⟩ : ∃ u, u = z ^ (-(z / (z - 1))) := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact Real.rpow_pos_of_pos z0 _
  have lu : Real.log u = Real.log z * -(z / (z - 1)) := by rw [hu, Real.log_rpow z0]; ring
  obtain ⟨c, hc⟩ : ∃ c, c = -(Real.log z / ((z - 1) * u)) := ⟨_, rfl⟩
  have c0 : c < 0 := by
    rw [hc]; have : 0 < z - 1 := by linarith
    exact neg_lt_zero.2 (by positivity)
  refine ⟨Real.exp c, u, z * u, Real.exp_pos _, Real.exp_lt_one_iff.2 c0, by nlinarith, ?_, ?_, ?_⟩
  · rw [← Real.exp_mul, ← Real.exp_log (mul_pos z0 u0), Real.log_mul z0.ne' u0.ne', lu, hc]
    congr 1; field_simp; ring
  · rw [← Real.exp_mul]
    nth_rewrite 2 [← Real.exp_log u0]
    rw [lu, hc]; congr 1; field_simp
  · rw [mul_div_cancel_right₀ _ u0.ne']

/-- The base is a strictly decreasing function of the ratio `v / u` of the cycle. -/
theorem cycle_ratio_anti {b c u v u' v' : ℝ} (hb : 0 < b) (hc : 0 < c) (hc1 : c < 1) (h : u < v)
    (h1 : b ^ u = v) (h2 : b ^ v = u) (h' : u' < v') (h1' : c ^ u' = v') (h2' : c ^ v' = u') :
    b < c ↔ v' / u' < v / u := by
  have key : ∀ {b c u v u' v' : ℝ}, 0 < b → 0 < c → c < 1 → u < v → b ^ u = v → b ^ v = u →
      u' < v' → c ^ u' = v' → c ^ v' = u' → b < c → v' / u' < v / u := by
    intro b c u v u' v' hb hc hc1 h h1 h2 h' h1' h2' hbc
    have hb1 : b < 1 := hbc.trans hc1
    have u0 : 0 < u := by rw [← h2]; exact Real.rpow_pos_of_pos hb v
    have u0' : 0 < u' := by rw [← h2']; exact Real.rpow_pos_of_pos hc v'
    obtain ⟨r, hr, e⟩ := ratio_exists hb hbc hc1
    obtain ⟨p, hp, _⟩ := fixed_exists_unique hc hc1
    have hp' : c ^ p = p := hp
    have k := one_lt_at_fixed hc (small_of_cycle hc hc1 h1' h2' h') hp'
    have l0 := Real.log_neg hc hc1
    have pv := (fixed_in_cycle hc hc1 hp' h1' h2' h').2
    have cmp := fun i => lo_compare hb hc hc1 hr.le e i fun j _ => by
      have q := (cycle_in_ends hc hc1 u0' h1' h2' (2*j)).2
      rw [ends_even] at q
      have q' : v' < c ^ lo c j := q
      nlinarith
    obtain ⟨t1, t2⟩ := (ends_limits hb hb1).1 u v h h1 h2
    obtain ⟨t1', t2'⟩ := (ends_limits hc hc1).1 u' v' h' h1' h2'
    have ev : Tendsto (fun i : ℕ => 2 * i) atTop atTop :=
      tendsto_atTop_mono (fun i => show i ≤ 2 * i by omega) tendsto_id
    have a1 : r * u ≤ u' := le_of_tendsto_of_tendsto' ((t1.comp ev).const_mul r) (t1'.comp ev) fun i => by
      show r * (ends b (2*i)).1 ≤ (ends c (2*i)).1
      rw [ends_even, ends_even]; exact (cmp i).1
    have a2 : v' ≤ v := le_of_tendsto_of_tendsto' (t2'.comp ev) (t2.comp ev) fun i => by
      show (ends c (2*i)).2 ≤ (ends b (2*i)).2
      rw [ends_even, ends_even]; exact (cmp i).2
    rw [div_lt_div_iff₀ u0' u0]
    have : u < u' := by nlinarith
    nlinarith
  constructor
  · exact key hb hc hc1 h h1 h2 h' h1' h2'
  · intro hz
    by_contra hc'
    push Not at hc'
    have u0 : 0 < u := by rw [← h2]; exact Real.rpow_pos_of_pos hb v
    have b1 : b < 1 := by
      by_contra hb1
      push Not at hb1
      have := Real.rpow_le_rpow_of_exponent_le hb1 h.le
      rw [h1, h2] at this; linarith
    rcases hc'.lt_or_eq with d | d
    · linarith [key hc hb b1 h' h1' h2' h h1 h2 d]
    · subst d
      obtain ⟨e1, e2⟩ := (cycle_iff hb b1).2.1 u v u' v' h h1 h2 h' h1' h2'
      rw [e1, e2] at hz; exact lt_irrefl _ hz

theorem tendsto_of_even_odd {f : ℕ → ℝ} {l : ℝ} (h0 : Tendsto (fun m => f (2*m)) atTop (𝓝 l))
    (h1 : Tendsto (fun m => f (2*m+1)) atTop (𝓝 l)) : Tendsto f atTop (𝓝 l) := by
  rw [Metric.tendsto_atTop] at h0 h1 ⊢
  intro e he
  obtain ⟨N, hN⟩ := h0 e he
  obtain ⟨M, hM⟩ := h1 e he
  refine ⟨2 * N + 2 * M, fun n hn => ?_⟩
  rcases Nat.even_or_odd' n with ⟨m, rfl | rfl⟩
  · exact hN m (by omega)
  · exact hM m (by omega)

/-- The behaviour of the iterates `P_n (x)` as `n → ∞`. -/
theorem iterates_limits (hb : 0 < b) :
    (b < Real.exp (-Real.exp 1) → ∀ u v p, u < v → b ^ u = v → b ^ v = u → b ^ p = p → ∀ x,
      (x < p → Tendsto (fun m => Pr b (2*m) x) atTop (𝓝 u) ∧
        Tendsto (fun m => Pr b (2*m+1) x) atTop (𝓝 v)) ∧
      (p < x → Tendsto (fun m => Pr b (2*m) x) atTop (𝓝 v) ∧
        Tendsto (fun m => Pr b (2*m+1) x) atTop (𝓝 u))) ∧
    (Real.exp (-Real.exp 1) ≤ b → b < 1 → ∀ p, b ^ p = p → ∀ x,
      Tendsto (fun n => Pr b n x) atTop (𝓝 p)) ∧
    (1 < b → b < Real.exp (1 / Real.exp 1) → ∃ α β, α < Real.exp 1 ∧ Real.exp 1 < β ∧ b ^ α = α ∧
      b ^ β = β ∧ ∀ x, (x < β → Tendsto (fun n => Pr b n x) atTop (𝓝 α)) ∧
        (β < x → Tendsto (fun n => Pr b n x) atTop atTop)) ∧
    (b = Real.exp (1 / Real.exp 1) → ∀ x,
      (x ≤ Real.exp 1 → Tendsto (fun n => Pr b n x) atTop (𝓝 (Real.exp 1))) ∧
        (Real.exp 1 < x → Tendsto (fun n => Pr b n x) atTop atTop)) ∧
    (Real.exp (1 / Real.exp 1) < b → ∀ x, Tendsto (fun n => Pr b n x) atTop atTop) := by
  have cE := fun t : ℝ => (Real.continuous_const_rpow hb.ne').tendsto t
  have E1 : 1 < Real.exp (1 / Real.exp 1) := Real.one_lt_exp_iff.2 (by positivity)
  -- convergence to a fixed point from below
  have below : 1 < b → ∀ a x, b ^ a = a → x < a → (∀ q, b ^ q = q → a ≤ q) →
      (∀ s, s < a → s < b ^ s) → Tendsto (fun n => Pr b n x) atTop (𝓝 a) := by
    intro hb1 a x ha hx hq hs
    have m : Monotone fun n => Pr b n x := iter_mono_of_le hb1 (hs x hx).le
    have bd : ∀ n, Pr b n x ≤ a := fun n => by
      have := (iter_strictMono hb1 n).monotone hx.le
      have f : Pr b n a = a := Pr_fixed ha n
      exact this.trans f.le
    have l := tendsto_atTop_ciSup m ⟨a, by rintro _ ⟨n, rfl⟩; exact bd n⟩
    generalize (⨆ n, Pr b n x) = q at l
    have : q = a := le_antisymm (le_of_tendsto' l bd) (hq q (iter_tendsto_fixed hb l))
    rwa [this] at l
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro hE u v p h h1 h2 hp x
    have hb1 := lt_one_of_small hE
    have u0 : 0 < u := by rw [← h2]; exact Real.rpow_pos_of_pos hb v
    obtain ⟨U, D⟩ := even_tendsto_general hb hE hp u0 h1 h2 h
    constructor
    · intro hx
      have a := D x hx
      have c := (cE u).comp a
      rw [h1] at c; exact ⟨a, c⟩
    · intro hx
      have a := U x hx
      have c := (cE v).comp a
      rw [h2] at c; exact ⟨a, c⟩
  · intro hE hb1 p hp x
    obtain ⟨t1, t2⟩ := (ends_limits hb hb1).2 hE p hp
    refine (tendsto_add_atTop_iff_nat 2).1 (tendsto_of_tendsto_of_tendsto_of_le_of_le t1 t2 ?_ ?_)
    · intro n; exact (domain_subset_ends hb hb1 n _ ⟨x, rfl⟩).1.le
    · intro n; exact (domain_subset_ends hb hb1 n _ ⟨x, rfl⟩).2.le
  · intro hb1 hE
    obtain ⟨α, β, a1, ae, be, fx, lo, mid, hi⟩ := fixed_points.2.1 b hb1 hE
    have hα := (fx α).2 (Or.inl rfl)
    have hβ := (fx β).2 (Or.inr rfl)
    refine ⟨α, β, ae, be, hα, hβ, fun x => ⟨fun hx => ?_, fun hx => ?_⟩⟩
    · rcases lt_trichotomy x α with c | c | c
      · refine below hb1 α x hα c (fun q hq => ?_) lo
        rcases (fx q).1 hq with h | h <;> linarith
      · rw [c]; exact tendsto_const_nhds.congr fun n => (Pr_fixed hα n).symm
      · have m : Antitone fun n => Pr b n x := iter_anti_of_le hb1 (mid x c hx).le
        have bd : ∀ n, α ≤ Pr b n x := fun n => by
          have := (iter_strictMono hb1 n).monotone c.le
          have f : Pr b n α = α := Pr_fixed hα n
          exact f.ge.trans this
        have l := tendsto_atTop_ciInf m ⟨α, by rintro _ ⟨n, rfl⟩; exact bd n⟩
        generalize (⨅ n, Pr b n x) = q at l
        have q1 : q ≤ x := m.le_of_tendsto l 0
        have : q = α := by
          rcases (fx q).1 (iter_tendsto_fixed hb l) with h | h
          · exact h
          · linarith
        rwa [this] at l
    · refine iter_tendsto_top hb1 fun q hq e => ?_
      rcases (fx q).1 e with h | h <;> linarith
  · intro hE x
    have hb1 : 1 < b := by rw [hE]; exact E1
    have fx : ∀ q, b ^ q = q ↔ q = Real.exp 1 := by rw [hE]; exact fixed_points.2.2.1
    have he := (fx _).2 rfl
    constructor
    · intro hx
      rcases hx.lt_or_eq with c | c
      · refine below hb1 _ x he c (fun q hq => ((fx q).1 hq).ge) fun s hs => ?_
        rw [hE, ← Real.exp_mul]
        have n : 1 / Real.exp 1 * s - 1 ≠ 0 := by
          intro d
          have := Real.exp_pos 1
          field_simp at d; linarith
        have a := Real.add_one_lt_exp n
        rw [Real.exp_sub, sub_add_cancel, lt_div_iff₀ (Real.exp_pos 1)] at a
        refine lt_of_eq_of_lt ?_ a
        have := (Real.exp_pos 1).ne'
        field_simp
      · rw [c]; exact tendsto_const_nhds.congr fun n => (Pr_fixed he n).symm
    · intro hx
      refine iter_tendsto_top hb1 fun q hq e => ?_
      linarith [(fx q).1 e]
  · intro hE x
    exact iter_tendsto_top (E1.trans hE) fun q _ => (lt_rpow_of_large hE q).ne'

/-- The set `D(b,∞)` of the real numbers that admit any number of logarithms. -/
def Dinf (b : ℝ) : Set ℝ := {x | ∀ n, x ∈ Dn b n}

/-- `D(b,∞)` for every base. -/
theorem Dinf_table (hb : 0 < b) :
    (b < Real.exp (-Real.exp 1) → ∀ u v, u < v → b ^ u = v → b ^ v = u → Dinf b = Set.Icc u v) ∧
    (Real.exp (-Real.exp 1) ≤ b → b < 1 → ∀ p, b ^ p = p → Dinf b = {p}) ∧
    (1 < b → b < Real.exp (1 / Real.exp 1) → ∃ α, 1 < α ∧ α < Real.exp 1 ∧ b ^ α = α ∧
      Dinf b = Set.Ici α) ∧
    (b = Real.exp (1 / Real.exp 1) → Dinf b = Set.Ici (Real.exp 1)) ∧
    (Real.exp (1 / Real.exp 1) < b → Dinf b = ∅) := by
  have E1 : 1 < Real.exp (1 / Real.exp 1) := Real.one_lt_exp_iff.2 (by positivity)
  have small : b < 1 → ∀ x, x ∈ Dinf b ↔ ∀ k, (ends b k).1 < x ∧ x < (ends b k).2 := by
    intro hb1 x
    constructor
    · intro h k; exact domain_subset_ends hb hb1 k x (h (k+2))
    · intro h n
      exact Dn_anti b (show n ≤ n+2 by omega) (ends_subset_domain hb hb1 n x (h n).1 (h n).2)
  have big : 1 < b → ∀ x, x ∈ Dinf b ↔ ∀ n, Pr b n 0 < x := by
    intro hb1 x
    constructor
    · intro h n; exact (domain_of_one_lt hb1 n x).1 (h (n+1))
    · intro h n
      exact Dn_anti b (Nat.le_succ n) ((domain_of_one_lt hb1 n x).2 (h n))
  have ray : 1 < b → ∀ a, b ^ a = a → 0 < a → Tendsto (fun n => Pr b n 0) atTop (𝓝 a) →
      Dinf b = Set.Ici a := by
    intro hb1 a ha a0 t
    ext x
    rw [big hb1]
    constructor
    · intro h; exact le_of_tendsto' t fun n => (h n).le
    · intro h n
      have := iter_strictMono hb1 n a0
      have f : Pr b n a = a := Pr_fixed ha n
      exact (this.trans_eq f).trans_le h
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro hE u v h h1 h2
    have hb1 := lt_one_of_small hE
    have u0 : 0 < u := by rw [← h2]; exact Real.rpow_pos_of_pos hb v
    obtain ⟨t1, t2⟩ := (ends_limits hb hb1).1 u v h h1 h2
    ext x
    rw [small hb1]
    constructor
    · intro hx
      exact ⟨le_of_tendsto' t1 fun k => (hx k).1.le, ge_of_tendsto' t2 fun k => (hx k).2.le⟩
    · intro hx k
      obtain ⟨c1, c2⟩ := cycle_in_ends hb hb1 u0 h1 h2 k
      exact ⟨c1.trans_le hx.1, lt_of_le_of_lt hx.2 c2⟩
  · intro hE hb1 p hp
    have p0 : 0 < p := by rw [← hp]; exact Real.rpow_pos_of_pos hb p
    obtain ⟨t1, t2⟩ := (ends_limits hb hb1).2 hE p hp
    ext x
    rw [small hb1]
    constructor
    · intro hx
      exact le_antisymm (ge_of_tendsto' t2 fun k => (hx k).2.le) (le_of_tendsto' t1 fun k => (hx k).1.le)
    · intro hx
      have : x = p := hx
      rw [this]; exact cycle_in_ends hb hb1 p0 hp hp
  · intro hb1 hE
    obtain ⟨α, β, a1, ae, be, fx, lo, _, _⟩ := fixed_points.2.1 b hb1 hE
    obtain ⟨α', β', ae', be', h1, h2, h3⟩ := (iterates_limits hb).2.2.1 hb1 hE
    have e : α' = α := by
      rcases (fx α').1 h1 with h | h
      · exact h
      · linarith
    rw [e] at h1 h3
    have e0 := Real.exp_pos 1
    exact ⟨α, a1, ae, h1, ray hb1 α h1 (by linarith) ((h3 0).1 (by linarith))⟩
  · intro hE
    have hb1 : 1 < b := by rw [hE]; exact E1
    refine ray hb1 _ (by rw [hE]; exact (fixed_points.2.2.1 _).2 rfl) (Real.exp_pos 1) ?_
    exact (((iterates_limits hb).2.2.2.1 hE) 0).1 (Real.exp_pos 1).le
  · intro hE
    have hb1 : 1 < b := E1.trans hE
    ext x
    rw [big hb1]
    refine ⟨fun h => ?_, fun h => absurd h (Set.notMem_empty x)⟩
    have t := (iterates_limits hb).2.2.2.2 hE 0
    obtain ⟨n, hn⟩ := (t.eventually_gt_atTop x).exists
    exact absurd (h n) (not_lt.2 hn.le)

/-- On `D(b,∞)` the functions `P_n` and `L_n` are bijections of the set onto itself, and every
composition of integer orders exists. -/
theorem Dinf_invariant (hb : 0 < b) (h1 : b ≠ 1) :
    (∀ n, Set.BijOn (Pr b n) (Dinf b) (Dinf b)) ∧ (∀ n, Set.BijOn (cL b n) (Dinf b) (Dinf b)) ∧
    (∀ S : Set ℝ, (fun t : ℝ => b ^ t) '' S = S → S ⊆ Dinf b) ∧
    ∀ x ∈ Dinf b, ∀ l : List Int, ∃ z, Path (fun t : ℝ => b ^ t) l x z := by
  have mP : ∀ n, Set.MapsTo (Pr b n) (Dinf b) (Dinf b) := by
    intro n x hx m
    obtain ⟨u, hu⟩ := hx m
    refine Dn_anti b (show m ≤ n + m by omega) ⟨u, ?_⟩
    show iter _ (n+m) u = _
    rw [iter_add]
    show Pr b n (Pr b m u) = _
    rw [hu]
  have mL : ∀ n, Set.MapsTo (cL b n) (Dinf b) (Dinf b) := by
    intro n x hx m
    obtain ⟨u, hu⟩ := hx (n+m)
    refine ⟨u, ?_⟩
    have : Pr b (n+m) u = Pr b n (Pr b m u) := iter_add _ n m u
    rw [← hu, this, cL_Pr hb h1]
  refine ⟨fun n => ⟨mP n, (Pr_inj hb h1 n).injOn, fun x hx => ⟨cL b n x, mL n hx, Pr_cL hb h1 n (hx n)⟩⟩,
    fun n => ⟨mL n, fun x hx y hy h => ?_, fun x hx => ⟨Pr b n x, mP n hx, cL_Pr hb h1 n x⟩⟩, ?_, ?_⟩
  · rw [← Pr_cL hb h1 n (hx n), ← Pr_cL hb h1 n (hy n), h]
  · intro S hS x hx n
    induction n generalizing x with
    | zero => exact ⟨x, rfl⟩
    | succ n ih =>
      rw [← hS] at hx
      obtain ⟨y, hy, e⟩ := hx
      obtain ⟨u, hu⟩ := ih hy
      have e' : b ^ y = x := e
      exact ⟨u, by rw [Pr_succ, hu, e']⟩
  · intro x hx l
    exact (path_domain _ (base_rpow_inj hb h1) l x).2 (hx _)

/-- For `0 < b < 1` the functions `P_n` converge uniformly on `ℝ` if and only if `b ≥ e^(-e)`;
the limit is then `p`. -/
theorem uniform_iff (hb : 0 < b) (hb1 : b < 1) {p : ℝ} (hp : b ^ p = p) :
    (∀ n x, |Pr b (n+2) x - p| < |Pr b (n+1) 0 - Pr b n 0|) ∧
    (Real.exp (-Real.exp 1) ≤ b → TendstoUniformly (Pr b) (fun _ => p) atTop) ∧
    ((∃ f : ℝ → ℝ, TendstoUniformly (Pr b) f atTop) ↔ Real.exp (-Real.exp 1) ≤ b) := by
  have p0 : 0 < p := by rw [← hp]; exact Real.rpow_pos_of_pos hb p
  have bd : ∀ n x, |Pr b (n+2) x - p| < (ends b n).2 - (ends b n).1 := by
    intro n x
    obtain ⟨a1, a2⟩ := domain_subset_ends hb hb1 n _ ⟨x, rfl⟩
    obtain ⟨c1, c2⟩ := cycle_in_ends hb hb1 p0 hp hp n
    have a1' : (ends b n).1 < Pr b (n+2) x := a1
    have a2' : Pr b (n+2) x < (ends b n).2 := a2
    rw [abs_lt]; constructor <;> linarith
  have un : Real.exp (-Real.exp 1) ≤ b → TendstoUniformly (Pr b) (fun _ => p) atTop := by
    intro hE
    obtain ⟨t1, t2⟩ := (ends_limits hb hb1).2 hE p hp
    have t := t2.sub t1
    rw [sub_self] at t
    rw [Metric.tendstoUniformly_iff]
    intro e he
    obtain ⟨N, hN⟩ := eventually_atTop.1 (t.eventually (gt_mem_nhds he))
    filter_upwards [eventually_ge_atTop (N+2)] with n hn x
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
    rw [dist_comm, Real.dist_eq]
    exact (bd m x).trans (hN m (by omega))
  refine ⟨fun n x => ?_, un, ⟨?_, fun h => ⟨_, un h⟩⟩⟩
  · have e : (ends b n).2 - (ends b n).1 = |Pr b (n+1) 0 - Pr b n 0| := by
      have o := (order_of_I hb).2 hb1
      rcases Nat.even_or_odd' n with ⟨m, rfl | rfl⟩
      · rw [ends_even, lo_eq, abs_of_pos (by linarith [o.2.2 m m])]; rfl
      · rw [ends_odd, lo_eq, lo_eq, abs_of_neg (by have := o.2.2 (m+1) m; exact sub_neg.2 this)]
        show Pr b (2*m+1) 0 - Pr b (2*(m+1)) 0 = -(Pr b (2*m+1+1) 0 - Pr b (2*m+1) 0)
        rw [show 2*m+1+1 = 2*(m+1) by ring]; ring
    rw [← e]; exact bd n x
  · rintro ⟨f, hf⟩
    by_contra hE
    push Not at hE
    obtain ⟨u, v, _, h, h1, h2⟩ := cycle_exists hb hE
    have t := hf.tendsto_at (p+1)
    obtain ⟨a, c⟩ := ((iterates_limits hb).1 hE u v p h h1 h2 hp (p+1)).2 (by linarith)
    have ev : Tendsto (fun i : ℕ => 2 * i) atTop atTop :=
      tendsto_atTop_mono (fun i => show i ≤ 2 * i by omega) tendsto_id
    have od : Tendsto (fun i : ℕ => 2 * i + 1) atTop atTop :=
      tendsto_atTop_mono (fun i => show i ≤ 2 * i + 1 by omega) tendsto_id
    have e1 := tendsto_nhds_unique (t.comp ev) a
    have e2 := tendsto_nhds_unique (t.comp od) c
    linarith

/-- `n` is the largest number of logarithms that `x` admits. -/
def IsOrder (b x : ℝ) (n : Nat) : Prop := x ∈ Dn b n ∧ x ∉ Dn b (n+1)

/-- `k = log*_b (x)`: the first `k` for which the `k`-th logarithm exists and is at most 1. -/
def IsLogStar (b x : ℝ) (k : Nat) : Prop :=
  (∃ t, Pr b k t = x ∧ t ≤ 1) ∧ ∀ j < k, ¬ ∃ t, Pr b j t = x ∧ t ≤ 1

/-- For `b > 1`: the maximal order in terms of the numbers `I_n`, and `ν_b (x) = log*_b (x) + 1`
for `x > 0`; both are 0 for `x ≤ 0`; both are infinite together. -/
theorem order_and_logstar (hb1 : 1 < b) (x : ℝ) :
    (IsOrder b x 0 ↔ x ≤ 0) ∧ (∀ n, IsOrder b x (n+1) ↔ Pr b n 0 < x ∧ x ≤ Pr b (n+1) 0) ∧
    (0 < x → ∀ k, IsLogStar b x k ↔ IsOrder b x (k+1)) ∧ (x ≤ 0 → IsLogStar b x 0) ∧
    (0 < x → ((∀ k, ¬ IsLogStar b x k) ↔ x ∈ Dinf b)) := by
  have hb : 0 < b := by linarith
  have mem : ∀ n, x ∈ Dn b (n+1) ↔ Pr b n 0 < x := fun n => domain_of_one_lt hb1 n x
  have mI : StrictMono fun n => Pr b n 0 := (order_of_I hb).1 hb1
  have ord : ∀ n, IsOrder b x (n+1) ↔ Pr b n 0 < x ∧ x ≤ Pr b (n+1) 0 := by
    intro n; unfold IsOrder; rw [mem, mem, not_lt]
  -- the `k`-th logarithm exists and is at most 1
  have low : 0 < x → ∀ k, (∃ t, Pr b k t = x ∧ t ≤ 1) ↔ x ∈ Dn b k ∧ x ≤ Pr b (k+1) 0 := by
    intro _ k
    have sm : StrictMono (Pr b k) := iter_strictMono hb1 k
    rw [← Pr_one]
    constructor
    · rintro ⟨t, rfl, ht⟩; exact ⟨⟨t, rfl⟩, sm.monotone ht⟩
    · rintro ⟨⟨t, rfl⟩, h⟩; exact ⟨t, rfl, sm.le_iff_le.1 h⟩
  have dm : 0 < x → ∀ k, x ∈ Dn b k ↔ ∀ j < k, Pr b j 0 < x := by
    intro x0 k
    cases k with
    | zero => exact ⟨fun _ j hj => absurd hj (Nat.not_lt_zero j), fun _ => ⟨x, rfl⟩⟩
    | succ k =>
      rw [mem]
      exact ⟨fun h j hj => (mI.monotone (Nat.lt_succ_iff.1 hj)).trans_lt h, fun h => h k (Nat.lt_succ_self k)⟩
  have ls : 0 < x → ∀ k, IsLogStar b x k ↔ IsOrder b x (k+1) := by
    intro x0 k
    unfold IsLogStar
    rw [ord, low x0]
    constructor
    · rintro ⟨⟨h1, h2⟩, h3⟩
      refine ⟨?_, h2⟩
      cases k with
      | zero => exact x0
      | succ k =>
        by_contra hc
        push Not at hc
        exact h3 k (Nat.lt_succ_self k) ((low x0 k).2 ⟨Dn_anti b (Nat.le_succ k) h1, hc⟩)
    · rintro ⟨h1, h2⟩
      refine ⟨⟨(dm x0 k).2 fun j hj => (mI hj).trans h1, h2⟩, fun j hj h => ?_⟩
      have a := ((low x0 j).1 h).2
      have c : Pr b (j+1) 0 ≤ Pr b k 0 := mI.monotone (show j+1 ≤ k from hj)
      linarith
  refine ⟨?_, ord, ls, ?_, ?_⟩
  · unfold IsOrder
    rw [mem]
    exact ⟨fun h => not_lt.1 h.2, fun h => ⟨⟨x, rfl⟩, not_lt.2 h⟩⟩
  · intro h
    exact ⟨⟨x, rfl, by linarith⟩, fun j hj => absurd hj (Nat.not_lt_zero j)⟩
  · intro x0
    constructor
    · intro h n
      rw [dm x0]
      intro j
      induction j with
      | zero => intro _; exact x0
      | succ j ih =>
        intro hj
        by_contra hc
        push Not at hc
        exact h j ((ls x0 j).2 ((ord j).2 ⟨ih (by omega), hc⟩))
    · intro h k hk
      exact ((ls x0 k).1 hk).2 (h _)

/-- If the increments of a sequence tend to `L`, the sequence divided by `n` tends to `L`. -/
theorem tendsto_div_of_increments {a : ℕ → ℝ} {L : ℝ}
    (h : Tendsto (fun n => a (n+1) - a n) atTop (𝓝 L)) : Tendsto (fun n => a n / n) atTop (𝓝 L) := by
  have c := h.cesaro
  have z : Tendsto (fun n : ℕ => a 0 / n) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  have := c.add z
  rw [add_zero] at this
  refine this.congr fun n => ?_
  rw [Finset.sum_range_sub, div_eq_inv_mul, div_eq_inv_mul]; ring

/-- The two expansions used at the critical bases, in the variable `z = 1 - e^(-y)`. -/
theorem critical_expansions {y : ℕ → ℝ} (y0 : Tendsto y atTop (𝓝 0)) (yn : ∀ n, y n ≠ 0) :
    Tendsto (fun n => 1 / (1 - Real.exp (-y n)) - 1 / y n) atTop (𝓝 (1/2)) ∧
    Tendsto (fun n => 1 / (Real.exp (1 - Real.exp (-y n)) - 1) ^ 2 - 1 / y n ^ 2) atTop (𝓝 (1/3)) := by
  obtain ⟨z, hz⟩ : ∃ z : ℕ → ℝ, z = fun n => 1 - Real.exp (-y n) := ⟨_, rfl⟩
  have z0 : Tendsto z atTop (𝓝 0) := by
    have := ((Real.continuous_exp.tendsto _).comp y0.neg).const_sub 1
    rw [neg_zero, Real.exp_zero, sub_self] at this
    rw [hz]; exact this
  have zn : ∀ n, z n ≠ 0 := by
    intro n h
    rw [hz] at h
    have : Real.exp (-y n) = Real.exp 0 := by rw [Real.exp_zero]; linarith
    exact yn n (by linarith [Real.exp_injective this])
  have yz : ∀ n, y n = -Real.log (1 - z n) := by
    intro n; rw [hz]; show y n = -Real.log (1 - (1 - Real.exp (-y n)))
    rw [sub_sub_cancel, Real.log_exp, neg_neg]
  obtain ⟨R, hR⟩ : ∃ R : ℕ → ℝ, R = fun n => y n - (z n + z n ^ 2 / 2 + z n ^ 3 / 3) := ⟨_, rfl⟩
  obtain ⟨Q, hQ⟩ : ∃ Q : ℕ → ℝ, Q = fun n => Real.exp (z n) - 1 - (z n + z n ^ 2 / 2 + z n ^ 3 / 6) := ⟨_, rfl⟩
  have az := z0.abs
  rw [abs_zero] at az
  have small := az.eventually (gt_mem_nhds (by norm_num : (0 : ℝ) < 1/2))
  have bR : ∀ᶠ n in atTop, |R n| ≤ 2 * |z n| ^ 4 := by
    filter_upwards [small] with n hn
    have h := Real.abs_log_sub_add_sum_range_le (show |z n| < 1 by linarith) 3
    rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_zero] at h
    have e : R n = -(0 + z n ^ (0+1) / ((0 : ℕ) + 1) + z n ^ (1+1) / ((1 : ℕ) + 1) + z n ^ (2+1) / ((2 : ℕ) + 1)
        + Real.log (1 - z n)) := by
      rw [hR]; show y n - _ = _
      rw [yz n]; push_cast; ring
    rw [e, abs_neg]
    refine h.trans ?_
    rw [div_le_iff₀ (by linarith)]
    have := pow_nonneg (abs_nonneg (z n)) 4
    show |z n| ^ 4 ≤ _
    nlinarith
  have bQ : ∀ᶠ n in atTop, |Q n| ≤ |z n| ^ 4 := by
    filter_upwards [small] with n hn
    have h := Real.exp_bound (show |z n| ≤ 1 by linarith) (show 0 < 4 by norm_num)
    rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
      Finset.sum_range_zero] at h
    have e : Q n = Real.exp (z n) - (0 + z n ^ 0 / (Nat.factorial 0) + z n ^ 1 / (Nat.factorial 1) +
        z n ^ 2 / (Nat.factorial 2) + z n ^ 3 / (Nat.factorial 3)) := by
      rw [hQ]; simp [Nat.factorial]; ring
    rw [e]
    refine h.trans ?_
    have := pow_nonneg (abs_nonneg (z n)) 4
    have c : ((Nat.succ 4 : ℕ) : ℝ) * ((Nat.factorial 4 : ℕ) * ((4 : ℕ) : ℝ))⁻¹ ≤ 1 := by
      norm_num [Nat.factorial]
    exact (mul_le_mul_of_nonneg_left c this).trans_eq (mul_one _)
  -- the remainders divided by `z^3` tend to 0
  have dv : ∀ (S : ℕ → ℝ) (C : ℝ), (∀ᶠ n in atTop, |S n| ≤ C * |z n| ^ 4) →
      Tendsto (fun n => S n / z n ^ 3) atTop (𝓝 0) := by
    intro S C h
    have b := az.const_mul C
    rw [mul_zero] at b
    refine squeeze_zero_norm' ?_ b
    filter_upwards [h] with n hn
    have p : 0 < |z n| := abs_pos.2 (zn n)
    rw [Real.norm_eq_abs, abs_div, abs_pow, div_le_iff₀ (by positivity)]
    exact hn.trans_eq (by ring)
  have rR := dv R 2 bR
  have rQ := dv Q 1 (by simpa using bQ)
  have z2 := z0.pow 2
  have z3 := z0.pow 3
  -- `y/z → 1`, `φ/z → 1`
  have y1 : Tendsto (fun n => y n / z n) atTop (𝓝 1) := by
    have : Tendsto (fun n => 1 + z n / 2 + z n ^ 2 / 3 + z n ^ 2 * (R n / z n ^ 3)) atTop
        (𝓝 (1 + 0 / 2 + 0 ^ 2 / 3 + 0 ^ 2 * 0)) :=
      ((tendsto_const_nhds.add (z0.div_const 2)).add (z2.div_const 3)).add (z2.mul rR)
    norm_num at this
    refine this.congr fun n => ?_
    have h := zn n
    have e : y n = z n + z n ^ 2 / 2 + z n ^ 3 / 3 + R n := by rw [hR]; ring
    rw [e]; field_simp
  have f1 : Tendsto (fun n => (Real.exp (z n) - 1) / z n) atTop (𝓝 1) := by
    have : Tendsto (fun n => 1 + z n / 2 + z n ^ 2 / 6 + z n ^ 2 * (Q n / z n ^ 3)) atTop
        (𝓝 (1 + 0 / 2 + 0 ^ 2 / 6 + 0 ^ 2 * 0)) :=
      ((tendsto_const_nhds.add (z0.div_const 2)).add (z2.div_const 6)).add (z2.mul rQ)
    norm_num at this
    refine this.congr fun n => ?_
    have h := zn n
    have e : Real.exp (z n) - 1 = z n + z n ^ 2 / 2 + z n ^ 3 / 6 + Q n := by rw [hQ]; ring
    rw [e]; field_simp
  have fn : ∀ n, Real.exp (z n) - 1 ≠ 0 := by
    intro n h
    have : Real.exp (z n) = Real.exp 0 := by rw [Real.exp_zero]; linarith
    exact zn n (Real.exp_injective this)
  constructor
  · have a : Tendsto (fun n => (y n - z n) / z n ^ 2) atTop (𝓝 (1/2)) := by
      have : Tendsto (fun n => 1 / 2 + z n / 3 + z n * (R n / z n ^ 3)) atTop
          (𝓝 (1 / 2 + 0 / 3 + 0 * 0)) :=
        (tendsto_const_nhds.add (z0.div_const 3)).add (z0.mul rR)
      norm_num at this
      refine this.congr fun n => ?_
      have h := zn n
      have e : y n = z n + z n ^ 2 / 2 + z n ^ 3 / 3 + R n := by rw [hR]; ring
      rw [e]; field_simp; ring
    have := a.div y1 one_ne_zero
    rw [div_one] at this
    refine this.congr fun n => ?_
    have h := zn n
    have h' := yn n
    show (y n - z n) / z n ^ 2 / (y n / z n) = 1 / (1 - Real.exp (-y n)) - 1 / y n
    rw [show 1 - Real.exp (-y n) = z n by rw [hz]]
    field_simp
  · have a : Tendsto (fun n => (y n - (Real.exp (z n) - 1)) / z n ^ 3) atTop (𝓝 (1/6)) := by
      have : Tendsto (fun n => 1 / 6 + (R n / z n ^ 3 - Q n / z n ^ 3)) atTop (𝓝 (1 / 6 + (0 - 0))) :=
        tendsto_const_nhds.add (rR.sub rQ)
      rw [sub_zero, add_zero] at this
      refine this.congr fun n => ?_
      have h := zn n
      have e : y n = z n + z n ^ 2 / 2 + z n ^ 3 / 3 + R n := by rw [hR]; ring
      have e' : Real.exp (z n) - 1 = z n + z n ^ 2 / 2 + z n ^ 3 / 6 + Q n := by rw [hQ]; ring
      rw [e, e']; field_simp; ring
    have := (a.mul (y1.add f1)).div ((f1.pow 2).mul (y1.pow 2)) (by norm_num)
    rw [show (1/6 * (1 + 1) / (1 ^ 2 * 1 ^ 2) : ℝ) = 1/3 by norm_num] at this
    refine this.congr fun n => ?_
    have h := zn n
    have h' := yn n
    have h'' := fn n
    show (y n - (Real.exp (z n) - 1)) / z n ^ 3 * (y n / z n + (Real.exp (z n) - 1) / z n) /
      (((Real.exp (z n) - 1) / z n) ^ 2 * (y n / z n) ^ 2) =
      1 / (Real.exp (1 - Real.exp (-y n)) - 1) ^ 2 - 1 / y n ^ 2
    rw [show 1 - Real.exp (-y n) = z n by rw [hz]]
    generalize Real.exp (z n) - 1 = f at h''
    field_simp; ring

/-- The slow convergence at the critical bases `e^(1/e)` and `e^(-e)`. -/
theorem slow_convergence :
    (∀ x < Real.exp 1, Tendsto (fun n : ℕ => n * (Real.exp 1 - Pr (Real.exp (1 / Real.exp 1)) n x)) atTop
      (𝓝 (2 * Real.exp 1))) ∧
    (∀ x ≠ 1 / Real.exp 1, Tendsto
      (fun n : ℕ => Real.sqrt n * |Pr (Real.exp (-Real.exp 1)) n x - 1 / Real.exp 1|) atTop
      (𝓝 (Real.sqrt 6 / Real.exp 1))) := by
  have e0 := Real.exp_pos 1
  constructor
  · intro x hx
    obtain ⟨b, hb⟩ : ∃ b, b = Real.exp (1 / Real.exp 1) := ⟨_, rfl⟩
    rw [← hb]
    have b0 : 0 < b := by rw [hb]; exact Real.exp_pos _
    have b1 : 1 < b := by rw [hb]; exact Real.one_lt_exp_iff.2 (by positivity)
    have fe : b ^ Real.exp 1 = Real.exp 1 := by rw [hb]; exact (fixed_points.2.2.1 _).2 rfl
    have lim := ((iterates_limits b0).2.2.2.1 hb x).1 hx.le
    have lt : ∀ n, Pr b n x < Real.exp 1 := fun n => by
      have := iter_strictMono b1 n hx
      have f : Pr b n (Real.exp 1) = Real.exp 1 := Pr_fixed fe n
      exact this.trans_eq f
    obtain ⟨y, hy⟩ : ∃ y : ℕ → ℝ, y = fun n => 1 - Pr b n x / Real.exp 1 := ⟨_, rfl⟩
    have y0 : Tendsto y atTop (𝓝 0) := by
      have := (lim.div_const (Real.exp 1)).const_sub 1
      rw [div_self e0.ne', sub_self] at this
      rw [hy]; exact this
    have yp : ∀ n, 0 < y n := fun n => by
      rw [hy]; exact sub_pos.2 ((div_lt_one e0).2 (lt n))
    have st : ∀ n, y (n+1) = 1 - Real.exp (-y n) := by
      intro n
      rw [hy]
      show 1 - b ^ Pr b n x / Real.exp 1 = 1 - Real.exp (-(1 - Pr b n x / Real.exp 1))
      rw [hb, ← Real.exp_mul, ← Real.exp_sub]
      congr 2; ring
    have g := (critical_expansions y0 fun n => (yp n).ne').1
    have t := tendsto_div_of_increments (a := fun n => 1 / y n) (g.congr fun n => by rw [← st])
    have t' := (t.inv₀ (by norm_num)).mul_const (Real.exp 1)
    rw [show ((1/2 : ℝ))⁻¹ = 2 by norm_num] at t'
    refine t'.congr fun n => ?_
    have p := (yp n).ne'
    rw [one_div, div_eq_mul_inv, mul_inv, inv_inv, inv_inv, hy]
    show (1 - Pr b n x / Real.exp 1) * n * Real.exp 1 = _
    field_simp
  · obtain ⟨b, hb⟩ : ∃ b, b = Real.exp (-Real.exp 1) := ⟨_, rfl⟩
    rw [← hb]
    have b0 : 0 < b := by rw [hb]; exact Real.exp_pos _
    have b1 : b < 1 := by rw [hb]; exact Real.exp_lt_one_iff.2 (neg_lt_zero.2 e0)
    have pw : ∀ t : ℝ, b ^ t = Real.exp (-(Real.exp 1 * t)) := by
      intro t; rw [hb, ← Real.exp_mul]; congr 1; ring
    have fp : b ^ (1 / Real.exp 1) = 1 / Real.exp 1 := by
      rw [pw, mul_one_div_cancel e0.ne', Real.exp_neg, one_div]
    have even : ∀ x ≠ 1 / Real.exp 1, Tendsto (fun m : ℕ => (m : ℝ) * (Real.exp 1 * Pr b (2*m) x - 1) ^ 2)
        atTop (𝓝 3) := by
      intro x hx
      have lim := (iterates_limits b0).2.1 hb.ge b1 _ fp x
      have ev : Tendsto (fun i : ℕ => 2 * i) atTop atTop :=
        tendsto_atTop_mono (fun i => show i ≤ 2 * i by omega) tendsto_id
      obtain ⟨y, hy⟩ : ∃ y : ℕ → ℝ, y = fun m => Real.exp 1 * Pr b (2*m) x - 1 := ⟨_, rfl⟩
      have y0 : Tendsto y atTop (𝓝 0) := by
        have := ((lim.comp ev).const_mul (Real.exp 1)).sub_const 1
        rw [mul_one_div_cancel e0.ne', sub_self] at this
        rw [hy]; exact this
      have yn : ∀ m, y m ≠ 0 := by
        intro m h
        rw [hy] at h
        have h' : Real.exp 1 * Pr b (2*m) x - 1 = 0 := h
        have : Pr b (2*m) x = Pr b (2*m) (1 / Real.exp 1) := by
          rw [Pr_fixed fp]; field_simp; linarith
        exact hx (Pr_inj b0 b1.ne _ this)
      have st : ∀ m, y (m+1) = Real.exp (1 - Real.exp (-y m)) - 1 := by
        intro m
        rw [hy]
        show Real.exp 1 * b ^ (b ^ Pr b (2*m) x) - 1 = _
        rw [pw (b ^ Pr b (2*m) x), pw (Pr b (2*m) x), ← Real.exp_add, ← Real.exp_add]
        congr 2
        rw [sub_eq_add_neg]; congr 3
        show 1 + -(Real.exp 1 * Pr b (2*m) x) = -(Real.exp 1 * Pr b (2*m) x - 1); ring
      have g := (critical_expansions y0 yn).2
      have t := tendsto_div_of_increments (a := fun m => 1 / y m ^ 2) (g.congr fun m => by rw [← st])
      have t' := t.inv₀ (by norm_num)
      rw [show ((1/3 : ℝ))⁻¹ = 3 by norm_num] at t'
      refine t'.congr fun m => ?_
      rw [one_div, div_eq_mul_inv, mul_inv, inv_inv, inv_inv, hy, mul_comm]
    have sq : ∀ x ≠ 1 / Real.exp 1, Tendsto (fun n : ℕ => (n : ℝ) * (Pr b n x - 1 / Real.exp 1) ^ 2) atTop
        (𝓝 (6 / Real.exp 1 ^ 2)) := by
      intro x hx
      have form : ∀ t : ℝ, (Real.exp 1 * t - 1) ^ 2 = Real.exp 1 ^ 2 * (t - 1 / Real.exp 1) ^ 2 := by
        intro t; field_simp
      refine tendsto_of_even_odd ?_ ?_
      · have := (even x hx).const_mul (2 / Real.exp 1 ^ 2)
        rw [show 2 / Real.exp 1 ^ 2 * 3 = 6 / Real.exp 1 ^ 2 by ring] at this
        refine this.congr fun m => ?_
        rw [form]; push_cast; field_simp
      · have hx' : b ^ x ≠ 1 / Real.exp 1 := fun h => hx (base_rpow_inj b0 b1.ne (h.trans fp.symm))
        have a := (even _ hx').const_mul (2 / Real.exp 1 ^ 2)
        rw [show 2 / Real.exp 1 ^ 2 * 3 = 6 / Real.exp 1 ^ 2 by ring] at a
        have lim := (((iterates_limits b0).2.1 hb.ge b1 _ fp x).sub_const (1 / Real.exp 1)).pow 2
        have od : Tendsto (fun i : ℕ => 2 * i + 1) atTop atTop :=
          tendsto_atTop_mono (fun i => show i ≤ 2 * i + 1 by omega) tendsto_id
        have c := a.add (lim.comp od)
        rw [sub_self, zero_pow two_ne_zero, add_zero] at c
        refine c.congr fun m => ?_
        show 2 / Real.exp 1 ^ 2 * (m * (Real.exp 1 * Pr b (2*m) (b ^ x) - 1) ^ 2) +
          (Pr b (2*m+1) x - 1 / Real.exp 1) ^ 2 = _
        rw [form, Pr_shift]; push_cast; field_simp
    intro x hx
    have := (sq x hx).sqrt
    rw [Real.sqrt_div (by norm_num), Real.sqrt_sq e0.le] at this
    refine this.congr fun n => ?_
    rw [Real.sqrt_mul (Nat.cast_nonneg n), Real.sqrt_sq_eq_abs]

end Dynamics

/-! ### The layered numbers on ordinary objects and on real operands (Section 10) -/

namespace Marta
open Filter Topology Set

variable {b : ℝ}

theorem addM_real_pos {s t : ℝ} (hs : 0 < s) (ht : 0 < t) :
    addM (ofReal s) (ofReal t) = {ofReal (s + t)} := by
  have ang : ∀ r : ℝ, (hr : 0 < r) → (num (r : ℂ) (Complex.ofReal_ne_zero.2 hr.ne')).angle = 0 :=
    fun r hr => by rw [num_angle, Complex.arg_ofReal_of_nonneg hr.le]
  rw [ofReal_pos hs, ofReal_pos ht, addM_principal (p := s) (num_val _ _) (ang _ hs)
      (by rw [num_val, num_angle])
      (by
        rw [num_val, num_val, ← Complex.ofReal_add]
        exact Complex.ofReal_ne_zero.2 (add_pos hs ht).ne'),
    num_val, num_val, ← Complex.ofReal_add]
  rfl

theorem not_isZero_pos {s : ℝ} (hs : 0 < s) : ¬ IsZero (ofReal s) := by
  rw [ofReal_pos hs]; exact not_isZero_ord _

/-- If `Z` is an ordinary object in whole form with empty origin, the layered logarithm of `Z` is
its logarithm, with empty origin. -/
theorem logS_whole (hb : 0 < b) (h1 : b ≠ 1) {Z : Obj} (hZ : Z.IsWhole) :
    logS hb (.base (.ord Z)) = {.base (ofNum (logT b 0 Z))} := by
  classical
  show _ '' {ofNum (logT b 0 Z)} = _
  rw [image_singleton]
  refine congrArg (fun z : Lay => ({z} : Set Lay)) (if_pos ?_)
  show Lay.base '' expM hb _ = _
  rw [expM_of_value hb (rect_ofNum _), image_singleton, (expT_logT_iff hb h1 Z).2 hZ]

/-- For real operands for which the real operation exists, the two operations on the layered
numbers have its value, with empty origin. -/
theorem layered_real_value (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) {x y z : ℝ}
    (h : RealM hb h1 (-(k : Int)) x y z) :
    opL hb k (.base (ofReal x)) (.base (ofReal y)) = {.base (ofReal z)} ∧
    opS hb k (.base (ofReal x)) (.base (ofReal y)) = {.base (ofReal z)} := by
  classical
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have p : ∀ x, 0 < iter (fun t : ℝ => b ^ t) (j+1) x := fun x => Real.rpow_pos_of_pos hb _
  have e := (real_neg_iff hb h1 (j+1) x y z).1 h
  have a : addL (.base (ofReal (iter (fun t : ℝ => b ^ t) (j+1) x)))
      (.base (ofReal (iter (fun t : ℝ => b ^ t) (j+1) y))) =
      {.base (ofReal (iter (fun t : ℝ => b ^ t) (j+1) z))} := by
    unfold addL
    rw [if_neg (fun h => not_isZero_pos (p y) h.1), if_neg (fun h => not_isZero_pos (p x) h.1)]
    show Lay.base '' addM (ofReal _) (ofReal _) = _
    rw [addM_real_pos (p x) (p y), image_singleton, ← e]
  constructor
  · unfold opL
    rw [iterExpL_real, iterExpL_real, biUnion_singleton, biUnion_singleton, a, biUnion_singleton,
      iterLogL_real hb h1]
  · unfold opS
    rw [iterExpL_real, iterExpL_real, biUnion_singleton, biUnion_singleton, a, biUnion_singleton,
      iterLogS_real hb h1]

/-- The layered operation of a real number and its opposite, with real data: all the results are
exact neutral elements for the reals at level `-k`, at every level. -/
theorem opposite_layered (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) (x : ℝ) :
    ∃ V : ℂ, LT b (List.replicate k 0) (-cP b k x) = some V ∧
      opS hb k (.base (ofReal x)) (.base (ofNum V)) = iterS (logS hb) k (.base .zero) ∧
      ∀ h ∈ opS hb k (.base (ofReal x)) (.base (ofNum V)), ∀ y : ℝ,
        opL hb k (.base (ofReal y)) h = {.base (ofReal y)} ∧
        opS hb k (.base (ofReal y)) h = {.base (ofReal y)} := by
  classical
  obtain ⟨V, hV, _, hP, _⟩ := opposite hb h1 hk x
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have ex : ∀ (k : Nat) (u : MC) (z : ℂ), rect u = ofC z → iterS (expL hb) (k+1) (.base u) =
      {.base (.ord (expT hb 0 (cP b k z)))} := by
    intro k
    induction k with
    | zero =>
      intro u z hu
      have e : expL hb (.base u) = {.base (.ord (expT hb 0 z))} := by
        show Lay.base '' expM hb _ = _
        rw [expM_of_value hb hu, image_singleton]
      rw [iterS_of_eq e]; rfl
    | succ k ih =>
      intro u z hu
      have e : expL hb (.base u) = {.base (.ord (expT hb 0 z))} := by
        show Lay.base '' expM hb _ = _
        rw [expM_of_value hb hu, image_singleton]
      rw [iterS_of_eq e, ih _ ((b : ℂ) ^ z) (by
        show ofC (expT hb 0 z).val = _
        rw [expT_val]), cP_succ' k z]
  have a : addM (.ord (expT hb 0 (cP b j (x : ℂ)))) (.ord (expT hb 0 (cP b j V))) = {.zero} := by
    show (ite _ _ _ : Set MC) = _
    rw [if_pos (by rw [ofNum_val_expT, ofNum_val_expT, hP, add_neg_cancel])]
  have E : opS hb (j+1) (.base (ofReal x)) (.base (ofNum V)) =
      iterS (logS hb) (j+1) (.base .zero) := by
    unfold opS
    rw [ex j (ofReal x) (x : ℂ) (rect_ofNum _), ex j (ofNum V) V (rect_ofNum _), biUnion_singleton,
      biUnion_singleton]
    have e : addL (.base (.ord (expT hb 0 (cP b j (x : ℂ))))) (.base (.ord (expT hb 0 (cP b j V)))) =
        {.base .zero} := by
      unfold addL
      rw [if_neg (fun h => not_isZero_ord _ h.1), if_neg (fun h => not_isZero_ord _ h.1)]
      show Lay.base '' addM (.ord _) (.ord _) = _
      rw [a, image_singleton]
    rw [e, biUnion_singleton]
  refine ⟨V, hV, E, fun h hh y => ?_⟩
  rw [E] at hh
  exact layered_neutral hb h1 hk (o := .base .zero) (Or.inl rfl) hh y

theorem liftS_single {α β : Type*} {f : α → Set β} {u : ℕ → α} {v : ℕ → β}
    (h : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), f (u n) = {v n}) :
    liftS f (u : Star α) = {(v : Star β)} := by
  ext w
  induction w using Germ.inductionOn with | _ w
  refine Iff.trans ?_ (Germ.coe_eq (f := w) (g := v)).symm
  refine eventually_congr (h.mono fun n hn => ?_)
  rw [hn]; exact Iff.rfl

/-- The same with hyperreal data: the layered logarithm of an ordinary object in whole form with
empty origin is its logarithm, with empty origin. -/
theorem hlogS_whole (hb : 0 < b) (h1 : b ≠ 1) {Z : Star Obj} (hZ : HWhole Z) :
    hlogS hb (.base (Germ.map MC.ord Z)) = {.base (Germ.map (fun Z => ofNum (logT b 0 Z)) Z)} := by
  classical
  induction Z using Germ.inductionOn with | _ Z
  have hw := (hWhole_coe Z).1 hZ
  have l : hlog b (((fun n => MC.ord (Z n) : ℕ → MC)) : Star MC) =
      {((fun n => ofNum (logT b 0 (Z n)) : ℕ → MC) : Star MC)} :=
    liftS_single (Eventually.of_forall fun n => rfl)
  have e : hexp hb ((fun n => ofNum (logT b 0 (Z n)) : ℕ → MC) : Star MC) =
      {((fun n => MC.ord (Z n) : ℕ → MC) : Star MC)} := by
    refine liftS_single (hw.mono fun n hn => ?_)
    rw [expM_of_value hb (rect_ofNum _), (expT_logT_iff hb h1 (Z n)).2 hn]
  show _ '' hlog b (((fun n => MC.ord (Z n) : ℕ → MC)) : Star MC) = _
  rw [l, image_singleton]
  refine congrArg (fun z : HLay => ({z} : Set HLay)) (if_pos ?_)
  show HLay.base '' hexp hb _ = _
  rw [e, image_singleton]; rfl

/-- For real operands for which the real operation exists, the two operations have its value also
with hyperreal data. -/
theorem hlayered_real_value (hb : 0 < b) (h1 : b ≠ 1) {k : Nat} (hk : 1 ≤ k) {x y z : ℝ}
    (h : RealM hb h1 (-(k : Int)) x y z) :
    hopL hb k (.base (hreal x)) (.base (hreal y)) = {.base (hreal z)} ∧
    hopS hb k (.base (hreal x)) (.base (hreal y)) = {.base (hreal z)} := by
  classical
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have p : ∀ x, 0 < iter (fun t : ℝ => b ^ t) (j+1) x := fun x => Real.rpow_pos_of_pos hb _
  have e := (real_neg_iff hb h1 (j+1) x y z).1 h
  have nz : ∀ {s : ℝ}, 0 < s → ¬ HZero (hreal s) := fun hs h => not_isZero_pos hs ((hZero_const _).1 h)
  have a : haddL (.base (hreal (iter (fun t : ℝ => b ^ t) (j+1) x)))
      (.base (hreal (iter (fun t : ℝ => b ^ t) (j+1) y))) =
      {.base (hreal (iter (fun t : ℝ => b ^ t) (j+1) z))} := by
    unfold haddL
    rw [if_neg (fun h => nz (p y) h.1), if_neg (fun h => nz (p x) h.1)]
    show HLay.base '' hadd ((ofReal _ : MC) : Star MC) ((ofReal _ : MC) : Star MC) = _
    rw [hadd_const (addM_real_pos (p x) (p y)), image_singleton, ← e]; rfl
  constructor
  · unfold hopL
    rw [iterhExpL_real, iterhExpL_real, biUnion_singleton, biUnion_singleton, a, biUnion_singleton,
      (iterhLog_real hb h1 _ _).1]
  · unfold hopS
    rw [iterhExpL_real, iterhExpL_real, biUnion_singleton, biUnion_singleton, a, biUnion_singleton,
      (iterhLog_real hb h1 _ _).2]

end Marta

/-- If a level `-k` has no admissible real pair, the levels below it have none (`0 < b < 1`). -/
theorem none_below {b : ℝ} (hb : 0 < b) (hb1 : b < 1) {k m : ℕ} (hk : 2 ≤ k) (hkm : k ≤ m)
    (h : ¬ ∃ x y z, RealM hb hb1.ne (-(k : Int)) x y z) :
    ¬ ∃ x y z, RealM hb hb1.ne (-(m : Int)) x y z := by
  obtain ⟨i, rfl⟩ : ∃ i, k = i + 2 := ⟨k - 2, by omega⟩
  obtain ⟨j, rfl⟩ : ∃ j, m = j + 2 := ⟨m - 2, by omega⟩
  rw [admissible_iff hb hb1] at h ⊢
  have a : (ends b i).1 ≤ (ends b j).1 := ends_mono hb hb1 (show i ≤ j by omega)
  have c : (ends b j).2 ≤ (ends b i).2 := ends_anti hb hb1 (show i ≤ j by omega)
  push Not at h ⊢
  linarith

end OGA.LogCore
