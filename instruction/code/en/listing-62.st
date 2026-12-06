// motion along X: +120 mm from the current position, Y and C unchanged
stTarget.SetValuesXYC(
    fbXPlanarMover[1].P_ActPosition.x + 120,   // X [mm]
    fbXPlanarMover[1].P_ActPosition.y,         // Y [mm]
    fbXPlanarMover[1].P_ActPosition.c);        // C [°]

fbXPlanarMover[1].MoveToPosition(
    'X +120',       // 1. description for the log
    stTarget,       // 2. target position (PositionXYC)
    500,            // 3. velocity [mm/s]
    1250,           // 4. acceleration [mm/s^2]
    1250,           // 5. deceleration [mm/s^2]
    12500);         // 6. jerk [mm/s^3]
