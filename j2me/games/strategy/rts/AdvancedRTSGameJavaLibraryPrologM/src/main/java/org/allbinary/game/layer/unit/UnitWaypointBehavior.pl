% Generated Code Do Not Modify

jclass('JcUnitWaypointBehavior', 'JcWaypointBehaviorBase', ['JcWaypointEventListenerInterface'], [f_commonSeps = null, f_unitWaypointStrings = null, f_longWeaponRange = 0, f_sensorAction = null, f_completeTimeDelayHelper = null, f_currentGeographicMapCellHistoryP = null, f_lastPathGeographicMapCellPosition = null, f_currentPathGeographicMapCellPosition = null, f_FAKE_WAYPOINT_LAYER = null, f_targetList = null, f_possibleTargetList = null, f_associatedAdvancedRTSGameLayer = null, f_moving = false, f_movingFromStopped = false, f_waypointPathsListP = null, f_currentTargetDistance = 0, f_currentTargetLayerInterfaceP = null, f_trackingWaypoint = false, f_repeatedToLong = null], [], 'org.allbinary.game.layer.unit', class).

jmethod('JcUnitWaypointBehavior', s, jclinit, [],
    [nop,
        do(scall('JcWaypointBehaviorBase', jclinit, []))]).

    
jmethod('JcUnitWaypointBehavior', s, jnew, [l_associatedAdvancedRTSGameLayer, l_fakeWaypoint],
    [ret(alloc('JcUnitWaypointBehavior', jinit_JcUnitWaypointBehavior, [l_associatedAdvancedRTSGameLayer, l_fakeWaypoint], false))]).

jmethod('JcUnitWaypointBehavior', i, jinit_JcUnitWaypointBehavior, [l_associatedAdvancedRTSGameLayer, l_fakeWaypoint],
    [nop,
        do(nv(this, 'JcWaypointBehaviorBase', jinit_JcWaypointBehaviorBase, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_unitWaypointStrings), scall('JcUnitWaypointStrings', jm_getInstance, [])),
        set(fld(this, f_longWeaponRange), 0),
        set(fld(this, f_sensorAction), fld(scall('JcSensorActionFactory', jm_getInstance, []), f_ATTACK)),
        set(fld(this, f_lastPathGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        set(fld(this, f_currentPathGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        set(fld(this, f_moving), false),
        set(fld(this, f_movingFromStopped), false),
        set(fld(this, f_waypointPathsListP), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])),
        set(fld(this, f_currentTargetDistance), sf('JcInteger', 'MAX_VALUE')),
        set(fld(this, f_currentTargetLayerInterfaceP), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])),
        set(fld(this, f_repeatedToLong), new('JcTimeDelayHelper', [22000])),
        set(fld(this, f_associatedAdvancedRTSGameLayer), l_associatedAdvancedRTSGameLayer),
        set(fld(this, f_completeTimeDelayHelper), new('JcTimeDelayHelper', [30000])),
        set(fld(this, f_targetList), new('JcBasicArrayListD', [])),
        set(fld(this, f_possibleTargetList), new('JcBasicArrayListD', [])),
        do(send(this, jm_setWaypointPathsList, [send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])])),
        set(fld(this, f_currentGeographicMapCellHistoryP), new('JcGeographicMapCellHistory', [])),
        set(fld(this, f_FAKE_WAYPOINT_LAYER), l_fakeWaypoint)]).

    
jmethod('JcUnitWaypointBehavior', i, jm_initRange, [l_weaponRange],
    [nop,
        set(fld(this, f_longWeaponRange), bin(i, div, l_weaponRange, 2))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_onWaypointEvent, [l_event],
    [nop,
        local(l_advancedRTSGameLayer, send(l_event, jm_getRtsLayer, [])),
        do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypointLogHelperP), jm_onWaypointEvent, [fld(this, f_associatedAdvancedRTSGameLayer), l_advancedRTSGameLayer])),
        if(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_isSelected, []), [
            do(send(this, jm_addWaypointFromUser, [l_advancedRTSGameLayer]))], [
            if(send(l_advancedRTSGameLayer, jm_shouldAddWaypointFromBuilding, []), [
            do(send(this, jm_addWaypointFromBuilding, [l_advancedRTSGameLayer]))], [])])]).

    
