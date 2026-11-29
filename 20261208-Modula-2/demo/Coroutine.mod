MODULE Coroutine;

FROM SYSTEM IMPORT ADR, PROCESS, NEWPROCESS, TRANSFER;
FROM StrIO IMPORT WriteString, WriteLn;
FROM NumberIO IMPORT WriteCard;

VAR
   parent, child : PROCESS;
   workspace     : ARRAY [0..262143] OF CHAR;
   count         : CARDINAL;

PROCEDURE Child;
BEGIN
   LOOP
      INC (count);
      WriteString ("child  ");  WriteCard (count, 1);  WriteLn;
      TRANSFER (child, parent)
   END
END Child;

BEGIN
   count := 0;
   NEWPROCESS (Child, ADR (workspace), SIZE (workspace), child);
   WHILE count < 3 DO
      WriteString ("parent ");  WriteCard (count, 1);  WriteLn;
      TRANSFER (parent, child)
   END;
   WriteString ("done");  WriteLn
END Coroutine.
