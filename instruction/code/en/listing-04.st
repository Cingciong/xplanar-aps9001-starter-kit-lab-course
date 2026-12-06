IF bReset THEN
    Starting := FALSE;
    nStartingSequence := 0;
END_IF
CASE nStartingSequence OF
    0:  nStartingSequence := 10;
    10: IF fbXPlanarSystem.ResetMovers() THEN
            nStartingSequence := 11;
        END_IF
    11: IF fbXPlanarSystem.P_ResetMovers.Done THEN
            nStartingSequence := 50;
        ELSIF fbXPlanarSystem.P_ResetMovers.Error THEN
            nStartingSequence := 90;   // reset error
        END_IF
    50: IF fbXPlanarSystem.EnableMovers() THEN
            nStartingSequence := 51;
        END_IF
    51: IF fbXPlanarSystem.P_EnableMovers.Done THEN
            nStartingSequence := 80;
        ELSIF fbXPlanarSystem.P_EnableMovers.Error THEN
            nStartingSequence := 90;   // enable error
        END_IF
    80: Starting := TRUE;
END_CASE
