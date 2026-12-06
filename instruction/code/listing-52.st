// TRUE if this mover may enter the merge point now.
// station 5 (merge): only one mover at a time
IF nMergeHolder = 0 OR nMergeHolder = nMover THEN
    nMergeHolder := nMover;
    RequestMerge := TRUE;
END_IF
