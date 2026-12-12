% Generated Code Do Not Modify

jclass('JcWaypointLayerInterface', 'JObject', [], [], [], 'org.allbinary.game.layer.waypoint', interface).

jmethod('JcWaypointLayerInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcWaypointLayerInterface', i, jm_init, [l_geographicMapCellHistory, l_geographicMapCellPositionBasicArrayList],
    [abstract('JcWaypointLayerInterface.init')]).

    
jmethod('JcWaypointLayerInterface', i, jm_getMoveOutOfBuildAreaPath, [l_geographicMapCellPosition],
    [abstract('JcWaypointLayerInterface.getMoveOutOfBuildAreaPath')]).

    
jmethod('JcWaypointLayerInterface', i, jm_setClosestGeographicMapCellHistory, [l_pathsList],
    [abstract('JcWaypointLayerInterface.setClosestGeographicMapCellHistory')]).

    
jmethod('JcWaypointLayerInterface', i, jm_teleportTo, [l_geographicMapCellPosition],
    [abstract('JcWaypointLayerInterface.teleportTo')]).

    
jmethod('JcWaypointLayerInterface', i, jm_setLoad, [l_resource],
    [abstract('JcWaypointLayerInterface.setLoad')]).

    
jmethod('JcWaypointLayerInterface', i, jm_getSurroundingGeographicMapCellPositionList, [],
    [abstract('JcWaypointLayerInterface.getSurroundingGeographicMapCellPositionList')]).

    
jmethod('JcWaypointLayerInterface', i, jm_isSelected, [],
    [abstract('JcWaypointLayerInterface.isSelected')]).

    
jmethod('JcWaypointLayerInterface', i, jm_shouldAddWaypointFromBuilding, [],
    [abstract('JcWaypointLayerInterface.shouldAddWaypointFromBuilding')]).

    
jmethod('JcWaypointLayerInterface', i, jm_isShowMoreCaptionStates, [],
    [abstract('JcWaypointLayerInterface.isShowMoreCaptionStates')]).

    
jmethod('JcWaypointLayerInterface', i, jm_trackTo, [l_reason],
    [abstract('JcWaypointLayerInterface.trackTo')]).

    
jmethod('JcWaypointLayerInterface', i, jm_trackToDXY, [l_dx, l_dy],
    [abstract('JcWaypointLayerInterface.trackToDXY')]).

    
jmethod('JcWaypointLayerInterface', i, jm_buildingChase, [l_allbinaryLayer, l_cellPosition],
    [abstract('JcWaypointLayerInterface.buildingChase')]).

    
jmethod('JcWaypointLayerInterface', i, jm_getTrackingEvent, [],
    [abstract('JcWaypointLayerInterface.getTrackingEvent')]).

    
jmethod('JcWaypointLayerInterface', i, jm_allStop, [],
    [abstract('JcWaypointLayerInterface.allStop')]).

    
jmethod('JcWaypointLayerInterface', i, jm_isWaypointListEmptyOrOnlyTargets, [],
    [abstract('JcWaypointLayerInterface.isWaypointListEmptyOrOnlyTargets')]).

    
jmethod('JcWaypointLayerInterface', i, jm_getCurrentGeographicMapCellPosition, [],
    [abstract('JcWaypointLayerInterface.getCurrentGeographicMapCellPosition')]).

    
jmethod('JcWaypointLayerInterface', i, jm_getTopLeftGeographicMapCellPosition, [],
    [abstract('JcWaypointLayerInterface.getTopLeftGeographicMapCellPosition')]).

    
jmethod('JcWaypointLayerInterface', i, jm_getCaptionAnimationHelper, [],
    [abstract('JcWaypointLayerInterface.getCaptionAnimationHelper')]).

    
jmethod('JcWaypointLayerInterface', i, jm_getWaypointBehavior, [],
    [abstract('JcWaypointLayerInterface.getWaypointBehavior')]).

    
jmethod('JcWaypointLayerInterface', i, jm_getWaypointLogHelper, [],
    [abstract('JcWaypointLayerInterface.getWaypointLogHelper')]).

    
jmethod('JcWaypointLayerInterface', i, jm_getWaypoint2LogHelper, [],
    [abstract('JcWaypointLayerInterface.getWaypoint2LogHelper')]).

    
jmethod('JcWaypointLayerInterface', i, jm_getWaypointRunnableLogHelper, [],
    [abstract('JcWaypointLayerInterface.getWaypointRunnableLogHelper')]).

