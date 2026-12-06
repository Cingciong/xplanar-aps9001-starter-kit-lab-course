stRotOptions.additionalTurns := 0;           // dodatkowe pełne obroty
stRotOptions.direction := Tc3_Mc3PlanarMotion.MC_Direction.mcDirectionNonModulo;

fbXPlanarMover[1].MoveC(
    'C +90',        // 1. opis do logu
    90,             // 2. pozycja docelowa [°]
    720,            // 3. prędkość [°/s]
    1800,           // 4. przyspieszenie [°/s^2]
    1800,           // 5. opóźnienie [°/s^2]
    9000,           // 6. szarpnięcie (jerk) [°/s^3]
    stRotOptions);  // 7. opcje obrotu - tylko MoveC
