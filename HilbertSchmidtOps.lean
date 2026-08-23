/-
Copyright (c) 2026 AletheAI Inc. All rights reserved.
Released under Apache 2.0 license.

# Hilbert–Schmidt operators in Lean — the basis sum is basis-independent — locked statement

Specification for the Problem Market task "Hilbert–Schmidt operators in Lean — the basis sum is basis-independent", one of the
boards in the group "Feldman–Hájek — the dichotomy, and the library it needs". A submission closes the `sorry` below, keeping the
statement verbatim. Everything from the top of this file through the `:= by` is the
locked region. See tasks/HilbertSchmidtOps.md for the full task.
-/
import Mathlib

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal Pointwise

namespace HilbertSchmidtOps

theorem tsum_sq_norm_basis_independent
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
    {ι κ : Type*} (b : HilbertBasis ι ℝ H) (c : HilbertBasis κ ℝ H) (T : H →L[ℝ] H) :
    ∑' i, (‖T (b i)‖₊ : ℝ≥0∞) ^ 2 = ∑' j, (‖T (c j)‖₊ : ℝ≥0∞) ^ 2 := by
  open scoped RealInnerProductSpace InnerProduct in
  open ContinuousLinearMap in
  exact (by
    have parseval_b (x : H) :
        ∑' i, (‖⟪b i, x⟫‖₊ : ℝ≥0∞) ^ 2 = (‖x‖₊ : ℝ≥0∞) ^ 2 := by
      have hs : Summable (fun i => ‖⟪b i, x⟫‖ ^ (2 : ℕ)) := by
        simpa only [ENNReal.toReal_ofNat, Real.rpow_two, b.repr_apply_apply] using
          (lp.memℓp (b.repr x)).summable (by norm_num)
      have hreal : ∑' i, ‖⟪b i, x⟫‖ ^ (2 : ℕ) = ‖x‖ ^ (2 : ℕ) := by
        calc
          ∑' i, ‖⟪b i, x⟫‖ ^ (2 : ℕ) = ‖b.repr x‖ ^ (2 : ℕ) := by
            simpa only [ENNReal.toReal_ofNat, Real.rpow_two, b.repr_apply_apply] using
              (lp.norm_rpow_eq_tsum (p := (2 : ℝ≥0∞)) (by norm_num) (b.repr x)).symm
          _ = ‖x‖ ^ (2 : ℕ) := by rw [b.repr.norm_map]
      calc
        ∑' i, (‖⟪b i, x⟫‖₊ : ℝ≥0∞) ^ 2
            = ∑' i, ENNReal.ofReal (‖⟪b i, x⟫‖ ^ (2 : ℕ)) := by
                congr 1
                funext i
                rw [ENNReal.ofReal_pow (norm_nonneg _) 2, ofReal_norm, enorm_eq_nnnorm]
        _ = ENNReal.ofReal (∑' i, ‖⟪b i, x⟫‖ ^ (2 : ℕ)) :=
          (ENNReal.ofReal_tsum_of_nonneg (fun i ↦ sq_nonneg _) hs).symm
        _ = (‖x‖₊ : ℝ≥0∞) ^ 2 := by
          rw [hreal, ENNReal.ofReal_pow (norm_nonneg _) 2, ofReal_norm, enorm_eq_nnnorm]
    have parseval_c (x : H) :
        ∑' j, (‖⟪c j, x⟫‖₊ : ℝ≥0∞) ^ 2 = (‖x‖₊ : ℝ≥0∞) ^ 2 := by
      have hs : Summable (fun j => ‖⟪c j, x⟫‖ ^ (2 : ℕ)) := by
        simpa only [ENNReal.toReal_ofNat, Real.rpow_two, c.repr_apply_apply] using
          (lp.memℓp (c.repr x)).summable (by norm_num)
      have hreal : ∑' j, ‖⟪c j, x⟫‖ ^ (2 : ℕ) = ‖x‖ ^ (2 : ℕ) := by
        calc
          ∑' j, ‖⟪c j, x⟫‖ ^ (2 : ℕ) = ‖c.repr x‖ ^ (2 : ℕ) := by
            simpa only [ENNReal.toReal_ofNat, Real.rpow_two, c.repr_apply_apply] using
              (lp.norm_rpow_eq_tsum (p := (2 : ℝ≥0∞)) (by norm_num) (c.repr x)).symm
          _ = ‖x‖ ^ (2 : ℕ) := by rw [c.repr.norm_map]
      calc
        ∑' j, (‖⟪c j, x⟫‖₊ : ℝ≥0∞) ^ 2
            = ∑' j, ENNReal.ofReal (‖⟪c j, x⟫‖ ^ (2 : ℕ)) := by
                congr 1
                funext j
                rw [ENNReal.ofReal_pow (norm_nonneg _) 2, ofReal_norm, enorm_eq_nnnorm]
        _ = ENNReal.ofReal (∑' j, ‖⟪c j, x⟫‖ ^ (2 : ℕ)) :=
          (ENNReal.ofReal_tsum_of_nonneg (fun j ↦ sq_nonneg _) hs).symm
        _ = (‖x‖₊ : ℝ≥0∞) ^ 2 := by
          rw [hreal, ENNReal.ofReal_pow (norm_nonneg _) 2, ofReal_norm, enorm_eq_nnnorm]
    have hbc :
        ∑' i, (‖T (b i)‖₊ : ℝ≥0∞) ^ 2 =
          ∑' j, (‖(T†) (c j)‖₊ : ℝ≥0∞) ^ 2 := by
      calc
        ∑' i, (‖T (b i)‖₊ : ℝ≥0∞) ^ 2
            = ∑' i, ∑' j, (‖⟪c j, T (b i)⟫‖₊ : ℝ≥0∞) ^ 2 := by
                congr 1
                funext i
                exact (parseval_c (T (b i))).symm
        _ = ∑' j, ∑' i, (‖⟪c j, T (b i)⟫‖₊ : ℝ≥0∞) ^ 2 := ENNReal.tsum_comm
        _ = ∑' j, (‖(T†) (c j)‖₊ : ℝ≥0∞) ^ 2 := by
                congr 1
                funext j
                rw [← parseval_b ((T†) (c j))]
                congr 1
                funext i
                rw [real_inner_comm (T (b i)) (c j), ← T.adjoint_inner_right]
    have hcc :
        ∑' j, (‖T (c j)‖₊ : ℝ≥0∞) ^ 2 =
          ∑' k, (‖(T†) (c k)‖₊ : ℝ≥0∞) ^ 2 := by
      calc
        ∑' j, (‖T (c j)‖₊ : ℝ≥0∞) ^ 2
            = ∑' j, ∑' k, (‖⟪c k, T (c j)⟫‖₊ : ℝ≥0∞) ^ 2 := by
                congr 1
                funext j
                exact (parseval_c (T (c j))).symm
        _ = ∑' k, ∑' j, (‖⟪c k, T (c j)⟫‖₊ : ℝ≥0∞) ^ 2 := ENNReal.tsum_comm
        _ = ∑' k, (‖(T†) (c k)‖₊ : ℝ≥0∞) ^ 2 := by
                congr 1
                funext k
                rw [← parseval_c ((T†) (c k))]
                congr 1
                funext j
                rw [real_inner_comm (T (c j)) (c k), ← T.adjoint_inner_right]
    exact hbc.trans hcc.symm)

end HilbertSchmidtOps
