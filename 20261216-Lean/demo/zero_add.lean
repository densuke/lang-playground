-- 0 + n = n を、n についての帰納法で示す
theorem my_zero_add (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ k ih => rw [Nat.add_succ, ih]

#check my_zero_add
#print axioms my_zero_add
