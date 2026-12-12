% Generated Code Do Not Modify

jclass('JcDropCellPositionGeneratorInterface', 'JObject', [], [], [], 'org.allbinary.media.graphics.geography.map.drop', interface).

jmethod('JcDropCellPositionGeneratorInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcDropCellPositionGeneratorInterface', i, jm_getName, [],
    [abstract('JcDropCellPositionGeneratorInterface.getName')]).

    
jmethod('JcDropCellPositionGeneratorInterface', i, jm_update, [l_allBinaryGameLayerManager, l_geographicMapInterface],
    [abstract('JcDropCellPositionGeneratorInterface.update')]).

    
jmethod('JcDropCellPositionGeneratorInterface', i, jm_processTick, [l_allBinaryLayerManager],
    [abstract('JcDropCellPositionGeneratorInterface.processTick')]).

    
jmethod('JcDropCellPositionGeneratorInterface', i, jm_isDropAllowedAt, [l_geographicMapCellPosition],
    [abstract('JcDropCellPositionGeneratorInterface.isDropAllowedAt')]).

