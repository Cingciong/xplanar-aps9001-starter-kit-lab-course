METHOD Execute
VAR
    i       : UDINT;
    fDx     : LREAL;
    fDy     : LREAL;
END_VAR
VAR_INST
    fVelo   : LREAL := 300;     // velocity [mm/s]
    fAcc    : LREAL := 1000;    // acceleration [mm/s2]
    fJerk   : LREAL := 10000;   // jerk [mm/s3]
    fGap    : LREAL := 240;     // gap between movers on a track [mm]
    fRotVel : LREAL := 720;     // rotation velocity [deg/s]
    fRotAcc : LREAL := 1800;
    fRotJerk: LREAL := 9000;
    stRot   : ST_MoveCOptions;
END_VAR
