/-
Copyright (c) 2026 AletheAI Inc. All rights reserved.
Released under Apache 2.0 license.

# The Cameron–Martin dichotomy in Lean — a Gaussian translate is equivalent or singular — locked statement

Specification for the Problem Market task "The Cameron–Martin dichotomy in Lean — a Gaussian translate is equivalent or singular", one of the
boards in the group "Feldman–Hájek — the dichotomy, and the library it needs". A submission closes the `sorry` below, keeping the
statement verbatim. Everything from the top of this file through the `:= by` is the
locked region. See tasks/CameronMartin.md for the full task.
-/
import Mathlib

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal Pointwise

namespace CameronMartin

theorem translate_dichotomy
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E] [BorelSpace E]
    [SecondCountableTopology E] [CompleteSpace E]
    (γ : Measure E) [IsGaussian γ] (h : E) :
    (Measure.map (fun x => x + h) γ ≪ γ ∧ γ ≪ Measure.map (fun x => x + h) γ)
      ∨ Measure.map (fun x => x + h) γ ⟂ₘ γ := by
  sorry

end CameronMartin
