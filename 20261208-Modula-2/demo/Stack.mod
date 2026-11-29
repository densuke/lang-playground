IMPLEMENTATION MODULE Stack;

CONST
   Max = 16;

VAR
   items : ARRAY [0..Max-1] OF INTEGER;
   top   : CARDINAL;

PROCEDURE Push (x : INTEGER);
BEGIN
   items[top] := x;
   INC (top)
END Push;

PROCEDURE Pop () : INTEGER;
BEGIN
   DEC (top);
   RETURN items[top]
END Pop;

PROCEDURE Depth () : CARDINAL;
BEGIN
   RETURN top
END Depth;

BEGIN
   top := 0
END Stack.
