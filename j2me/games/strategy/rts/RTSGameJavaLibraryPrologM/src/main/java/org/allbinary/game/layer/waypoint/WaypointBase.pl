% Generated Code Do Not Modify

jclass('JcWaypointBase', 'JObject', ['JcEventListenerInterface'], [f_connectedWaypointList = null, f_sound = null, f_allBinaryGameLayerManagerP = null], ['NULL_WAYPOINT_BASE' = null], 'org.allbinary.game.layer.waypoint', class).

jmethod('JcWaypointBase', s, jclinit, [],
    [nop,
        set(sf('JcWaypointBase', 'NULL_WAYPOINT_BASE'), new('JcWaypointBase', [scall('JcNoSound', jm_getInstance, [])]))]).

    
jmethod('JcWaypointBase', s, jnew, [l_sound],
    [ret(alloc('JcWaypointBase', jinit_JcWaypointBase, [l_sound], false))]).

jmethod('JcWaypointBase', i, jinit_JcWaypointBase, [l_sound],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_connectedWaypointList), new('JcBasicArrayListD', [])),
        set(fld(this, f_allBinaryGameLayerManagerP), scall('JcAllBinaryGameLayerManager', jm_getNullInstance, [])),
        set(fld(this, f_sound), l_sound)]).

    
jmethod('JcWaypointBase', i, jm_getSound, [],
    [nop,
        ret(fld(this, f_sound))]).

    
jmethod('JcWaypointBase', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        set(fld(this, f_allBinaryGameLayerManagerP), l_allBinaryGameLayerManager)]).

    
jmethod('JcWaypointBase', i, jm_getConnectedWaypointList, [],
    [nop,
        ret(fld(this, f_connectedWaypointList))]).

    
jmethod('JcWaypointBase', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcWaypointBase', i, jm_getPathFindingInfo, [l_geographicMapCellPosition],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBase', i, jm_getPathsList, [l_geographicMapCellPosition, l_pathFindingInfo, l_multipassState],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBase', i, jm_getPathsListRunnable, [l_geographicMapCellPosition],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBase', i, jm_getPathsListFromCacheOnly, [l_geographicMapCellPosition],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWaypointBase', i, jm_visit, [l_unitLayer],
    [nop]).

    
jmethod('JcWaypointBase', i, jm_reset, [],
    [nop]).

    
jmethod('JcWaypointBase', i, jm_getType, [],
    [nop,
        ret(0)]).

