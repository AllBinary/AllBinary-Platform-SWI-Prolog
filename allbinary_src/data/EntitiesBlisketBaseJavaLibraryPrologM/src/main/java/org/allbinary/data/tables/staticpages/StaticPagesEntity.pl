% Generated Code Do Not Modify

jclass('JcStaticPagesEntity', 'JcAbSqlBean', ['JcStaticPagesEntityInterface'], [f_logUtil_StaticPagesEntity = null, f_basicItemData = null, f_TABLENAME = null], [], 'org.allbinary.data.tables.staticpages', class).

jmethod('JcStaticPagesEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcStaticPagesEntity', s, jnew, [],
    [ret(alloc('JcStaticPagesEntity', jinit_JcStaticPagesEntity, [], false))]).

jmethod('JcStaticPagesEntity', i, jinit_JcStaticPagesEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcStaticPagesDbInitInfo', [])])),
        set(fld(this, f_logUtil_StaticPagesEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_TABLENAME), "staticpages"),
        do(send(this, jm_setTableName, [fld(this, f_TABLENAME)]))]).

    
jmethod('JcStaticPagesEntity', i, jm_insert, [l_values],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_StaticPagesEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(this, f_INSERT)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_StaticPagesEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_INSERT), l_e]))], [])])], none)]).

    
jmethod('JcStaticPagesEntity', i, jm_getFile, [l_store, l_keywords],
    [nop,
        local(l_whereHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_whereHashMap, jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), l_store])),
        do(send(l_whereHashMap, jm_put, [fld(fld(this, f_basicItemData), f_KEYWORDS), l_keywords])),
        local(l_file, sup(this, 'JcAbSqlBean', jm_getField, [l_whereHashMap, sf('JcSearchData', 'PAGE')])),
        ret(l_file)]).

    
jmethod('JcStaticPagesEntity', i, jm_delete, [l_keywords],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [fld(fld(this, f_basicItemData), f_KEYWORDS), l_keywords]))]).

    
jmethod('JcStaticPagesEntity', i, jm_dropTable, [],
    [nop,
        local(l_returnStr, sup(this, 'JcAbSqlBean', jm_dropTable, [])),
        ret(l_returnStr)]).

    
jmethod('JcStaticPagesEntity', i, jm_update, [l_updatedValues],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_updateWhere, [fld(fld(this, f_basicItemData), f_KEYWORDS), send(l_updatedValues, jm_get, [fld(fld(this, f_basicItemData), f_KEYWORDS)]), l_updatedValues]))]).

    
jmethod('JcStaticPagesEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)]), jm_append, [fld(this, f_TABLENAME)]), jm_append, [fld(fld(this, f_sqlStrings), f_START)]), jm_append, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_SIXTY_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(fld(this, f_basicItemData), f_KEYWORDS)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcSearchData', 'PAGE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)]), jm_append, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COMMA_SEP)]), jm_append, [fld(fld(this, f_basicItemData), f_KEYWORDS)]), jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcStaticPagesEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

