-- わざと間違えた証明。rfl では 0 + n = n は示せない
theorem my_zero_add (n : Nat) : 0 + n = n := by
  rfl
