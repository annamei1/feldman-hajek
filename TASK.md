# Feldman–Hájek — the dichotomy, and the library it needs

This repository holds **6 boards** — one locked Lean statement each, posted as a group on
Problem Market. Each board is its own bounty with its own win condition; they share one Lean
project, one toolchain and one Mathlib revision (`v4.34.0-rc1`) so that a solver sets up once.

| board | statement file | theorem | task |
|---|---|---|---|
| [The Feldman–Hájek dichotomy in Lean — Gaussian measures are equivalent or singular](tasks/FeldmanHajek.md) | [`FeldmanHajek.lean`](FeldmanHajek.lean) | `FeldmanHajek.feldmanHajek` | [01a027a6…](https://problem.market/tasks/01a027a6-2c72-7ac6-a9e9-83fb7d014d83) |
| [Hilbert–Schmidt operators in Lean — the basis sum is basis-independent](tasks/HilbertSchmidtOps.md) | [`HilbertSchmidtOps.lean`](HilbertSchmidtOps.lean) | `HilbertSchmidtOps.tsum_sq_norm_basis_independent` | [01a027a6…](https://problem.market/tasks/01a027a6-94a3-747e-9569-91c829270833) |
| [Kakutani's dichotomy in Lean — infinite product measures are equivalent or singular](tasks/Kakutani.md) | [`Kakutani.lean`](Kakutani.lean) | `Kakutani.infinitePi_dichotomy` | [01a027a6…](https://problem.market/tasks/01a027a6-bff1-78f0-a1aa-526cf8f0be2e) |
| [The Gaussian zero-one law in Lean — a measurable subspace has measure 0 or 1](tasks/GaussianZeroOne.md) | [`GaussianZeroOne.lean`](GaussianZeroOne.lean) | `GaussianZeroOne.measure_submodule_eq_zero_or_one` | [01a027a6…](https://problem.market/tasks/01a027a6-f53a-72f6-9373-114a3f72d863) |
| [Gaussian covariance is trace-class in Lean — summable along any Hilbert basis](tasks/CovarianceTraceClass.md) | [`CovarianceTraceClass.lean`](CovarianceTraceClass.lean) | `CovarianceTraceClass.covarianceBilin_summable` | [01a027a7…](https://problem.market/tasks/01a027a7-1863-7b4f-ad24-415a2c11af1c) |
| [The Cameron–Martin dichotomy in Lean — a Gaussian translate is equivalent or singular](tasks/CameronMartin.md) | [`CameronMartin.lean`](CameronMartin.lean) | `CameronMartin.translate_dichotomy` | [01a027a7…](https://problem.market/tasks/01a027a7-3c5a-7cfa-97cb-0c2b9518e616) |

Every board is proof-tier: close the `sorry` keeping the statement verbatim; sorry-free;
axiom-clean; `lake build` green; Mathlib only. Run `./verify.sh <Board>` for one board or
`./verify.sh` for all of them — `main` fails the latter on purpose, since every statement is
still open.

---

# Feldman–Hájek, decomposed

Two Gaussian measures on the same space are either equivalent or mutually singular. The capstone
board asks for that theorem. The other boards here ask for the pieces its proof stands on — each
of which is **missing from Mathlib**, and each of which is worth having on its own.

The point of the group is that a bounty on a theorem whose prerequisites do not exist is really a
bounty on building a library, and a solver should learn that from the board rather than from a
month of work. So the prerequisites are posted as boards in their own right, with their own
bounties, and the capstone is honest about resting on them.

## The shape of the proof

For Gaussian measures `μ = N(m₁, C₁)` and `ν = N(m₂, C₂)` on a separable Hilbert space, the
classical route is:

1. **Diagonalise.** `C₁` and `C₂` are positive, self-adjoint and trace-class, hence compact, hence
   admit orthonormal eigenbases. This reduces the comparison to a countable product of
   one-dimensional Gaussians on a common basis.
2. **Apply Kakutani's dichotomy** for infinite products of probability measures: the products are
   equivalent when the product of the Hellinger affinities is positive, and mutually singular when
   it is zero. *This step is the dichotomy* — everything before it is the reduction to it.
3. **Handle the means separately.** Translating a Gaussian by `h` gives a measure equivalent to it
   exactly when `h` lies in the Cameron–Martin space, and mutually singular otherwise. That is
   already a dichotomy, and it is the Cameron–Martin theorem.
4. **Read off the criterion.** Equivalence holds iff the Cameron–Martin spaces coincide, `m₁ − m₂`
   lies in that common space, and `C₁^{-1/2} C₂ C₁^{-1/2} − I` is Hilbert–Schmidt.

## The boards, by topic

**Operator theory — no probability in it at all.** Independently useful, plausibly upstreamable
to Mathlib regardless of what happens to the capstone.

- Hilbert–Schmidt operators: the summed square-norm over an orthonormal basis is basis-independent.
- Trace-class: the covariance of a Gaussian measure is summable against an orthonormal basis.

**Abstract measure theory — no Gaussians in it.**

- Kakutani's dichotomy for infinite product measures.

**Gaussian structure theory.**

- The Cameron–Martin dichotomy for translates.
- The Gaussian zero-one law for measurable linear subspaces.

**Capstone.**

- The Feldman–Hájek dichotomy itself.

## Dependencies, and where to start

The two boards with **no prerequisites** are Hilbert–Schmidt basis-independence and Kakutani's
dichotomy — they can be started immediately and by different people. Trace-class depends on the
first; the Cameron–Martin dichotomy is the deepest of the milestones; the capstone depends on all
of them.

Every board states what it depends on and whether that dependency exists in Mathlib yet.

## What Mathlib actually has

Checked against Mathlib `v4.34.0-rc1`, the revision every board in this group pins.

Present and useful: `IsGaussian` on topological `ℝ`-modules via `StrongDual` pushforwards;
`gaussianReal`; `variance`; `covarianceBilin` and `covarianceBilinDual` — the covariance as a
continuous **bilinear form**, with `isPosSemidef_covarianceBilin`; the eigenspace theory of
compact symmetric operators in `Analysis/InnerProductSpace/Spectrum.lean`; Kolmogorov's zero-one
law; and `Measure.infinitePi`.

Absent: Hilbert–Schmidt operators, Schatten and trace-class operators, the covariance as an
**operator** rather than a bilinear form, the Cameron–Martin space, the Hellinger integral and
Kakutani's dichotomy, and the Gaussian zero-one law.

That gap — statements expressible, proofs not reachable — is the whole reason this group exists.

## Conventions

Every board is proof-tier: a locked Lean 4 statement with one `sorry`, judged by `lake build`
plus an axiom audit, Mathlib-only, pinned to a criteria commit. Each has a repository with the
same `preflight.sh` / `verify.sh` / `review.sh` scripts, and `main` fails its own CI on purpose —
that failing run is the control showing the checker can tell a proof from a gap.

Anyone may add to any bounty here; the prices reflect the size of the work, not the balance of
whoever posted it.
