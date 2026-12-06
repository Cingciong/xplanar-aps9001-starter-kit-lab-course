// The exercise motion, called every cycle after start-up.
stRot.additionalTurns := 0;
stRot.direction := Tc3_Mc3PlanarMotion.MC_DIRECTION.mcDirectionNonModulo;

FOR i := 1 TO moverCount DO
    CASE nStep[i] OF

        // ---------------- STATION 1 (process): drive in and rotate ----------------
        10: // first lap: a mover already past station 1 skips it
            // (the track is open and other movers are ahead, so it cannot drive back)
            IF nLap[i] = 0 AND fbXPlanarMover[i].P_ActPosition.y > aStation[1].fY THEN
                bSkipS1[i] := TRUE;
                nStep[i] := 30;
            ELSE
                fbXPlanarMover[i].MoveOnTrack('S1: approach',
                    fbTrackStandard[aStation[1].nTrack], aStation[1].fPosOnTrack,
                    fVelo, fAcc, fJerk, fGap,
                        Tc3_Mc3PlanarMotion.MC_DIRECTION.mcDirectionPositive);
                nStep[i] := 11;
            END_IF
        11: IF fbXPlanarMover[i].P_MoveOnTrack.Done THEN
                nStep[i] := 20;
            ELSIF fbXPlanarMover[i].P_MoveOnTrack.Error THEN
                nErrorID := fbXPlanarMover[i].P_MoveOnTrack.ErrorID;
                nStep[i] := 900;
            END_IF
        20: IF NOT fbXPlanarMover[i].P_MoveC.Busy THEN
                fbXPlanarMover[i].MoveC('S1: rotate', 90.0, fRotVel, fRotAcc, fRotAcc,
                    fRotJerk, stRot);
                nStep[i] := 21;
            END_IF
        21: IF fbXPlanarMover[i].P_MoveC.Done THEN
                nStep[i] := 30;
            ELSIF fbXPlanarMover[i].P_MoveC.Error THEN
                nErrorID := fbXPlanarMover[i].P_MoveC.ErrorID;
                nStep[i] := 900;
            END_IF

        // ---------------- routing: choose the next station ----------------
        30: nDest[i] := fbRouting.SelectStation(i, nLastDest[i]);
            nLastDest[i] := nDest[i];
            IF bSkipS1[i] THEN
                // already past station 1: go through the switch (station 4) to the
                // chosen station
                bSkipS1[i] := FALSE;
                nStep[i] := 40;
            ELSE
                nStep[i] := 31;
            END_IF

        // after processing, drive on track 1 towards the switch (station 4)
        31: fbXPlanarMover[i].MoveOnTrack('S1: leave',
            fbTrackStandard[aStation[1].nTrack], aStation[1].fSendAway,
                fVelo, fAcc, fJerk, fGap,
                    Tc3_Mc3PlanarMotion.MC_DIRECTION.mcDirectionPositive);
            nStep[i] := 32;
        32: IF fbXPlanarMover[i].P_MoveOnTrack.Active
            OR fbXPlanarMover[i].P_MoveOnTrack.Done THEN
                nStep[i] := 33;
            ELSIF fbXPlanarMover[i].P_MoveOnTrack.Error THEN
                nErrorID := fbXPlanarMover[i].P_MoveOnTrack.ErrorID;
                nStep[i] := 900;
            END_IF

        // ---------------- STATION 4 (switch): take over the mover before the switch
        // ----------------
        33: IF fbXPlanarMover[i].P_LastKnownTrackOID = fbTrackStandard[1].P_OID THEN
                // squared distance from the mover to the switch
                fDx := fbXPlanarMover[i].P_ActPosition.x - aStation[4].fX;
                fDy := fbXPlanarMover[i].P_ActPosition.y - aStation[4].fY;
                IF (fDx * fDx + fDy * fDy) < (aStation[4].fSendAwayDist *
                    aStation[4].fSendAwayDist) THEN
                    nStep[i] := 40;
                END_IF
            END_IF

        // send the mover to the track of the chosen station (2 or 3)
        40: fbXPlanarMover[i].MoveOnTrack('S4: to station',
            fbTrackStandard[aStation[nDest[i]].nTrack], aStation[nDest[i]].fPosOnTrack,
                fVelo, fAcc, fJerk, fGap,
                    Tc3_Mc3PlanarMotion.MC_DIRECTION.mcDirectionPositive);
            nStep[i] := 41;
        41: IF fbXPlanarMover[i].P_MoveOnTrack.Done THEN
                nStep[i] := 50;
            ELSIF fbXPlanarMover[i].P_MoveOnTrack.Error THEN
                nErrorID := fbXPlanarMover[i].P_MoveOnTrack.ErrorID;
                nStep[i] := 900;
            END_IF

        // ---------------- STATION 2 or 3 (process): rotate 180 deg ----------------
        50: IF NOT fbXPlanarMover[i].P_MoveC.Busy THEN
                fbXPlanarMover[i].MoveC('S2/S3: rotate', 180.0, fRotVel, fRotAcc,
                    fRotAcc, fRotJerk, stRot);
                nStep[i] := 51;
            END_IF
        51: IF fbXPlanarMover[i].P_MoveC.Done THEN
                nStep[i] := 60;
            ELSIF fbXPlanarMover[i].P_MoveC.Error THEN
                nErrorID := fbXPlanarMover[i].P_MoveC.ErrorID;
                nStep[i] := 900;
            END_IF

        // ---------------- STATION 5 (merge): wait for permission to enter
        // ----------------
        60: IF fbRouting.RequestMerge(i) THEN
                // process station is free again
                fbRouting.Release(nDest[i]);
                fbXPlanarMover[i].MoveOnTrack('S5: merge',
                    fbTrackStandard[aStation[5].nTrack], aStation[5].fSendAway,
                    fVelo, fAcc, fJerk, fGap,
                        Tc3_Mc3PlanarMotion.MC_DIRECTION.mcDirectionPositive);
                nStep[i] := 61;
            END_IF
        61: IF fbXPlanarMover[i].P_LastKnownTrackOID =
            fbTrackStandard[aStation[5].nTrack].P_OID THEN
                // mover is on track 1: the next one may enter the merge point
                fbRouting.ReleaseMerge(i);
                nLap[i] := nLap[i] + 1;
                nStep[i] := 10;
            ELSIF fbXPlanarMover[i].P_MoveOnTrack.Error THEN
                nErrorID := fbXPlanarMover[i].P_MoveOnTrack.ErrorID;
                nStep[i] := 900;
            END_IF

        900: ;  // mover motion error: see nErrorID
    END_CASE
END_FOR
