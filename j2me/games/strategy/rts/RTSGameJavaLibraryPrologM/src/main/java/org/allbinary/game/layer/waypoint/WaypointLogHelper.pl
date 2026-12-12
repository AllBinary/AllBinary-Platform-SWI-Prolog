% Generated Code Do Not Modify

jclass('JcWaypointLogHelper', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.layer.waypoint', class).

jmethod('JcWaypointLogHelper', s, jclinit, [],
    [nop,
        set(sf('JcWaypointLogHelper', 'instance'), new('JcWaypointLogHelper', []))]).

jmethod('JcWaypointLogHelper', s, jnew, [],
    [ret(alloc('JcWaypointLogHelper', jinit_JcWaypointLogHelper, [], false))]).

jmethod('JcWaypointLogHelper', i, jinit_JcWaypointLogHelper, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcWaypointLogHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcWaypointLogHelper', 'instance'))]).

    
jmethod('JcWaypointLogHelper', i, jm_onWaypointEvent, [l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer],
    [nop]).

    
jmethod('JcWaypointLogHelper', i, jm_addWaypointFromBuilding, [l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer],
    [nop]).

    
jmethod('JcWaypointLogHelper', i, jm_addWaypointFromBuildingList, [l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer, l_list],
    [nop]).

    
jmethod('JcWaypointLogHelper', i, jm_insertWaypoint, [l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName],
    [nop]).

    
jmethod('JcWaypointLogHelper', i, jm_insertWaypointList, [l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName, l_list],
    [nop]).

    
jmethod('JcWaypointLogHelper', i, jm_setRandomGeographicMapCellHistoryList, [l_associatedAdvancedRTSGameLayer, l_pathsList],
    [nop]).

    
jmethod('JcWaypointLogHelper', i, jm_moveAwayFromBuilding, [l_associatedAdvancedRTSGameLayer],
    [nop]).

    
jmethod('JcWaypointLogHelper', i, jm_needToMove, [l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior],
    [nop]).

    
jmethod('JcWaypointLogHelper', i, jm_setRandomGeographicMapCellHistory, [l_associatedAdvancedRTSGameLayer],
    [nop]).

    
jmethod('JcWaypointLogHelper', i, jm_setCurrentPathGeographicMapCellPosition, [l_associatedAdvancedRTSGameLayer, l_existingCurrentPathGeographicMapCellPosition, l_currentPathGeographicMapCellPosition],
    [nop]).

    
jmethod('JcWaypointLogHelper', i, jm_setNextUnvisitedPathGeographicMapCellPosition, [l_associatedAdvancedRTSGameLayer, l_existingNextUnvisitedPathGeographicMapCellPosition, l_nextUnvisitedPathGeographicMapCellPosition],
    [nop]).

