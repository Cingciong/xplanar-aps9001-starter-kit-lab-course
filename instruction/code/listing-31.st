FUNCTION_BLOCK FB_MotionSystem
VAR
    fbXPlanarSystem     : FB_XPlanarSystem;
    fbXPlanarMover      : ARRAY[1..maxNumMover] OF FB_XPlanarMoverStandard;
    // tracks 1, 2, 3 (like the demo)
    fbTrackStandard     : ARRAY[1..maxTrackCount] OF FB_TrackStandard;
    fbRouting           : FB_Routing;
    // stations: 1-3 process, 4 switch, 5 merge
    aStation            : ARRAY[1..5] OF ST_Station;
    // state of each mover
    nStep               : ARRAY[1..maxNumMover] OF UDINT;
    // process station the mover drives to
    nDest               : ARRAY[1..maxNumMover] OF UDINT;
    nLastDest           : ARRAY[1..maxNumMover] OF UDINT;
    nLap                : ARRAY[1..maxNumMover] OF UDINT;   // laps done by the mover
    // mover is already past station 1 at start
    bSkipS1             : ARRAY[1..maxNumMover] OF BOOL;
    nStartupSequence    : UDINT;
    nStartingSequence   : UDINT;
    nTrackToBuild       : UDINT;
    nErrorID            : UDINT;
    nErrorStep          : UDINT;
END_VAR
