% Generated Code Do Not Modify

jclass('JcTransactionResultEntity', 'JcAbSqlBean', ['JcTransactionResultEntityInterface'], [f_logUtil_TransactionResultEntity = null, f_tableName_TransactionResultEntity = null], [], 'org.allbinary.data.tables.user.commerce.money.payment.transaction', class).

jmethod('JcTransactionResultEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcTransactionResultEntity', s, jnew, [],
    [ret(alloc('JcTransactionResultEntity', jinit_JcTransactionResultEntity, [], false))]).

jmethod('JcTransactionResultEntity', i, jinit_JcTransactionResultEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcUserDbInitInfo', [])])),
        set(fld(this, f_logUtil_TransactionResultEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tableName_TransactionResultEntity), "vresults"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_TransactionResultEntity)]))]).

    
jmethod('JcTransactionResultEntity', i, jm_remove, [l_userName, l_orderNumber],
    [nop,
        try([
            local(l_whereHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_whereHashMap, jm_put, [sf('JcOrderData', 'ID'), l_orderNumber])),
            do(send(l_whereHashMap, jm_put, [sf('JcUserData', 'USERNAME'), l_userName])),
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [l_whereHashMap])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_TransactionResultEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "remove"]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_TransactionResultEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "remove", l_e]))], [])])], none)]).

    
jmethod('JcTransactionResultEntity', i, jm_add, [l_userName, l_orderNumber, l_transactionResultInterface],
    [nop,
        try([
            local(l_values, new('JcBasicArrayListD', [])),
            do(send(l_values, jm_add, [l_orderNumber])),
            do(send(l_values, jm_add, [l_userName])),
            do(send(l_values, jm_addAllList, [send(l_transactionResultInterface, jm_getValues, [])])),
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_time, send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])),
            do(send(l_values, jm_add, [l_time])),
            do(send(l_values, jm_add, [l_time])),
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_TransactionResultEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "add"]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_TransactionResultEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "add", l_e]))], [])])], none)]).

    
jmethod('JcTransactionResultEntity', i, jm_getTransactionResultInterface, [l_orderNumber],
    [nop,
        try([
            local(l_resultHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            local(l_updateKeyAndValue, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_updateKeyAndValue, jm_put, [sf('JcOrderData', 'ID'), l_orderNumber])),
            set(l_resultHashMap, sup(this, 'JcAbSqlBean', jm_getRow, [l_updateKeyAndValue])),
            if(ne(l_resultHashMap, null), [
                local(l_transactionResult, new('JcTransactionResult', [l_resultHashMap])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(fld(this, f_logUtil_TransactionResultEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "getTransactionResultInterface"]))], []),
                ret(l_transactionResult)], [
                ret(null)])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_TransactionResultEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "getTransactionResultInterface", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcTransactionResultEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_paymentTransactionKeysFactory, scall('JcPaymentTransactionKeysFactory', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)]), jm_append, [fld(this, f_tableName_TransactionResultEntity)]), jm_append, [fld(fld(this, f_sqlStrings), f_START)]), jm_append, [sf('JcOrderData', 'ID')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcUserData', 'USERNAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(send(send(send(l_stringBuffer, jm_append, [send(fld(l_paymentTransactionKeysFactory, f_RESULT), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_INT_NOT_NULL)]), jm_append, [send(fld(l_paymentTransactionKeysFactory, f_PNREF), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_TWELVE_CHAR_COLUMN_NOT_NULL)])),
        do(send(send(send(send(send(send(l_stringBuffer, jm_append, [send(fld(l_paymentTransactionKeysFactory, f_RESPMSG), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_BLOB_NOT_NULL)]), jm_append, [send(fld(l_paymentTransactionKeysFactory, f_AUTHCODE), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_SIX_CHAR_COLUMN_NOT_NULL)]), jm_append, [send(fld(l_paymentTransactionKeysFactory, f_AVSADDR), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_ONE_CHAR_COLUMN_NOT_NULL)])),
        do(send(send(send(send(send(send(l_stringBuffer, jm_append, [send(fld(l_paymentTransactionKeysFactory, f_AVSZIP), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_ONE_CHAR_COLUMN_NOT_NULL)]), jm_append, [send(fld(l_paymentTransactionKeysFactory, f_ORIGRESULT), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [send(fld(l_paymentTransactionKeysFactory, f_STATUS), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(send(l_stringBuffer, jm_append, [send(fld(l_paymentTransactionKeysFactory, f_FRAUDCODE), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_TWO_INT_NOT_NULL)])),
        do(send(send(l_stringBuffer, jm_append, [send(fld(l_paymentTransactionKeysFactory, f_FRAUDMSG), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_INT_NOT_NULL)])),
        do(send(send(l_stringBuffer, jm_append, [send(fld(l_paymentTransactionKeysFactory, f_ERRCODE), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_INT_NOT_NULL)])),
        do(send(send(l_stringBuffer, jm_append, [send(fld(l_paymentTransactionKeysFactory, f_SCORE), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_THREE_INT_NOT_NULL)])),
        do(send(send(send(send(send(l_stringBuffer, jm_append, [send(fld(l_paymentTransactionKeysFactory, f_REASON1), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_FOUR_INT_NOT_NULL)]), jm_append, [send(fld(l_paymentTransactionKeysFactory, f_REASON2), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_FOUR_INT_NOT_NULL)]), jm_append, [send(fld(l_paymentTransactionKeysFactory, f_REASON3), jm_toString, [])])),
        do(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_FOUR_INT_NOT_NULL)]), jm_append, [send(fld(l_paymentTransactionKeysFactory, f_EXCEPTION1), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_FOUR_INT_NOT_NULL)]), jm_append, [send(fld(l_paymentTransactionKeysFactory, f_EXCEPTION2), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_FOUR_INT_NOT_NULL)]), jm_append, [send(fld(l_paymentTransactionKeysFactory, f_EXCEPTION3), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_FOUR_INT_NOT_NULL)]), jm_append, [send(fld(l_paymentTransactionKeysFactory, f_EXCEPTION4), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_FOUR_INT_NOT_NULL)]), jm_append, [send(fld(l_paymentTransactionKeysFactory, f_EXCEPTION5), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_FOUR_INT_NOT_NULL)]), jm_append, [send(fld(l_paymentTransactionKeysFactory, f_EXCEPTION6), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_FOUR_INT_NOT_NULL)]), jm_append, [send(fld(l_paymentTransactionKeysFactory, f_EXCEPTION7), jm_toString, [])]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_FOUR_INT_NOT_NULL)]), jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)]), jm_append, [sf('JcOrderData', 'ID')]), jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcTransactionResultEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcTransactionResultEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

