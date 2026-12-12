% Generated Code Do Not Modify

jclass('JcWaypoint2SelectedLogHelper', 'JcWaypoint2LogHelper', [], [f_logUtil = null, f_commonSeps = null, f_positionStrings = null, f_stringUtil = null, f_ENEMY_POSSIBLE_TARGET = null, f_CLOSE_RANGE = null, f_SENSOR_RANGE = null, f_ONLY_TARGETS = null, f_SHORTER_THAN_CURRENT_TARGET_DISTANCE = null, f_CURRENT_TARGET_DESTROYED = null, f_CURRENT_TARGET_NOT_AVAILABLE = null, f_PROCESS_POSSIBLE_TARGET = null], ['instanceC' = null], 'org.allbinary.game.layer.waypoint', class).

jmethod('JcWaypoint2SelectedLogHelper', s, jclinit, [],
    [nop,
        do(scall('JcWaypoint2LogHelper', jclinit, [])),
        set(sf('JcWaypoint2SelectedLogHelper', 'instanceC'), new('JcWaypoint2SelectedLogHelper', []))]).

jmethod('JcWaypoint2SelectedLogHelper', s, jnew, [],
    [ret(alloc('JcWaypoint2SelectedLogHelper', jinit_JcWaypoint2SelectedLogHelper, [], false))]).

jmethod('JcWaypoint2SelectedLogHelper', i, jinit_JcWaypoint2SelectedLogHelper, [],
    [do(nv(this, 'JcWaypoint2LogHelper', jinit_JcWaypoint2LogHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_positionStrings), scall('JcPositionStrings', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_ENEMY_POSSIBLE_TARGET), " Enemy Possible Target: "),
        set(fld(this, f_CLOSE_RANGE), "closeRange: "),
        set(fld(this, f_SENSOR_RANGE), " sensorRange: "),
        set(fld(this, f_ONLY_TARGETS), " Only Targets: "),
        set(fld(this, f_SHORTER_THAN_CURRENT_TARGET_DISTANCE), " isShorterThanCurrentTargetDistance: "),
        set(fld(this, f_CURRENT_TARGET_DESTROYED), " isCurrentTargetDestroyed: "),
        set(fld(this, f_CURRENT_TARGET_NOT_AVAILABLE), " isCurrentTargetNotAvailable: "),
        set(fld(this, f_PROCESS_POSSIBLE_TARGET), "selected: processPossibleTarget1")]).

    
