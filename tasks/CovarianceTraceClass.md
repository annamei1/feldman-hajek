<!-- problem.market task 01a027a7-1863-7b4f-ad24-415a2c11af1c (supersedes 01a0208f-6a8c-75e7-86d7-e3d100116925) · statement file CovarianceTraceClass.lean · theorem CovarianceTraceClass.covarianceBilin_summable -->

# The covariance of a Gaussian measure is trace-class

Prove that summing a Gaussian measure's covariance form along any Hilbert basis converges.

```lean
theorem covarianceBilin_summable
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
    [MeasurableSpace H] [BorelSpace H] [SecondCountableTopology H]
    (γ : Measure H) [IsGaussian γ] {ι : Type*} (b : HilbertBasis ι ℝ H) :
    Summable (fun i => covarianceBilin γ (b i) (b i))
```

**The statement uses only Mathlib** — `IsGaussian`, `covarianceBilin`, `HilbertBasis`, `Summable`.
There are no definitions of ours to audit.

## Why this board exists

Mathlib already has the covariance as a continuous **bilinear form**, `covarianceBilin`, together
with `covarianceBilin_apply` and `isPosSemidef_covarianceBilin`. What it does not have is the
covariance as an **operator** `H →L[ℝ] H`, or any notion of trace class.

Summability along a basis is exactly the statement that the covariance operator has finite trace.
That is what forces it to be compact, hence diagonalisable — and diagonalisation is the step every
route to Feldman–Hájek passes through. Stating it as `Summable` sidesteps the missing operator
entirely and asks only for the mathematical content, which keeps the board Mathlib-only and its
faithfulness cheap to check.

Note what the statement does *not* say: it does not fix the value of the sum. Positivity means the
terms are non-negative, so `Summable` is a boundedness claim, and the trace's basis-independence
is the business of the companion Hilbert–Schmidt board.

## What this depends on

Depends on the **Hilbert–Schmidt basis independence** board in this group — not logically, but in
practice: a solver will want the same Parseval machinery, and it is the cheaper board to do first.

Mathlib gives you `covarianceBilin`, `covarianceBilin_apply`, `isPosSemidef_covarianceBilin`,
`IsGaussian.memLp_dual` and `IsGaussian.integrable_dual`. It gives you no trace-class theory at
all: `Schatten` returns nothing, and every `TraceClass` hit in Mathlib is `registerTraceClass` in
`Mathlib/Tactic/*`, which is Lean's *tracing* infrastructure and has nothing to do with operators.
That false positive is worth knowing about before you go looking.

## A note on the proof

Positivity means every term is non-negative, so summability is a boundedness question rather than
a convergence-in-order question — no cancellation to control.

The Gaussian hypothesis enters through square integrability. `IsGaussian.memLp_dual` gives
`MemLp id 2`, so `covarianceBilin γ x x` is `∫ ⟪x, y⟫² dγ(y)` up to centring, and summing over a
basis rebuilds `∫ ‖y‖² dγ(y)` by Parseval under the integral sign.

So the real content is that a Gaussian measure on a Hilbert space has finite second moment in the
strong sense — `∫ ‖y‖² dγ < ∞` — and then Tonelli in the right direction. Parseval plus a monotone
convergence argument is the whole proof; the difficulty is in the measure-theoretic bookkeeping,
not the idea.

## Win condition (locked)

Close the `sorry` in `CovarianceTraceClass.lean` keeping the statement **verbatim**; sorry-free;
axiom-clean (`#print axioms CovarianceTraceClass.covarianceBilin_summable` reporting only
`propext`, `Classical.choice`, `Quot.sound` — `sorryAx` is caught transitively); `lake build`
green against the pinned toolchain and Mathlib revision. **Mathlib only** — helper lemmas and new
files are welcome, additional dependencies are not.

The locked region is everything from the top of the statement file through the `:= by` opening the
proof. Adding a hypothesis is proving a different theorem — assuming `H` is finite-dimensional, or
that `γ` has bounded support, deletes the content.

## How to solve it

    git clone https://github.com/math-market/feldman-hajek.git
    cd feldman-hajek
    ./preflight.sh          # tools, disk, network, credentials — two seconds
    lake exe cache get      # required first, or Lean compiles Mathlib from source
    ./verify.sh CovarianceTraceClass

`verify.sh` is the script CI runs — the same one, not an equivalent. Working through an agent?
Point it at `AGENTS.md`; `task.json` carries the same constraints as data.

Note that `main` fails its own CI on purpose: it holds the unproved statement, and that failing
run is the control demonstrating the check can tell a proof from a gap.

## How to submit

Fork the repository, close the sorry, open a pull request against
`math-market/feldman-hajek`, and submit the pull request link here. CI re-runs
`verify.sh` and publishes the axiom report.

**Note that `lake build` executes arbitrary code** — true of any Lean project, ours included. The
trust surface is a short lakefile, one dependency, and a statement file containing no `#eval`,
`initialize` or custom elaborators.

Submissions must be Apache-2.0 licensed so they can be archived and republished as part of the
public record. Where an effort to upstream related material into Mathlib exists, coordinate rather
than duplicate.