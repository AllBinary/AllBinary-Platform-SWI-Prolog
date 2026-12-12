% Generated Code Do Not Modify

jclass('JcMultipassNoCacheWaypoint', 'JcWaypointBase', ['JcBuildingEventListenerInterface'], [f_logUtil = null, f_ownerLayer = null], [], 'org.allbinary.game.layer.waypoint', class).

jmethod('JcMultipassNoCacheWaypoint', s, jclinit, [],
    [nop,
        do(scall('JcWaypointBase', jclinit, []))]).

    
jmethod('JcMultipassNoCacheWaypoint', s, jnew, [l_ownerLayer, l_sound],
    [ret(alloc('JcMultipassNoCacheWaypoint', jinit_JcMultipassNoCacheWaypoint, [l_ownerLayer, l_sound], false))]).

jmethod('JcMultipassNoCacheWaypoint', i, jinit_JcMultipassNoCacheWaypoint, [l_ownerLayer, l_sound],
    [nop,
        do(nv(this, 'JcWaypointBase', jinit_JcWaypointBase, [l_sound])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_ownerLayer), l_ownerLayer)]).

    
jmethod('JcMultipassNoCacheWaypoint', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryGameLayerManager, null), not(inst(l_allBinaryGameLayerManager, 'JcAllBinaryGameLayerManager')))]), [ret(sup(this, 'JcWaypointBase', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager]))], []),
        do(sup(this, 'JcWaypointBase', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager]))]).

    
jmethod('JcMultipassNoCacheWaypoint', i, jm_releaseCachedPaths, [],
    [nop]).

    
jmethod('JcMultipassNoCacheWaypoint', i, jm_getPathFindingInfo, [l_geographicMapCellPosition],
    [nop,
        if(any([and(ne(l_geographicMapCellPosition, null), not(inst(l_geographicMapCellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcWaypointBase', jm_getPathFindingInfo, [l_geographicMapCellPosition]))], []),
        local(l_startGeographicMapCellPosition, l_geographicMapCellPosition),
        local(l_endGeographicMapCellPosition, send(this, jm_getEndGeographicMapCellPosition, [l_startGeographicMapCellPosition])),
        if(eq(l_endGeographicMapCellPosition, null), [
            ret(sf('JcPathFindingInfo', 'NULL_PATH_FINDING_INFO'))], []),
        if(eq(l_startGeographicMapCellPosition, l_endGeographicMapCellPosition), [
            if(send(fld(this, f_ownerLayer), jm_shouldHandleStartSameAsEnd, []), [
                ret(sf('JcPathFindingInfo', 'NULL_PATH_FINDING_INFO'))], [
                throw(new('JcException', [cat(str("Start should not be End: "), str(l_endGeographicMapCellPosition))]))])], []),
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
        ret(l_pathFindingInfo)]).

    
jmethod('JcMultipassNoCacheWaypoint', i, jm_getPathsList, [l_geographicMapCellPosition, l_pathFindingInfo, l_multipassState],
    [nop,
        if(any([and(ne(l_geographicMapCellPosition, null), not(inst(l_geographicMapCellPosition, 'JcGeographicMapCellPosition'))), and(ne(l_pathFindingInfo, null), not(inst(l_pathFindingInfo, 'JcPathFindingInfo'))), and(ne(l_multipassState, null), not(inst(l_multipassState, 'JcMultipassState')))]), [ret(sup(this, 'JcWaypointBase', jm_getPathsList, [l_geographicMapCellPosition, l_pathFindingInfo, l_multipassState]))], []),
        try([
            if(eq(l_pathFindingInfo, null), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("pathFindingInfo: "), str(l_pathFindingInfo)), this, "getPathsList"])),
                ret(send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []))], []),
            local(l_geographicMapCompositeInterface, fld(this, f_allBinaryGameLayerManagerP)),
            local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
            local(l_list, send(scall('JcPathGenerator', jm_getInstance, []), jm_createN, [l_geographicMapInterface, l_pathFindingInfo, 2, l_multipassState])),
            if(and(ne(l_list, null), ne(l_list, send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []))), [
                if(cmp(lt, send(l_list, jm_size, []), 1), [
                    throw(new('JcException', ["Path may have been cleared by clearing caching"]))], []),
                ret(l_list)], []),
            ret(send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "getPathsList", l_e])),
            ret(send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []))])], none)]).

    
jmethod('JcMultipassNoCacheWaypoint', i, jm_getEndGeographicMapCellPosition, [l_startGeographicMapCellPosition],
    [nop,
        local(l_endList, send(fld(this, f_ownerLayer), jm_getEndGeographicMapCellPositionList, [])),
        local(l_endGeographicMapCellPosition, send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getRandom, [l_endList])),
        if(eq(l_startGeographicMapCellPosition, l_endGeographicMapCellPosition), [
            for([local(l_index, bin(i, sub, send(l_endList, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
                set(l_endGeographicMapCellPosition, send(l_endList, jm_get, [l_index])),
                if(ne(l_startGeographicMapCellPosition, l_endGeographicMapCellPosition), [
                    break], [])])], []),
        ret(l_endGeographicMapCellPosition)]).

    
jmethod('JcMultipassNoCacheWaypoint', i, jm_onEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcWaypointBase', jm_onEvent, [l_eventObject]))], []),
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcMultipassNoCacheWaypoint', i, jm_onBuildingEvent, [l_event],
    [nop]).

    
jmethod('JcMultipassNoCacheWaypoint', i, jm_reset, [],
    [nop,
        do(send(send(this, jm_getConnectedWaypointList, []), jm_clear, []))]).

    
jmethod('JcMultipassNoCacheWaypoint', i, jm_visit, [l_unitLayer],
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

