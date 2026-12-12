% Generated Code Do Not Modify

jclass('JcBasicGeographicMapCellPositionFactory', 'JObject', [], [f_logUtil = null, f_geographicMapCellPositionArray = null, f_geographicMapInterface = null, f_geographicMapCellPositionFactoryInterface = null, f_columns = 0, f_rows = 0, f_tiledLayer = null], [], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcBasicGeographicMapCellPositionFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicGeographicMapCellPositionFactory', s, jnew, [l_geographicMapInterface],
    [ret(alloc('JcBasicGeographicMapCellPositionFactory', jinit_JcBasicGeographicMapCellPositionFactory, [l_geographicMapInterface], false))]).

jmethod('JcBasicGeographicMapCellPositionFactory', i, jinit_JcBasicGeographicMapCellPositionFactory, [l_geographicMapInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_geographicMapInterface), l_geographicMapInterface),
        set(fld(this, f_geographicMapCellPositionFactoryInterface), send(fld(this, f_geographicMapInterface), jm_getGeographicMapCellPositionFactoryInterface, [])),
        set(fld(this, f_tiledLayer), send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, [])),
        set(fld(this, f_columns), send(fld(this, f_tiledLayer), jm_getColumns, [])),
        set(fld(this, f_rows), send(fld(this, f_tiledLayer), jm_getRows, [])),
        set(fld(this, f_geographicMapCellPositionArray), newarr([fld(this, f_rows), fld(this, f_columns)], null)),
        do(send(this, jm_init, []))]).

    
jmethod('JcBasicGeographicMapCellPositionFactory', i, jm_init, [],
    [nop,
        local(l_tiledLayer, fld(this, f_tiledLayer)),
        local(l_columns, send(this, jm_getColumns, [])),
        local(l_rows, send(this, jm_getRows, [])),
        local(l_width, send(l_tiledLayer, jm_getCellWidth, [])),
        local(l_height, send(l_tiledLayer, jm_getCellHeight, [])),
        for([local(l_column, 0)], cmp(lt, l_column, l_columns), [do(pre(l_column, i, 1))], [
            for([local(l_row, 0)], cmp(lt, l_row, l_rows), [do(pre(l_row, i, 1))], [
                do(send(this, jm_createInstance, [l_column, l_row, l_width, l_height]))])])]).

    
jmethod('JcBasicGeographicMapCellPositionFactory', i, jm_visit, [l_geographicMapCelPositionFactoryInitVisitorInterface],
    [nop,
        local(l_tiledLayer, fld(this, f_tiledLayer)),
        local(l_columns, send(this, jm_getColumns, [])),
        local(l_rows, send(this, jm_getRows, [])),
        try([
            local(l_cellPosition, null),
            for([local(l_column, 0)], cmp(lt, l_column, l_columns), [do(pre(l_column, i, 1))], [
                for([local(l_row, 0)], cmp(lt, l_row, l_rows), [do(pre(l_row, i, 1))], [
                    set(l_cellPosition, send(this, jm_getAt, [l_column, l_row])),
                    do(send(l_geographicMapCelPositionFactoryInitVisitorInterface, jm_visit, [l_tiledLayer, l_cellPosition]))])])], [c(['JcException'], l_e, [
            local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(l_commonSeps, f_BRACKET_OPEN)]), jm_appendint, [l_rows]), jm_append, [fld(l_commonSeps, f_BRACKET_CLOSE)]), jm_append, [fld(l_commonSeps, f_BRACKET_OPEN)]), jm_appendint, [l_columns]), jm_append, [fld(l_commonSeps, f_BRACKET_CLOSE)]), jm_toString, []), this, "visit", l_e])),
            throw(l_e)])], none)]).

    
jmethod('JcBasicGeographicMapCellPositionFactory', i, jm_getAt, [l_i_column, l_i_row],
    [nop,
        ret(idx(idx(fld(this, f_geographicMapCellPositionArray), l_i_row), l_i_column))]).

    
jmethod('JcBasicGeographicMapCellPositionFactory', i, jm_getInstance, [l_anotherMapGeographicMapCellPosition],
    [nop,
        ret(send(this, jm_getAt, [send(l_anotherMapGeographicMapCellPosition, jm_getColumn, []), send(l_anotherMapGeographicMapCellPosition, jm_getRow, [])]))]).

    
jmethod('JcBasicGeographicMapCellPositionFactory', i, jm_createInstance, [l_i_column, l_i_row, l_width, l_height],
    [nop,
        local(l_cellPositionCanBeNull, idx(idx(fld(this, f_geographicMapCellPositionArray), l_i_row), l_i_column)),
        if(eq(l_cellPositionCanBeNull, null), [
            set(l_cellPositionCanBeNull, send(fld(this, f_geographicMapCellPositionFactoryInterface), jm_getInstance, [fld(this, f_geographicMapInterface), l_i_column, l_i_row, fld(this, f_columns), fld(this, f_rows), l_width, l_height])),
            set(idx(idx(fld(this, f_geographicMapCellPositionArray), l_i_row), l_i_column), l_cellPositionCanBeNull)], []),
        ret(l_cellPositionCanBeNull)]).

    
jmethod('JcBasicGeographicMapCellPositionFactory', i, jm_getColumns, [],
    [nop,
        ret(fld(this, f_columns))]).

    
jmethod('JcBasicGeographicMapCellPositionFactory', i, jm_getRows, [],
    [nop,
        ret(fld(this, f_rows))]).

