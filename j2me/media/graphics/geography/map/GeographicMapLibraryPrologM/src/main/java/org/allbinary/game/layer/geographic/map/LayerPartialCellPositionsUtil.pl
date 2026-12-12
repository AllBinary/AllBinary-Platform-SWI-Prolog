% Generated Code Do Not Modify

jclass('JcLayerPartialCellPositionsUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.layer.geographic.map', class).

jmethod('JcLayerPartialCellPositionsUtil', s, jclinit, [],
    [nop,
        set(sf('JcLayerPartialCellPositionsUtil', 'instance'), new('JcLayerPartialCellPositionsUtil', []))]).

jmethod('JcLayerPartialCellPositionsUtil', s, jnew, [],
    [ret(alloc('JcLayerPartialCellPositionsUtil', jinit_JcLayerPartialCellPositionsUtil, [], false))]).

jmethod('JcLayerPartialCellPositionsUtil', i, jinit_JcLayerPartialCellPositionsUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLayerPartialCellPositionsUtil', i, jm_getAll, [l_geographicMapInterface, l_layerInterface, l_reusableList],
    [nop,
        do(send(l_reusableList, jm_clear, [])),
        local(l_topLeftGeographicMapCellPosition, send(l_geographicMapInterface, jm_getCellPositionAtXYNoThrow, [send(l_layerInterface, jm_getXP, []), send(l_layerInterface, jm_getYP, [])])),
        local(l_topRightGeographicMapCellPosition, send(l_geographicMapInterface, jm_getCellPositionAtXYNoThrow, [bin(i, add, send(l_layerInterface, jm_getXP, []), send(l_layerInterface, jm_getWidth, [])), send(l_layerInterface, jm_getYP, [])])),
        local(l_bottomLeftGeographicMapCellPosition, send(l_geographicMapInterface, jm_getCellPositionAtXYNoThrow, [send(l_layerInterface, jm_getXP, []), bin(i, add, send(l_layerInterface, jm_getYP, []), send(l_layerInterface, jm_getHeight, []))])),
        local(l_bottomRightGeographicMapCellPosition, send(l_geographicMapInterface, jm_getCellPositionAtXYNoThrow, [bin(i, add, send(l_layerInterface, jm_getXP, []), send(l_layerInterface, jm_getWidth, [])), bin(i, add, send(l_layerInterface, jm_getYP, []), send(l_layerInterface, jm_getHeight, []))])),
        if(ne(l_topLeftGeographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            do(send(l_reusableList, jm_add, [l_topLeftGeographicMapCellPosition]))], []),
        if(and(ne(l_topRightGeographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), ne(l_topLeftGeographicMapCellPosition, l_topRightGeographicMapCellPosition)), [
            do(send(l_reusableList, jm_add, [l_topRightGeographicMapCellPosition]))], []),
        if(and(ne(l_bottomLeftGeographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), not(send(l_reusableList, jm_contains, [l_bottomLeftGeographicMapCellPosition]))), [
            do(send(l_reusableList, jm_add, [l_bottomLeftGeographicMapCellPosition]))], []),
        if(and(ne(l_bottomRightGeographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), not(send(l_reusableList, jm_contains, [l_bottomRightGeographicMapCellPosition]))), [
            do(send(l_reusableList, jm_add, [l_bottomRightGeographicMapCellPosition]))], []),
        ret(l_reusableList)]).

    
jmethod('JcLayerPartialCellPositionsUtil', i, jm_getAllDXY, [l_geographicMapInterface, l_layerInterface, l_dx, l_dy, l_reusableList],
    [nop,
        do(send(l_reusableList, jm_clear, [])),
        local(l_topLeftGeographicMapCellPosition, send(l_geographicMapInterface, jm_getCellPositionAtXYNoThrow, [bin(i, add, send(l_layerInterface, jm_getXP, []), l_dx), bin(i, add, send(l_layerInterface, jm_getYP, []), l_dy)])),
        local(l_topRightGeographicMapCellPosition, send(l_geographicMapInterface, jm_getCellPositionAtXYNoThrow, [bin(i, add, bin(i, add, send(l_layerInterface, jm_getXP, []), send(l_layerInterface, jm_getWidth, [])), l_dx), bin(i, add, send(l_layerInterface, jm_getYP, []), l_dy)])),
        local(l_bottomLeftGeographicMapCellPosition, send(l_geographicMapInterface, jm_getCellPositionAtXYNoThrow, [bin(i, add, send(l_layerInterface, jm_getXP, []), l_dx), bin(i, add, bin(i, add, send(l_layerInterface, jm_getYP, []), send(l_layerInterface, jm_getHeight, [])), l_dy)])),
        local(l_bottomRightGeographicMapCellPosition, send(l_geographicMapInterface, jm_getCellPositionAtXYNoThrow, [bin(i, add, bin(i, add, send(l_layerInterface, jm_getXP, []), send(l_layerInterface, jm_getWidth, [])), l_dx), bin(i, add, bin(i, add, send(l_layerInterface, jm_getYP, []), send(l_layerInterface, jm_getHeight, [])), l_dy)])),
        if(ne(l_topLeftGeographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            do(send(l_reusableList, jm_add, [l_topLeftGeographicMapCellPosition]))], []),
        if(and(ne(l_topRightGeographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), ne(l_topLeftGeographicMapCellPosition, l_topRightGeographicMapCellPosition)), [
            do(send(l_reusableList, jm_add, [l_topRightGeographicMapCellPosition]))], []),
        if(and(ne(l_bottomLeftGeographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), not(send(l_reusableList, jm_contains, [l_bottomLeftGeographicMapCellPosition]))), [
            do(send(l_reusableList, jm_add, [l_bottomLeftGeographicMapCellPosition]))], []),
        if(and(ne(l_bottomRightGeographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), not(send(l_reusableList, jm_contains, [l_bottomRightGeographicMapCellPosition]))), [
            do(send(l_reusableList, jm_add, [l_bottomRightGeographicMapCellPosition]))], []),
        ret(l_reusableList)]).

    
jmethod('JcLayerPartialCellPositionsUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLayerPartialCellPositionsUtil', 'instance'))]).

