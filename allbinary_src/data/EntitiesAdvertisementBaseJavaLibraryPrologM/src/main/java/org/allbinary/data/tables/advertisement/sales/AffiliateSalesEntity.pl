% Generated Code Do Not Modify

jclass('JcAffiliateSalesEntity', 'JcAbSqlBean', ['JcAffiliateSalesEntityInterface'], [f_logUtil_AffiliateSalesEntity = null, f_tableName_AffiliateSalesEntity = null], [], 'org.allbinary.data.tables.advertisement.sales', class).

jmethod('JcAffiliateSalesEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcAffiliateSalesEntity', s, jnew, [],
    [ret(alloc('JcAffiliateSalesEntity', jinit_JcAffiliateSalesEntity, [], false))]).

jmethod('JcAffiliateSalesEntity', i, jinit_JcAffiliateSalesEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcUserDbInitInfo', [])])),
        set(fld(this, f_logUtil_AffiliateSalesEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tableName_AffiliateSalesEntity), "affiliate"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_AffiliateSalesEntity)]))]).

    
jmethod('JcAffiliateSalesEntity', i, jm_delete, [l_value],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), l_value])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AffiliateSalesEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(fld(this, f_commonStrings), f_delete)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AffiliateSalesEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_delete), l_e]))], [])])], none)]).

    
jmethod('JcAffiliateSalesEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_entryData, scall('JcEntryData', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_START)])),
        do(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [fld(l_entryData, f_ID)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcGroupData', 'NAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcDynamicObjectData', 'NAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(l_entryData, f_TIMECREATED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(l_entryData, f_LASTMODIFIED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)]), jm_append, [fld(l_entryData, f_ID)]), jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcAffiliateSalesEntity', i, jm_createTable, [],
    [nop,
        local(l_returnStr, sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])])),
        ret(l_returnStr)]).

    
jmethod('JcAffiliateSalesEntity', i, jm_update, [l_updatedValues],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_updateWhere, [fld(scall('JcEntryData', jm_getInstance, []), f_ID), send(l_updatedValues, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_ID)]), l_updatedValues]))]).

    
jmethod('JcAffiliateSalesEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

    
jmethod('JcAffiliateSalesEntity', i, jm_insert, [l_values],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_insert, [l_values]))]).

