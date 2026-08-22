/-
Copyright (c) 2026 AletheAI Inc. All rights reserved.
Released under Apache 2.0 license.

# Kakutani's dichotomy in Lean — infinite product measures are equivalent or singular — locked statement

Specification for the Problem Market task "Kakutani's dichotomy in Lean — infinite product measures are equivalent or singular", one of the
boards in the group "Feldman–Hájek — the dichotomy, and the library it needs". A submission closes the `sorry` below, keeping the
statement verbatim. Everything from the top of this file through the `:= by` is the
locked region. See tasks/Kakutani.md for the full task.
-/
import Mathlib

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal Pointwise

namespace Kakutani

theorem infinitePi_dichotomy
    {ι : Type*} {X : ι → Type*} {mX : ∀ i, MeasurableSpace (X i)}
    (μ ν : (i : ι) → Measure (X i))
    [∀ i, IsProbabilityMeasure (μ i)] [∀ i, IsProbabilityMeasure (ν i)]
    (h : ∀ i, μ i ≪ ν i ∧ ν i ≪ μ i) :
    (Measure.infinitePi μ ≪ Measure.infinitePi ν ∧ Measure.infinitePi ν ≪ Measure.infinitePi μ)
      ∨ Measure.infinitePi μ ⟂ₘ Measure.infinitePi ν := by
  sorry

end Kakutani
