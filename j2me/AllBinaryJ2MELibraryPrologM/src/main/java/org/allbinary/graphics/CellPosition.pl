% Generated Code Do Not Modify

jclass('JcCellPosition', 'JcV', [], [f_id = 0, f_column = 0, f_row = 0], [], 'org.allbinary.graphics', class).

jmethod('JcCellPosition', s, jclinit, [],
    [nop,
        do(scall('JcV', jclinit, []))]).

    
jmethod('JcCellPosition', s, jnew, [l_column, l_row, l_columns, l_rows],
    [ret(alloc('JcCellPosition', jinit_JcCellPosition, [l_column, l_row, l_columns, l_rows], false))]).

jmethod('JcCellPosition', i, jinit_JcCellPosition, [l_column, l_row, l_columns, l_rows],
    [nop,
        do(nv(this, 'JcV', jinit_JcV, [])),
        set(fld(this, f_column), l_column),
        set(fld(this, f_row), l_row),
        set(fld(this, f_id), bin(i, add, bin(i, mul, l_row, l_columns), l_column))]).

    
jmethod('JcCellPosition', i, jm_getColumn, [],
    [nop,
        ret(fld(this, f_column))]).

    
jmethod('JcCellPosition', i, jm_getRow, [],
    [nop,
        ret(fld(this, f_row))]).

    
jmethod('JcCellPosition', i, jm_toString, [],
    [nop,
        ret(scall('JcCellPosition', jm_toStringColRow, [send(this, jm_getColumn, []), send(this, jm_getRow, [])]))]).

    
jmethod('JcCellPosition', s, jm_toStringCellPosition, [l_basicGeographicMapCellPosition],
    [nop,
        ret(scall('JcCellPosition', jm_toStringColRow, [send(l_basicGeographicMapCellPosition, jm_getColumn, []), send(l_basicGeographicMapCellPosition, jm_getRow, [])]))]).

    
jmethod('JcCellPosition', s, jm_toStringColRow, [l_i_column, l_i_row],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_PARENTHESIS_OPEN)])),
        do(send(l_stringBuffer, jm_appendint, [l_i_column])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_COMMA)])),
        do(send(l_stringBuffer, jm_appendint, [l_i_row])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_PARENTHESIS_CLOSE)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcCellPosition', i, jm_getId, [],
    [nop,
        ret(fld(this, f_id))]).

