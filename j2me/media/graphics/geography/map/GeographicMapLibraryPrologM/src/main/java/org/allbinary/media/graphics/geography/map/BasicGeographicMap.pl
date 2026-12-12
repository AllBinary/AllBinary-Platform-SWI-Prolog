% Generated Code Do Not Modify

jclass('JcBasicGeographicMap', 'JcSimpleGeographicMap', ['JcGeographicMapInterface'], [f_mathUtil = null, f_geographicMapCellPositionFactory = null, f_geographicMapCellPositionFactoryInterface = null, f_geographicMapCellTypeFactory_BasicGeographicMap = null], ['NULL_BASIC_GEOGRAPHIC_MAP_ARRAY' = null], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcBasicGeographicMap', s, jclinit, [],
    [nop,
        do(scall('JcSimpleGeographicMap', jclinit, [])),
        set(sf('JcBasicGeographicMap', 'NULL_BASIC_GEOGRAPHIC_MAP_ARRAY'), newarr([0], null))]).

    
jmethod('JcBasicGeographicMap', s, jnew, [l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory],
    [ret(alloc('JcBasicGeographicMap', jinit_JcBasicGeographicMap, [l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory], false))]).

jmethod('JcBasicGeographicMap', i, jinit_JcBasicGeographicMap, [l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory],
    [nop,
        do(nv(this, 'JcSimpleGeographicMap', jinit_JcSimpleGeographicMap, [l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor])),
        set(fld(this, f_mathUtil), scall('JcMathUtil', jm_getInstance, [])),
        set(fld(this, f_geographicMapCellPositionFactoryInterface), l_geographicMapCellPositionFactoryInterface),
        set(fld(this, f_geographicMapCellPositionFactory), send(l_geographicMapCellPositionBaseFactory, jm_getInstance, [this])),
        set(fld(this, f_geographicMapCellTypeFactory_BasicGeographicMap), l_geographicMapCellTypeFactory)]).

    
jmethod('JcBasicGeographicMap', i, jm_getCellPosition, [l_direction, l_oldGeographicMapCellPosition],
    [nop,
        switch(l_direction, [
        g([0], false, [
                ret(send(fld(this, f_geographicMapCellPositionFactory), jm_getAt, [bin(i, sub, send(l_oldGeographicMapCellPosition, jm_getColumn, []), 1), send(l_oldGeographicMapCellPosition, jm_getRow, [])]))]),
        g([1], false, [
                ret(send(fld(this, f_geographicMapCellPositionFactory), jm_getAt, [bin(i, add, send(l_oldGeographicMapCellPosition, jm_getColumn, []), 1), send(l_oldGeographicMapCellPosition, jm_getRow, [])]))]),
        g([2], false, [
                ret(send(fld(this, f_geographicMapCellPositionFactory), jm_getAt, [send(l_oldGeographicMapCellPosition, jm_getColumn, []), bin(i, sub, send(l_oldGeographicMapCellPosition, jm_getRow, []), 1)]))]),
        g([3], false, [
                ret(send(fld(this, f_geographicMapCellPositionFactory), jm_getAt, [send(l_oldGeographicMapCellPosition, jm_getColumn, []), bin(i, add, send(l_oldGeographicMapCellPosition, jm_getRow, []), 1)]))]),
        g([], true, [
                throw(new('JcException', ["Only Four Directions"]))])])]).

    
jmethod('JcBasicGeographicMap', i, jm_getCellPositionNoThrow, [l_direction, l_oldGeographicMapCellPosition],
    [nop,
        switch(l_direction, [
        g([0], false, [
                if(cmp(ge, bin(i, sub, send(l_oldGeographicMapCellPosition, jm_getColumn, []), 1), 0), [
                    ret(send(fld(this, f_geographicMapCellPositionFactory), jm_getAt, [bin(i, sub, send(l_oldGeographicMapCellPosition, jm_getColumn, []), 1), send(l_oldGeographicMapCellPosition, jm_getRow, [])]))], [
                    ret(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))])]),
        g([1], false, [
                if(cmp(lt, bin(i, add, send(l_oldGeographicMapCellPosition, jm_getColumn, []), 1), send(send(this, jm_getAllBinaryTiledLayer, []), jm_getColumns, [])), [
                    ret(send(fld(this, f_geographicMapCellPositionFactory), jm_getAt, [bin(i, add, send(l_oldGeographicMapCellPosition, jm_getColumn, []), 1), send(l_oldGeographicMapCellPosition, jm_getRow, [])]))], [
                    ret(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))])]),
        g([2], false, [
                if(cmp(ge, bin(i, sub, send(l_oldGeographicMapCellPosition, jm_getRow, []), 1), 0), [
                    ret(send(fld(this, f_geographicMapCellPositionFactory), jm_getAt, [send(l_oldGeographicMapCellPosition, jm_getColumn, []), bin(i, sub, send(l_oldGeographicMapCellPosition, jm_getRow, []), 1)]))], [
                    ret(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))])]),
        g([3], false, [
                if(cmp(lt, bin(i, add, send(l_oldGeographicMapCellPosition, jm_getRow, []), 1), send(send(this, jm_getAllBinaryTiledLayer, []), jm_getRows, [])), [
                    ret(send(fld(this, f_geographicMapCellPositionFactory), jm_getAt, [send(l_oldGeographicMapCellPosition, jm_getColumn, []), bin(i, add, send(l_oldGeographicMapCellPosition, jm_getRow, []), 1)]))], [
                    ret(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))])]),
        g([], true, [
                ret(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))])])]).

    
