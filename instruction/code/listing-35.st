// One-time setup: register movers (and tracks) in the system. TRUE when done.
CASE nStartupSequence OF
    0:  nStartupSequence := 1;
    1:  // wait until the XPlanar system is initialized
        IF fbXPlanarSystem.P_SystemInitialized THEN
            nStartupSequence := 2;
        END_IF
    2:  // register movers and tracks in the system
        FOR i := 1 TO moverCount DO
            fbXPlanarSystem.SetMoverStandard(i, fbXPlanarMover[i]);
        END_FOR
        FOR i := 1 TO maxTrackCount DO
            fbXPlanarSystem.SetTrackStandard(i, fbTrackStandard[i]);
        END_FOR
        nTrackToBuild := 1;
        nStartupSequence := 10;
    10: // build tracks 1, 2, 3 (track 1 first)
        IF BuildTrack(nTrackToBuild) THEN
            IF nTrackToBuild < maxTrackCount THEN
                nTrackToBuild := nTrackToBuild + 1;
            ELSE
                nStartupSequence := 20;
            END_IF
        END_IF
    20: nStartupSequence := 30;
    30: Startup := TRUE;
END_CASE
