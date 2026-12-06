METHOD SelectStation : UDINT
VAR_INPUT
    nMoverIndex : UDINT;    // mover that is leaving station 1
    nLastDest   : UDINT;    // station it went to last time (0 = first time)
END_VAR
VAR
    nPreferred  : UDINT;
    nOther      : UDINT;
END_VAR
