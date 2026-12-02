GET "libhdr"

// A coroutine hands out 1, 2, 3 ... one value per call.
LET counter(first) = VALOF
{ LET n = first
  { cowait(n)
    n := n + 1
  } REPEAT
}

LET start() = VALOF
{ LET c = createco(counter, 200)
  FOR i = 1 TO 5 DO writef("got %n*n", callco(c, 1))
  deleteco(c)
  RESULTIS 0
}
