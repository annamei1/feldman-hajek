/-
Copyright (c) 2026 AletheAI Inc. All rights reserved.
Released under Apache 2.0 license.

# The Feldman–Hájek dichotomy in Lean — Gaussian measures are equivalent or singular — locked statement

Specification for the Problem Market task "The Feldman–Hájek dichotomy in Lean — Gaussian measures are equivalent or singular", one of the
boards in the group "Feldman–Hájek — the dichotomy, and the library it needs". A submission closes the `sorry` below, keeping the
statement verbatim. Everything from the top of this file through the `:= by` is the
locked region. See tasks/FeldmanHajek.md for the full task.
-/
import Mathlib

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal Pointwise

namespace FeldmanHajek

theorem feldmanHajek
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E] [BorelSpace E]
    [SecondCountableTopology E] [CompleteSpace E]
    (μ ν : Measure E) [IsGaussian μ] [IsGaussian ν] :
    (μ ≪ ν ∧ ν ≪ μ) ∨ μ ⟂ₘ ν := by
  sorry

end FeldmanHajek
