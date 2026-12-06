// Fills the station table (track and position of each station).
// station positions X, Y [mm] like the demo; the position on the track is calculated
// process 1
aStation[1].nTrack := 1;  aStation[1].fX := 120.0;  aStation[1].fY :=
    360.0;  aStation[1].fSendAwayDist := 300.0;
// process 2
aStation[2].nTrack := 2;  aStation[2].fX := 600.0;  aStation[2].fY :=
    360.0;  aStation[2].fSendAwayDist := 5.0;
// process 3
aStation[3].nTrack := 3;  aStation[3].fX := 840.0;  aStation[3].fY :=
    360.0;  aStation[3].fSendAwayDist := 5.0;
// merge
aStation[5].nTrack := 1;  aStation[5].fX := 480.0;  aStation[5].fY :=
    120.0;  aStation[5].fSendAwayDist := 300.0;

FOR k := 1 TO 5 DO
    IF k <> 4 THEN
        fPos.SetValuesXYC(aStation[k].fX, aStation[k].fY, 0.0);
        aStation[k].fPosOnTrack :=
            fbTrackStandard[aStation[k].nTrack].GetTrackPositionAt(fPos);
        fLen := fbTrackStandard[aStation[k].nTrack].GetLength();
        aStation[k].fSendAway := aStation[k].fPosOnTrack + aStation[k].fSendAwayDist;
        IF aStation[k].fSendAway > fLen THEN
            aStation[k].fSendAway := fLen;
        END_IF
    END_IF
END_FOR

// station 4 is the switch at the end of track 1: movers go to track 2 or 3 there
aStation[4].nTrack := 1;
aStation[4].fX := 480.0;
aStation[4].fY := 600.0;
// range [mm]: station 4 takes over a mover this close to the switch
aStation[4].fSendAwayDist := 300.0;
