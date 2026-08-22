<!-- problem.market task 01a027a6-bff1-78f0-a1aa-526cf8f0be2e (supersedes 01a0208e-8f78-7546-992e-44d94bd5064b) · statement file Kakutani.lean · theorem Kakutani.infinitePi_dichotomy -->

# Kakutani's dichotomy for infinite product measures

Prove that two infinite products of coordinatewise-equivalent probability measures are either
equivalent or mutually singular.

```lean
theorem infinitePi_dichotomy
    {ι : Type*} {X : ι → Type*} {mX : ∀ i, MeasurableSpace (X i)}
    (μ ν : (i : ι) → Measure (X i))
    [∀ i, IsProbabilityMeasure (μ i)] [∀ i, IsProbabilityMeasure (ν i)]
    (h : ∀ i, μ i ≪ ν i ∧ ν i ≪ μ i) :
    (Measure.infinitePi μ ≪ Measure.infinitePi ν ∧ Measure.infinitePi ν ≪ Measure.infinitePi μ)
      ∨ Measure.infinitePi μ ⟂ₘ Measure.infinitePi ν
```

**The statement uses only Mathlib** — `Measure.infinitePi`, `≪`, `⟂ₘ`. There are no definitions
of ours to audit.

## Why this board exists

**This is the engine of the Feldman–Hájek dichotomy.** Once two Gaussian measures are diagonalised
on a common eigenbasis, comparing them *is* comparing two infinite product measures. Everything
else in the capstone proof is the reduction to this step.

Classically the alternative is decided by the Hellinger affinity: the products are equivalent when
`∏ᵢ ∫ √(dμᵢ/dνᵢ) dνᵢ > 0`, and mutually singular when that product is zero. This board asks only
for the **dichotomy**, not the criterion — the criterion needs the Hellinger integral, which
Mathlib also lacks, and splitting them keeps this board finite.

Nothing here mentions Gaussian measures. The result stands on its own and is plausibly
upstreamable regardless of what happens to the capstone.

## What this depends on

**No prerequisites. Startable today.** Mathlib supplies `Measure.infinitePi` together with its
`IsProbabilityMeasure` instance (`Probability/ProductMeasure.lean`),
`Measure.AbsolutelyContinuous`, `Measure.MutuallySingular`, and the Radon–Nikodym machinery.

It does **not** supply the Hellinger integral — a name search for `Hellinger` in Mathlib finds only
the Hellinger–Toeplitz theorem in `Analysis/InnerProductSpace/Adjoint.lean`, which is an unrelated
result about symmetric operators.

## A note on the proof

The classical proof runs through the martingale of partial likelihood ratios. Let

    Xₙ = ∏_{i<n} dμᵢ/dνᵢ

on the product space. Under `ν` this is a non-negative martingale, so it converges almost
everywhere to a limit `X∞`. Kakutani's theorem is that the limit is either a genuine density — in
which case the measures are equivalent — or zero `ν`-almost everywhere, in which case they are
singular; and the alternative is decided by whether `∏ᵢ ∫ √(dμᵢ/dνᵢ) dνᵢ` is positive or zero.

The zero-one input is that `{X∞ > 0}` is a tail event, so **Kolmogorov's zero-one law** applies —
and that law Mathlib *does* have, as `measure_zero_or_one_of_measurableSet_limsup_atTop` and its
`atBot` twin in `Probability/Independence/ZeroOne.lean`. This is the one place in this group where
an existing Mathlib zero-one law is directly usable, which is worth knowing before you start.

You will need to build the Hellinger affinity, or route around it via the martingale limit.

## Win condition (locked)

Close the `sorry` in `Kakutani.lean` keeping the statement **verbatim**; sorry-free; axiom-clean
(`#print axioms Kakutani.infinitePi_dichotomy` reporting only `propext`, `Classical.choice`,
`Quot.sound` — `sorryAx` is caught transitively); `lake build` green against the pinned toolchain
and Mathlib revision. **Mathlib only** — helper lemmas and new files are welcome and expected,
additional dependencies are not.

The locked region is everything from the top of the statement file through the `:= by` opening the
proof. Adding a hypothesis is proving a different theorem — in particular, assuming the index type
is countable, or that the coordinate measures are eventually equal, removes the content.

## How to solve it

    git clone https://github.com/math-market/feldman-hajek.git
    cd feldman-hajek
    ./preflight.sh          # tools, disk, network, credentials — two seconds
    lake exe cache get      # required first, or Lean compiles Mathlib from source
    ./verify.sh Kakutani

`verify.sh` is the script CI runs — the same one, not an equivalent. Working through an agent?
Point it at `AGENTS.md`; `task.json` carries the same constraints as data.

Note that `main` fails its own CI on purpose: it holds the unproved statement, and that failing
run is the control demonstrating the check can tell a proof from a gap.

## How to submit

Fork the repository, close the sorry, open a pull request against
`math-market/feldman-hajek`, and submit the pull request link here. CI re-runs `verify.sh`
and publishes the axiom report.

**Note that `lake build` executes arbitrary code** — true of any Lean project, ours included. The
trust surface is a short lakefile, one dependency, and a statement file containing no `#eval`,
`initialize` or custom elaborators.

Submissions must be Apache-2.0 licensed so they can be archived and republished as part of the
public record. Where an effort to upstream related material into Mathlib exists, coordinate rather
than duplicate.