jmethod('JcUnitWaypointBehavior', i, jm_addWaypointFromUser, [l_advancedRTSGameLayer],
    [nop]).

    
jmethod('JcUnitWaypointBehavior', i, jm_addWaypointFromBuilding, [l_advancedRTSGameLayer],
    [nop,
        if(or(eq(l_advancedRTSGameLayer, send(scall('JcPrimaryWaypointHelper', jm_getInstance, []), jm_getWaypointLayer, [])), eq(send(l_advancedRTSGameLayer, jm_getParentLayer, []), send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getParentLayer, []))), [
            if(not(send(fld(this, f_targetList), jm_contains, [l_advancedRTSGameLayer])), [
                do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypointLogHelperP), jm_addWaypointFromBuilding, [fld(this, f_associatedAdvancedRTSGameLayer), l_advancedRTSGameLayer])),
                if(send(l_advancedRTSGameLayer, jm_isDestroyed, []), [
                    throw(new('JcException', [cat(str("Trying to add a dead: "), str(l_advancedRTSGameLayer))]))], []),
                do(send(fld(this, f_targetList), jm_add, [l_advancedRTSGameLayer])),
                do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypointLogHelperP), jm_addWaypointFromBuildingList, [fld(this, f_associatedAdvancedRTSGameLayer), l_advancedRTSGameLayer, fld(this, f_targetList)]))], [])], [])]).

    
jmethod('JcUnitWaypointBehavior', i, jm_isWaypointListEmptyOrOnlyTargets, [],
    [nop,
        ret(false)]).

    
jmethod('JcUnitWaypointBehavior', i, jm_insertWaypoint, [l_index, l_rtsLayer],
    [nop,
        if(send(this, jm_canInsertWaypoint, [l_index, l_rtsLayer]), [
            do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypointLogHelperP), jm_insertWaypoint, [fld(this, f_associatedAdvancedRTSGameLayer), l_index, l_rtsLayer, send(this, jm_getName, [])])),
            if(send(l_rtsLayer, jm_isDestroyed, []), [
                throw(new('JcException', [cat(str("Trying to add a dead: "), str(l_rtsLayer))]))], []),
            do(send(fld(this, f_targetList), jm_addAt, [l_index, l_rtsLayer])),
            do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypointLogHelperP), jm_insertWaypointList, [fld(this, f_associatedAdvancedRTSGameLayer), l_index, l_rtsLayer, send(this, jm_getName, []), fld(this, f_targetList)])),
            ret(true)], []),
        ret(false)]).

    
jmethod('JcUnitWaypointBehavior', i, jm_move, [],
    [nop,
        if(send(this, jm_isMoving, []), [
            do(send(this, jm_setMovingFromStopped, [false]))], [
            do(send(this, jm_setMovingFromStopped, [true]))]),
        do(send(this, jm_setMoving, [false]))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_setRandomGeographicMapCellHistory, [l_pathsList],
    [nop,
        local(l_size, send(l_pathsList, jm_size, [])),
        do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypointLogHelperP), jm_setRandomGeographicMapCellHistoryList, [fld(this, f_associatedAdvancedRTSGameLayer), l_pathsList])),
        if(cmp(gt, l_size, 0), [
            local(l_geographicMapCellPositionBasicArrayList, send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getRandom, [l_pathsList])),
            do(send(this, jm_setGeographicMapCellHistoryPath, [l_geographicMapCellPositionBasicArrayList]))], [])]).

    
