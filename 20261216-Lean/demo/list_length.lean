-- リストをつないだ長さは、それぞれの長さの和
theorem my_length_append (xs ys : List Nat) :
    (xs ++ ys).length = xs.length + ys.length := by
  induction xs with
  | nil => simp
  | cons x t ih => simp [ih]; omega

#check my_length_append
