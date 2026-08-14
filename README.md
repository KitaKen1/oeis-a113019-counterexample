# A Lean disproof of the OEIS A113019 fixed-point conjecture

This repository formalizes a disproof of the exact target registered in
[Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/OEIS/113019.lean).
The sequence is

```text
a(n) = (number of decimal digits of n)^(digital root of n).
```

Formal Conjectures asks whether `1` and `32` are its only fixed points.  The
answer is **false** because

```text
387420489 = 9^9
```

has nine decimal digits and digital root nine, so `a(387420489) = 387420489`.

**Try it in Lean4Web:**
[open the standalone proof](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2FKitaKen1%2Foeis-a113019-counterexample%2Frefs%2Fheads%2Fmain%2Flean4web%2FOeisA113019Lean4Web.lean)

## Formal Conjectures target

The file in `lean/` imports the current Formal Conjectures definition and proves
the target with the explicit answer `False`:

```lean
theorem oeis_a113019_conjecture_solved :
    answer(False) ↔
      ∀ n : ℕ, OeisA113019.a n = n → n = 1 ∨ n = 32
```

Thus `OeisA113019.conjecture` can be changed from `research open` to
`research solved` by replacing its answer hole with `False` and using the
counterexample proof.

## Mathematical explanation (AI generated)

Let

```text
N = 387420489.
```

Its decimal digits sum to

```text
3 + 8 + 7 + 4 + 2 + 0 + 4 + 8 + 9 = 45,
```

so its digital root is `9`.  It also has exactly nine decimal digits.  Hence

```text
a(N) = 9^9 = 387420489 = N.
```

Since `N` is neither `1` nor `32`, it refutes the proposed classification.
Formal Conjectures asks for the truth value of that classification, so a
counterexample solves the exact target with `answer(False)`.

A stronger paper classification gives all fixed points as

```text
{1, 32, 387420489}.
```

That complete classification is not needed for the Formal Conjectures target:
one kernel-checked counterexample is sufficient.

## Files

| Directory | Lean version | Purpose |
|---|---:|---|
| `lean/` | `v4.27.0` | Exact Formal Conjectures target, pinned to commit `b33d8678...` |
| `lean4web/` | `v4.27.0` | Standalone mathlib-only proof for Lean4Web |

Each directory contains one proof file, `lakefile.toml`, `lean-toolchain`, and
the generated `lake-manifest.json`.

## Verification

Formal Conjectures version:

```bash
cd lean
lake update
lake exe cache get
lake build
```

Standalone mathlib/Lean4Web version:

```bash
cd lean4web
lake update
lake exe cache get
lake build
```

Both results are kernel checked.  The proof files contain no `sorry`, `admit`,
custom axiom, `native_decide`, or `unsafe` theorem.  Their final
`#print axioms` commands report only Lean's standard axioms:

```text
[propext, Classical.choice, Quot.sound]
```

## Status boundary

What is solved here:

```text
The claim that 1 and 32 are the only fixed points of A113019 is false.
```

What is not claimed as formalized here:

```text
The complete classification of every fixed point as
{1, 32, 387420489}.
```

The complete classification is a useful strengthening, but it is deliberately
kept out of the small Formal Conjectures status proof.

## Sources

- [OEIS A113019](https://oeis.org/A113019)
- [Formal Conjectures: `OEIS/113019.lean`](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/OEIS/113019.lean)

## AI usage disclosure

This formalization was developed with assistance from OpenAI Codex, using GPT-5.6 sol.
