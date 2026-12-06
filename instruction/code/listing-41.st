// Brings the system to a ready state step by step. TRUE when done.
IF bReset THEN
    Starting := FALSE;
    nStartingSequence := 0;
END_IF
CASE nStartingSequence OF
    // start
    0:  IF NOT bReset THEN
            nStartingSequence := 102;
        END_IF

    // --- reset movers and tracks ---
    102: IF fbXPlanarSystem.ResetMovers() THEN
            nStartingSequence := 103;
        END_IF
    103: IF fbXPlanarSystem.P_ResetMovers.Done THEN
            nStartingSequence := 104;
        ELSIF fbXPlanarSystem.P_ResetMovers.Error THEN
            nErrorID := fbXPlanarSystem.P_ResetMovers.ErrorID;
            nErrorStep := nStartingSequence;
            nStartingSequence := 900;
        END_IF
    104: IF fbXPlanarSystem.ResetTracks() THEN
            nStartingSequence := 105;
        END_IF
    105: IF fbXPlanarSystem.P_ResetTracks.Done THEN
            nStartingSequence := 10;
        ELSIF fbXPlanarSystem.P_ResetTracks.Error THEN
            nErrorID := fbXPlanarSystem.P_ResetTracks.ErrorID;
            nErrorStep := nStartingSequence;
            nStartingSequence := 900;
        END_IF

    // --- prepare ---
    10: // enable the group (collision avoidance)
        IF fbXPlanarSystem.EnableGroup() THEN
            nStartingSequence := 11;
        END_IF
    // wait for reset
    11: IF fbXPlanarSystem.P_EnableGroup.Done THEN
            nStartingSequence := 20;
        ELSIF fbXPlanarSystem.P_EnableGroup.Error THEN
            nErrorID := fbXPlanarSystem.P_EnableGroup.ErrorID;
            nErrorStep := nStartingSequence;
            nStartingSequence := 900;
        END_IF

    20: // add the table borders to the group
        IF fbXPlanarSystem.AddEnvironmentToGroup() THEN
            nStartingSequence := 21;
        END_IF
    21: IF fbXPlanarSystem.P_AddEnviromentToGroup.Done THEN
            nStartingSequence := 30;
        ELSIF fbXPlanarSystem.P_AddEnviromentToGroup.Error THEN
            nErrorID := fbXPlanarSystem.P_AddEnviromentToGroup.ErrorID;
            nErrorStep := nStartingSequence;
            nStartingSequence := 900;
        END_IF

    30: // enable the tracks
        IF fbXPlanarSystem.EnableTracks() THEN
            nStartingSequence := 31;
        END_IF
    31: IF fbXPlanarSystem.P_EnableTracks.Done THEN
            nStartingSequence := 40;
        ELSIF fbXPlanarSystem.P_EnableTracks.Error THEN
            nErrorID := fbXPlanarSystem.P_EnableTracks.ErrorID;
            nErrorStep := nStartingSequence;
            nStartingSequence := 900;
        END_IF

    40: // add the tracks to the group
        IF fbXPlanarSystem.AddTracksToGroup() THEN
            nStartingSequence := 41;
        END_IF
    41: IF fbXPlanarSystem.P_AddTracksToGroup.Done THEN
            nStartingSequence := 50;
        ELSIF fbXPlanarSystem.P_AddTracksToGroup.Error THEN
            nErrorID := fbXPlanarSystem.P_AddTracksToGroup.ErrorID;
            nErrorStep := nStartingSequence;
            nStartingSequence := 900;
        END_IF

    50: // enable the movers
        IF fbXPlanarSystem.EnableMovers() THEN
            nStartingSequence := 51;
        END_IF
    // wait for enable
    51: IF fbXPlanarSystem.P_EnableMovers.Done THEN
            nStartingSequence := 60;
        ELSIF fbXPlanarSystem.P_EnableMovers.Error THEN
            nErrorID := fbXPlanarSystem.P_EnableMovers.ErrorID;
            nErrorStep := nStartingSequence;
            nStartingSequence := 900;
        END_IF

    60: // add the movers to the group
        IF fbXPlanarSystem.AddMoversToGroup() THEN
            nStartingSequence := 61;
        END_IF
    61: IF fbXPlanarSystem.P_AddMoversToGroup.Done THEN
            nStartingSequence := 70;
        ELSIF fbXPlanarSystem.P_AddMoversToGroup.Error THEN
            nErrorID := fbXPlanarSystem.P_AddMoversToGroup.ErrorID;
            nErrorStep := nStartingSequence;
            nStartingSequence := 900;
        END_IF

    70: // movers join track 1 one after another
        nJoin := 1;
        stJoinOptions.useOrientation := TRUE;
        nStartingSequence := 71;
    71: fbXPlanarMover[nJoin].JoinTrack('Join track 1', fbTrackStandard[1], 250, 1250,
        12500, stJoinOptions);
        nStartingSequence := 72;
    72: IF fbXPlanarMover[nJoin].P_JoinTrack.Done THEN
            IF nJoin < moverCount THEN
                nJoin := nJoin + 1;
                nStartingSequence := 71;
            ELSE
                nStartingSequence := 80;
            END_IF
        ELSIF fbXPlanarMover[nJoin].P_JoinTrack.Error THEN
            nErrorID := fbXPlanarMover[nJoin].P_JoinTrack.ErrorID;
            nErrorStep := nStartingSequence;
            nStartingSequence := 900;
        END_IF

    80: // done: movers are on track 1, system ready
        FOR nJoin := 1 TO moverCount DO
            nStep[nJoin] := 10;
            nDest[nJoin] := 0;
            nLastDest[nJoin] := 0;
            nLap[nJoin] := 0;
            bSkipS1[nJoin] := FALSE;
        END_FOR
        fbRouting.Reset();
        // station positions are calculated after the tracks are built, enabled and
        // grouped
        InitStations();
        Starting := TRUE;

    900: ;  // error: see nErrorID, nErrorStep
END_CASE
