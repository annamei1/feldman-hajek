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
  sorry

end HilbertSchmidtOps
