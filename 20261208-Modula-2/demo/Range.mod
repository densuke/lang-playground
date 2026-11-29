MODULE Range;

FROM StrIO IMPORT WriteString, WriteLn;

TYPE
   Digit = [0..9];

VAR
   d : Digit;
   n : INTEGER;

BEGIN
   n := 12;
   WriteString ("Digit に 12 を入れます");  WriteLn;
   d := n;
   WriteString ("ここには来ません");  WriteLn
END Range.
