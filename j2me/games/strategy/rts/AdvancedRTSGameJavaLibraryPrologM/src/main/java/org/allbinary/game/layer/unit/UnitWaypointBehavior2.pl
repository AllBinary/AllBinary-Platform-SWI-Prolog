% Generated Code Do Not Modify

jclass('JcUnitWaypointBehavior2', 'JcUnitWaypointBehavior', [], [f_logUtil = null, f_unitWaypointStrings_UnitWaypointBehavior2 = null, f_basicColorFactory = null, f_layerDistanceUtil = null, f_pathFindingThreadPool = null, f_progressTimeDelayHelper = null, f_wanderPathsList = null, f_waypointPathRunnable = null, f_sensorRange = 0, f_closeRange = 0, f_nextUnvisitedPathGeographicMapCellPosition = null, f_afterNextUnvisitedPathGeographicMapCellPosition = null, f_waitingOnTargetPath = false, f_waitingOnWaypointPath = false, f_targetWithoutCachedPathLayerInterface = null, f_buildingSteeringVisitor = null], ['runningWaypointPathList' = null, 'TARGET_DISTANCE' = null, 'TARGET_LAYER' = null], 'org.allbinary.game.layer.unit', class).

jclass('JcUnitWaypointBehavior2_BuildingSteeringVisitor', 'JcSteeringVisitor', [], [f_positionList = null], [], 'org.allbinary.game.layer.unit', class).

jmethod('JcUnitWaypointBehavior2_BuildingSteeringVisitor', s, jclinit, [],
    [nop,
        do(scall('JcSteeringVisitor', jclinit, []))]).

jmethod('JcUnitWaypointBehavior2_BuildingSteeringVisitor', s, jnew, [],
    [ret(alloc('JcUnitWaypointBehavior2_BuildingSteeringVisitor', jinit_JcUnitWaypointBehavior2_BuildingSteeringVisitor, [], true))]).

jmethod('JcUnitWaypointBehavior2_BuildingSteeringVisitor', i, jinit_JcUnitWaypointBehavior2_BuildingSteeringVisitor, [],
    [do(nv(this, 'JcSteeringVisitor', jinit_JcSteeringVisitor, [])),
        set(fld(this, f_positionList), new('JcBasicArrayListD', []))]).

        
jmethod('JcUnitWaypointBehavior2_BuildingSteeringVisitor', i, jm_visit, [l_anyType],
    [nop,
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            try([
                if(cmp(gt, send(send(this, jm_getList, []), jm_size, []), 0), [
                    local(l_allbinaryLayer, send(send(this, jm_getList, []), jm_get, [0])),
                    local(l_cellPosition, send(send(this, jm_getPositionList, []), jm_get, [0])),
                    local(l_clear, send(enc('JcUnitWaypointBehavior2'), jm_buildingChase, [l_allbinaryLayer, l_cellPosition])),
                    if(l_clear, [
                        do(send(send(this, jm_getList, []), jm_clear, [])),
                        do(send(fld(this, f_positionList), jm_clear, [])),
                        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))], []),
                    ret(fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE))], []),
                ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))], [c(['JcException'], l_e, [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "visit", l_e])),
                ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))])], none)]).

        
jmethod('JcUnitWaypointBehavior2_BuildingSteeringVisitor', i, jm_getPositionList, [],
    [nop,
            ret(fld(this, f_positionList))]).

jmethod('JcUnitWaypointBehavior2', s, jclinit, [],
    [nop,
        do(scall('JcUnitWaypointBehavior', jclinit, [])),
        set(sf('JcUnitWaypointBehavior2', 'runningWaypointPathList'), new('JcBasicArrayListD', [])),
        set(sf('JcUnitWaypointBehavior2', 'TARGET_DISTANCE'), "Target Distance"),
        set(sf('JcUnitWaypointBehavior2', 'TARGET_LAYER'), "Target Layer")]).

    
jmethod('JcUnitWaypointBehavior2', s, jnew, [l_ownerAdvancedRTSGameLayer, l_fakeWaypoint],
    [ret(alloc('JcUnitWaypointBehavior2', jinit_JcUnitWaypointBehavior2, [l_ownerAdvancedRTSGameLayer, l_fakeWaypoint], false))]).

