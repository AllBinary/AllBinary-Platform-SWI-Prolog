% Generated Code Do Not Modify

jclass('JcPaymentEntity', 'JcAbSqlBean', ['JcPaymentEntityInterface'], [f_logUtil_PaymentEntity = null, f_tableName_PaymentEntity = null], [], 'org.allbinary.data.tables.user.commerce.money.payment', class).

jmethod('JcPaymentEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcPaymentEntity', s, jnew, [],
    [ret(alloc('JcPaymentEntity', jinit_JcPaymentEntity, [], false))]).

jmethod('JcPaymentEntity', i, jinit_JcPaymentEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcUserDbInitInfo', [])])),
        set(fld(this, f_logUtil_PaymentEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tableName_PaymentEntity), "payment"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_PaymentEntity)]))]).

    
jmethod('JcPaymentEntity', i, jm_getLastId, [l_userName],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_getLargestIntegerInColumnWhere, [sf('JcPaymentData', 'ID'), sf('JcUserData', 'USERNAME'), l_userName]))]).

    
jmethod('JcPaymentEntity', i, jm_setDefault, [l_userName, l_index],
    [nop,
        try([
            local(l_updateKeyAndValue, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            local(l_whereKeyAndValue, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_whereKeyAndValue, jm_put, [sf('JcUserData', 'USERNAME'), l_userName])),
            local(l_paymentInterface, send(this, jm_getDefault, [l_userName])),
            if(ne(l_paymentInterface, null), [
                do(send(l_updateKeyAndValue, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_DEFAULT), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
                do(send(l_whereKeyAndValue, jm_put, [sf('JcPaymentData', 'ID'), send(l_paymentInterface, jm_getId, [])])),
                do(sup(this, 'JcAbSqlBean', jm_updateWhere, [l_whereKeyAndValue, l_updateKeyAndValue]))], []),
            do(send(l_updateKeyAndValue, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_DEFAULT), fld(scall('JcEntryData', jm_getInstance, []), f_DEFAULT)])),
            do(send(l_whereKeyAndValue, jm_put, [sf('JcPaymentData', 'ID'), send(l_index, jm_toString, [])])),
            do(sup(this, 'JcAbSqlBean', jm_updateWhere, [l_whereKeyAndValue, l_updateKeyAndValue])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "setDefault"]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "setDefault", l_e]))], [])])], none)]).

    
jmethod('JcPaymentEntity', i, jm_get, [l_userName],
    [nop,
        try([
            local(l_paymentVector, new('JcBasicArrayListD', [])),
            local(l_keyAndValue, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_keyAndValue, jm_put, [sf('JcUserData', 'USERNAME'), l_userName])),
            local(l_paymentList, sup(this, 'JcAbSqlBean', jm_getRows, [l_keyAndValue])),
            local(l_size, send(l_paymentList, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_paymentHashMap, send(l_paymentList, jm_get, [l_index])),
                local(l_payment, new('JcPayment', [l_paymentHashMap])),
                if(ne(l_payment, null), [
                    do(send(l_paymentVector, jm_add, [l_payment]))], [])]),
            ret(l_paymentVector)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_GET), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcPaymentEntity', i, jm_getDefault, [l_userName],
    [nop,
        try([
            local(l_paymentHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            local(l_updateKeyAndValue, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_updateKeyAndValue, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_DEFAULT), fld(scall('JcEntryData', jm_getInstance, []), f_DEFAULT)])),
            do(send(l_updateKeyAndValue, jm_put, [sf('JcUserData', 'USERNAME'), l_userName])),
            set(l_paymentHashMap, sup(this, 'JcAbSqlBean', jm_getRow, [l_updateKeyAndValue])),
            if(ne(l_paymentHashMap, null), [
                local(l_payment, new('JcPayment', [l_paymentHashMap])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(fld(this, f_logUtil_PaymentEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "getDefault"]))], []),
                ret(l_payment)], [
                ret(null)])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "getDefault", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcPaymentEntity', i, jm_remove, [l_userName, l_index],
    [nop,
        try([
            local(l_whereHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_whereHashMap, jm_put, [sf('JcUserData', 'USERNAME'), l_userName])),
            do(send(l_whereHashMap, jm_put, [sf('JcPaymentData', 'ID'), send(l_index, jm_toString, [])])),
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [l_whereHashMap])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "remove"]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "remove", l_e]))], [])])], none)]).

    
jmethod('JcPaymentEntity', i, jm_add, [l_userName, l_paymentInterface],
    [nop,
        try([
            local(l_vector, new('JcBasicArrayListD', [])),
            do(send(l_vector, jm_add, [send(new('JcPaymentIdGenerator', []), jm_getNext, [])])),
            do(send(l_vector, jm_add, [l_userName])),
            do(send(l_vector, jm_add, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            do(send(l_vector, jm_add, [send(l_paymentInterface, jm_getName, [])])),
            do(send(l_vector, jm_add, [send(l_paymentInterface, jm_getType, [])])),
            do(send(l_vector, jm_add, [send(l_paymentInterface, jm_getExpiration, [])])),
            local(l_random, send(new('JcRandom', []), jm_nextInt, [sf('JcSuperCrypt', 'KEYMAX')])),
            do(send(l_vector, jm_add, [send(new('JcSuperCrypt', [l_random]), jm_encrypt, [send(l_paymentInterface, jm_getNumber, [])])])),
            do(send(l_vector, jm_add, [send(l_random, jm_toString, [])])),
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
            do(send(l_vector, jm_add, [l_time])),
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_vector])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "add"]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "add", l_e]))], [])])], none)]).

    
jmethod('JcPaymentEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_entryData, scall('JcEntryData', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)]), jm_append, [fld(this, f_tableName_PaymentEntity)]), jm_append, [fld(fld(this, f_sqlStrings), f_START)]), jm_append, [sf('JcPaymentData', 'ID')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)]), jm_append, [sf('JcUserData', 'USERNAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(l_entryData, f_DEFAULT)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcPaymentData', 'NAME')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcPaymentData', 'TYPE')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcPaymentData', 'EXPIRATION')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [sf('JcPaymentData', 'NUMBER')]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)]), jm_append, [fld(l_entryData, f_ENCRYPTION)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(l_entryData, f_TIMECREATED)]), jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)]), jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)]), jm_append, [sf('JcPaymentData', 'ID')]), jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcPaymentEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcPaymentEntity', i, jm_drop, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

    
jmethod('JcPaymentEntity', i, jm_insert, [l_values],
    [nop,
        do(sup(this, 'JcAbSqlBean', jm_insert, [l_values]))]).

    
jmethod('JcPaymentEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

