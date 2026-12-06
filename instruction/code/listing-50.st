// Frees the process station after a mover has left it.
// the mover has left the process station
IF nStation >= 2 AND nStation <= 3 THEN
    IF nAssigned[nStation] > 0 THEN
        nAssigned[nStation] := nAssigned[nStation] - 1;
    END_IF
END_IF
