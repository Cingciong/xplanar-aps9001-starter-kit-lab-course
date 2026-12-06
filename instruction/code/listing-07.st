CASE nState OF
    0:  nState := 1;
    1:  IF fbMotionSystem.Startup() THEN
            nState := 30;
        END_IF
    30: IF fbMotionSystem.Starting(bReset := FALSE) THEN
            nState := 40;
        END_IF
    40: ;   // movery sa wlaczone (enable)
END_CASE

fbMotionSystem.Cycle();
