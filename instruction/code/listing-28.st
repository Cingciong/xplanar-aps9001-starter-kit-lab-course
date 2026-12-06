TYPE ST_Station :
STRUCT
    nTrack          : UDINT;    // track the station is on
    fX              : LREAL;    // station position [mm]
    fY              : LREAL;
    // target after processing: distance past the station [mm]
    fSendAwayDist   : LREAL;
    fPosOnTrack     : LREAL;    // station position along the track [mm]
    fSendAway       : LREAL;    // target after processing, along the track [mm]
END_STRUCT
END_TYPE
