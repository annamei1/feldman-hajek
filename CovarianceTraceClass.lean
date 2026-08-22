/-
Copyright (c) 2026 AletheAI Inc. All rights reserved.
Released under Apache 2.0 license.

# Gaussian covariance is trace-class in Lean — summable along any Hilbert basis — locked statement

Specification for the Problem Market task "Gaussian covariance is trace-class in Lean — summable along any Hilbert basis", one of the
boards in the group "Feldman–Hájek — the dichotomy, and the library it needs". A submission closes the `sorry` below, keeping the
statement verbatim. Everything from the top of this file through the `:= by` is the
locked region. See tasks/CovarianceTraceClass.md for the full task.
-/
import Mathlib

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal Pointwise

namespace CovarianceTraceClass

theorem covarianceBilin_summable
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
    [MeasurableSpace H] [BorelSpace H] [SecondCountableTopology H]
    (γ : Measure H) [IsGaussian γ] {ι : Type*} (b : HilbertBasis ι ℝ H) :
    Summable (fun i => covarianceBilin γ (b i) (b i)) := by
  sorry

end CovarianceTraceClass
