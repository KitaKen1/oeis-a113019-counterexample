import Mathlib

#eval Lean.versionString

/-!
# OEIS A113019: standalone Lean4Web disproof

This file reproduces the exact current Formal Conjectures definition and proves
that the proposed fixed-point classification is false.  It uses mathlib only.
-/

namespace OeisA113019Lean4Web

/--
`a n` is the number of decimal digits of `n` raised to its digital root, with
the same `n = 0` convention as the current Formal Conjectures definition.
-/
def a (n : ℕ) : ℕ :=
  let numDigits : ℕ := (Nat.digits 10 (max 1 n)).length
  let digitalRoot : ℕ := if n = 0 then 0 else (n - 1) % 9 + 1
  numDigits ^ digitalRoot

/-- `387420489 = 9 ^ 9` is a fixed point. -/
theorem fixed_point_387420489 : a 387420489 = 387420489 := by
  simp [a]

/-- Mathlib-only form of the exact target after elaborating `answer(False)`. -/
theorem oeis_a113019_conjecture_false :
    False ↔ ∀ n : ℕ, a n = n → n = 1 ∨ n = 32 := by
  constructor
  · exact False.elim
  · intro h
    rcases h 387420489 fixed_point_387420489 with h | h <;> omega

#print axioms fixed_point_387420489
#print axioms oeis_a113019_conjecture_false

end OeisA113019Lean4Web
