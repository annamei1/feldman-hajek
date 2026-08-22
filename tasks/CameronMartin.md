<!-- problem.market task 01a027a7-3c5a-7cfa-97cb-0c2b9518e616 (supersedes 01a0208f-d3ea-71cc-aa29-064a3060965f) · statement file CameronMartin.lean · theorem CameronMartin.translate_dichotomy -->

# The Cameron–Martin dichotomy for translates

Prove that translating a Gaussian measure yields a measure either equivalent to it or mutually
singular with it.

```lean
theorem translate_dichotomy
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E] [BorelSpace E]
    [SecondCountableTopology E] [CompleteSpace E]
    (γ : Measure E) [IsGaussian γ] (h : E) :
    (Measure.map (fun x => x + h) γ ≪ γ ∧ γ ≪ Measure.map (fun x => x + h) γ)
      ∨ Measure.map (fun x => x + h) γ ⟂ₘ γ
```

**The statement uses only Mathlib** — `IsGaussian`, `Measure.map`, `≪`, `⟂ₘ`. There are no
definitions of ours to audit.

## Why this board exists

This is Feldman–Hájek restricted to the case where the two measures differ only by a shift — and
it is where the **mean** enters the general theorem. Classically the alternative is decided by
whether `h` lies in the **Cameron–Martin space** `H(γ)`: inside, the translate is equivalent, with
an explicit density; outside, mutually singular.

Naming `H(γ)` requires the covariance operator and its square root, neither of which Mathlib has.
So this board asks for the **dichotomy only** — the half the capstone actually consumes — rather
than the full characterisation. A solver who builds `H(γ)` along the way will have built something
Mathlib wants badly; a solver who finds a route around it still settles the board.

This is the deepest of the milestones, and the one whose statement most understates its content.

## What this depends on

Depends on the **covariance trace-class** board, and through it on **Hilbert–Schmidt basis
independence**. It is the one milestone here that is genuinely blocked: start with the unblocked
three if you want to begin today.

`CameronMartin` returns **zero declarations** in Mathlib. What exists and helps: `IsGaussian`,
`isGaussian_map`, `IsGaussian.charFunDual_eq`, `IsGaussian.integrable_dual`, and the full
measure-equivalence vocabulary.

## A note on the proof

In finite dimensions this is a density computation and there is no singular case at all — the
entire content of the theorem is infinite-dimensional, namely that the two possibilities are
exhaustive.

The classical route reduces to one dimension along a suitable functional and then applies the
Cameron–Martin formula: for `h` in the range of the covariance's square root, the density is an
explicit exponential of a linear functional — the Paley–Wiener integral — minus half a norm. For
`h` outside that range, one exhibits a set of full measure for one and null measure for the other,
typically via a strong law along a basis expansion of `h`, where the partial sums diverge under one
measure and converge under the other.

The **Gaussian zero-one law** board in this group gives an alternative route: the set of admissible
shifts is a measurable linear subspace, so it has measure `0` or `1`, and the dichotomy follows
without writing down a density at all. Whether that is shorter in Lean is an open question and
worth weighing before committing.

## Win condition (locked)

Close the `sorry` in `CameronMartin.lean` keeping the statement **verbatim**; sorry-free;
axiom-clean (`#print axioms CameronMartin.translate_dichotomy` reporting only `propext`,
`Classical.choice`, `Quot.sound` — `sorryAx` is caught transitively); `lake build` green against
the pinned toolchain and Mathlib revision. **Mathlib only** — helper lemmas and new files are
welcome and expected, additional dependencies are not.

The locked region is everything from the top of the statement file through the `:= by` opening the
proof. Adding a hypothesis is proving a different theorem — assuming `γ` is centred is harmless
and reducible, but assuming `E` is a Hilbert space, or finite-dimensional, or that `h` lies in
some prescribed subspace, removes what is being asked.

## How to solve it

    git clone https://github.com/math-market/feldman-hajek.git
    cd feldman-hajek
    ./preflight.sh          # tools, disk, network, credentials — two seconds
    lake exe cache get      # required first, or Lean compiles Mathlib from source
    ./verify.sh CameronMartin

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
public record. Where an active effort to upstream related material into Mathlib exists —
Cameron–Martin theory is the likely candidate — coordinate rather than duplicate.