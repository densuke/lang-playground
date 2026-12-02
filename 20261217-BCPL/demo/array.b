GET "libhdr"

LET start() = VALOF
{ LET v = VEC 4
  FOR i = 0 TO 4 DO v!i := i * i
  writef("v!3 = %n*n", v!3)
  RESULTIS 0
}
