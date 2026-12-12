% Generated Code Do Not Modify

jclass('JcWaypointSelectedLogHelper', 'JcWaypointLogHelper', [], [f_logUtil = null, f_commonSeps = null, f_stringUtil = null], ['instanceC' = null], 'org.allbinary.game.layer.waypoint', class).

jmethod('JcWaypointSelectedLogHelper', s, jclinit, [],
    [nop,
        do(scall('JcWaypointLogHelper', jclinit, [])),
        set(sf('JcWaypointSelectedLogHelper', 'instanceC'), new('JcWaypointSelectedLogHelper', []))]).

jmethod('JcWaypointSelectedLogHelper', s, jnew, [],
    [ret(alloc('JcWaypointSelectedLogHelper', jinit_JcWaypointSelectedLogHelper, [], false))]).

jmethod('JcWaypointSelectedLogHelper', i, jinit_JcWaypointSelectedLogHelper, [],
    [do(nv(this, 'JcWaypointLogHelper', jinit_JcWaypointLogHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, []))]).

    
jmethod('JcWaypointSelectedLogHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcWaypointSelectedLogHelper', 'instanceC'))]).

    
jmethod('JcWaypointSelectedLogHelper', i, jm_onWaypointEvent, [l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" onWaypointEvent: "])),
        do(send(l_stringBuffer, jm_append, [send(l_advancedRTSGameLayer, jm_getName, [])])),
        if(ne(send(l_advancedRTSGameLayer, jm_getParentLayer, []), null), [
            do(send(l_stringBuffer, jm_append, [" With Parent: "])),
            do(send(l_stringBuffer, jm_append, [send(send(l_advancedRTSGameLayer, jm_getParentLayer, []), jm_getName, [])]))], []),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "onWaypointEvent"]))]).

    
