% Generated Code Do Not Modify

jclass('JcBasicOptionItemsEntity', 'JcAbSqlBean', ['JcBasicOptionItemsEntityInterface'], [f_logUtil_BasicOptionItemsEntity = null, f_basicItemData = null, f_tableName_BasicOptionItemsEntity = null], [], 'org.allbinary.data.tables.user.commerce.inventory.item.options', class).

jmethod('JcBasicOptionItemsEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcBasicOptionItemsEntity', s, jnew, [],
    [ret(alloc('JcBasicOptionItemsEntity', jinit_JcBasicOptionItemsEntity, [], false))]).

jmethod('JcBasicOptionItemsEntity', i, jinit_JcBasicOptionItemsEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcInventoryDbInitInfo', [])])),
        set(fld(this, f_logUtil_BasicOptionItemsEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_tableName_BasicOptionItemsEntity), "basicoptionitems"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_BasicOptionItemsEntity)]))]).

    
jmethod('JcBasicOptionItemsEntity', i, jm_insert, [l_values],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_BasicOptionItemsEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(this, f_INSERT)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_BasicOptionItemsEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_INSERT), l_e]))], [])])], none)]).

    
jmethod('JcBasicOptionItemsEntity', i, jm_delete, [l_value],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [fld(fld(this, f_basicItemData), f_ID), l_value])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_BasicOptionItemsEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(fld(this, f_commonStrings), f_delete)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_BasicOptionItemsEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_delete), l_e]))], [])])], none)]).

    
jmethod('JcBasicOptionItemsEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(send(send(send(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)]), jm_append, [fld(this, f_tableName_BasicOptionItemsEntity)]), jm_append, [fld(fld(this, f_sqlStrings), f_START)]), jm_append, [fld(fld(this, f_basicItemData), f_ID)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(send(send(send(send(send(l_stringBuffer, jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_TITLE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'DEFAULT_OPTION_ITEM')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'DEFAULT_OPTION_VALUE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_ONE_ITEM')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_ONE_VALUE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_TWO_ITEM')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_TWO_VALUE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_THREE_ITEM')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_THREE_VALUE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_FOUR_ITEM')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_FOUR_VALUE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_FIVE_ITEM')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_FIVE_VALUE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_SIX_ITEM')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_SIX_VALUE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_SEVEN_ITEM')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_SEVEN_VALUE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_EIGHT_ITEM')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_EIGHT_VALUE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_NINE_ITEM')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [sf('JcBasicOptionItemData', 'OPTION_ONE_NINE_VALUE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)]), jm_append, [fld(fld(this, f_basicItemData), f_ID)]), jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcBasicOptionItemsEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcBasicOptionItemsEntity', i, jm_update, [l_updatedValues],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_updateWhere, [fld(fld(this, f_basicItemData), f_ID), send(l_updatedValues, jm_get, [fld(fld(this, f_basicItemData), f_ID)]), l_updatedValues]))]).

    
jmethod('JcBasicOptionItemsEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