jmethod('JcWaypoint2SelectedLogHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcWaypoint2SelectedLogHelper', 'instanceC'))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_initRange, [l_associatedAdvancedRTSGameLayer, l_closeRange, l_sensorRange],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_CLOSE_RANGE)])),
        do(send(l_stringBuffer, jm_appendint, [l_closeRange])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_SENSOR_RANGE)])),
        do(send(l_stringBuffer, jm_appendint, [l_sensorRange])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: initRange"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_processPossibleTarget, [l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance, l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed],
    [nop,
        if(any([and(ne(l_waypointBehaviorBase, null), not(inst(l_waypointBehaviorBase, 'JcWaypointBehaviorBase')))]), [ret(sup(this, 'JcWaypoint2LogHelper', jm_processPossibleTarget, [l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance, l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed]))], []),
        if(and(send(l_waypointBehaviorBase, jm_isWaypointListEmptyOrOnlyTargets, []), send(l_waypointBehaviorBase, jm_isInSensorRange, [l_layerInterface, l_anotherTargetDistance])), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_ONLY_TARGETS)])),
            do(send(l_stringBuffer, jm_appendboolean, [send(l_waypointBehaviorBase, jm_isWaypointListEmptyOrOnlyTargets, [])])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_SHORTER_THAN_CURRENT_TARGET_DISTANCE)])),
            do(send(l_stringBuffer, jm_appendboolean, [l_isShorterThanCurrentTargetDistance])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_CURRENT_TARGET_DESTROYED)])),
            do(send(l_stringBuffer, jm_appendboolean, [l_isCurrentTargetDestroyed])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_CURRENT_TARGET_NOT_AVAILABLE)])),
            do(send(l_stringBuffer, jm_appendboolean, [eq(send(l_waypointBehaviorBase, jm_getCurrentTargetLayerInterface, []), null)])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_PROCESS_POSSIBLE_TARGET)]))], [])]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_processSetTarget, [l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance],
    [nop,
        if(any([and(ne(l_waypointBehaviorBase, null), not(inst(l_waypointBehaviorBase, 'JcWaypointBehaviorBase')))]), [ret(sup(this, 'JcWaypoint2LogHelper', jm_processSetTarget, [l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [send(l_waypointBehaviorBase, jm_getCurrentTargetingStateString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_ENEMY_POSSIBLE_TARGET)])),
        do(send(l_stringBuffer, jm_append, [send(l_layerInterface, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" anotherTargetDistance: "])),
        do(send(l_stringBuffer, jm_appendint, [l_anotherTargetDistance])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: processPossibleTarget2"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_processPossibleTargetCloser, [l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance],
    [nop,
        if(any([and(ne(l_waypointBehaviorBase, null), not(inst(l_waypointBehaviorBase, 'JcWaypointBehaviorBase')))]), [ret(sup(this, 'JcWaypoint2LogHelper', jm_processPossibleTargetCloser, [l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [send(l_waypointBehaviorBase, jm_getCurrentTargetingStateString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_ENEMY_POSSIBLE_TARGET)])),
        do(send(l_stringBuffer, jm_append, [send(l_layerInterface, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" anotherTargetDistance: "])),
        do(send(l_stringBuffer, jm_appendint, [l_anotherTargetDistance])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: processPossibleTarget3"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_setTarget, [l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance],
    [nop,
        if(any([and(ne(l_waypointBehaviorBase, null), not(inst(l_waypointBehaviorBase, 'JcWaypointBehaviorBase')))]), [ret(sup(this, 'JcWaypoint2LogHelper', jm_setTarget, [l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [send(l_waypointBehaviorBase, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" targeting: "])),
        do(send(l_stringBuffer, jm_append, [send(l_layerInterface, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" at: "])),
        do(send(l_stringBuffer, jm_appendint, [l_anotherTargetDistance])),
        do(send(l_stringBuffer, jm_append, [" instead of: "])),
        do(send(l_stringBuffer, jm_append, [send(l_waypointBehaviorBase, jm_getCurrentTargetingStateString, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: setTarget"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_setTargetPath, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Target Destroyed", this, "selected: setTargetPath"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_setTargetPathIgnoreNewPath, [l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase],
    [nop,
        if(any([and(ne(l_waypointBehaviorBase, null), not(inst(l_waypointBehaviorBase, 'JcWaypointBehaviorBase')))]), [ret(sup(this, 'JcWaypoint2LogHelper', jm_setTargetPathIgnoreNewPath, [l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Set Path To Target: "])),
        do(send(l_stringBuffer, jm_append, [send(send(l_waypointBehaviorBase, jm_getCurrentTargetLayerInterface, []), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [send(l_waypointBehaviorBase, jm_getCurrentTargetLayerInterface, [])])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: setTargetPath"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_processWaypoint, [l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_targetLayer, l_size],
    [nop,
        if(any([and(ne(l_waypointBehaviorBase, null), not(inst(l_waypointBehaviorBase, 'JcWaypointBehaviorBase')))]), [ret(sup(this, 'JcWaypoint2LogHelper', jm_processWaypoint, [l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_targetLayer, l_size]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Size: "])),
        do(send(l_stringBuffer, jm_appendint, [l_size])),
        do(send(l_stringBuffer, jm_append, [" Waypoint: "])),
        do(send(l_stringBuffer, jm_append, [send(l_targetLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Target: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [send(l_waypointBehaviorBase, jm_getCurrentTargetLayerInterface, [])])])),
        do(send(l_stringBuffer, jm_append, [" isTrackingWaypoint: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(l_waypointBehaviorBase, jm_isTrackingWaypoint, [])])),
        do(send(l_stringBuffer, jm_append, [" WaypointOverridesAttacking: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(l_waypointBehaviorBase, jm_isWaypointOverridesAttacking, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: processWaypoint"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_processWaypointTracked, [l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase],
    [nop,
        if(any([and(ne(l_waypointBehaviorBase, null), not(inst(l_waypointBehaviorBase, 'JcWaypointBehaviorBase')))]), [ret(sup(this, 'JcWaypoint2LogHelper', jm_processWaypointTracked, [l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" currentPathGeographicMapCellPosition: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [send(l_waypointBehaviorBase, jm_getCurrentPathGeographicMapCellPosition, [])])])),
        do(send(l_stringBuffer, jm_append, [" nextUnvisitedPathGeographicMapCellPosition: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [send(l_waypointBehaviorBase, jm_getNextUnvisitedPathGeographicMapCellPosition, [])])])),
        do(send(l_stringBuffer, jm_append, [" Tracked: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [send(send(l_waypointBehaviorBase, jm_getCurrentGeographicMapCellHistory, []), jm_getTracked, [])])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: processWaypoint"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_processWaypointTrackedVisit, [l_associatedAdvancedRTSGameLayer, l_geographicMapCellPosition],
    [nop,
        if(any([and(ne(l_geographicMapCellPosition, null), not(inst(l_geographicMapCellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcWaypoint2LogHelper', jm_processWaypointTrackedVisit, [l_associatedAdvancedRTSGameLayer, l_geographicMapCellPosition]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Visited: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_geographicMapCellPosition])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: processWaypoint"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_processWaypointTrackedWithoutProgress, [l_associatedAdvancedRTSGameLayer, l_reason],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [l_reason]), jm_toString, []), this, "turnTo"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_wander, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(l_associatedAdvancedRTSGameLayer, jm_getName, []), this, "wander"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_targetDestroyed, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" Target Destroyed"]), jm_toString, []), this, "selected: processTargeting"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_processTargeting, [l_associatedAdvancedRTSGameLayer, l_dx, l_dy],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_positionStrings), f_DX_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_dx])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_positionStrings), f_DY_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_dy])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: processTargeting"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_processTargetingNonWayPoint, [l_associatedAdvancedRTSGameLayer, l_dx, l_dy],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Targeting Non Waypoint "])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_positionStrings), f_DX_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_dx])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_positionStrings), f_DY_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_dy])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: processTargeting"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_removeWaypoint, [l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_waypointLayer, l_reason],
    [nop,
        if(any([and(ne(l_unitWaypointBehavior2, null), not(inst(l_unitWaypointBehavior2, 'JcWaypointBehaviorBase')))]), [ret(sup(this, 'JcWaypoint2LogHelper', jm_removeWaypoint, [l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_waypointLayer, l_reason]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [send(l_unitWaypointBehavior2, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" remove: "])),
        do(send(l_stringBuffer, jm_append, [send(l_waypointLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" because: "])),
        do(send(l_stringBuffer, jm_append, [l_reason])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: removeWaypoint"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_removeWaypointList, [l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_list],
    [nop,
        if(any([and(ne(l_unitWaypointBehavior2, null), not(inst(l_unitWaypointBehavior2, 'JcWaypointBehaviorBase'))), and(ne(l_list, null), not(inst(l_list, 'JcBasicArrayList')))]), [ret(sup(this, 'JcWaypoint2LogHelper', jm_removeWaypointList, [l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_list]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [send(l_unitWaypointBehavior2, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Waypoints: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_list])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: removeWaypoint"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_removeWaypointClear, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" Clearing removed waypoint"]), jm_toString, []), this, "selected: removeWaypoint"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_clearTarget, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" Cleared Target"]), jm_toString, []), this, "selected: clearTarget"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_addWaypointFromUser, [l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Adding Waypoint to Selected: "])),
        do(send(l_stringBuffer, jm_append, [send(l_advancedRTSGameLayer, jm_getName, [])])),
        if(ne(send(l_advancedRTSGameLayer, jm_getParentLayer, []), null), [
            do(send(l_stringBuffer, jm_append, [" With Parent: "])),
            do(send(l_stringBuffer, jm_append, [send(send(l_advancedRTSGameLayer, jm_getParentLayer, []), jm_getName, [])]))], []),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: onWaypointEvent"]))]).

    
jmethod('JcWaypoint2SelectedLogHelper', i, jm_targetMovedSoRetarget, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" - target moved so retargeting"]), jm_toString, []), this, "turnTo"]))]).

