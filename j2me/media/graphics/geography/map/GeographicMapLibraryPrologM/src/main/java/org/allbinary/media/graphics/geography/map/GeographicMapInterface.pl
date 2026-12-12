% Generated Code Do Not Modify

jclass('JcGeographicMapInterface', 'JObject', [], [], [], 'org.allbinary.media.graphics.geography.map', interface).

jmethod('JcGeographicMapInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcGeographicMapInterface', i, jm_getId, [],
    [abstract('JcGeographicMapInterface.getId')]).

    
jmethod('JcGeographicMapInterface', i, jm_getName, [],
    [abstract('JcGeographicMapInterface.getName')]).

    
jmethod('JcGeographicMapInterface', i, jm_reset, [],
    [abstract('JcGeographicMapInterface.reset')]).

    
jmethod('JcGeographicMapInterface', i, jm_getAllBinaryTiledLayer, [],
    [abstract('JcGeographicMapInterface.getAllBinaryTiledLayer')]).

    
jmethod('JcGeographicMapInterface', i, jm_getCellPositionsAt, [l_layer, l_currentCellPositionArray, l_cellPositionArray],
    [abstract('JcGeographicMapInterface.getCellPositionsAt')]).

    
jmethod('JcGeographicMapInterface', i, jm_getCellPositionAtXY, [l_x, l_y],
    [abstract('JcGeographicMapInterface.getCellPositionAtXY')]).

    
jmethod('JcGeographicMapInterface', i, jm_getCellPositionAtXYNoThrow, [l_x, l_y],
    [abstract('JcGeographicMapInterface.getCellPositionAtXYNoThrow')]).

    
jmethod('JcGeographicMapInterface', i, jm_getCellTypeFromMapCellTypeInt, [l_cellTypeId],
    [abstract('JcGeographicMapInterface.getCellTypeFromMapCellTypeInt')]).

    
jmethod('JcGeographicMapInterface', i, jm_getCellTypeAtXY, [l_x, l_y],
    [abstract('JcGeographicMapInterface.getCellTypeAtXY')]).

    
jmethod('JcGeographicMapInterface', i, jm_getCellTypeAt, [l_geographicMapCellPosition],
    [abstract('JcGeographicMapInterface.getCellTypeAt')]).

    
jmethod('JcGeographicMapInterface', i, jm_getGeographicMapCellPositionFactory, [],
    [abstract('JcGeographicMapInterface.getGeographicMapCellPositionFactory')]).

    
jmethod('JcGeographicMapInterface', i, jm_getGeographicMapCellPositionFactoryInterface, [],
    [abstract('JcGeographicMapInterface.getGeographicMapCellPositionFactoryInterface')]).

    
jmethod('JcGeographicMapInterface', i, jm_getForegroundBasicColor, [],
    [abstract('JcGeographicMapInterface.getForegroundBasicColor')]).

    
jmethod('JcGeographicMapInterface', i, jm_getBackgroundBasicColor, [],
    [abstract('JcGeographicMapInterface.getBackgroundBasicColor')]).