jmethod('JcUnitWaypointBehavior', i, jm_setGeographicMapCellHistoryPath, [l_geographicMapCellPositionBasicArrayList],
    [nop,
        set(fld(this, f_lastPathGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        if(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_showMoreCaptionStates), [
            do(send(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getCaptionAnimationHelper, []), jm_update, [fld(fld(this, f_unitWaypointStrings), f_PATHING), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_GREEN)]))], []),
        do(send(fld(this, f_currentGeographicMapCellHistoryP), jm_init, [])),
        do(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_init, [fld(this, f_currentGeographicMapCellHistoryP), l_geographicMapCellPositionBasicArrayList])),
        do(send(this, jm_setTrackingWaypoint, [true])),
        do(send(send(this, jm_getCompleteTimeDelayHelper, []), jm_setStartTimeTNT, []))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_canInsertWaypoint, [l_index, l_rtsLayer],
    [nop,
        if(cmp(gt, send(fld(this, f_targetList), jm_size, []), 4), [], [
            if(send(fld(this, f_targetList), jm_contains, [l_rtsLayer]), [], [
            ret(true)])]),
        ret(false)]).

    
jmethod('JcUnitWaypointBehavior', i, jm_addBuildingChase, [l_allbinaryLayer, l_cellPosition],
    [nop]).

    
jmethod('JcUnitWaypointBehavior', i, jm_moveAwayFromBuilding, [l_buildingLayer],
    [nop,
        local(l_geographicMapCellPosition, send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getCurrentGeographicMapCellPosition, [])),
        local(l_list, send(fld(l_buildingLayer, f_geographicMapCellPositionAreaBase), jm_getOccupyingGeographicMapCellPositionList, [])),
        if(send(l_list, jm_contains, [l_geographicMapCellPosition]), [
            if(send(this, jm_insertWaypoint, [0, fld(this, f_FAKE_WAYPOINT_LAYER)]), [
                do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypointLogHelperP), jm_moveAwayFromBuilding, [fld(this, f_associatedAdvancedRTSGameLayer)])),
                do(send(this, jm_setCurrentTargetLayerInterface, [fld(this, f_FAKE_WAYPOINT_LAYER)])),
                local(l_pathsList, send(l_buildingLayer, jm_getMoveOutOfBuildAreaPath, [l_geographicMapCellPosition])),
                do(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_setClosestGeographicMapCellHistory, [l_pathsList]))], [])], [])]).

    
jmethod('JcUnitWaypointBehavior', i, jm_needToMove, [],
    [nop,
        do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypointLogHelperP), jm_needToMove, [fld(this, f_associatedAdvancedRTSGameLayer), this])),
        if(or(or(send(this, jm_isTrackingWaypoint, []), eq(fld(this, f_sensorAction), fld(scall('JcSensorActionFactory', jm_getInstance, []), f_EVADE))), and(ne(fld(this, f_currentTargetLayerInterfaceP), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), cmp(ge, send(this, jm_getCurrentTargetDistance, []), bin(i, add, fld(this, f_longWeaponRange), send(fld(this, f_currentTargetLayerInterfaceP), jm_getHalfHeight, []))))), [
            do(send(fld(this, f_repeatedToLong), jm_setStartTimeTNT, [])),
            ret(true)], []),
        if(send(fld(this, f_repeatedToLong), jm_isTimeTNT, []), [
            local(l_message, cat(str("Repeating too long: "), str(send(this, jm_getMovementLogicAsString, [])))),
            do(scall('JcForcedLogUtil', jm_log, [l_message, fld(this, f_associatedAdvancedRTSGameLayer)]))], []),
        ret(false)]).

    
jmethod('JcUnitWaypointBehavior', i, jm_getMovementLogicAsString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["isTrackingWaypoint: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isTrackingWaypoint, [])])),
        do(send(l_stringBuffer, jm_append, [" sensorAction: "])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sensorAction), f_name)])),
        do(send(l_stringBuffer, jm_append, [" getCurrentTargetLayerInterface: "])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [fld(this, f_currentTargetLayerInterfaceP)])])),
        if(ne(fld(this, f_currentTargetLayerInterfaceP), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), [
            do(send(l_stringBuffer, jm_append, [" Target Range: "])),
            do(send(l_stringBuffer, jm_appendint, [send(this, jm_getCurrentTargetDistance, [])])),
            do(send(l_stringBuffer, jm_append, [" >= "])),
            do(send(l_stringBuffer, jm_appendint, [bin(i, add, fld(this, f_longWeaponRange), send(fld(this, f_currentTargetLayerInterfaceP), jm_getHalfHeight, []))]))], []),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_isMovingFromStopped, [],
    [nop,
        ret(fld(this, f_movingFromStopped))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_setMovingFromStopped, [l_movingFromStopped],
    [nop,
        set(fld(this, f_movingFromStopped), l_movingFromStopped)]).

    