jmethod('JcWaypointSelectedLogHelper', i, jm_addWaypointFromBuilding, [l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Adding Waypoint: "])),
        do(send(l_stringBuffer, jm_append, [send(l_advancedRTSGameLayer, jm_getName, [])])),
        if(ne(send(l_advancedRTSGameLayer, jm_getParentLayer, []), null), [
            do(send(l_stringBuffer, jm_append, [" With Parent: "])),
            do(send(l_stringBuffer, jm_append, [send(send(l_advancedRTSGameLayer, jm_getParentLayer, []), jm_getName, [])]))], []),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: onWaypointEvent"]))]).

    
jmethod('JcWaypointSelectedLogHelper', i, jm_addWaypointFromBuildingList, [l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer, l_list],
    [nop,
        if(any([and(ne(l_list, null), not(inst(l_list, 'JcBasicArrayList')))]), [ret(sup(this, 'JcWaypointLogHelper', jm_addWaypointFromBuildingList, [l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer, l_list]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Waypoints: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_list])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: onWaypointEvent"]))]).

    
jmethod('JcWaypointSelectedLogHelper', i, jm_insertWaypoint, [l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName],
    [nop,
        if(any([and(ne(l_rtsLayer, null), not(inst(l_rtsLayer, 'JcCollidableDestroyableDamageableLayer')))]), [ret(sup(this, 'JcWaypointLogHelper', jm_insertWaypoint, [l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [l_waypointName])),
        do(send(l_stringBuffer, jm_append, [" Insert: "])),
        do(send(l_stringBuffer, jm_append, [send(l_rtsLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" for Waypoint: "])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: insertWaypoint"]))]).

    
jmethod('JcWaypointSelectedLogHelper', i, jm_insertWaypointList, [l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName, l_list],
    [nop,
        if(any([and(ne(l_rtsLayer, null), not(inst(l_rtsLayer, 'JcCollidableDestroyableDamageableLayer'))), and(ne(l_list, null), not(inst(l_list, 'JcBasicArrayList')))]), [ret(sup(this, 'JcWaypointLogHelper', jm_insertWaypointList, [l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName, l_list]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [l_waypointName])),
        do(send(l_stringBuffer, jm_append, [" Insert: "])),
        do(send(l_stringBuffer, jm_append, [send(l_rtsLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Waypoints: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_list])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: insertWaypoint"]))]).

    
jmethod('JcWaypointSelectedLogHelper', i, jm_setRandomGeographicMapCellHistoryList, [l_associatedAdvancedRTSGameLayer, l_pathsList],
    [nop,
        if(any([and(ne(l_pathsList, null), not(inst(l_pathsList, 'JcBasicArrayList')))]), [ret(sup(this, 'JcWaypointLogHelper', jm_setRandomGeographicMapCellHistoryList, [l_associatedAdvancedRTSGameLayer, l_pathsList]))], []),
        local(l_size, send(l_pathsList, jm_size, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START)])),
        do(send(l_stringBuffer, jm_appendint, [l_size])),
        do(send(l_stringBuffer, jm_append, [" -> "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_pathsList])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: setRandomGeographicMapCellHistory"]))]).

    
jmethod('JcWaypointSelectedLogHelper', i, jm_moveAwayFromBuilding, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" Trying to move away from building"]), jm_toString, []), this, "selected: moveAwayFromBuilding"]))]).

    
jmethod('JcWaypointSelectedLogHelper', i, jm_needToMove, [l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior],
    [nop,
        if(any([and(ne(l_unitWaypointBehavior, null), not(inst(l_unitWaypointBehavior, 'JcWaypointBehaviorBase')))]), [ret(sup(this, 'JcWaypointLogHelper', jm_needToMove, [l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior]))], []),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [send(l_unitWaypointBehavior, jm_getMovementLogicAsString, [])]), jm_toString, []), this, "needToMove"]))]).

    
jmethod('JcWaypointSelectedLogHelper', i, jm_setRandomGeographicMapCellHistory, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" pathsList is null"]), jm_toString, []), this, "setRandomGeographicMapCellHistory"]))]).

    
jmethod('JcWaypointSelectedLogHelper', i, jm_setCurrentPathGeographicMapCellPosition, [l_associatedAdvancedRTSGameLayer, l_existingCurrentPathGeographicMapCellPosition, l_currentPathGeographicMapCellPosition],
    [nop,
        if(any([and(ne(l_existingCurrentPathGeographicMapCellPosition, null), not(inst(l_existingCurrentPathGeographicMapCellPosition, 'JcGeographicMapCellPosition'))), and(ne(l_currentPathGeographicMapCellPosition, null), not(inst(l_currentPathGeographicMapCellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcWaypointLogHelper', jm_setCurrentPathGeographicMapCellPosition, [l_associatedAdvancedRTSGameLayer, l_existingCurrentPathGeographicMapCellPosition, l_currentPathGeographicMapCellPosition]))], []),
        if(eq(l_existingCurrentPathGeographicMapCellPosition, null), [
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" currentPathGeographicMapCellPosition: "]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_currentPathGeographicMapCellPosition])]), jm_toString, []), this, "setCurrentPathGeographicMapCellPosition"]))], [])]).

    
jmethod('JcWaypointSelectedLogHelper', i, jm_setNextUnvisitedPathGeographicMapCellPosition, [l_associatedAdvancedRTSGameLayer, l_existingNextUnvisitedPathGeographicMapCellPosition, l_nextUnvisitedPathGeographicMapCellPosition],
    [nop,
        if(any([and(ne(l_existingNextUnvisitedPathGeographicMapCellPosition, null), not(inst(l_existingNextUnvisitedPathGeographicMapCellPosition, 'JcGeographicMapCellPosition'))), and(ne(l_nextUnvisitedPathGeographicMapCellPosition, null), not(inst(l_nextUnvisitedPathGeographicMapCellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcWaypointLogHelper', jm_setNextUnvisitedPathGeographicMapCellPosition, [l_associatedAdvancedRTSGameLayer, l_existingNextUnvisitedPathGeographicMapCellPosition, l_nextUnvisitedPathGeographicMapCellPosition]))], []),
        if(ne(l_existingNextUnvisitedPathGeographicMapCellPosition, l_nextUnvisitedPathGeographicMapCellPosition), [
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" nextUnvisitedPathGeographicMapCellPosition: "]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_nextUnvisitedPathGeographicMapCellPosition])]), jm_toString, []), this, "setNextUnvisitedPathGeographicMapCellPosition"]))], [])]).