jmethod('JcBasicGeographicMap', i, jm_isOfFourDirections, [l_oldGeographicMapCellPosition, l_newGeographicMapCellPosition],
    [nop,
        for([local(l_index, 0)], cmp(lt, l_index, 4), [do(pre(l_index, i, 1))], [
            if(eq(l_newGeographicMapCellPosition, send(this, jm_getCellPositionNoThrow, [l_index, l_oldGeographicMapCellPosition])), [
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcBasicGeographicMap', i, jm_getCellPositionAtXY, [l_x, l_y],
    [nop,
        local(l_allBinaryTiledLayer, send(this, jm_getAllBinaryTiledLayer, [])),
        local(l_i_column, send(fld(this, f_mathUtil), jm_abs, [bin(i, div, l_x, send(l_allBinaryTiledLayer, jm_getCellHeight, []))])),
        local(l_i_row, send(fld(this, f_mathUtil), jm_abs, [bin(i, div, l_y, send(l_allBinaryTiledLayer, jm_getCellWidth, []))])),
        ret(send(fld(this, f_geographicMapCellPositionFactory), jm_getAt, [l_i_column, l_i_row]))]).

    
jmethod('JcBasicGeographicMap', i, jm_getCellPositionAtXYNoThrow, [l_x, l_y],
    [nop,
        local(l_allBinaryTiledLayer, send(this, jm_getAllBinaryTiledLayer, [])),
        local(l_i_column, send(fld(this, f_mathUtil), jm_abs, [bin(i, div, l_x, send(l_allBinaryTiledLayer, jm_getCellHeight, []))])),
        local(l_i_row, send(fld(this, f_mathUtil), jm_abs, [bin(i, div, l_y, send(l_allBinaryTiledLayer, jm_getCellWidth, []))])),
        if(and(cmp(gt, send(l_allBinaryTiledLayer, jm_getColumns, []), l_i_column), cmp(gt, send(l_allBinaryTiledLayer, jm_getRows, []), l_i_row)), [
            try([
                ret(send(fld(this, f_geographicMapCellPositionFactory), jm_getAt, [l_i_column, l_i_row]))], [c(['JcException'], l_e, [
                ret(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))])], none)], [
            ret(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))])]).

    
jmethod('JcBasicGeographicMap', i, jm_isOnMap, [l_geographicMapCellPosition],
    [nop,
        local(l_allBinaryTiledLayer, send(this, jm_getAllBinaryTiledLayer, [])),
        local(l_i_column, send(l_geographicMapCellPosition, jm_getColumn, [])),
        local(l_i_row, send(l_geographicMapCellPosition, jm_getRow, [])),
        if(and(cmp(gt, send(l_allBinaryTiledLayer, jm_getColumns, []), l_i_column), cmp(gt, send(l_allBinaryTiledLayer, jm_getRows, []), l_i_row)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcBasicGeographicMap', i, jm_getCellPositionAtNoThrow, [l_x, l_y, l_x2, l_y2, l_geographicMapCellPositionList],
    [nop,
        do(send(l_geographicMapCellPositionList, jm_clear, [])),
        local(l_allBinaryTiledLayer, send(this, jm_getAllBinaryTiledLayer, [])),
        local(l_i_columnMin, send(fld(this, f_mathUtil), jm_abs, [bin(i, div, l_x, send(l_allBinaryTiledLayer, jm_getCellHeight, []))])),
        local(l_i_rowMin, send(fld(this, f_mathUtil), jm_abs, [bin(i, div, l_y, send(l_allBinaryTiledLayer, jm_getCellWidth, []))])),
        local(l_i_columnMax, bin(i, add, send(fld(this, f_mathUtil), jm_abs, [bin(i, div, l_x2, send(l_allBinaryTiledLayer, jm_getCellHeight, []))]), 1)),
        local(l_i_rowMax, bin(i, add, send(fld(this, f_mathUtil), jm_abs, [bin(i, div, l_y2, send(l_allBinaryTiledLayer, jm_getCellWidth, []))]), 1)),
        for([local(l_columnIndex, l_i_columnMin)], cmp(lt, l_columnIndex, l_i_columnMax), [do(pre(l_columnIndex, i, 1))], [
            for([local(l_rowIndex, l_i_rowMin)], cmp(lt, l_rowIndex, l_i_rowMax), [do(pre(l_rowIndex, i, 1))], [
                if(and(cmp(gt, send(l_allBinaryTiledLayer, jm_getColumns, []), l_columnIndex), cmp(gt, send(l_allBinaryTiledLayer, jm_getRows, []), l_rowIndex)), [
                    do(send(l_geographicMapCellPositionList, jm_add, [send(fld(this, f_geographicMapCellPositionFactory), jm_getAt, [l_columnIndex, l_rowIndex])]))], [])])]),
        ret(l_geographicMapCellPositionList)]).

    
jmethod('JcBasicGeographicMap', i, jm_getCellPositionsAt, [l_layer, l_currentCellPositionArray, l_cellPositionArray],
    [nop,
        local(l_hasChanged, false),
        local(l_size, alen(l_cellPositionArray)),
        local(l_size2, alen(idx(l_cellPositionArray, 0))),
        local(l_xPortion, bin(i, div, send(l_layer, jm_getXP, []), bin(i, sub, l_size, 1))),
        local(l_yPortion, bin(i, div, send(l_layer, jm_getYP, []), bin(i, sub, l_size, 1))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            for([local(l_index2, 0)], cmp(lt, l_index2, l_size2), [do(pre(l_index2, i, 1))], [
                local(l_x, bin(i, mul, l_xPortion, l_index)),
                local(l_y, bin(i, mul, l_yPortion, l_index)),
                set(idx(idx(l_cellPositionArray, l_index), l_index2), send(this, jm_getCellPositionAtXY, [l_x, l_y])),
                if(ne(idx(idx(l_currentCellPositionArray, l_index), l_index2), idx(idx(l_cellPositionArray, l_index), l_index2)), [
                    set(l_hasChanged, true)], [])])]),
        ret(l_hasChanged)]).

    
jmethod('JcBasicGeographicMap', i, jm_getCellTypeAtXY, [l_x, l_y],
    [nop,
        local(l_cellPosition, send(this, jm_getCellPositionAtXY, [l_x, l_y])),
        ret(send(this, jm_getCellTypeAt, [l_cellPosition]))]).

    
jmethod('JcBasicGeographicMap', i, jm_getGeographicMapCellPositionFactory, [],
    [nop,
        ret(fld(this, f_geographicMapCellPositionFactory))]).

    
jmethod('JcBasicGeographicMap', i, jm_getGeographicMapCellPositionFactoryInterface, [],
    [nop,
        ret(fld(this, f_geographicMapCellPositionFactoryInterface))]).

    
jmethod('JcBasicGeographicMap', i, jm_getGeographicMapCellTypeFactory, [],
    [nop,
        ret(fld(this, f_geographicMapCellTypeFactory_BasicGeographicMap))]).

    
jmethod('JcBasicGeographicMap', i, jm_getId, [],
    [nop,
        ret(sup(this, 'JcSimpleGeographicMap', jm_getId, []))]).

    
jmethod('JcBasicGeographicMap', i, jm_getName, [],
    [nop,
        ret(sup(this, 'JcSimpleGeographicMap', jm_getName, []))]).

    
jmethod('JcBasicGeographicMap', i, jm_reset, [],
    [nop,
        do(sup(this, 'JcSimpleGeographicMap', jm_reset, []))]).

    
jmethod('JcBasicGeographicMap', i, jm_getAllBinaryTiledLayer, [],
    [nop,
        ret(sup(this, 'JcSimpleGeographicMap', jm_getAllBinaryTiledLayer, []))]).

    
jmethod('JcBasicGeographicMap', i, jm_getCellTypeFromMapCellTypeInt, [l_cellTypeId],
    [nop,
        ret(sup(this, 'JcSimpleGeographicMap', jm_getCellTypeFromMapCellTypeInt, [l_cellTypeId]))]).

    
jmethod('JcBasicGeographicMap', i, jm_getCellTypeAt, [l_cellPosition],
    [nop,
        if(any([and(ne(l_cellPosition, null), not(inst(l_cellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcSimpleGeographicMap', jm_getCellTypeAt, [l_cellPosition]))], []),
        ret(sup(this, 'JcSimpleGeographicMap', jm_getCellTypeAt, [l_cellPosition]))]).

    
jmethod('JcBasicGeographicMap', i, jm_getForegroundBasicColor, [],
    [nop,
        ret(sup(this, 'JcSimpleGeographicMap', jm_getForegroundBasicColor, []))]).

    
jmethod('JcBasicGeographicMap', i, jm_getBackgroundBasicColor, [],
    [nop,
        ret(sup(this, 'JcSimpleGeographicMap', jm_getBackgroundBasicColor, []))]).

