% Generated Code Do Not Modify

jclass('JcPaymentGatewayEntity', 'JcAbSqlBean', ['JcPaymentGatewayEntityInterface'], [f_logUtil_PaymentGatewayEntity = null, f_tableName_PaymentGatewayEntity = null], [], 'org.allbinary.data.tables.user.commerce.money.payment.gateway', class).

jmethod('JcPaymentGatewayEntity', s, jclinit, [],
    [nop,
        do(scall('JcAbSqlBean', jclinit, []))]).

    
jmethod('JcPaymentGatewayEntity', s, jnew, [],
    [ret(alloc('JcPaymentGatewayEntity', jinit_JcPaymentGatewayEntity, [], false))]).

jmethod('JcPaymentGatewayEntity', i, jinit_JcPaymentGatewayEntity, [],
    [nop,
        do(nv(this, 'JcAbSqlBean', jinit_JcAbSqlBean, [new('JcUserDbInitInfo', [])])),
        set(fld(this, f_logUtil_PaymentGatewayEntity), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tableName_PaymentGatewayEntity), "paymentgateways"),
        do(send(this, jm_setTableName, [fld(this, f_tableName_PaymentGatewayEntity)])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
            do(send(fld(this, f_logUtil_PaymentGatewayEntity), jm_putF, [fld(fld(this, f_commonStrings), f_CONSTRUCTOR), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcPaymentGatewayEntity', i, jm_add, [l_paymentGatewayInterface],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentGatewayEntity), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "add"]))], []),
            local(l_vector, new('JcBasicArrayListD', [])),
            do(send(l_vector, jm_add, [send(new('JcPaymentGatewayIdGenerator', []), jm_getNext, [])])),
            do(send(l_vector, jm_addAllList, [send(new('JcPaymentGatewayEncryptedMapping', [l_paymentGatewayInterface]), jm_toVector, [])])),
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
            do(send(l_vector, jm_add, [l_time])),
            do(send(l_vector, jm_add, [l_time])),
            do(sup(this, 'JcAbSqlBean', jm_insert, [l_vector])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentGatewayEntity), jm_putF, [fld(fld(this, f_commonStrings), f_END), this, "add"]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentGatewayEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "add", l_e]))], [])])], none)]).

    
jmethod('JcPaymentGatewayEntity', i, jm_update, [l_paymentGatewayInterface],
    [nop,
        try([
            local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
            local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
            do(send(l_paymentGatewayInterface, jm_setLastModified, [l_time])),
            local(l_whereKeyValuePairs, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_whereKeyValuePairs, jm_put, [send(fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), jm_toString, []), send(l_paymentGatewayInterface, jm_getStoreName, [])])),
            do(send(l_whereKeyValuePairs, jm_put, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, []), send(l_paymentGatewayInterface, jm_getName, [])])),
            if(ne(send(l_whereKeyValuePairs, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)]), null), [
                throw(new('JcException', ["Don't update TimeCreated for update"]))], []),
            local(l_updateHashMap, send(new('JcPaymentGatewayEncryptedMapping', [l_paymentGatewayInterface]), jm_toHashMap, [])),
            do(sup(this, 'JcAbSqlBean', jm_updateWhere, [l_whereKeyValuePairs, l_updateHashMap])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentGatewayEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "update"]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentGatewayEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "update", l_e]))], [])])], none)]).

    
