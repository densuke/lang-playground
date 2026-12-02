-- わざと途中で止める。Lean は「まだ証明が終わっていない」と止める
theorem my_zero_add (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ k ih => skip
