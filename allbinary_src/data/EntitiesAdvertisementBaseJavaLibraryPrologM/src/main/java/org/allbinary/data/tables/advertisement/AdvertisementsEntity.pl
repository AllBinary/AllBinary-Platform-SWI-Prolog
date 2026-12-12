% Generated Code Do Not Modify

jclass('JcAdvertisementsEntity', 'JcAbSqlBean', ['JcAdvertisementsEntityInterface'], [f_logUtil_AdvertisementsEntity = null, f_tableName_AdvertisementsEntity = null, f__INDEX = null], [], 'org.allbinary.data.tables.advertisement', class).

jmethod('JcAdvertisementsEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcAdvertisementsEntity', s, jnew, [],
    [ret(alloc('JcAdvertisementsEntity', jinit_JcAdvertisementsEntity, [], false))]).

jmethod('JcAdvertisementsEntity', i, jinit_JcAdvertisementsEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcUserDbInitInfo', [])])),
        set(fld(this, f_logUtil_AdvertisementsEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tableName_AdvertisementsEntity), "advertisements"),
        set(fld(this, f__INDEX), "_index"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_AdvertisementsEntity)]))]).

    
jmethod('JcAdvertisementsEntity', i, jm_delete, [l_value],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [fld(scall('JcEntryData', jm_getInstance, []), f_ID), l_value])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AdvertisementsEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(fld(this, f_commonStrings), f_delete)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_AdvertisementsEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_delete), l_e]))], [])])], none)]).

    
jmethod('JcAdvertisementsEntity', i, jm_get, [l_storeName],
    [nop,
        local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_keysAndValues, jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), l_storeName])),
        local(l_hashMapVector, sup(this, 'JcAbSqlBean', jm_getRows, [l_keysAndValues])),
        local(l_vector, new('JcBasicArrayListD', [])),
        local(l_size, send(l_hashMapVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_hashMap, send(l_hashMapVector, jm_get, [l_index]))]),
        ret(l_vector)]).

    
jmethod('JcAdvertisementsEntity', i, jm_get, [l_storeName, l_advertismentName],
    [nop,
        local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_keysAndValues, jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), l_storeName])),
        do(send(l_keysAndValues, jm_put, [fld(scall('JcAdvertisementData', jm_getInstance, []), f_NAME), l_advertismentName])),
        local(l_hashMap, sup(this, 'JcAbSqlBean', jm_getRow, [l_keysAndValues])),
        ret(null)]).

    
jmethod('JcAdvertisementsEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_advertisementData, scall('JcAdvertisementData', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)])),
        do(send(send(send(send(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [send(this, jm_getTableName, [])]), jm_append, [fld(fld(this, f_sqlStrings), f_START)]), jm_append, [fld(l_advertisementData, f_NAME)]), jm_append, [fld(this, f__INDEX)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(l_advertisementData, f_NAME)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(l_advertisementData, f_DESCRIPTION)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(send(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [sf('JcDynamicObjectData', 'NAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)]), jm_append, [fld(l_advertisementData, f_NAME)]), jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcAdvertisementsEntity', i, jm_createTable, [],
    [nop,
        local(l_returnStr, sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])])),
        ret(l_returnStr)]).

    
jmethod('JcAdvertisementsEntity', i, jm_update, [l_updatedValues],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_updateWhere, [fld(scall('JcEntryData', jm_getInstance, []), f_ID), send(l_updatedValues, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_ID)]), l_updatedValues]))]).

    
jmethod('JcAdvertisementsEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

    
jmethod('JcAdvertisementsEntity', i, jm_insert, [l_values],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_insert, [l_values]))]).