jmethod('JcUnitWaypointBehavior2', i, jinit_JcUnitWaypointBehavior2, [l_ownerAdvancedRTSGameLayer, l_fakeWaypoint],
    [nop,
        do(nv(this, 'JcUnitWaypointBehavior', jinit_JcUnitWaypointBehavior, [l_ownerAdvancedRTSGameLayer, l_fakeWaypoint])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_unitWaypointStrings_UnitWaypointBehavior2), scall('JcUnitWaypointStrings', jm_getInstance, [])),
        set(fld(this, f_basicColorFactory), scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_layerDistanceUtil), scall('JcLayerDistanceUtil', jm_getInstance, [])),
        set(fld(this, f_pathFindingThreadPool), scall('JcPathFindingThreadPool', jm_getInstance, [])),
        set(fld(this, f_sensorRange), 0),
        set(fld(this, f_closeRange), 0),
        set(fld(this, f_nextUnvisitedPathGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        set(fld(this, f_afterNextUnvisitedPathGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        set(fld(this, f_targetWithoutCachedPathLayerInterface), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])),
        set(fld(this, f_buildingSteeringVisitor), newouter(this, 'JcUnitWaypointBehavior2_BuildingSteeringVisitor', [])),
        set(fld(this, f_progressTimeDelayHelper), new('JcTimeDelayHelper', [5000])),
        set(fld(this, f_wanderPathsList), new('JcBasicArrayListD', [])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        set(fld(this, f_waypointPathRunnable), cond(scall('JcJ2MEUtil', jm_isHTML, []), new('JcMultipassWaypointPathRunnable', []), new('JcWaypointPathRunnable', [])))]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_initRange, [l_weaponRange],
    [nop,
        do(sup(this, 'JcUnitWaypointBehavior', jm_initRange, [l_weaponRange])),
        set(fld(this, f_closeRange), l_weaponRange),
        set(fld(this, f_sensorRange), bin(i, mul, l_weaponRange, 4)),
        do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_initRange, [fld(this, f_associatedAdvancedRTSGameLayer), fld(this, f_closeRange), fld(this, f_sensorRange)]))]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_getNextUnvisitedPathGeographicMapCellPosition, [],
    [nop,
        ret(fld(this, f_nextUnvisitedPathGeographicMapCellPosition))]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_isRunning, [],
    [nop,
        if(send(fld(this, f_waypointPathRunnable), jm_isRunning, []), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_processTick, [l_allBinaryLayerManager],
    [nop,
        if(send(fld(this, f_waypointPathRunnable), jm_isRunning, []), [
            if(ne(fld(this, f_waypointPathsListP), sf('JcUnitWaypointBehavior2', 'runningWaypointPathList')), [
                do(send(fld(this, f_waypointPathRunnable), jm_setRunning, [false])),
                if(fld(this, f_waitingOnTargetPath), [
                    do(send(this, jm_setTargetPath, []))], [
                    if(fld(this, f_waitingOnWaypointPath), [
                    do(send(this, jm_setWaypointPath, [send(fld(this, f_waypointPathRunnable), jm_getTargetLayer, [])]))], [
                    throw(new('JcException', ["Should not happen"]))])])], [
                ret])], []),
        do(send(this, jm_processTargetList, [])),
        if(not(send(fld(this, f_waypointPathRunnable), jm_isRunning, [])), [
            do(send(this, jm_processWaypoint, []))], [
            ret]),
        if(not(send(fld(this, f_waypointPathRunnable), jm_isRunning, [])), [
            do(send(this, jm_processTargeting, []))], [
            ret]),
        if(not(send(fld(this, f_waypointPathRunnable), jm_isRunning, [])), [
            do(send(this, jm_teleportIfNoProgress, []))], [
            ret])]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_onEnemyMovement, [l_layerInterface],
    [nop,
        local(l_anotherTargetDistance, send(fld(this, f_layerDistanceUtil), jm_getDistance, [fld(this, f_associatedAdvancedRTSGameLayer), l_layerInterface])),
        if(eq(l_layerInterface, fld(this, f_currentTargetLayerInterfaceP)), [
            do(send(this, jm_setCurrentTargetDistance, [l_anotherTargetDistance]))], [
            do(send(this, jm_processPossibleTarget, [l_layerInterface, l_anotherTargetDistance]))])]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_processPossibleTarget, [l_layerInterface, l_anotherTargetDistance],
    [nop,
        local(l_isShorterThanCurrentTargetDistance, cmp(gt, send(this, jm_getCurrentTargetDistance, []), l_anotherTargetDistance)),
        local(l_isCurrentTargetDestroyed, and(ne(fld(this, f_currentTargetLayerInterfaceP), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), send(fld(this, f_currentTargetLayerInterfaceP), jm_isDestroyed, []))),
        do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_processPossibleTarget, [fld(this, f_associatedAdvancedRTSGameLayer), this, l_layerInterface, l_anotherTargetDistance, l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed])),
        if(and(and(send(this, jm_isWaypointListEmptyOrOnlyTargets, []), send(this, jm_isInSensorRange, [l_layerInterface, l_anotherTargetDistance])), or(l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed)), [
            do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_processSetTarget, [fld(this, f_associatedAdvancedRTSGameLayer), this, l_layerInterface, l_anotherTargetDistance])),
            do(send(this, jm_setTarget, [l_layerInterface, l_anotherTargetDistance]))], [
            if(and(send(this, jm_isCloseRange, [l_layerInterface, l_anotherTargetDistance]), or(l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed)), [
            do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_processPossibleTargetCloser, [fld(this, f_associatedAdvancedRTSGameLayer), this, l_layerInterface, l_anotherTargetDistance])),
            do(send(this, jm_setTarget, [l_layerInterface, l_anotherTargetDistance]))], [])])]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_teleportIfNoProgress, [],
    [nop,
        if(or(send(this, jm_isTrackingWaypoint, []), send(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getParentLayer, []), jm_isDestroyed, [])), [
            if(and(send(fld(this, f_progressTimeDelayHelper), jm_isTimeTNT, []), ne(fld(this, f_nextUnvisitedPathGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))), [
                do(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_teleportTo, [fld(this, f_nextUnvisitedPathGeographicMapCellPosition)]))], []),
            if(send(send(this, jm_getCompleteTimeDelayHelper, []), jm_isTimeTNT, []), [
                local(l_geographicMapCellPosition, send(send(fld(this, f_currentGeographicMapCellHistoryP), jm_getTracked, []), jm_get, [bin(i, sub, send(fld(this, f_currentGeographicMapCellHistoryP), jm_getSize, []), 1)])),
                do(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_teleportTo, [l_geographicMapCellPosition]))], [])], [])]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_setTarget, [l_layerInterface, l_anotherTargetDistance],
    [nop,
        do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_setTarget, [fld(this, f_associatedAdvancedRTSGameLayer), this, l_layerInterface, l_anotherTargetDistance])),
        do(send(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getCaptionAnimationHelper, []), jm_update, [fld(fld(this, f_unitWaypointStrings_UnitWaypointBehavior2), f_TARGET), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_GREEN)])),
        do(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_setLoad, [0])),
        do(send(this, jm_setCurrentTargetDistance, [l_anotherTargetDistance])),
        do(send(this, jm_setCurrentTargetLayerInterface, [l_layerInterface])),
        do(send(this, jm_setTrackingWaypoint, [false])),
        do(send(fld(this, f_targetList), jm_clear, [])),
        if(and(not(send(this, jm_isCloseRange, [l_layerInterface, l_anotherTargetDistance])), send(this, jm_canInsertWaypoint, [0, fld(this, f_currentTargetLayerInterfaceP)])), [
            local(l_geographicMapCellPosition, send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getCurrentGeographicMapCellPosition, [])),
            local(l_pathFindingLayerInterface, fld(this, f_currentTargetLayerInterfaceP)),
            local(l_waypoint, send(send(l_pathFindingLayerInterface, jm_getWaypointBehavior, []), jm_getWaypoint, [])),
            local(l_list, send(l_waypoint, jm_getPathsListFromCacheOnly, [l_geographicMapCellPosition])),
            do(send(this, jm_setWaypointPathsList, [l_list])),
            if(eq(fld(this, f_waypointPathsListP), null), [
                set(fld(this, f_targetWithoutCachedPathLayerInterface), fld(this, f_currentTargetLayerInterfaceP))], [
                if(ne(send(fld(this, f_waypointPathsListP), jm_size, []), 0), [
                do(send(this, jm_setTargetPath, []))], [])])], [])]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_setTargetPath, [],
    [nop,
        if(ne(fld(this, f_currentTargetLayerInterfaceP), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), [
            if(send(fld(this, f_currentTargetLayerInterfaceP), jm_isDestroyed, []), [
                do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_setTargetPath, [fld(this, f_associatedAdvancedRTSGameLayer)])),
                do(send(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getCaptionAnimationHelper, []), jm_update, [fld(fld(this, f_unitWaypointStrings_UnitWaypointBehavior2), f_KILL), fld(fld(this, f_basicColorFactory), f_ORANGE)])),
                do(send(this, jm_clearTarget, [])),
                ret], []),
            if(eq(fld(this, f_currentTargetLayerInterfaceP), send(fld(this, f_waypointPathRunnable), jm_getTargetLayer, [])), [
                do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_setTargetPathIgnoreNewPath, [fld(this, f_associatedAdvancedRTSGameLayer), this])),
                do(send(this, jm_insertWaypoint, [0, fld(this, f_currentTargetLayerInterfaceP)])),
                do(send(this, jm_setRandomGeographicMapCellHistory, [fld(this, f_waypointPathsListP)]))], [])], [])]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_setGeographicMapCellHistoryPath, [l_geographicMapCellPositionBasicArrayList],
    [nop,
        if(any([and(ne(l_geographicMapCellPositionBasicArrayList, null), not(inst(l_geographicMapCellPositionBasicArrayList, 'JcBasicArrayList')))]), [ret(sup(this, 'JcUnitWaypointBehavior', jm_setGeographicMapCellHistoryPath, [l_geographicMapCellPositionBasicArrayList]))], []),
        do(send(this, jm_setCurrentPathGeographicMapCellPosition, [sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')])),
        set(fld(this, f_nextUnvisitedPathGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        do(sup(this, 'JcUnitWaypointBehavior', jm_setGeographicMapCellHistoryPath, [l_geographicMapCellPositionBasicArrayList]))]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_processWaypoint, [],
    [nop,
        local(l_size, send(fld(this, f_targetList), jm_size, [])),
        if(cmp(gt, l_size, 0), [
            local(l_targetLayer, send(fld(this, f_targetList), jm_get, [0])),
            do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_processWaypoint, [fld(this, f_associatedAdvancedRTSGameLayer), this, l_targetLayer, l_size])),
            if(send(l_targetLayer, jm_isDestroyed, []), [
                do(send(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getCaptionAnimationHelper, []), jm_update, [fld(fld(this, f_unitWaypointStrings_UnitWaypointBehavior2), f_WAYPOINT_DESTROYED_SHORT), fld(fld(this, f_basicColorFactory), f_YELLOW)])),
                do(send(this, jm_removeWaypoint, [l_targetLayer, fld(fld(this, f_unitWaypointStrings_UnitWaypointBehavior2), f_WAYPOINT_DESTROYED)]))], [
                local(l_geographicMapCellPosition, send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getCurrentGeographicMapCellPosition, [])),
                if(send(this, jm_isTrackingWaypoint, []), [
                    do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_processWaypointTracked, [fld(this, f_associatedAdvancedRTSGameLayer), this])),
                    if(send(this, jm_visitIfAtMidPoint, [l_geographicMapCellPosition]), [
                        do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_processWaypointTrackedVisit, [fld(this, f_associatedAdvancedRTSGameLayer), l_geographicMapCellPosition]))], []),
                    if(and(send(fld(this, f_currentGeographicMapCellHistoryP), jm_isAllVisited2, []), ne(fld(this, f_currentTargetLayerInterfaceP), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, []))), [
                        local(l_oldWaypointLayer, fld(this, f_currentTargetLayerInterfaceP)),
                        do(send(send(send(l_oldWaypointLayer, jm_getWaypointBehavior, []), jm_getWaypoint, []), jm_visit, [fld(this, f_associatedAdvancedRTSGameLayer)])),
                        do(send(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getCaptionAnimationHelper, []), jm_update, [fld(fld(this, f_unitWaypointStrings_UnitWaypointBehavior2), f_ALL_VISITED_SHORT), fld(fld(this, f_basicColorFactory), f_GREEN)])),
                        do(send(this, jm_removeWaypoint, [fld(this, f_currentTargetLayerInterfaceP), fld(fld(this, f_unitWaypointStrings_UnitWaypointBehavior2), f_ALL_VISITED)]))], [])], [
                    if(or(eq(fld(this, f_currentTargetLayerInterfaceP), null), fld(this, f_waypointOverridesAttacking)), [
                    local(l_list, send(send(send(l_targetLayer, jm_getWaypointBehavior, []), jm_getWaypoint, []), jm_getPathsListFromCacheOnly, [l_geographicMapCellPosition])),
                    do(send(this, jm_setWaypointPathsList, [l_list])),
                    if(eq(fld(this, f_waypointPathsListP), null), [
                        set(fld(this, f_waitingOnWaypointPath), true),
                        do(send(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getCaptionAnimationHelper, []), jm_update, [fld(fld(this, f_unitWaypointStrings_UnitWaypointBehavior2), f_THINKING), fld(fld(this, f_basicColorFactory), f_GREEN)])),
                        do(send(this, jm_runWaypointPathTask, [l_targetLayer])),
                        ret], []),
                    do(send(this, jm_setWaypointPath, [l_targetLayer]))], [])])])], [])]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_wander, [],
    [nop,
        if(send(fld(this, f_currentGeographicMapCellHistoryP), jm_isAllVisited2, []), [
            do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_wander, [fld(this, f_associatedAdvancedRTSGameLayer)])),
            do(send(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getCaptionAnimationHelper, []), jm_update, [fld(fld(this, f_unitWaypointStrings_UnitWaypointBehavior2), f_WANDERING), fld(fld(this, f_basicColorFactory), f_RED)])),
            do(send(fld(this, f_wanderPathsList), jm_clear, [])),
            do(send(fld(this, f_wanderPathsList), jm_add, [send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getSurroundingGeographicMapCellPositionList, [])])),
            do(send(this, jm_setRandomGeographicMapCellHistory, [fld(this, f_wanderPathsList)]))], []),
        do(send(this, jm_visitIfAtMidPoint, [send(this, jm_getCurrentPathGeographicMapCellPosition, [])])),
        do(send(this, jm_updateCurrentPathGeographicMapCellPosition, [])),
        do(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_trackTo, [fld(fld(this, f_unitWaypointStrings_UnitWaypointBehavior2), f_NEXT_PATH_NODE)]))]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_visitIfAtMidPoint, [l_geographicMapCellPosition],
    [nop,
        local(l_unitLayer, fld(this, f_associatedAdvancedRTSGameLayer)),
        if(and(ne(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), eq(fld(this, f_nextUnvisitedPathGeographicMapCellPosition), l_geographicMapCellPosition)), [
            local(l_point, send(l_geographicMapCellPosition, jm_getMidPoint, [])),
            local(l_afterNextPoint, send(fld(this, f_afterNextUnvisitedPathGeographicMapCellPosition), jm_getMidPoint, [])),
            local(l_beyondMidPoint, true),
            if(eq(send(l_geographicMapCellPosition, jm_getColumn, []), send(fld(this, f_afterNextUnvisitedPathGeographicMapCellPosition), jm_getColumn, [])), [], [
                if(cmp(lt, send(l_point, jm_getX, []), send(l_afterNextPoint, jm_getX, [])), [
                if(cmp(lt, bin(i, add, send(l_unitLayer, jm_getXP, []), send(l_unitLayer, jm_getHalfWidth, [])), send(l_point, jm_getX, [])), [
                    set(l_beyondMidPoint, false)], [])], [
                if(cmp(gt, bin(i, add, send(l_unitLayer, jm_getXP, []), send(l_unitLayer, jm_getHalfWidth, [])), send(l_point, jm_getX, [])), [
                    set(l_beyondMidPoint, false)], [])])]),
            if(eq(send(l_geographicMapCellPosition, jm_getRow, []), send(fld(this, f_afterNextUnvisitedPathGeographicMapCellPosition), jm_getRow, [])), [], [
                if(cmp(lt, send(l_point, jm_getY, []), send(l_afterNextPoint, jm_getY, [])), [
                if(cmp(lt, bin(i, add, send(l_unitLayer, jm_getYP, []), send(l_unitLayer, jm_getHalfHeight, [])), send(l_point, jm_getY, [])), [
                    set(l_beyondMidPoint, false)], [])], [
                if(cmp(gt, bin(i, add, send(l_unitLayer, jm_getYP, []), send(l_unitLayer, jm_getHalfHeight, [])), send(l_point, jm_getY, [])), [
                    set(l_beyondMidPoint, false)], [])])]),
            if(l_beyondMidPoint, [
                ret(send(fld(this, f_currentGeographicMapCellHistoryP), jm_visit, [l_geographicMapCellPosition]))], [])], []),
        ret(false)]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_processTargetList, [],
    [nop,
        set(fld(this, f_targetWithoutCachedPathLayerInterface), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])),
        for([local(l_index, bin(i, sub, send(send(this, jm_getPossibleTargetList, []), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_layerInterface, send(send(this, jm_getPossibleTargetList, []), jm_get, [l_index])),
            if(send(l_layerInterface, jm_isDestroyed, []), [
                do(send(send(this, jm_getPossibleTargetList, []), jm_remove, [l_layerInterface]))], [
                do(send(this, jm_onEnemyMovement, [l_layerInterface]))])]),
        if(ne(fld(this, f_targetWithoutCachedPathLayerInterface), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), [
            set(fld(this, f_waitingOnTargetPath), true),
            do(send(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getCaptionAnimationHelper, []), jm_update, [fld(fld(this, f_unitWaypointStrings_UnitWaypointBehavior2), f_THINKING_ABOUT_TARGET), fld(fld(this, f_basicColorFactory), f_GREEN)])),
            do(send(this, jm_runWaypointPathTask, [fld(this, f_currentTargetLayerInterfaceP)]))], []),
        do(send(send(this, jm_getPossibleTargetList, []), jm_clear, []))]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_processTargeting, [],
    [nop,
        if(and(ne(fld(this, f_currentTargetLayerInterfaceP), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), or(send(this, jm_isInSensorRange, [fld(this, f_currentTargetLayerInterfaceP), send(this, jm_getCurrentTargetDistance, [])]), send(this, jm_isTrackingWaypoint, []))), [
            if(send(fld(this, f_currentTargetLayerInterfaceP), jm_isDestroyed, []), [
                do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_targetDestroyed, [fld(this, f_associatedAdvancedRTSGameLayer)])),
                do(send(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getCaptionAnimationHelper, []), jm_update, [fld(fld(this, f_unitWaypointStrings_UnitWaypointBehavior2), f_KILL), fld(fld(this, f_basicColorFactory), f_ORANGE)])),
                do(send(this, jm_clearTarget, [])),
                ret], []),
            local(l_dx, 0),
            local(l_dy, 0),
            if(send(this, jm_isTrackingWaypoint, []), [
                do(send(this, jm_updateCurrentPathGeographicMapCellPosition, [])),
                local(l_point, send(fld(this, f_nextUnvisitedPathGeographicMapCellPosition), jm_getMidPoint, [])),
                set(l_dx, bin(i, sub, bin(i, add, send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getXP, []), send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getHalfWidth, [])), send(l_point, jm_getX, []))),
                set(l_dy, bin(i, sub, bin(i, add, send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getYP, []), send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getHalfHeight, [])), send(l_point, jm_getY, []))),
                do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_processTargeting, [fld(this, f_associatedAdvancedRTSGameLayer), l_dx, l_dy]))], [
                do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_processTargetingNonWayPoint, [fld(this, f_associatedAdvancedRTSGameLayer), l_dx, l_dy])),
                set(l_dx, bin(i, sub, bin(i, add, send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getXP, []), send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getHalfWidth, [])), bin(i, add, send(fld(this, f_currentTargetLayerInterfaceP), jm_getXP, []), send(fld(this, f_currentTargetLayerInterfaceP), jm_getHalfWidth, [])))),
                set(l_dy, bin(i, sub, bin(i, add, send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getYP, []), send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getHalfHeight, [])), bin(i, add, send(fld(this, f_currentTargetLayerInterfaceP), jm_getYP, []), send(fld(this, f_currentTargetLayerInterfaceP), jm_getHalfHeight, []))))]),
            do(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_trackToDXY, [l_dx, l_dy]))], [
            if(send(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getParentLayer, []), jm_isDestroyed, []), [
                do(send(this, jm_wander, []))], [
                if(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_showMoreCaptionStates), [
                    do(send(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getCaptionAnimationHelper, []), jm_update, [fld(fld(this, f_unitWaypointStrings_UnitWaypointBehavior2), f_STOP), fld(fld(this, f_basicColorFactory), f_YELLOW)]))], []),
                do(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_allStop, []))])])]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_updateCurrentPathGeographicMapCellPosition, [],
    [nop,
        do(send(this, jm_setLastPathGeographicMapCellPosition, [send(this, jm_getCurrentPathGeographicMapCellPosition, [])])),
        do(send(this, jm_setCurrentPathGeographicMapCellPosition, [fld(this, f_nextUnvisitedPathGeographicMapCellPosition)])),
        set(fld(this, f_nextUnvisitedPathGeographicMapCellPosition), send(fld(this, f_currentGeographicMapCellHistoryP), jm_getFirstUnvisited, [])),
        set(fld(this, f_afterNextUnvisitedPathGeographicMapCellPosition), send(fld(this, f_currentGeographicMapCellHistoryP), jm_getAfterIfNotLast, [fld(this, f_nextUnvisitedPathGeographicMapCellPosition)])),
        if(ne(send(this, jm_getCurrentPathGeographicMapCellPosition, []), fld(this, f_nextUnvisitedPathGeographicMapCellPosition)), [
            do(send(fld(this, f_progressTimeDelayHelper), jm_setStartTimeTNT, []))], [])]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_setWaypointPath, [l_waypointLayer],
    [nop,
        if(ne(send(fld(this, f_waypointPathsListP), jm_size, []), 0), [
            do(send(this, jm_setCurrentTargetLayerInterface, [l_waypointLayer])),
            local(l_MAX, sf('JcInteger', 'MAX_VALUE')),
            do(send(this, jm_setCurrentTargetDistance, [l_MAX])),
            do(send(this, jm_setRandomGeographicMapCellHistory, [fld(this, f_waypointPathsListP)]))], [
            do(send(send(send(l_waypointLayer, jm_getWaypointBehavior, []), jm_getWaypoint, []), jm_visit, [fld(this, f_associatedAdvancedRTSGameLayer)])),
            do(send(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getCaptionAnimationHelper, []), jm_update, [fld(fld(this, f_unitWaypointStrings_UnitWaypointBehavior2), f_ALREADY_THERE_SHORT), fld(fld(this, f_basicColorFactory), f_YELLOW)])),
            do(send(this, jm_removeWaypoint, [l_waypointLayer, fld(fld(this, f_unitWaypointStrings_UnitWaypointBehavior2), f_ALREADY_THERE)]))])]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_runWaypointPathTask, [l_waypointLayer],
    [nop,
        do(send(this, jm_setWaypointPathsList, [sf('JcUnitWaypointBehavior2', 'runningWaypointPathList')])),
        if(send(fld(this, f_waypointPathRunnable), jm_isRunning, []), [
            throw(new('JcException', ["Should never be running here"]))], []),
        do(send(fld(this, f_waypointPathRunnable), jm_setRunning, [true])),
        do(send(fld(this, f_waypointPathRunnable), jm_setUnitLayer, [fld(this, f_associatedAdvancedRTSGameLayer)])),
        do(send(fld(this, f_waypointPathRunnable), jm_setTargetLayer, [l_waypointLayer])),
        do(send(fld(this, f_pathFindingThreadPool), jm_runTask, [fld(this, f_waypointPathRunnable)]))]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_removeWaypoint, [l_waypointLayer, l_reason],
    [nop,
        do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_removeWaypoint, [fld(this, f_associatedAdvancedRTSGameLayer), this, l_waypointLayer, l_reason])),
        do(send(fld(this, f_targetList), jm_remove, [l_waypointLayer])),
        do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_removeWaypointList, [fld(this, f_associatedAdvancedRTSGameLayer), this, fld(this, f_targetList)])),
        if(eq(fld(this, f_currentTargetLayerInterfaceP), l_waypointLayer), [
            do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_removeWaypointClear, [fld(this, f_associatedAdvancedRTSGameLayer)])),
            do(send(this, jm_clearTarget, []))], [])]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_clearTarget, [],
    [nop,
        do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_clearTarget, [fld(this, f_associatedAdvancedRTSGameLayer)])),
        do(send(this, jm_setCurrentTargetLayerInterface, [scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])])),
        do(send(this, jm_setTrackingWaypoint, [false])),
        local(l_MAX, sf('JcInteger', 'MAX_VALUE')),
        do(send(this, jm_setCurrentTargetDistance, [l_MAX])),
        do(send(scall('JcTrackingEventHandler', jm_getInstance, []), jm_fireEvent, [send(fld(this, f_associatedAdvancedRTSGameLayer), jm_getTrackingEvent, [])]))]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_isWaypointListEmptyOrOnlyTargets, [],
    [nop,
        local(l_list, fld(this, f_targetList)),
        if(eq(send(l_list, jm_size, []), 0), [
            ret(true)], []),
        for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_layerInterface, send(l_list, jm_get, [l_index])),
            if(send(l_layerInterface, jm_isWaypointListEmptyOrOnlyTargets, []), [
                ret(false)], [])]),
        ret(true)]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_isCloseRange, [l_layerInterface, l_targetDistance],
    [nop,
        ret(cmp(lt, l_targetDistance, bin(i, add, fld(this, f_closeRange), send(l_layerInterface, jm_getHalfHeight, []))))]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_isInSensorRange, [l_layerInterface, l_targetDistance],
    [nop,
        ret(cmp(lt, l_targetDistance, bin(i, add, fld(this, f_sensorRange), send(l_layerInterface, jm_getHalfHeight, []))))]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_getCurrentTargetingStateString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        if(ne(fld(this, f_currentTargetLayerInterfaceP), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), [
            do(send(l_stringBuffer, jm_append, [sf('JcUnitWaypointBehavior2', 'TARGET_LAYER')])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_currentTargetLayerInterfaceP), jm_getName, [])])),
            do(send(l_stringBuffer, jm_append, [" with "])),
            do(send(l_stringBuffer, jm_append, [sf('JcUnitWaypointBehavior2', 'TARGET_DISTANCE')])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
            do(send(l_stringBuffer, jm_appendint, [send(this, jm_getCurrentTargetDistance, [])]))], []),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_addWaypointFromUser, [l_advancedRTSGameLayer],
    [nop,
        if(any([and(ne(l_advancedRTSGameLayer, null), not(inst(l_advancedRTSGameLayer, 'JcAdvancedRTSGameLayer')))]), [ret(sup(this, 'JcUnitWaypointBehavior', jm_addWaypointFromUser, [l_advancedRTSGameLayer]))], []),
        if(send(l_advancedRTSGameLayer, jm_isDestroyed, []), [
            throw(new('JcException', [cat(str("Trying to add a dead: "), str(l_advancedRTSGameLayer))]))], []),
        do(send(fld(fld(this, f_associatedAdvancedRTSGameLayer), f_waypoint2LogHelperP), jm_addWaypointFromUser, [fld(this, f_associatedAdvancedRTSGameLayer), l_advancedRTSGameLayer])),
        do(send(fld(this, f_targetList), jm_clear, [])),
        do(send(fld(this, f_targetList), jm_add, [l_advancedRTSGameLayer])),
        do(send(this, jm_clearTarget, []))]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_addBuildingChase, [l_allbinaryLayer, l_cellPosition],
    [nop,
        if(any([and(ne(l_allbinaryLayer, null), not(inst(l_allbinaryLayer, 'JcAllBinaryLayer'))), and(ne(l_cellPosition, null), not(inst(l_cellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcUnitWaypointBehavior', jm_addBuildingChase, [l_allbinaryLayer, l_cellPosition]))], []),
        if(not(send(send(fld(this, f_buildingSteeringVisitor), jm_getList, []), jm_contains, [l_allbinaryLayer])), [
            do(send(send(fld(this, f_buildingSteeringVisitor), jm_getList, []), jm_add, [l_allbinaryLayer])),
            do(send(send(fld(this, f_buildingSteeringVisitor), jm_getPositionList, []), jm_add, [l_cellPosition]))], []),
        if(not(send(send(this, jm_getSteeringVisitorList, []), jm_contains, [fld(this, f_buildingSteeringVisitor)])), [
            do(send(send(this, jm_getSteeringVisitorList, []), jm_add, [fld(this, f_buildingSteeringVisitor)]))], [])]).

    
jmethod('JcUnitWaypointBehavior2', i, jm_buildingChase, [l_allbinaryLayer, l_cellPosition],
    [nop,
        ret(send(fld(this, f_associatedAdvancedRTSGameLayer), jm_buildingChase, [l_allbinaryLayer, l_cellPosition]))]).

