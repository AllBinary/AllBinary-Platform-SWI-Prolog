% Generated Code Do Not Modify

jclass('JcQuoteRequestEntity', 'JcAbSqlBean', ['JcQuoteRequestEntityInterface'], [f_logUtil_QuoteRequestEntity = null, f_tableName_QuoteRequestEntity = null], [], 'org.allbinary.data.tables.user.quoterequest', class).

jmethod('JcQuoteRequestEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcQuoteRequestEntity', s, jnew, [],
    [ret(alloc('JcQuoteRequestEntity', jinit_JcQuoteRequestEntity, [], false))]).

jmethod('JcQuoteRequestEntity', i, jinit_JcQuoteRequestEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcUserDbInitInfo', [])])),
        set(fld(this, f_logUtil_QuoteRequestEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tableName_QuoteRequestEntity), "quoterequest"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_QuoteRequestEntity)]))]).

    
jmethod('JcQuoteRequestEntity', i, jm_insert, [l_values],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_QuoteRequestEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, fld(this, f_INSERT)]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_QuoteRequestEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(this, f_INSERT), l_e]))], [])])], none)]).

    
jmethod('JcQuoteRequestEntity', i, jm_get, [l_userName, l_id],
    [nop,
        local(l_row, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_row, jm_put, [sf('JcUserData', 'USERNAME'), l_userName])),
        do(send(l_row, jm_put, [fld(scall('JcQuoteRequestData', jm_getInstance, []), f_ID), str(l_id)])),
        local(l_quoteRequestHashMap, sup(this, 'JcAbSqlBean', jm_getRow, [l_row])),
        if(ne(l_quoteRequestHashMap, null), [
            ret(new('JcQuoteRequest', [l_quoteRequestHashMap]))], [
            ret(null)])]).

    
jmethod('JcQuoteRequestEntity', i, jm_getIds, [l_userName],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_getColumnWhere, [fld(scall('JcQuoteRequestData', jm_getInstance, []), f_ID), sf('JcUserData', 'USERNAME'), l_userName]))]).

    
jmethod('JcQuoteRequestEntity', i, jm_deleteWhere, [l_key, l_value],
    [nop,
        try([
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [l_key, l_value])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_QuoteRequestEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "deleteWhere"]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_QuoteRequestEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "deleteWhere", l_e]))], [])])], none)]).

    
jmethod('JcQuoteRequestEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_quoteRequestData, scall('JcQuoteRequestData', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(send(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)]), jm_append, [fld(this, f_tableName_QuoteRequestEntity)]), jm_append, [fld(fld(this, f_sqlStrings), f_START)])),
        do(send(send(l_stringBuffer, jm_append, [fld(l_quoteRequestData, f_ID)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcUserData', 'USERNAME')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_quoteRequestData, f_PROJECT_INFO)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_quoteRequestData, f_CUSTOMER_COMMENTS)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_quoteRequestData, f_BUDGET)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_quoteRequestData, f_TIMEFRAME)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(l_quoteRequestData, f_COMMENTS)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)])),
        do(send(l_stringBuffer, jm_append, [fld(l_quoteRequestData, f_ID)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcQuoteRequestEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcQuoteRequestEntity', i, jm_dropTable, [],
    [nop,
        local(l_result, rt(newString, [sup(this, 'JcAbSqlBean', jm_dropTable, [])])),
        ret(l_result)]).

    
jmethod('JcQuoteRequestEntity', i, jm_update, [l_userName, l_updatedValues],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_updateWhere, [sf('JcUserData', 'USERNAME'), l_userName, l_updatedValues]))]).

