// Returns process station 2 or 3 for a mover, depending on eMode.
CASE eMode OF

E_RoutingMode.Alternate:
    // alternate: 2 -> 3 -> 2 ...
    IF nLastDest = 2 THEN
        SelectStation := 3;
    ELSIF nLastDest = 3 THEN
        SelectStation := 2;
    ELSE
        // first time: same table as the demo
        CASE nMoverIndex OF
            1: SelectStation := 3;
            2: SelectStation := 2;
            3: SelectStation := 2;
            4: SelectStation := 3;
        ELSE
            SelectStation := 2;
        END_CASE
    END_IF
    // if station 2 is busy and 3 is free, use 3
    IF SelectStation = 2 AND nAssigned[2] > 0 AND nAssigned[3] = 0 THEN
        SelectStation := 3;
    END_IF

E_RoutingMode.ByMover:
    // even movers -> station 2, odd -> station 3
    IF (nMoverIndex MOD 2) = 0 THEN
        SelectStation := 2;
    ELSE
        SelectStation := 3;
    END_IF

E_RoutingMode.FreeStation:
    // first free station; alternate if both are busy
    IF nAssigned[2] = 0 THEN
        SelectStation := 2;
    ELSIF nAssigned[3] = 0 THEN
        SelectStation := 3;
    ELSIF nLastDest = 2 THEN
        SelectStation := 3;
    ELSE
        SelectStation := 2;
    END_IF

E_RoutingMode.ShortestQueue:
    // station with fewer movers (tie -> station 2)
    IF nAssigned[3] < nAssigned[2] THEN
        SelectStation := 3;
    ELSE
        SelectStation := 2;
    END_IF

E_RoutingMode.Priority:
    // priority movers prefer station 2, others station 3;
    // if the preferred one has a queue (>= 2) and the other is free, use the other
    IF nMoverIndex >= 1 AND nMoverIndex <= 4 AND aPriority[nMoverIndex] > 0 THEN
        nPreferred := 2;
        nOther := 3;
    ELSE
        nPreferred := 3;
        nOther := 2;
    END_IF
    SelectStation := nPreferred;
    IF nAssigned[nPreferred] >= 2 AND nAssigned[nOther] = 0 THEN
        SelectStation := nOther;
    END_IF

E_RoutingMode.Random:
    // simple pseudo-random generator
    nRandom := nRandom * 1103515245 + 12345;
    IF (SHR(nRandom, 16) AND 1) = 1 THEN
        SelectStation := 3;
    ELSE
        SelectStation := 2;
    END_IF

ELSE
    SelectStation := 2;
END_CASE

nAssigned[SelectStation] := nAssigned[SelectStation] + 1;
