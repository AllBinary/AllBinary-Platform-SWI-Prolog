% Generated Code Do Not Modify

jclass('JcCellPositionFactory', 'JObject', [], [f_logUtil = null, f_NONE = null, f_cellPositionArray = null, f_columns = 0, f_rows = 0], ['SINGLETON' = null], 'org.allbinary.graphics', class).

jmethod('JcCellPositionFactory', s, jclinit, [],
    [nop,
        set(sf('JcCellPositionFactory', 'SINGLETON'), new('JcCellPositionFactory', []))]).

    
jmethod('JcCellPositionFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCellPositionFactory', 'SINGLETON'))]).

    
jmethod('JcCellPositionFactory', s, jnew, [],
    [ret(alloc('JcCellPositionFactory', jinit_JcCellPositionFactory, [], false))]).

jmethod('JcCellPositionFactory', i, jinit_JcCellPositionFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_NONE), new('JcCellPosition', [neg(i, 1), neg(i, 1), neg(i, 1), neg(i, 1)])),
        set(fld(this, f_cellPositionArray), newarr([0, 0], null))]).

    
jmethod('JcCellPositionFactory', i, jm_init, [l_columns, l_rows],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Init: columns: "])),
        do(send(l_stringBuffer, jm_appendint, [l_columns])),
        do(send(l_stringBuffer, jm_append, [" rows: "])),
        do(send(l_stringBuffer, jm_appendint, [l_rows])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(l_commonStrings, f_INIT)])),
        set(fld(this, f_cellPositionArray), newarr([l_columns, l_rows], null)),
        set(fld(this, f_columns), l_columns),
        set(fld(this, f_rows), l_rows),
        for([local(l_column, 0)], cmp(lt, l_column, l_columns), [do(pre(l_column, i, 1))], [
            for([local(l_row, 0)], cmp(lt, l_row, l_rows), [do(pre(l_row, i, 1))], [
                do(send(this, jm_createInstance, [l_column, l_row]))])])]).

    
jmethod('JcCellPositionFactory', i, jm_getInstanceColRow, [l_i_column, l_i_row],
    [nop,
        try([
            ret(idx(idx(fld(this, f_cellPositionArray), l_i_column), l_i_row))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [send(send(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, ["columns: "]), jm_appendint, [send(this, jm_getColumns, [])]), jm_append, [" rows: "]), jm_appendint, [send(this, jm_getRows, [])]), jm_append, [" col: "]), jm_appendint, [l_i_column]), jm_append, [" row: "]), jm_appendint, [l_i_row]), jm_toString, []), this, fld(l_commonStrings, f_GET_INSTANCE), l_e])),
            ret(fld(this, f_NONE))])], none)]).

    
jmethod('JcCellPositionFactory', i, jm_createInstance, [l_i_column, l_i_row],
    [nop,
        local(l_cellPositionCanBeNull, idx(idx(fld(this, f_cellPositionArray), l_i_column), l_i_row)),
        if(eq(l_cellPositionCanBeNull, null), [
            set(l_cellPositionCanBeNull, new('JcCellPosition', [l_i_column, l_i_row, fld(this, f_columns), fld(this, f_rows)])),
            set(idx(idx(fld(this, f_cellPositionArray), l_i_column), l_i_row), l_cellPositionCanBeNull)], []),
        ret(l_cellPositionCanBeNull)]).

    
jmethod('JcCellPositionFactory', i, jm_getColumns, [],
    [nop,
        ret(fld(this, f_columns))]).

    
jmethod('JcCellPositionFactory', i, jm_getRows, [],
    [nop,
        ret(fld(this, f_rows))]).

