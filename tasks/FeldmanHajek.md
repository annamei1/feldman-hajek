<!-- problem.market task 01a027a6-2c72-7ac6-a9e9-83fb7d014d83 (supersedes 01a017b8-4a23-7a25-9892-912c253f7e89) · statement file FeldmanHajek.lean · theorem FeldmanHajek.feldmanHajek -->

# The Feldman–Hájek dichotomy, in Lean

Any two Gaussian measures on the same space are either **equivalent** — each absolutely continuous
with respect to the other — or **mutually singular**. Nothing in between ever occurs.

This is a genuinely infinite-dimensional phenomenon. On `ℝⁿ` every pair of non-degenerate Gaussians
is equivalent and the statement is vacuous; in infinite dimensions the alternative is sharp and
generically lands on the singular side. It is why questions like "does this change of drift give an
equivalent law?" have yes/no answers rather than partial ones, and it underlies the
Cameron–Martin/Girsanov picture and the well-posedness of Bayesian inverse problems.

Bogachev, *Gaussian Measures*, Theorem 2.7.2. Feldman and Hájek, independently, 1958.

```lean
theorem feldmanHajek
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E] [BorelSpace E]
    [SecondCountableTopology E] [CompleteSpace E]
    (μ ν : Measure E) [IsGaussian μ] [IsGaussian ν] :
    (μ ≪ ν ∧ ν ≪ μ) ∨ μ ⟂ₘ ν
```

**The statement uses only Mathlib** — `IsGaussian`, `≪` (`Measure.AbsolutelyContinuous`) and `⟂ₘ`
(`Measure.MutuallySingular`). There are no definitions of mine to audit; checking that the formal
statement renders the informal one is five lines read against the textbook.

## A deliberate change of setting — please read

Bogachev states this for Radon Gaussian measures on a **locally convex space**. This board states
it for a **separable Banach space**: `NormedAddCommGroup`, `NormedSpace ℝ`, `BorelSpace`,
`SecondCountableTopology`, `CompleteSpace`.

That is a narrowing, and it is deliberate. Mathlib's `IsGaussian` is defined for a topological
`ℝ`-module, but essentially all of its usable API — `isGaussian_map`, the characteristic-function
lemmas, `IsGaussian.integrable_dual` — is stated over a normed space with `BorelSpace`. Radon
measure theory on general locally convex spaces, which is what Bogachev's proof runs on, does not
exist in Mathlib. Posing the board at his generality would be posing a problem whose prerequisites
have not themselves been built, and it is not obvious how much would even be true without the
Radon hypothesis he carries.

The separable Banach case is the standard modern setting and contains every application anyone
reaches for. If you prove it more generally, so much the better — the statement above is what is
checked.

## Win condition (locked)

Close the `sorry` in `FeldmanHajek.lean` keeping the statement **verbatim**; sorry-free;
axiom-clean (`#print axioms FeldmanHajek.feldmanHajek` reporting only `propext`,
`Classical.choice`, `Quot.sound` — `sorryAx` is caught transitively); `lake build` green against
the pinned toolchain and Mathlib revision. **Mathlib only** — helper lemmas and new files are
welcome and expected, additional dependencies are not.

The locked region is everything from the top of the statement file through the `:= by` opening the
proof; `check-statement.sh` strips comments and blank lines and compares the rest against the
pinned criteria commit.

Adding a hypothesis is proving a different theorem. Assuming the measures are centred, or share a
covariance, or that one is a translate of the other, removes most of what is asked — though each
is a reasonable *intermediate* lemma.

## What the proof needs

**This is the largest board in this family.** It is not a matter of assembling Mathlib lemmas:
three substantial pieces of theory are missing and have to be built.

The classical route:

1. **Reduce to centred measures.** A translate of a Gaussian is equivalent to it exactly when the
   shift lies in the **Cameron–Martin space**, and mutually singular otherwise — already a
   dichotomy, and already absent from Mathlib.
2. **Diagonalise.** For two centred Gaussians, simultaneously diagonalise the covariance
   operators, reducing the comparison to a countable product of one-dimensional Gaussians on a
   common basis.
3. **Kakutani's dichotomy** for infinite products of probability measures: the products are
   equivalent when the product of the Hellinger affinities is positive, and mutually singular when
   it is zero. This step *is* the dichotomy; steps 1–2 are the reduction to it.
4. Translate the resulting Hilbert–Schmidt condition back.

The three missing pieces, checked by name search:

- **Cameron–Martin space** — `CameronMartin` returns zero declarations.
- **Kakutani's dichotomy for infinite product measures** — the `Kakutani` names in Mathlib are the
  Riesz–Markov–Kakutani representation theorem and Haar material, unrelated to this.
- **The covariance operator** of a Gaussian measure on a Banach space, and its diagonalisation.

Each is worth having independently of this board. Budget for a development on the scale of several
files, not a proof. For a smaller target in the same area, see the companion **Anderson
inequality** board, which is a single inequality resting on one missing tool.

## How to solve it

Everything is in the repository, including the script that decides whether you have succeeded.

    git clone https://github.com/math-market/feldman-hajek.git
    cd feldman-hajek
    ./preflight.sh          # tools, disk, network, credentials — two seconds
    lake exe cache get      # required first, or Lean compiles Mathlib from source
    ./verify.sh FeldmanHajek

`verify.sh` is the script CI runs — the same one, not an equivalent. The statement check runs
first and takes a fraction of a second. Working through an agent? Point it at `AGENTS.md`;
`task.json` carries the same constraints as data.

Note that `main` fails its own CI on purpose: it holds the unproved statement, and that failing
run is the control demonstrating the check can tell a proof from a gap.

## How to submit

Fork the repository, close the sorry, open a pull request against `math-market/feldman-hajek`, and
submit the pull request link here. CI re-runs `verify.sh` and publishes the axiom report.

**Note that `lake build` executes arbitrary code** — true of any Lean project, ours included. The
trust surface here is a short lakefile, one dependency, and a statement file containing no `#eval`,
`initialize` or custom elaborators.

Submissions must be Apache-2.0 licensed so they can be archived and republished as part of the
public record. Mathematical topics are not owned by anyone; where an active effort to upstream
related material into Mathlib exists — Cameron–Martin theory is the likely candidate — coordinate
rather than duplicate.