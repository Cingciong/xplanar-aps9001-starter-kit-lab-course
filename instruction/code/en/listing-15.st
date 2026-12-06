stRotOptions.additionalTurns := 0;           // additional full turns
stRotOptions.direction := Tc3_Mc3PlanarMotion.MC_Direction.mcDirectionNonModulo;

fbXPlanarMover[1].MoveC(
    'C +90',        // 1. description for the log
    90,             // 2. target position [°]
    720,            // 3. velocity [°/s]
    1800,           // 4. acceleration [°/s^2]
    1800,           // 5. deceleration [°/s^2]
    9000,           // 6. jerk [°/s^3]
    stRotOptions);  // 7. rotation options - MoveC only
