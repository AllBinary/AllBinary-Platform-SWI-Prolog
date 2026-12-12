% Generated Code Do Not Modify

jclass('JcWaypoint', 'JcWaypointBase', ['JcBuildingEventListenerInterface'], [f_logUtil = null, f_basicArrayListUtil = null, f_ownerLayer = null, f_endList = null, f_paths = null], [], 'org.allbinary.game.layer.waypoint', class).

jmethod('JcWaypoint', s, jclinit, [],
    [nop,
        do(scall('JcWaypointBase', jclinit, []))]).

    
jmethod('JcWaypoint', s, jnew, [l_ownerLayer, l_sound],
    [ret(alloc('JcWaypoint', jinit_JcWaypoint, [l_ownerLayer, l_sound], false))]).

jmethod('JcWaypoint', i, jinit_JcWaypoint, [l_ownerLayer, l_sound],
    [nop,
        do(nv(this, 'JcWaypointBase', jinit_JcWaypointBase, [l_sound])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicArrayListUtil), scall('JcBasicArrayListUtil', jm_getInstance, [])),
        set(fld(this, f_endList), send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, [])),
        set(fld(this, f_paths), fld(fld(this, f_basicArrayListUtil), f_NULL_ARRAY_OF_ARRAY)),
        set(fld(this, f_ownerLayer), l_ownerLayer)]).

    
jmethod('JcWaypoint', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryGameLayerManager, null), not(inst(l_allBinaryGameLayerManager, 'JcAllBinaryGameLayerManager')))]), [ret(sup(this, 'JcWaypointBase', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager]))], []),
        do(sup(this, 'JcWaypointBase', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])),
        local(l_geographicMapCompositeInterface, l_allBinaryGameLayerManager),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        local(l_tiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        if(ne(fld(this, f_paths), fld(fld(this, f_basicArrayListUtil), f_NULL_ARRAY_OF_ARRAY)), [
            throw(new('JcRuntimeException', []))], []),
        set(fld(this, f_endList), send(fld(this, f_ownerLayer), jm_getEndGeographicMapCellPositionList, [])),
        set(fld(this, f_paths), newarr([send(l_tiledLayer, jm_getColumns, []), send(l_tiledLayer, jm_getRows, [])], null)),
        do(send(this, jm_clearPaths, []))]).

    
jmethod('JcWaypoint', i, jm_releaseCachedPaths, [],
    [nop,
        for([local(l_columnIndex, alen(fld(this, f_paths)))], cmp(ge, pre(l_columnIndex, i, -1), 0), [], [
            for([local(l_rowIndex, alen(fld(this, f_paths)))], cmp(ge, pre(l_rowIndex, i, -1), 0), [], [
                local(l_pathsList, idx(idx(fld(this, f_paths), l_columnIndex), l_rowIndex)),
                if(ne(l_pathsList, send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, [])), [
                    do(send(scall('JcBasicGeographicMapExtractedPathsCacheFactory', jm_getInstance, []), jm_release, [l_pathsList]))], [])])])]).

    
