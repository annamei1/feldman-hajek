<!-- problem.market task 01a027a6-f53a-72f6-9373-114a3f72d863 (supersedes 01a0208f-032c-7f5e-b681-ab9e7dfaedcb) · statement file GaussianZeroOne.lean · theorem GaussianZeroOne.measure_submodule_eq_zero_or_one -->

# The Gaussian zero-one law

Prove that a measurable linear subspace carries Gaussian measure `0` or `1`.

```lean
theorem measure_submodule_eq_zero_or_one
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E] [BorelSpace E]
    [SecondCountableTopology E] [CompleteSpace E]
    (γ : Measure E) [IsGaussian γ] (S : Submodule ℝ E) (hS : MeasurableSet (S : Set E)) :
    γ S = 0 ∨ γ S = 1
```

**The statement uses only Mathlib** — `IsGaussian`, `Submodule`, `MeasurableSet`. There are no
definitions of ours to audit.

## Why this board exists

There is no measurable subspace of intermediate Gaussian mass. The content is the **linear
structure**, not independence — which is what distinguishes this from Kolmogorov's zero-one law,
and why the latter does not imply it.

Mathlib *does* have Kolmogorov's law, as `measure_zero_or_one_of_measurableSet_limsup_atTop` and
its `atBot` twin in `Probability/Independence/ZeroOne.lean`. So unlike most boards in this group,
this one starts from an existing zero-one law rather than from nothing — the work is transporting
it across a change of structure, from tail events to linear ones.

## Where it sits in the group

It gives an **alternative route** to the Cameron–Martin dichotomy board: the set of admissible
shifts of a Gaussian measure is a measurable linear subspace, so it has measure `0` or `1`, and
the translate dichotomy follows without ever writing down a density.

That makes it a genuine fork in the group's dependency graph rather than a strict prerequisite of
the capstone. The Hilbert-space route to Feldman–Hájek — diagonalise, then apply Kakutani — does
not consume it. Worth knowing: if you want the shortest path to the capstone, this is not on it;
if you want the most reusable Gaussian lemma in the group, it probably is.

## What this depends on

**No prerequisites. Startable today.** Uses `IsGaussian`, `Submodule`, and the ambient measure
API. It is the natural first Gaussian-specific board here, and the cheapest way into the group for
someone who wants probability rather than operator theory.

## A note on the proof

The classical proof uses the rotation invariance that characterises Gaussian measures. For a
centred Gaussian `γ` on `E`, the product `γ × γ` on `E × E` is invariant under

    (x, y) ↦ (x cos θ + y sin θ, −x sin θ + y cos θ)

A linear subspace `S` is closed under the addition this rotation performs, so applying invariance
at `θ = π/4` and using that `S` is closed under sums and scalar multiples forces `γ(S) = γ(S)²`,
and hence `γ(S) ∈ {0, 1}`. The non-centred case reduces to the centred one.

The measurability hypothesis on `S` is doing real work, not bookkeeping: without it the statement
is false in the presence of non-measurable subspaces of intermediate outer measure.

An alternative route goes through a basis expansion, where membership in `S` becomes a tail event
and Kolmogorov's law applies directly — which is why the existing Mathlib zero-one law is worth
looking at before starting from scratch.

## Win condition (locked)

Close the `sorry` in `GaussianZeroOne.lean` keeping the statement **verbatim**; sorry-free;
axiom-clean (`#print axioms GaussianZeroOne.measure_submodule_eq_zero_or_one` reporting only
`propext`, `Classical.choice`, `Quot.sound` — `sorryAx` is caught transitively); `lake build`
green against the pinned toolchain and Mathlib revision. **Mathlib only** — helper lemmas and new
files are welcome, additional dependencies are not.

The locked region is everything from the top of the statement file through the `:= by` opening the
proof. Adding a hypothesis is proving a different theorem — assuming `S` is closed, or
finite-dimensional, or of finite codimension, removes the content.

## How to solve it

    git clone https://github.com/math-market/feldman-hajek.git
    cd feldman-hajek
    ./preflight.sh          # tools, disk, network, credentials — two seconds
    lake exe cache get      # required first, or Lean compiles Mathlib from source
    ./verify.sh GaussianZeroOne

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