jmethod('JcUnitWaypointBehavior', i, jm_setWaypointPathsList, [l_waypointPathsList],
    [nop,
        if(any([and(ne(l_waypointPathsList, null), not(inst(l_waypointPathsList, 'JcBasicArrayList')))]), [ret(sup(this, 'JcWaypointBehaviorBase', jm_setWaypointPathsList, [l_waypointPathsList]))], []),
        set(fld(this, f_waypointPathsListP), l_waypointPathsList)]).

    
jmethod('JcUnitWaypointBehavior', i, jm_getWaypointPathsList, [],
    [nop,
        ret(fld(this, f_waypointPathsListP))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_isMoving, [],
    [nop,
        ret(fld(this, f_moving))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_setMoving, [l_moving],
    [nop,
        set(fld(this, f_moving), l_moving)]).

    
jmethod('JcUnitWaypointBehavior', i, jm_isTrackingWaypoint, [],
    [nop,
        ret(fld(this, f_trackingWaypoint))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_getPossibleTargetList, [],
    [nop,
        ret(fld(this, f_possibleTargetList))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_setLastPathGeographicMapCellPosition, [l_lastPathGeographicMapCellPosition],
    [nop,
        set(fld(this, f_lastPathGeographicMapCellPosition), l_lastPathGeographicMapCellPosition)]).

    
jmethod('JcUnitWaypointBehavior', i, jm_getLastPathGeographicMapCellPosition, [],
    [nop,
        ret(fld(this, f_lastPathGeographicMapCellPosition))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_setCurrentPathGeographicMapCellPosition, [l_currentPathGeographicMapCellPosition],
    [nop,
        set(fld(this, f_currentPathGeographicMapCellPosition), l_currentPathGeographicMapCellPosition)]).

    
jmethod('JcUnitWaypointBehavior', i, jm_getCurrentPathGeographicMapCellPosition, [],
    [nop,
        ret(fld(this, f_currentPathGeographicMapCellPosition))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_setSensorAction, [l_sensorAction],
    [nop,
        set(fld(this, f_sensorAction), l_sensorAction)]).

    
jmethod('JcUnitWaypointBehavior', i, jm_getSensorAction, [],
    [nop,
        ret(fld(this, f_sensorAction))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_setCurrentTargetLayerInterface, [l_currentTargetLayerInterface],
    [nop,
        set(fld(this, f_currentTargetLayerInterfaceP), l_currentTargetLayerInterface)]).

    
jmethod('JcUnitWaypointBehavior', i, jm_getCurrentTargetLayerInterface, [],
    [nop,
        ret(fld(this, f_currentTargetLayerInterfaceP))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_setCurrentTargetDistance, [l_currentTargetDistance],
    [nop,
        set(fld(this, f_currentTargetDistance), l_currentTargetDistance)]).

    
jmethod('JcUnitWaypointBehavior', i, jm_getCurrentTargetDistance, [],
    [nop,
        ret(fld(this, f_currentTargetDistance))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_getCompleteTimeDelayHelper, [],
    [nop,
        ret(fld(this, f_completeTimeDelayHelper))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_getCurrentGeographicMapCellHistory, [],
    [nop,
        ret(fld(this, f_currentGeographicMapCellHistoryP))]).

    
jmethod('JcUnitWaypointBehavior', i, jm_setTrackingWaypoint, [l_trackingWaypoint],
    [nop,
        set(fld(this, f_trackingWaypoint), l_trackingWaypoint)]).

