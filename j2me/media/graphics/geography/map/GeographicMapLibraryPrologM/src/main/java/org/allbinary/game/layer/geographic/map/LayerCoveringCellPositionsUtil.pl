% Generated Code Do Not Modify

jclass('JcLayerCoveringCellPositionsUtil', 'JObject', [], [f_cellPositionsUtil = null], ['instance' = null], 'org.allbinary.game.layer.geographic.map', class).

jmethod('JcLayerCoveringCellPositionsUtil', s, jclinit, [],
    [nop,
        set(sf('JcLayerCoveringCellPositionsUtil', 'instance'), new('JcLayerCoveringCellPositionsUtil', []))]).

jmethod('JcLayerCoveringCellPositionsUtil', s, jnew, [],
    [ret(alloc('JcLayerCoveringCellPositionsUtil', jinit_JcLayerCoveringCellPositionsUtil, [], false))]).

jmethod('JcLayerCoveringCellPositionsUtil', i, jinit_JcLayerCoveringCellPositionsUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_cellPositionsUtil), scall('JcCellPositionsUtil', jm_getInstance, []))]).

    
jmethod('JcLayerCoveringCellPositionsUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLayerCoveringCellPositionsUtil', 'instance'))]).

    
jmethod('JcLayerCoveringCellPositionsUtil', i, jm_getAllXY, [l_geographicMapInterface, l_layerInterface, l_x, l_y, l_reusableList],
    [nop,
        local(l_topLeftGeographicMapCellPosition, send(l_geographicMapInterface, jm_getCellPositionAtXY, [l_x, l_y])),
        ret(send(this, jm_getAll, [l_geographicMapInterface, l_topLeftGeographicMapCellPosition, l_layerInterface, l_reusableList]))]).

    
jmethod('JcLayerCoveringCellPositionsUtil', i, jm_getAll, [l_geographicMapInterface, l_topLeftGeographicMapCellPosition, l_layerInterface, l_reusableList],
    [nop,
        do(send(l_reusableList, jm_clear, [])),
        local(l_columns, bin(i, div, send(l_layerInterface, jm_getWidth, []), send(send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, []), jm_getCellWidth, []))),
        local(l_rows, bin(i, div, send(l_layerInterface, jm_getHeight, []), send(send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, []), jm_getCellHeight, []))),
        if(eq(l_columns, 0), [
            set(l_columns, 1)], []),
        if(eq(l_rows, 0), [
            set(l_rows, 1)], []),
        ret(send(fld(this, f_cellPositionsUtil), jm_getAll, [l_geographicMapInterface, l_topLeftGeographicMapCellPosition, l_columns, l_rows, l_reusableList]))]).

