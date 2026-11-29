MODULE Fib;

FROM StrIO IMPORT WriteString, WriteLn;
FROM NumberIO IMPORT WriteCard;

PROCEDURE Fibonacci (n : CARDINAL) : CARDINAL;
BEGIN
   IF n < 2 THEN
      RETURN n
   END;
   RETURN Fibonacci (n - 1) + Fibonacci (n - 2)
END Fibonacci;

VAR
   i : CARDINAL;

BEGIN
   FOR i := 0 TO 10 DO
      WriteCard (Fibonacci (i), 4)
   END;
   WriteLn
END Fib.
