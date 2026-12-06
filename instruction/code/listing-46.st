FUNCTION_BLOCK FB_Routing
VAR
    // routing mode, can be changed online
    eMode           : E_RoutingMode := E_RoutingMode.Alternate;
    // movers assigned to process stations 2 and 3
    // (driving there, queuing or being processed)
    nAssigned       : ARRAY[2..3] OF DINT;
    nMergeHolder    : UDINT;    // mover that may enter the merge point (station 5) now
    nRandom         : UDINT := 12345;
    // priority per mover; > 0 means it prefers station 2
    aPriority       : ARRAY[1..4] OF UINT := [1, 0, 1, 0];
END_VAR
