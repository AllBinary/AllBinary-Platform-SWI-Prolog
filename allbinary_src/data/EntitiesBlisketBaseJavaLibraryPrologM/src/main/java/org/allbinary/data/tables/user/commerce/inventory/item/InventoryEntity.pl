% Generated Code Do Not Modify

jclass('JcInventoryEntity', 'JcAbSqlBean', ['JcInventoryEntityInterface'], [f_logUtil_InventoryEntity = null, f_basicItemData = null, f_tableName_InventoryEntity = null], [], 'org.allbinary.data.tables.user.commerce.inventory.item', class).

jmethod('JcInventoryEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcInventoryEntity', s, jnew, [],
    [ret(alloc('JcInventoryEntity', jinit_JcInventoryEntity, [], false))]).

jmethod('JcInventoryEntity', i, jinit_JcInventoryEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcInventoryDbInitInfo', [])])),
        set(fld(this, f_logUtil_InventoryEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_tableName_InventoryEntity), "basicinventory"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_InventoryEntity)]))]).

    
jmethod('JcInventoryEntity', i, jm_insert, [l_values],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_InventoryEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(this, f_INSERT)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_InventoryEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_INSERT), l_e]))], [])])], none)]).

    
jmethod('JcInventoryEntity', i, jm_delete, [l_value],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [fld(fld(this, f_basicItemData), f_ID), l_value])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_InventoryEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(fld(this, f_commonStrings), f_delete)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_InventoryEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_delete), l_e]))], [])])], none)]).

    
jmethod('JcInventoryEntity', i, jm_getItems, [l_storeFrontInterface],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
            do(send(fld(this, f_logUtil_InventoryEntity), jm_putF, [cat(str("Getting Items For: "), str(send(l_storeFrontInterface, jm_getName, []))), this, "getItems"]))], []),
        local(l_itemVector, new('JcBasicArrayListD', [])),
        local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_itemHashMapVector, sup(this, 'JcAbSqlBean', jm_getRows, [l_keysAndValues])),
        local(l_size, send(l_itemHashMapVector, jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_itemHashMap, send(l_itemHashMapVector, jm_get, [l_i])),
            if(ne(l_itemHashMap, null), [
                local(l_category, send(l_itemHashMap, jm_get, [fld(fld(this, f_basicItemData), f_CATEGORY)])),
                if(and(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_category])), send(l_category, jm_startsWith, [send(l_storeFrontInterface, jm_getCategoryPath, [])])), [
                    do(send(l_itemVector, jm_add, [new('JcBasicItem', [l_itemHashMap])]))], [])], [])]),
        ret(l_itemVector)]).

    
jmethod('JcInventoryEntity', i, jm_getItem, [l_id],
    [nop,
        local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_keysAndValues, jm_put, [fld(fld(this, f_basicItemData), f_ID), l_id])),
        local(l_itemHashMap, sup(this, 'JcAbSqlBean', jm_getRow, [l_keysAndValues])),
        if(ne(l_itemHashMap, null), [
            ret(new('JcBasicItem', [l_itemHashMap]))], [
            ret(null)])]).

    
jmethod('JcInventoryEntity', i, jm_getWeight, [l_id],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_getField, [fld(fld(this, f_basicItemData), f_ID), l_id, fld(fld(this, f_basicItemData), f_WEIGHT)]))]).

    
jmethod('JcInventoryEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_tableName_InventoryEntity)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_START)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_ID)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_NUMBER)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_INBASKETS)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_WEIGHT)])),
        do(send(l_stringBuffer, jm_append, [" VARCHAR(20) NOT NULL,"])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_NEWORUSED)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_SUMMARY)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_DISTRIBUTOR)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_IDUSEDBYDISTRIBUTOR)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_PRODUCEDBY)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_PRODUCTIONDATE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_STARTPRODUCTIONDATE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_DESCRIPTION)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_KEYWORDS)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_CATEGORY)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_TYPE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_SMALLIMAGE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_MEDIUMIMAGE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_LARGEIMAGE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_PRICE)])),
        do(send(l_stringBuffer, jm_append, [" VARCHAR(20) NOT NULL,"])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_COMMENT)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_CUSTOMS)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_DOWNLOADS)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_GROUPS)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_OPTIONS)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_PERMISSIONS)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_SPECIALS)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_basicItemData), f_ID)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcInventoryEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcInventoryEntity', i, jm_update, [l_updatedValues],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_updateWhere, [fld(fld(this, f_basicItemData), f_ID), send(l_updatedValues, jm_get, [fld(fld(this, f_basicItemData), f_ID)]), l_updatedValues]))]).

    
jmethod('JcInventoryEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

    
jmethod('JcInventoryEntity', i, jm_deleteWhere, [l_key, l_value],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [l_key, l_value]))]).

