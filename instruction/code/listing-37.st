// Builds the geometry of one track from points.
CASE nBuildStep OF
    0:  // empty point table
        IF fbTrackTable.ClearTrackTable() THEN
            nBuildStep := 10;
        END_IF

    10: // track points (Line_Start -> Line_End; corners are calculated by the system)
        CASE nTrack OF
            1:  // left loop: stations 1 and 5
                fbTrackTable.AddPoint(E_PointType.Line_Start, E_PointOption.none,
                    480.0, 120.0, 0.0);
                fbTrackTable.AddPoint(E_PointType.Line_End,   E_PointOption.none,
                    240.0, 120.0, 0.0);
                fbTrackTable.AddPoint(E_PointType.Line_Start, E_PointOption.none,
                    120.0, 240.0, 0.0);
                fbTrackTable.AddPoint(E_PointType.Line_End,   E_PointOption.none,
                    120.0, 480.0, 0.0);
                fbTrackTable.AddPoint(E_PointType.Line_Start, E_PointOption.none,
                    240.0, 600.0, 0.0);
                fbTrackTable.AddPoint(E_PointType.Line_End,   E_PointOption.none,
                    480.0, 600.0, 0.0);
            2:  // middle section: station 2
                fbTrackTable.AddPoint(E_PointType.Line_Start, E_PointOption.none,
                    600.0, 480.0, 0.0);
                fbTrackTable.AddPoint(E_PointType.Line_End,   E_PointOption.none,
                    600.0, 240.0, 0.0);
            3:  // right loop: station 3
                fbTrackTable.AddPoint(E_PointType.Line_Start, E_PointOption.none,
                    480.0, 600.0, 0.0);
                fbTrackTable.AddPoint(E_PointType.Line_End,   E_PointOption.none,
                    720.0, 600.0, 0.0);
                fbTrackTable.AddPoint(E_PointType.Line_Start, E_PointOption.none,
                    840.0, 480.0, 0.0);
                fbTrackTable.AddPoint(E_PointType.Line_End,   E_PointOption.none,
                    840.0, 240.0, 0.0);
                fbTrackTable.AddPoint(E_PointType.Line_Start, E_PointOption.none,
                    720.0, 120.0, 0.0);
                fbTrackTable.AddPoint(E_PointType.Line_End,   E_PointOption.none,
                    480.0, 120.0, 0.0);
        END_CASE
        // tracks 2 and 3 start at the end of track 1 (switch) and end at its start
        // (merge)
        IF nTrack > 1 THEN
            fbTrackTable.P_StartFromTrack := fbTrackStandard[1];
            fbTrackTable.P_EndAtTrack     := fbTrackStandard[1];
        END_IF
        fbTrackTable.P_CloseTheLoop := FALSE;
        nBuildStep := 20;

    20: // check the point table
        IF fbTrackTable.CheckTrackTable() <> 0 THEN
            IF fbTrackTable.P_TrackTableCheckResult THEN
                nBuildStep := 30;
            ELSE
                nErrorStep := 20 + nTrack * 1000;
                nBuildStep := 900;
            END_IF
        END_IF

    30: // build the track
        IF fbTrackStandard[nTrack].BuildTrackExt(fbTrackTable) THEN
            nBuildStep := 31;
        END_IF
    31: IF fbTrackStandard[nTrack].P_BuildTrackExt.Done THEN
            nBuildStep := 100;
        ELSIF fbTrackStandard[nTrack].P_BuildTrackExt.Error THEN
            nErrorID := fbTrackStandard[nTrack].P_BuildTrackExt.ErrorID;
            nErrorStep := 31 + nTrack * 1000;
            nBuildStep := 900;
        END_IF

    100: BuildTrack := TRUE;
        nBuildStep := 0;

    900: ;  // track build error: see nErrorID, nErrorStep
END_CASE
