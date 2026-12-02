GET "libhdr"

LET fib(n) = n < 2 -> n, fib(n - 1) + fib(n - 2)

LET start() = VALOF
{ FOR i = 0 TO 10 DO writef("fib(%n) = %n*n", i, fib(i))
  RESULTIS 0
}
