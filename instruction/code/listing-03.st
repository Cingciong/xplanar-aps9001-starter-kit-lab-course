CASE nStartupSequence OF
    0:  nStartupSequence := 1;
    1:  FOR i := 1 TO moverCount DO
            fbXPlanarSystem.SetMoverStandard(i, fbXPlanarMover[i]);
        END_FOR
        nStartupSequence := 30;
    30: Startup := TRUE;
END_CASE
