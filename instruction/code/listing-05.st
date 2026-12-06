PROGRAM MAIN
VAR
    fbMotionSystem : FB_MotionSystem;
    nState         : UDINT;
END_VAR

CASE nState OF
    0:  nState := 1;
    1:  IF fbMotionSystem.Startup() THEN nState := 30; END_IF
    30: IF fbMotionSystem.Starting(bReset := FALSE) THEN
            nState := 40;
        END_IF
    40: ;   // movery są włączone (enable)
END_CASE

fbMotionSystem.Cycle();
