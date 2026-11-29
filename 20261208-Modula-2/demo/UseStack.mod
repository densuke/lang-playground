MODULE UseStack;

FROM StrIO IMPORT WriteString, WriteLn;
FROM NumberIO IMPORT WriteInt;
FROM Stack IMPORT Push, Pop, Depth;

BEGIN
   Push (10);
   Push (20);
   Push (30);
   WriteString ("depth ");  WriteInt (Depth (), 1);  WriteLn;
   WriteInt (Pop (), 1);  WriteLn;
   WriteInt (Pop (), 1);  WriteLn
END UseStack.