jmethod('JcWaypoint', i, jm_getPathsListFromCacheOnly, [l_geographicMapCellPosition],
    [nop,
        if(any([and(ne(l_geographicMapCellPosition, null), not(inst(l_geographicMapCellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcWaypointBase', jm_getPathsListFromCacheOnly, [l_geographicMapCellPosition]))], []),
        ret(idx(idx(fld(this, f_paths), send(l_geographicMapCellPosition, jm_getColumn, [])), send(l_geographicMapCellPosition, jm_getRow, [])))]).

    
jmethod('JcWaypoint', i, jm_getPathsListRunnable, [l_geographicMapCellPosition],
    [nop,
        if(any([and(ne(l_geographicMapCellPosition, null), not(inst(l_geographicMapCellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcWaypointBase', jm_getPathsListRunnable, [l_geographicMapCellPosition]))], []),
        local(l_pathsList, idx(idx(fld(this, f_paths), send(l_geographicMapCellPosition, jm_getColumn, [])), send(l_geographicMapCellPosition, jm_getRow, []))),
        if(eq(l_pathsList, send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, [])), [
            set(l_pathsList, send(this, jm_createPaths, [l_geographicMapCellPosition])),
            set(idx(idx(fld(this, f_paths), send(l_geographicMapCellPosition, jm_getColumn, [])), send(l_geographicMapCellPosition, jm_getRow, [])), l_pathsList)], []),
        ret(l_pathsList)]).

    
jmethod('JcWaypoint', i, jm_getEndGeographicMapCellPosition, [l_startGeographicMapCellPosition],
    [nop,
        local(l_endGeographicMapCellPosition, send(fld(this, f_basicArrayListUtil), jm_getRandom, [fld(this, f_endList)])),
        if(eq(l_startGeographicMapCellPosition, l_endGeographicMapCellPosition), [
            for([local(l_index, bin(i, sub, send(fld(this, f_endList), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
                set(l_endGeographicMapCellPosition, send(fld(this, f_endList), jm_get, [l_index])),
                if(ne(l_startGeographicMapCellPosition, l_endGeographicMapCellPosition), [
                    break], [])])], []),
        ret(l_endGeographicMapCellPosition)]).

    
jmethod('JcWaypoint', i, jm_createPaths, [l_startGeographicMapCellPosition],
    [nop,
        if(eq(send(fld(this, f_endList), jm_size, []), 0), [
            ret(send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, []))], []),
        local(l_endGeographicMapCellPosition, send(this, jm_getEndGeographicMapCellPosition, [l_startGeographicMapCellPosition])),
        if(eq(l_endGeographicMapCellPosition, null), [
            ret(send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, []))], []),
        if(eq(l_startGeographicMapCellPosition, l_endGeographicMapCellPosition), [
            if(send(fld(this, f_ownerLayer), jm_shouldHandleStartSameAsEnd, []), [
                ret(send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, []))], [
                throw(new('JcException', [cat(str("Start should not be End: "), str(send(fld(this, f_endList), jm_size, [])))]))])], []),
        local(l_geographicMapCompositeInterface, fld(this, f_allBinaryGameLayerManagerP)),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        local(l_raceTrackGeographicMap, l_geographicMapInterface),
        local(l_raceTrackGeographicMapCellTypeFactory, send(l_raceTrackGeographicMap, jm_getGeographicMapCellTypeFactory, [])),
        local(l_customMapGenerator, send(l_raceTrackGeographicMap, jm_getCustomMapGenerator, [])),
        do(send(l_customMapGenerator, jm_copyMapIntoCustomMap, [])),
        local(l_customMapArray, send(l_customMapGenerator, jm_getCustomMapArray, [])),
        set(idx(idx(l_customMapArray, send(l_startGeographicMapCellPosition, jm_getRow, [])), send(l_startGeographicMapCellPosition, jm_getColumn, [])), send(l_raceTrackGeographicMapCellTypeFactory, jm_getStartType, [])),
        set(idx(idx(l_customMapArray, send(l_endGeographicMapCellPosition, jm_getRow, [])), send(l_endGeographicMapCellPosition, jm_getColumn, [])), send(l_raceTrackGeographicMapCellTypeFactory, jm_getEndType, [])),
        local(l_pathFindingInfo, send(scall('JcPathFindingInfoFactory', jm_getInstance, []), jm_getInstancePathFindingInfo, [l_raceTrackGeographicMap, l_customMapArray])),
        local(l_list, send(scall('JcPathGenerator', jm_getInstance, []), jm_getInstanceNoCache, [l_geographicMapInterface, l_pathFindingInfo, 2])),
        if(cmp(lt, send(l_list, jm_size, []), 1), [
            throw(new('JcException', ["Path may have been cleared by clearing caching"]))], []),
        ret(l_list)]).

    
jmethod('JcWaypoint', i, jm_onEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcWaypointBase', jm_onEvent, [l_eventObject]))], []),
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcWaypoint', i, jm_onBuildingEvent, [l_event],
    [nop,
        do(send(this, jm_clearPaths, []))]).

    
jmethod('JcWaypoint', i, jm_clearPaths, [],
    [nop,
        for([local(l_columnIndex, alen(fld(this, f_paths)))], cmp(ge, pre(l_columnIndex, i, -1), 0), [], [
            for([local(l_rowIndex, alen(fld(this, f_paths)))], cmp(ge, pre(l_rowIndex, i, -1), 0), [], [
                set(idx(idx(fld(this, f_paths), l_columnIndex), l_rowIndex), send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, []))])])]).

    
jmethod('JcWaypoint', i, jm_reset, [],
    [nop,
        do(send(send(this, jm_getConnectedWaypointList, []), jm_clear, [])),
        do(send(this, jm_releaseCachedPaths, []))]).

    
jmethod('JcWaypoint', i, jm_visit, [l_unitLayer],
    [nop,
        if(ne(idx(send(l_unitLayer, jm_getGroupInterface, []), 0), idx(send(fld(this, f_ownerLayer), jm_getGroupInterface, []), 0)), [
            ret], []),
        local(l_size, send(send(this, jm_getConnectedWaypointList, []), jm_size, [])),
        if(cmp(gt, l_size, 0), [
            local(l_unitWaypointBehavior, send(l_unitLayer, jm_getWaypointBehavior, [])),
            while(cmp(gt, send(send(this, jm_getConnectedWaypointList, []), jm_size, []), 0), [
                local(l_rtsLayer, send(send(this, jm_getConnectedWaypointList, []), jm_get, [0])),
                if(send(l_rtsLayer, jm_isDestroyed, []), [
                    do(send(send(this, jm_getConnectedWaypointList, []), jm_remove, [l_rtsLayer]))], [
                    do(send(l_unitLayer, jm_handleCost, [fld(this, f_ownerLayer)])),
                    do(send(l_unitWaypointBehavior, jm_insertWaypoint, [0, l_rtsLayer])),
                    break])])], [])]).

