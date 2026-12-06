// Call every PLC cycle: updates the XPlanar system and the movers.
fbXPlanarSystem.Cycle();
FOR i := 1 TO moverCount DO
    fbXPlanarMover[i].Cycle();
END_FOR
FOR i := 1 TO maxTrackCount DO
    fbTrackStandard[i].Cycle();
END_FOR
