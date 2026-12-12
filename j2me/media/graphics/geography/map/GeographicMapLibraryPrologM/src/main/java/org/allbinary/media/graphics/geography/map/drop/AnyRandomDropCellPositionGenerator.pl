% Generated Code Do Not Modify

jclass('JcAnyRandomDropCellPositionGenerator', 'JcBaseDropCellPositionGenerator', [], [f_list = null, f_geographicMapInterface = null], [], 'org.allbinary.media.graphics.geography.map.drop', class).

jmethod('JcAnyRandomDropCellPositionGenerator', s, jclinit, [],
    [nop,
        do(scall('JcBaseDropCellPositionGenerator', jclinit, []))]).

jmethod('JcAnyRandomDropCellPositionGenerator', s, jnew, [],
    [ret(alloc('JcAnyRandomDropCellPositionGenerator', jinit_JcAnyRandomDropCellPositionGenerator, [], false))]).

jmethod('JcAnyRandomDropCellPositionGenerator', i, jinit_JcAnyRandomDropCellPositionGenerator, [],
    [do(nv(this, 'JcBaseDropCellPositionGenerator', jinit_JcBaseDropCellPositionGenerator, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_geographicMapInterface), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcAnyRandomDropCellPositionGenerator', i, jm_update, [l_allBinaryGameLayerManager, l_geographicMapInterface],
    [nop,
        if(any([and(ne(l_allBinaryGameLayerManager, null), not(inst(l_allBinaryGameLayerManager, 'JcAllBinaryGameLayerManager'))), and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap')))]), [ret(sup(this, 'JcBaseDropCellPositionGenerator', jm_update, [l_allBinaryGameLayerManager, l_geographicMapInterface]))], []),
        set(fld(this, f_geographicMapInterface), l_geographicMapInterface),
        local(l_basicGeographicMapCellPositionFactory, send(l_geographicMapInterface, jm_getGeographicMapCellPositionFactory, [])),
        local(l_randomFactory, scall('JcMyRandomFactory', jm_getInstance, [])),
        local(l_tiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        local(l_total, bin(i, mul, send(l_tiledLayer, jm_getColumns, []), send(l_tiledLayer, jm_getRows, []))),
        local(l_randomColumn, 0),
        local(l_randomRow, 0),
        local(l_geographicMapCellPosition, null),
        for([local(l_index, l_total)], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_randomColumn, send(l_randomFactory, jm_getAbsoluteNextInt, [send(l_tiledLayer, jm_getColumns, [])])),
            set(l_randomRow, send(l_randomFactory, jm_getAbsoluteNextInt, [send(l_tiledLayer, jm_getRows, [])])),
            set(l_geographicMapCellPosition, send(l_basicGeographicMapCellPositionFactory, jm_getAt, [l_randomColumn, l_randomRow])),
            if(send(this, jm_isDropAllowedAt, [l_geographicMapCellPosition]), [
                do(send(fld(this, f_list), jm_add, [l_geographicMapCellPosition]))], [])])]).

    
jmethod('JcAnyRandomDropCellPositionGenerator', i, jm_processTick, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBaseDropCellPositionGenerator', jm_processTick, [l_allBinaryLayerManager]))], [])]).

