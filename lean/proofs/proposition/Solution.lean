-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S1.Recurrence.Algebraic.RatajczakTTransformDeterminant

open D5.S1.Recurrence.Algebraic.RatajczakTTransformDeterminant

private theorem sourceA_agrees (m : ℕ) : RatajczakA110491.sourceA m = sourceA m :=
  Nat.twoStepInduction rfl rfl (fun k hk hk₁ => by
    simp only [RatajczakA110491.sourceA, sourceA, hk, hk₁]) m

theorem wishpool_solution : wishpool_target_prop := by
  intro m
  rw [sourceA_agrees]
  change (sourceMatrix (m + 1)).det = sourceA m
  exact result m
