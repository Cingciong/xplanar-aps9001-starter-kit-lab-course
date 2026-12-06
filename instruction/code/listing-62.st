// ruch w osi X: +120 mm od aktualnej pozycji, Y i C bez zmian
stTarget.SetValuesXYC(
    fbXPlanarMover[1].P_ActPosition.x + 120,   // X [mm]
    fbXPlanarMover[1].P_ActPosition.y,         // Y [mm]
    fbXPlanarMover[1].P_ActPosition.c);        // C [°]

fbXPlanarMover[1].MoveToPosition(
    'X +120',       // 1. opis do logu
    stTarget,       // 2. pozycja docelowa (PositionXYC)
    500,            // 3. prędkość [mm/s]
    1250,           // 4. przyspieszenie [mm/s^2]
    1250,           // 5. opóźnienie [mm/s^2]
    12500);         // 6. szarpnięcie (jerk) [mm/s^3]
