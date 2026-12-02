-- a + b = b + a。手で組むなら帰納法、機械に任せるなら omega
theorem my_add_comm (a b : Nat) : a + b = b + a := by
  omega

#check my_add_comm
