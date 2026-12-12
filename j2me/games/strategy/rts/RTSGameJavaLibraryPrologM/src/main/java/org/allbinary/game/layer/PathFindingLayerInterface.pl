% Generated Code Do Not Modify

jclass('JcPathFindingLayerInterface', 'JObject', ['JcWaypointLayerInterface', 'JcGameKeyEventSourceInterface', 'JcGroupInterfaceCompositeInterface', 'JcDestroyableInterface'], [], [], 'org.allbinary.game.layer', interface).

jmethod('JcPathFindingLayerInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcPathFindingLayerInterface', i, jm_getEndGeographicMapCellPositionList, [],
    [abstract('JcPathFindingLayerInterface.getEndGeographicMapCellPositionList')]).

    
jmethod('JcPathFindingLayerInterface', i, jm_shouldHandleStartSameAsEnd, [],
    [abstract('JcPathFindingLayerInterface.shouldHandleStartSameAsEnd')]).

    
jmethod('JcPathFindingLayerInterface', i, jm_getGeographicMapCellPositionArea, [],
    [abstract('JcPathFindingLayerInterface.getGeographicMapCellPositionArea')]).

    
jmethod('JcPathFindingLayerInterface', i, jm_getHudPaintable, [],
    [abstract('JcPathFindingLayerInterface.getHudPaintable')]).

    
jmethod('JcPathFindingLayerInterface', i, jm_handleCost, [l_ownerLayer],
    [abstract('JcPathFindingLayerInterface.handleCost')]).

    
jmethod('JcPathFindingLayerInterface', i, jm_getParentLayer, [],
    [abstract('JcPathFindingLayerInterface.getParentLayer')]).

    
jmethod('JcPathFindingLayerInterface', i, jm_getRTSLayer2LogHelper, [],
    [abstract('JcPathFindingLayerInterface.getRTSLayer2LogHelper')]).

    
jmethod('JcPathFindingLayerInterface', i, jm_setTarget, [l_targetGameLayer],
    [abstract('JcPathFindingLayerInterface.setTarget')]).

