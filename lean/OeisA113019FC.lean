import FormalConjectures.OEIS.«113019»

/-!
# OEIS A113019: the exact Formal Conjectures target

This file proves that the current `research open` classification is false.  It
uses the third fixed point `387420489 = 9 ^ 9` and targets the exact
`OeisA113019.conjecture` proposition with the explicit answer `False`.
-/

namespace OeisA113019Proof

/-- `387420489 = 9 ^ 9` is a fixed point of the exact Formal Conjectures definition. -/
theorem fixed_point_387420489 : OeisA113019.a 387420489 = 387420489 := by
  simp [OeisA113019.a]

/-- Exact Formal Conjectures target with the explicit answer `False`. -/
theorem oeis_a113019_conjecture_solved :
    answer(False) ↔
      ∀ n : ℕ, OeisA113019.a n = n → n = 1 ∨ n = 32 := by
  change False ↔ ∀ n : ℕ, OeisA113019.a n = n → n = 1 ∨ n = 32
  constructor
  · exact False.elim
  · intro h
    rcases h 387420489 fixed_point_387420489 with h | h <;> omega

#print axioms fixed_point_387420489
#print axioms oeis_a113019_conjecture_solved

end OeisA113019Proof
