% Generated Code Do Not Modify

jclass('JcBasicGroupItemsEntity', 'JcAbSqlBean', ['JcBasicGroupItemsEntityInterface'], [f_logUtil_BasicGroupItemsEntity = null, f_basicItemData = null, f_tableName_BasicGroupItemsEntity = null], [], 'org.allbinary.data.tables.user.commerce.inventory.item.groups', class).

jmethod('JcBasicGroupItemsEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcBasicGroupItemsEntity', s, jnew, [],
    [ret(alloc('JcBasicGroupItemsEntity', jinit_JcBasicGroupItemsEntity, [], false))]).

jmethod('JcBasicGroupItemsEntity', i, jinit_JcBasicGroupItemsEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcInventoryDbInitInfo', [])])),
        set(fld(this, f_logUtil_BasicGroupItemsEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_tableName_BasicGroupItemsEntity), "basicgroupeditems"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_BasicGroupItemsEntity)]))]).

    
jmethod('JcBasicGroupItemsEntity', i, jm_insert, [l_values],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_BasicGroupItemsEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(this, f_INSERT)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_BasicGroupItemsEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_INSERT), l_e]))], [])])], none)]).

    
jmethod('JcBasicGroupItemsEntity', i, jm_delete, [l_value],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [fld(fld(this, f_basicItemData), f_ID), l_value])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_BasicGroupItemsEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(fld(this, f_commonStrings), f_delete)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_BasicGroupItemsEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_delete), l_e]))], [])])], none)]).

    
jmethod('JcBasicGroupItemsEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)]), jm_append, [fld(this, f_tableName_BasicGroupItemsEntity)]), jm_append, [fld(fld(this, f_sqlStrings), f_START)]), jm_append, [fld(fld(this, f_basicItemData), f_ID)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [sf('JcBasicGroupItemData', 'ITEM_ONE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicGroupItemData', 'ITEM_TWO')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicGroupItemData', 'ITEM_THREE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicGroupItemData', 'ITEM_FOUR')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicGroupItemData', 'ITEM_FIVE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicGroupItemData', 'ITEM_SIX')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicGroupItemData', 'ITEM_SEVEN')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicGroupItemData', 'ITEM_EIGHT')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicGroupItemData', 'ITEM_NINE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicGroupItemData', 'ITEM_TEN')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)]), jm_append, [fld(fld(this, f_basicItemData), f_ID)]), jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcBasicGroupItemsEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcBasicGroupItemsEntity', i, jm_update, [l_updatedValues],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_updateWhere, [fld(fld(this, f_basicItemData), f_ID), send(l_updatedValues, jm_get, [fld(fld(this, f_basicItemData), f_ID)]), l_updatedValues]))]).

    
jmethod('JcBasicGroupItemsEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

