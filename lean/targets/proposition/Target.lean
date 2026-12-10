import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-- A093178 at positive input indices. -/
def RatajczakA110491.sourceB (r : ℕ) : ℤ := if Even r then 1 else r

/-- A110491 given by its initial values and recurrence. -/
def RatajczakA110491.sourceA : ℕ → ℤ
  | 0 => 1
  | 1 => 2
  | m + 2 =>
      2 * RatajczakA110491.sourceA (m + 1) + 4 * (m + 1 : ℕ) * (m : ℕ) * RatajczakA110491.sourceA m

/-- The integer matrix of the T-transform with one-based row and column indices. -/
def RatajczakA110491.sourceMatrix (n : ℕ) : Matrix (Fin n) (Fin n) ℤ := fun i j =>
  let i1 := i.val + 1
  let j1 := j.val + 1
  if i1 > j1 then RatajczakA110491.sourceB (2 * j1) else RatajczakA110491.sourceB (i1 + j1 - 1)

/-- Ratajczak's determinant identity at every positive matrix order. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, (RatajczakA110491.sourceMatrix (m + 1)).det = RatajczakA110491.sourceA m
