<!-- problem.market task 01a027a6-94a3-747e-9569-91c829270833 (supersedes 01a0208e-1ba9-7c2e-b522-199bb1a89ebd) · statement file HilbertSchmidtOps.lean · theorem HilbertSchmidtOps.tsum_sq_norm_basis_independent -->

# Hilbert–Schmidt operators: basis independence

Prove that the sum of squared norms of a bounded operator along a Hilbert basis does not depend on
which Hilbert basis is used.

```lean
theorem tsum_sq_norm_basis_independent
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
    {ι κ : Type*} (b : HilbertBasis ι ℝ H) (c : HilbertBasis κ ℝ H) (T : H →L[ℝ] H) :
    ∑' i, (‖T (b i)‖₊ : ℝ≥0∞) ^ 2 = ∑' j, (‖T (c j)‖₊ : ℝ≥0∞) ^ 2
```

**The statement uses only Mathlib** — `HilbertBasis`, `ContinuousLinearMap`, and `ℝ≥0∞` sums.
There are no definitions of ours to audit.

## Why this board exists

This single equality is what makes the **Hilbert–Schmidt norm well defined**, and therefore what
has to exist before Hilbert–Schmidt operators can be defined at all. Mathlib has no such
definition, and the Feldman–Hájek criterion is stated in terms of one.

Taking the sum in `ℝ≥0∞` rather than `ℝ` is deliberate: it makes the statement meaningful whether
or not the sum converges, and so asserts two things at once — that the value is basis-independent,
and that **finiteness** is. In `ℝ` the divergent case would collapse to Lean's junk value `0` and
the second half of the content would be lost.

## What this depends on

**No prerequisites. This board can be started today.** It uses only `HilbertBasis` from
`Analysis/InnerProductSpace/l2Space.lean` and the ambient normed-space API. It is one of three
boards in this group with nothing blocking it, and the only one containing no probability at all.

Because it is pure operator theory, the result is worth having in Mathlib regardless of what
happens to the capstone — which is the strongest argument for posting it separately.

## A note on the proof

The standard argument is a double-counting one. Expand `T (b i)` in the basis `c` using Parseval,
giving

    ∑ᵢ ‖T bᵢ‖² = ∑ᵢ ∑ⱼ |⟨T bᵢ, cⱼ⟩|²

and exchange the order of summation — legitimate in `ℝ≥0∞`, where Tonelli needs no integrability
side condition, which is a second reason to state it there. The inner sum then rebuilds
`∑ⱼ ‖T* cⱼ‖²`, so both bases compute the Hilbert–Schmidt norm of the adjoint `T*`, and therefore
agree with each other.

The work is in the Parseval bookkeeping and the `ℝ≥0∞` sum manipulation, not in the idea. This is
the most self-contained board in the group and a reasonable place to start.

## Win condition (locked)

Close the `sorry` in `HilbertSchmidtOps.lean` keeping the statement **verbatim**; sorry-free;
axiom-clean (`#print axioms HilbertSchmidtOps.tsum_sq_norm_basis_independent` reporting only
`propext`, `Classical.choice`, `Quot.sound` — `sorryAx` is caught transitively); `lake build`
green against the pinned toolchain and Mathlib revision. **Mathlib only** — helper lemmas and new
files are welcome, additional dependencies are not.

The locked region is everything from the top of the statement file through the `:= by` opening the
proof; `check-statement.sh` strips comments and blank lines and compares the rest against the
pinned criteria commit. Adding a hypothesis is proving a different theorem, not partial progress.

## How to solve it

    git clone https://github.com/math-market/feldman-hajek.git
    cd feldman-hajek
    ./preflight.sh          # tools, disk, network, credentials — two seconds
    lake exe cache get      # required first, or Lean compiles Mathlib from source
    ./verify.sh HilbertSchmidtOps

`verify.sh` is the script CI runs — the same one, not an equivalent. The statement check runs
first and takes a fraction of a second. Working through an agent? Point it at `AGENTS.md`;
`task.json` carries the same constraints as data.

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