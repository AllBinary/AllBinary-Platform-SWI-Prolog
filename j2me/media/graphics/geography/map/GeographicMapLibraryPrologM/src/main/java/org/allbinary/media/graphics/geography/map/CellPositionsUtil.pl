% Generated Code Do Not Modify

jclass('JcCellPositionsUtil', 'JObject', [], [f_reusableSingleThreadedSurroundingList = null, f_surroundArray = null], ['instance' = null], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcCellPositionsUtil', s, jclinit, [],
    [nop,
        set(sf('JcCellPositionsUtil', 'instance'), new('JcCellPositionsUtil', []))]).

jmethod('JcCellPositionsUtil', s, jnew, [],
    [ret(alloc('JcCellPositionsUtil', jinit_JcCellPositionsUtil, [], false))]).

jmethod('JcCellPositionsUtil', i, jinit_JcCellPositionsUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_reusableSingleThreadedSurroundingList), new('JcBasicArrayListS', [8])),
        set(fld(this, f_surroundArray), arr([arr([neg(i, 1), neg(i, 1)]), arr([0, neg(i, 1)]), arr([1, neg(i, 1)]), arr([neg(i, 1), 1]), arr([0, 1]), arr([1, 1]), arr([1, 0]), arr([neg(i, 1), 0])]))]).

    
jmethod('JcCellPositionsUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCellPositionsUtil', 'instance'))]).

    
jmethod('JcCellPositionsUtil', i, jm_getAll, [l_geographicMapInterface, l_topRightGeographicMapCellPosition, l_columns, l_rows, l_reusableList],
    [nop,
        do(send(l_reusableList, jm_clear, [])),
        local(l_geographicMapCellPositionFactory, send(l_geographicMapInterface, jm_getGeographicMapCellPositionFactory, [])),
        local(l_lastColumn, bin(i, add, send(l_topRightGeographicMapCellPosition, jm_getColumn, []), l_columns)),
        local(l_lastRow, bin(i, add, send(l_topRightGeographicMapCellPosition, jm_getRow, []), l_rows)),
        if(or(and(cmp(gt, l_columns, 1), cmp(gt, l_lastColumn, send(send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, []), jm_getColumns, []))), and(cmp(gt, l_rows, 1), cmp(gt, l_lastRow, send(send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, []), jm_getRows, [])))), [
            ret(l_reusableList)], []),
        for([local(l_rowIndex, 0)], cmp(lt, l_rowIndex, l_rows), [do(pre(l_rowIndex, i, 1))], [
            for([local(l_columnIndex, 0)], cmp(lt, l_columnIndex, l_columns), [do(pre(l_columnIndex, i, 1))], [
                local(l_geographicMapCellPosition, send(l_geographicMapCellPositionFactory, jm_getAt, [bin(i, add, send(l_topRightGeographicMapCellPosition, jm_getColumn, []), l_columnIndex), bin(i, add, send(l_topRightGeographicMapCellPosition, jm_getRow, []), l_rowIndex)])),
                do(send(l_reusableList, jm_add, [l_geographicMapCellPosition]))])]),
        ret(l_reusableList)]).

    
jmethod('JcCellPositionsUtil', i, jm_getAllSurrounding, [l_geographicMapInterface, l_occupyList, l_reusableList],
    [nop,
        do(send(l_reusableList, jm_clear, [])),
        for([local(l_index, bin(i, sub, send(l_occupyList, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_layerGeographicMapCellPosition, send(l_occupyList, jm_get, [l_index])),
            local(l_surroundingGeographicMapCellPositionList, send(this, jm_getAllSurroundingAt, [l_geographicMapInterface, l_layerGeographicMapCellPosition, fld(this, f_reusableSingleThreadedSurroundingList)])),
            for([local(l_index2, bin(i, sub, send(l_surroundingGeographicMapCellPositionList, jm_size, []), 1))], cmp(ge, l_index2, 0), [do(pre(l_index2, i, -1))], [
                local(l_geographicMapCellPosition, send(l_surroundingGeographicMapCellPositionList, jm_get, [l_index2])),
                if(and(not(send(l_reusableList, jm_contains, [l_geographicMapCellPosition])), not(send(l_occupyList, jm_contains, [l_geographicMapCellPosition]))), [
                    do(send(l_reusableList, jm_add, [l_geographicMapCellPosition]))], [])])]),
        ret(l_reusableList)]).

    
jmethod('JcCellPositionsUtil', i, jm_getAllSurroundingAt, [l_geographicMapInterface, l_layerGeographicMapCellPosition, l_reusableSurroundingList],
    [nop,
        do(send(l_reusableSurroundingList, jm_clear, [])),
        local(l_geographicMapCellPositionFactory, send(l_geographicMapInterface, jm_getGeographicMapCellPositionFactory, [])),
        local(l_tiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        local(l_row, 0),
        local(l_column, 0),
        for([local(l_index, 0)], cmp(lt, l_index, 8), [do(pre(l_index, i, 1))], [
            set(l_column, bin(i, add, send(l_layerGeographicMapCellPosition, jm_getColumn, []), idx(idx(fld(this, f_surroundArray), l_index), 0))),
            set(l_row, bin(i, add, send(l_layerGeographicMapCellPosition, jm_getRow, []), idx(idx(fld(this, f_surroundArray), l_index), 1))),
            if(send(l_tiledLayer, jm_isOnTileLayer, [l_column, l_row]), [
                local(l_geographicMapCellPosition, send(l_geographicMapCellPositionFactory, jm_getAt, [l_column, l_row])),
                do(send(l_reusableSurroundingList, jm_add, [l_geographicMapCellPosition]))], [])]),
        ret(l_reusableSurroundingList)]).

