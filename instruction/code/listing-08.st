FUNCTION_BLOCK FB_MotionSystem
VAR
    fbXPlanarSystem   : FB_XPlanarSystem;
    fbXPlanarMover    : ARRAY[1..maxNumMover] OF FB_XPlanarMoverStandard;
    nStartupSequence  : UDINT;
    nStartingSequence : UDINT;
END_VAR
