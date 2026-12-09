import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.ENat.Basic
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.Order.Bounds.Defs

open Set
open scoped BigOperators

/-- The exponent on the right side of (1.1). -/
noncomputable def JavaheriCyclicArrangement.c (a b : ℝ) : ℝ := (a + b + 1) / 2

/-- Inequality (1.1) on a tuple in its given cyclic order. -/
def JavaheriCyclicArrangement.arrangementInequality
    (a b : ℝ) (n : ℕ) (x : Fin n → ℝ) : Prop :=
  (∑ i : Fin n, x i) *
      (∑ i : Fin n, Real.rpow (x i) a * Real.rpow (x (finRotate n i)) b) ≤
    (∑ i : Fin n, Real.rpow (x i) (JavaheriCyclicArrangement.c a b)) ^ 2

/-- Positive dimensions in which (1.1) holds for every nonnegative tuple. -/
def JavaheriCyclicArrangement.validDimensions (a b : ℝ) : Set ℕ :=
  {n : ℕ | 1 ≤ n ∧ ∀ x : Fin n → ℝ,
    (∀ i : Fin n, 0 ≤ x i) → JavaheriCyclicArrangement.arrangementInequality a b n x}

/-- The least upper bound of the valid dimensions in the extended naturals. -/
def JavaheriCyclicArrangement.IsN (a b : ℝ) (N : ℕ∞) : Prop :=
  IsLUB ((fun n : ℕ => (n : ℕ∞)) '' JavaheriCyclicArrangement.validDimensions a b) N

/-- Theorem 1.2's sine threshold, including the explicit exception at dimension one. -/
def JavaheriCyclicArrangement.thresholdDimensions (a b : ℝ) : Set ℕ :=
  {n : ℕ | 1 ≤ n ∧
    (n = 1 ∨ (a + b - 1) ^ 2 ≤ 8 * a * b * (Real.sin (Real.pi / (n : ℝ))) ^ 2)}

/-- The threshold maximum is a greatest element of the threshold set. -/
def JavaheriCyclicArrangement.IsNStar (a b : ℝ) (Nstar : ℕ) : Prop :=
  IsGreatest (JavaheriCyclicArrangement.thresholdDimensions a b) Nstar

/-- Javaheri's Conjecture 1.3, including existence of the specified extrema. -/
def wishpool_target_prop : Prop :=
  ∀ (a : ℝ) (b : ℝ), 0 ≤ a → 0 ≤ b → a + b ≠ 1 →
    (∃ (N : ℕ∞) (Nstar : ℕ),
      JavaheriCyclicArrangement.IsN a b N ∧ JavaheriCyclicArrangement.IsNStar a b Nstar) ∧
    ∀ (N : ℕ∞) (Nstar : ℕ),
      JavaheriCyclicArrangement.IsN a b N →
      JavaheriCyclicArrangement.IsNStar a b Nstar →
      N = (Nstar : ℕ∞)