jmethod('JcPaymentGatewayEntity', i, jm_getPaymentGatewayInterface, [l_storeName, l_paymentType],
    [nop,
        try([
            local(l_paymentGatewayHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            local(l_whereKeyAndValue, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_whereKeyAndValue, jm_put, [send(fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), jm_toString, []), l_storeName])),
            do(send(l_whereKeyAndValue, jm_put, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, []), send(l_paymentType, jm_getName, [])])),
            set(l_paymentGatewayHashMap, sup(this, 'JcAbSqlBean', jm_getRow, [l_whereKeyAndValue])),
            if(ne(l_paymentGatewayHashMap, null), [
                local(l_userName, send(l_paymentGatewayHashMap, jm_get, [send(sf('JcUserData', 'USERNAME'), jm_toString, [])])),
                local(l_password, send(l_paymentGatewayHashMap, jm_get, [send(sf('JcUserData', 'PASSWORD'), jm_toString, [])])),
                local(l_special1, send(l_paymentGatewayHashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL1'), jm_toString, [])])),
                local(l_special2, send(l_paymentGatewayHashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL2'), jm_toString, [])])),
                local(l_special3, send(l_paymentGatewayHashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL3'), jm_toString, [])])),
                local(l_special4, send(l_paymentGatewayHashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL4'), jm_toString, [])])),
                local(l_special5, send(l_paymentGatewayHashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL5'), jm_toString, [])])),
                local(l_special6, send(l_paymentGatewayHashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL6'), jm_toString, [])])),
                local(l_special7, send(l_paymentGatewayHashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL7'), jm_toString, [])])),
                local(l_special8, send(l_paymentGatewayHashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL8'), jm_toString, [])])),
                local(l_special9, send(l_paymentGatewayHashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL9'), jm_toString, [])])),
                local(l_superCrypt, new('JcSuperCrypt', [sf('JcPaymentGatewayData', 'CRYPTNUM')])),
                do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcUserData', 'USERNAME'), jm_toString, []), send(l_superCrypt, jm_decrypt, [l_userName])])),
                do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcUserData', 'PASSWORD'), jm_toString, []), send(l_superCrypt, jm_decrypt, [l_password])])),
                do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL1'), jm_toString, []), send(l_superCrypt, jm_decrypt, [l_special1])])),
                do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL2'), jm_toString, []), send(l_superCrypt, jm_decrypt, [l_special2])])),
                do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL3'), jm_toString, []), send(l_superCrypt, jm_decrypt, [l_special3])])),
                do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL4'), jm_toString, []), send(l_superCrypt, jm_decrypt, [l_special4])])),
                do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL5'), jm_toString, []), send(l_superCrypt, jm_decrypt, [l_special5])])),
                do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL6'), jm_toString, []), send(l_superCrypt, jm_decrypt, [l_special6])])),
                do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL7'), jm_toString, []), send(l_superCrypt, jm_decrypt, [l_special7])])),
                do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL8'), jm_toString, []), send(l_superCrypt, jm_decrypt, [l_special8])])),
                do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL9'), jm_toString, []), send(l_superCrypt, jm_decrypt, [l_special9])])),
                local(l_paymentGatewayInterface, send(new('JcPaymentGatewayInterfaceFactory', []), jm_getInstance, [l_paymentGatewayHashMap])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(fld(this, f_logUtil_PaymentGatewayEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "getPaymentGatewayInterface()"]))], []),
                ret(l_paymentGatewayInterface)], [
                ret(send(new('JcPaymentGatewayInterfaceFactory', []), jm_getInstance, [l_paymentType]))])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentGatewayEntity), jm_put, [cat(str("Command Failed for paymentType: "), str(send(l_paymentType, jm_getName, []))), this, "getPaymentGatewayInterface", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcPaymentGatewayEntity', i, jm_findPaymentTypeVectorByStore, [l_storeName],
    [nop,
        try([
            local(l_paymentGatewayNameVector, new('JcBasicArrayListD', [])),
            set(l_paymentGatewayNameVector, sup(this, 'JcAbSqlBean', jm_getColumnWhere, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, []), send(fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), jm_toString, []), l_storeName])),
            if(ne(l_paymentGatewayNameVector, null), [
                local(l_paymentGatewayVector, new('JcBasicArrayListD', [])),
                local(l_size, send(l_paymentGatewayNameVector, jm_size, [])),
                for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
                    local(l_paymentTypeString, send(l_paymentGatewayNameVector, jm_get, [l_i])),
                    local(l_paymentType, send(scall('JcBasicPaymentTypeUtil', jm_getInstance, []), jm_get, [l_paymentTypeString])),
                    do(send(l_paymentGatewayVector, jm_add, [l_paymentType]))]),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(fld(this, f_logUtil_PaymentGatewayEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "findPaymentTypeVectorByStore()"]))], []),
                ret(l_paymentGatewayVector)], [
                ret(new('JcBasicArrayListD', []))])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentGatewayEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "findPaymentTypeVectorByStore", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcPaymentGatewayEntity', i, jm_remove, [l_storeName, l_paymentType],
    [nop,
        try([
            local(l_whereHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_whereHashMap, jm_put, [send(fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), jm_toString, []), l_storeName])),
            do(send(l_whereHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, []), send(l_paymentType, jm_getName, [])])),
            do(sup(this, 'JcAbSqlBean', jm_deleteWhere, [l_whereHashMap])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentGatewayEntity), jm_putF, [fld(fld(this, f_commonStrings), f_SUCCESS), this, "remove"]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentGatewayEntity), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "remove", l_e]))], [])])], none)]).

    
jmethod('JcPaymentGatewayEntity', i, jm_createTableStatement, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_CREATE_TABLE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_tableName_PaymentGatewayEntity)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_START)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'ID'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcPaymentData', 'METHOD')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'MODE'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'TESTPROTOCOL'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'TESTSERVER'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'TESTPORT'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'TESTPATH'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'SERVERPROTOCOL'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'SERVER'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'SERVERPORT'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'SERVERPATH'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcUserData', 'USERNAME')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [sf('JcUserData', 'PASSWORD')])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'TIMEOUT'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'PROXYPROTOCOL'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'PROXYSERVER'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'PROXYPORT'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'PROXYPATH'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'PROXYUSERNAME'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'PROXYPASSWORD'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'PROXYTIMEOUT'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'SPECIAL1'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'SPECIAL2'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'SPECIAL3'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'SPECIAL4'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'SPECIAL5'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'SPECIAL6'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'SPECIAL7'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'SPECIAL8'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'SPECIAL9'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_CHAR_COLUMN_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlTypeStrings), f_MAX_BIG_INT_UNSIGNED_NOT_NULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_PRIMARY_KEY)])),
        do(send(l_stringBuffer, jm_append, [send(sf('JcPaymentGatewayData', 'ID'), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_sqlStrings), f_END)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcPaymentGatewayEntity', i, jm_createTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_createTable, [send(this, jm_createTableStatement, [])]))]).

    
jmethod('JcPaymentGatewayEntity', i, jm_dropTable, [],
    [nop,
        ret(sup(this, 'JcAbSqlBean', jm_dropTable, []))]).

