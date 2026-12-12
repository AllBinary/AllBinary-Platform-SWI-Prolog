% Generated Code Do Not Modify

jclass('JcIdGeneratorEntity', 'JcAbSqlBean', ['JcIdGeneratorEntityInterface'], [f_logUtil_IdGeneratorEntity = null, f_tableName_IdGeneratorEntity = null, f_tableData = null, f_NAME = null, f_VALUE = null], [], 'org.allbinary.data.tables.generator', class).

jmethod('JcIdGeneratorEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcIdGeneratorEntity', s, jnew, [],
    [ret(alloc('JcIdGeneratorEntity', jinit_JcIdGeneratorEntity, [], false))]).

jmethod('JcIdGeneratorEntity', i, jinit_JcIdGeneratorEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcUserDbInitInfo', [])])),
        set(fld(this, f_logUtil_IdGeneratorEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tableName_IdGeneratorEntity), "idgenerator"),
        set(fld(this, f_NAME), "NAME"),
        set(fld(this, f_VALUE), "VALUE"),
        set(fld(this, f_tableData), send(send(send(send(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)]), jm_append, [fld(this, f_tableName_IdGeneratorEntity)]), jm_append, [fld(fld(this, f_sqlStrings), f_START)]), jm_append, [fld(this, f_NAME)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(this, f_VALUE)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)]), jm_append, [fld(this, f_NAME)]), jm_append, [fld(fld(this, f_sqlStrings), f_END)]), jm_toString, [])),
        do(sup(this, 'JcAbSqlBean', jm_setTableName, [fld(this, f_tableName_IdGeneratorEntity)]))]).

    
jmethod('JcIdGeneratorEntity', i, jm_get, [l_name],
    [nop,
        local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_keysAndValues, jm_put, [fld(this, f_NAME), l_name])),
        local(l_hashMap, sup(this, 'JcAbSqlBean', jm_getRow, [l_keysAndValues])),
        if(ne(send(send(l_hashMap, jm_get, [fld(this, f_NAME)]), jm_compareTo, [l_name]), 0), [
            throw(new('JcException', ["results do not match"]))], []),
        local(l_value, send(l_hashMap, jm_get, [fld(this, f_VALUE)])),
        ret(scall('JcLong', jm_parseLong, [l_value]))]).

    
jmethod('JcIdGeneratorEntity', i, jm_insert, [l_values],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_values])),
            do(send(fld(this, f_logUtil_IdGeneratorEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(this, f_INSERT)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_IdGeneratorEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_INSERT), l_e]))])], none)]).

    
jmethod('JcIdGeneratorEntity', i, jm_delete, [l_value],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [fld(this, f_NAME), l_value])),
            do(send(fld(this, f_logUtil_IdGeneratorEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(fld(this, f_commonStrings), f_delete)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_IdGeneratorEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_delete), l_e]))])], none)]).

    
jmethod('JcIdGeneratorEntity', i, jm_update, [l_name, l_value],
    [nop,
        local(l_map, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_map, jm_put, [fld(this, f_NAME), l_name])),
        do(send(l_map, jm_put, [fld(this, f_VALUE), send(l_value, jm_toString, [])])),
        do(send(this, jm_update, [l_map]))]).

    
jmethod('JcIdGeneratorEntity', i, jm_update, [l_hashMap],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_updateWhere, [fld(this, f_NAME), send(l_hashMap, jm_get, [fld(this, f_NAME)]), l_hashMap]))]).

    
jmethod('JcIdGeneratorEntity', i, jm_createTable, [],
    [nop,
        local(l_returnStr, sup(this, 'JcAbSqlBean', jm_createTable, [fld(this, f_tableData)])),
        ret(l_returnStr)]).

    
jmethod('JcIdGeneratorEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

    
jmethod('JcIdGeneratorEntity', i, jm_deleteWhere, [l_key, l_value],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [l_key, l_value]))]).

