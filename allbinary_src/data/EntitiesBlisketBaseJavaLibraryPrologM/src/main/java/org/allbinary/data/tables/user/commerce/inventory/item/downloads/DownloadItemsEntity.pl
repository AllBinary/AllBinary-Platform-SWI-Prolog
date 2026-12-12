% Generated Code Do Not Modify

jclass('JcDownloadItemsEntity', 'JcAbSqlBean', ['JcDownloadItemsEntityInterface'], [f_logUtil_DownloadItemsEntity = null, f_basicItemData = null, f_tableName_DownloadItemsEntity = null], [], 'org.allbinary.data.tables.user.commerce.inventory.item.downloads', class).

jmethod('JcDownloadItemsEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcDownloadItemsEntity', s, jnew, [],
    [ret(alloc('JcDownloadItemsEntity', jinit_JcDownloadItemsEntity, [], false))]).

jmethod('JcDownloadItemsEntity', i, jinit_JcDownloadItemsEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcInventoryDbInitInfo', [])])),
        set(fld(this, f_logUtil_DownloadItemsEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_tableName_DownloadItemsEntity), "downloaditems"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_DownloadItemsEntity)]))]).

    
jmethod('JcDownloadItemsEntity', i, jm_insert, [l_values],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_DownloadItemsEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(this, f_INSERT)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_DownloadItemsEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_INSERT), l_e]))], [])])], none)]).

    
jmethod('JcDownloadItemsEntity', i, jm_delete, [l_value],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [sf('JcDownloadItemData', 'ID'), l_value])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_DownloadItemsEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(fld(this, f_commonStrings), f_delete)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_DownloadItemsEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_delete), l_e]))], [])])], none)]).

    
jmethod('JcDownloadItemsEntity', i, jm_update, [l_updatedValues],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_updateWhere, [sf('JcDownloadItemData', 'ID'), send(l_updatedValues, jm_get, [sf('JcDownloadItemData', 'ID')]), l_updatedValues]))]).

    
jmethod('JcDownloadItemsEntity', i, jm_getForItem, [l_id],
    [nop,
        local(l_returnVector, new('JcBasicArrayListD', [])),
        local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_keysAndValues, jm_put, [fld(fld(this, f_basicItemData), f_ID), l_id])),
        local(l_vector, sup(this, 'JcAbSqlBean', jm_getRows, [l_keysAndValues])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_hashMap, send(l_vector, jm_get, [l_index])),
            do(send(l_returnVector, jm_add, [new('JcDownloadableItem', [l_hashMap])]))]),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
            do(send(fld(this, f_logUtil_DownloadItemsEntity), jm_putF, [cat(str("Found: "), str(l_size)), this, "getForItem"]))], []),
        ret(l_returnVector)]).

    
jmethod('JcDownloadItemsEntity', i, jm_getForItem, [l_id, l_downloadItemId],
    [nop,
        local(l_returnVector, new('JcBasicArrayListD', [])),
        local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_keysAndValues, jm_put, [fld(fld(this, f_basicItemData), f_ID), l_id])),
        do(send(l_keysAndValues, jm_put, [sf('JcDownloadItemData', 'ID'), l_downloadItemId])),
        local(l_vector, sup(this, 'JcAbSqlBean', jm_getRows, [l_keysAndValues])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_hashMap, send(l_vector, jm_get, [l_index])),
            do(send(l_returnVector, jm_add, [new('JcDownloadableItem', [l_hashMap])]))]),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
            do(send(fld(this, f_logUtil_DownloadItemsEntity), jm_putF, [cat(str("Found: "), str(l_size)), this, "getForItem"]))], []),
        ret(l_returnVector)]).

    
jmethod('JcDownloadItemsEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)]), jm_append, [fld(this, f_tableName_DownloadItemsEntity)]), jm_append, [fld(fld(this, f_sqlStrings), f_START)]), jm_append, [sf('JcDownloadItemData', 'ID')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(fld(this, f_basicItemData), f_ID)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcDownloadItemData', 'SPECIAL_NAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcDownloadItemData', 'VERSION')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcDownloadItemData', 'CHANGES')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)]), jm_append, [sf('JcDownloadItemData', 'SYSTEM')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcDownloadItemData', 'PLATFORM')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcDownloadItemData', 'LICENSE_FILE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [sf('JcDownloadItemData', 'FILE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcDownloadItemData', 'SIZE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [sf('JcDownloadItemData', 'VALID_TIME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [sf('JcDownloadItemData', 'RETRIES')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)]), jm_append, [sf('JcDownloadItemData', 'ID')]), jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcDownloadItemsEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcDownloadItemsEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

