% Generated Code Do Not Modify

jclass('JcInitDbCrypted', 'JcAbDatabaseManagement', [], [f_logUtil_InitDbCrypted = null, f_userDbInitInfo = null, f_inventoryDbInitInfo = null, f_historyDbInitInfo = null, f_staticpagesDbInitInfo = null, f_logDbInitInfo = null, f_SQL_FILE = null], [], 'org.allbinary.business.installer', class).

jmethod('JcInitDbCrypted', s, jclinit, [],
    [nop,
        do(scall('JcAbDatabaseManagement', jclinit, []))]).

    
jmethod('JcInitDbCrypted', s, jnew, [l_databaseConnectionInfoInterface],
    [ret(alloc('JcInitDbCrypted', jinit_JcInitDbCrypted, [l_databaseConnectionInfoInterface], false))]).

jmethod('JcInitDbCrypted', i, jinit_JcInitDbCrypted, [l_databaseConnectionInfoInterface],
    [nop,
        do(nv(this, 'JcAbDatabaseManagement', jinit_JcAbDatabaseManagement, [l_databaseConnectionInfoInterface])),
        set(fld(this, f_logUtil_InitDbCrypted), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_SQL_FILE), "initWeblisket.sql")]).

    
jmethod('JcInitDbCrypted', i, jm_addUsers, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil_InitDbCrypted), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(this, f_METHOD_ADD_USERS)])),
            set(fld(this, f_userDbInitInfo), new('JcUserDbInitInfo', [])),
            set(fld(this, f_inventoryDbInitInfo), new('JcInventoryDbInitInfo', [])),
            set(fld(this, f_historyDbInitInfo), new('JcHistoryDbInitInfo', [])),
            set(fld(this, f_staticpagesDbInitInfo), new('JcStaticPagesDbInitInfo', [])),
            set(fld(this, f_logDbInitInfo), new('JcLogDbInitInfo', [])),
            local(l_CUSTOMERDB, send(fld(this, f_userDbInitInfo), jm_getName, [])),
            local(l_CUSTOMERDBUSER, send(fld(this, f_userDbInitInfo), jm_getUserName, [])),
            local(l_CUSTOMERDBPASSWORD, send(fld(this, f_userDbInitInfo), jm_getPassword, [])),
            if(not(send(this, jm_addDbUser, [l_CUSTOMERDB, l_CUSTOMERDBUSER, l_CUSTOMERDBPASSWORD])), [
                do(send(fld(this, f_logUtil_InitDbCrypted), jm_putF, [cat(str(fld(this, f_UNABLE_TO_CREATE_USER)), str(l_CUSTOMERDBUSER)), this, fld(this, f_METHOD_ADD_USERS)])),
                ret(false)], []),
            local(l_INVENTORYDB, send(fld(this, f_inventoryDbInitInfo), jm_getName, [])),
            local(l_INVENTORYDBUSER, send(fld(this, f_inventoryDbInitInfo), jm_getUserName, [])),
            local(l_INVENTORYDBPASSWORD, send(fld(this, f_inventoryDbInitInfo), jm_getPassword, [])),
            if(not(send(this, jm_addDbUser, [l_INVENTORYDB, l_INVENTORYDBUSER, l_INVENTORYDBPASSWORD])), [
                do(send(fld(this, f_logUtil_InitDbCrypted), jm_putF, [cat(str(fld(this, f_UNABLE_TO_CREATE_USER)), str(l_INVENTORYDBUSER)), this, fld(this, f_METHOD_ADD_USERS)])),
                ret(false)], []),
            local(l_HISTORYDB, send(fld(this, f_historyDbInitInfo), jm_getName, [])),
            local(l_HISTORYDBUSER, send(fld(this, f_historyDbInitInfo), jm_getUserName, [])),
            local(l_HISTORYDBPASSWORD, send(fld(this, f_historyDbInitInfo), jm_getPassword, [])),
            if(not(send(this, jm_addDbUser, [l_HISTORYDB, l_HISTORYDBUSER, l_HISTORYDBPASSWORD])), [
                do(send(fld(this, f_logUtil_InitDbCrypted), jm_putF, [cat(str(fld(this, f_UNABLE_TO_CREATE_USER)), str(l_HISTORYDBUSER)), this, fld(this, f_METHOD_ADD_USERS)])),
                ret(false)], []),
            local(l_STATICPAGESDB, send(fld(this, f_staticpagesDbInitInfo), jm_getName, [])),
            local(l_STATICPAGESDBUSER, send(fld(this, f_staticpagesDbInitInfo), jm_getUserName, [])),
            local(l_STATICPAGESDBPASSWORD, send(fld(this, f_staticpagesDbInitInfo), jm_getPassword, [])),
            if(not(send(this, jm_addDbUser, [l_STATICPAGESDB, l_STATICPAGESDBUSER, l_STATICPAGESDBPASSWORD])), [
                do(send(fld(this, f_logUtil_InitDbCrypted), jm_putF, [cat(str(fld(this, f_UNABLE_TO_CREATE_USER)), str(l_STATICPAGESDBUSER)), this, fld(this, f_METHOD_ADD_USERS)])),
                ret(false)], []),
            local(l_LOGDB, send(fld(this, f_logDbInitInfo), jm_getName, [])),
            local(l_LOGDBUSER, send(fld(this, f_logDbInitInfo), jm_getUserName, [])),
            local(l_LOGDBPASSWORD, send(fld(this, f_logDbInitInfo), jm_getPassword, [])),
            if(not(send(this, jm_addDbUser, [l_LOGDB, l_LOGDBUSER, l_LOGDBPASSWORD])), [
                do(send(fld(this, f_logUtil_InitDbCrypted), jm_putF, [cat(str(fld(this, f_UNABLE_TO_CREATE_USER)), str(l_LOGDBUSER)), this, fld(this, f_METHOD_ADD_USERS)])),
                ret(false)], []),
            do(send(fld(this, f_logUtil_InitDbCrypted), jm_putF, [fld(fld(this, f_commonStrings), f_END), this, fld(this, f_METHOD_ADD_USERS)])),
            ret(true)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_InitDbCrypted), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(this, f_METHOD_ADD_USERS), l_e])),
            ret(true)])], none)]).

    
jmethod('JcInitDbCrypted', i, jm_addDatabases, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil_InitDbCrypted), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(this, f_METHOD_ADD_DATABASES)])),
            set(fld(this, f_userDbInitInfo), new('JcUserDbInitInfo', [])),
            set(fld(this, f_inventoryDbInitInfo), new('JcInventoryDbInitInfo', [])),
            set(fld(this, f_historyDbInitInfo), new('JcHistoryDbInitInfo', [])),
            set(fld(this, f_staticpagesDbInitInfo), new('JcStaticPagesDbInitInfo', [])),
            set(fld(this, f_logDbInitInfo), new('JcLogDbInitInfo', [])),
            local(l_CUSTOMERDB, send(fld(this, f_userDbInitInfo), jm_getName, [])),
            if(not(send(this, jm_addDb, [l_CUSTOMERDB])), [
                do(send(fld(this, f_logUtil_InitDbCrypted), jm_putF, [cat(str(fld(this, f_UNABLE_TO_CREATE_DATABASE)), str(l_CUSTOMERDB)), this, fld(this, f_METHOD_ADD_DATABASES)])),
                ret(false)], []),
            local(l_INVENTORYDB, send(fld(this, f_inventoryDbInitInfo), jm_getName, [])),
            if(not(send(this, jm_addDb, [l_INVENTORYDB])), [
                do(send(fld(this, f_logUtil_InitDbCrypted), jm_putF, [cat(str(fld(this, f_UNABLE_TO_CREATE_DATABASE)), str(l_INVENTORYDB)), this, fld(this, f_METHOD_ADD_DATABASES)])),
                ret(false)], []),
            local(l_HISTORYDB, send(fld(this, f_historyDbInitInfo), jm_getName, [])),
            if(not(send(this, jm_addDb, [l_HISTORYDB])), [
                do(send(fld(this, f_logUtil_InitDbCrypted), jm_putF, [cat(str(fld(this, f_UNABLE_TO_CREATE_DATABASE)), str(l_HISTORYDB)), this, fld(this, f_METHOD_ADD_DATABASES)])),
                ret(false)], []),
            local(l_STATICPAGESDB, send(fld(this, f_staticpagesDbInitInfo), jm_getName, [])),
            if(not(send(this, jm_addDb, [l_STATICPAGESDB])), [
                do(send(fld(this, f_logUtil_InitDbCrypted), jm_putF, [cat(str(fld(this, f_UNABLE_TO_CREATE_DATABASE)), str(l_STATICPAGESDB)), this, fld(this, f_METHOD_ADD_DATABASES)])),
                ret(false)], []),
            local(l_LOGDB, send(fld(this, f_logDbInitInfo), jm_getName, [])),
            if(not(send(this, jm_addDb, [l_LOGDB])), [
                do(send(fld(this, f_logUtil_InitDbCrypted), jm_putF, [cat(str(fld(this, f_UNABLE_TO_CREATE_DATABASE)), str(l_LOGDB)), this, fld(this, f_METHOD_ADD_DATABASES)])),
                ret(false)], []),
            local(l_file, send(scall('JcFileFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_SQL_FILE)])),
            do(send(l_file, jm_createNewFile, [])),
            local(l_idOutData, send(scall('JcDataOutputStreamFactory', jm_getInstance, []), jm_getInstanceForAbFile, [l_file])),
            do(send(l_idOutData, jm_writeBytes, [send(fld(this, f_sqlCommandLog), jm_toString, [])])),
            ret(true)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_InitDbCrypted), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(this, f_METHOD_ADD_DATABASES), l_e])),
            ret(true)])], none)]).

    
jmethod('JcInitDbCrypted', i, jm_addTables, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(fld(this, f_logUtil_InitDbCrypted), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(this, f_METHOD_ADD_TABLES)])),
            do(send(l_stringBuffer, jm_append, [send(scall('JcUserEntityFactory', jm_getInstance, []), jm_createTable, [])])),
            do(send(l_stringBuffer, jm_append, [send(send(scall('JcStoreFrontsEntityFactory', jm_getInstance, []), jm_getStoreFrontsEntityInstance, []), jm_createTable, [])])),
            do(send(l_stringBuffer, jm_append, [send(send(scall('JcBillingAddressesEntityFactory', jm_getInstance, []), jm_getInstance, [fld(fld(this, f_stringUtil), f_EMPTY_STRING)]), jm_createTable, [])])),
            do(send(l_stringBuffer, jm_append, [send(send(scall('JcShippingAddressesEntityFactory', jm_getInstance, []), jm_getInstance, [fld(fld(this, f_stringUtil), f_EMPTY_STRING)]), jm_createTable, [])])),
            do(send(l_stringBuffer, jm_append, [send(send(scall('JcPaymentEntityFactory', jm_getInstance, []), jm_getPaymentEntityInstance, []), jm_createTable, [])])),
            do(send(l_stringBuffer, jm_append, [send(send(scall('JcQuoteRequestEntityFactory', jm_getInstance, []), jm_getQuoteRequestEntityInstance, []), jm_createTable, [])])),
            do(send(l_stringBuffer, jm_append, [send(scall('JcOrderHistoryEntityFactory', jm_getInstance, []), jm_createTable, [])])),
            do(send(l_stringBuffer, jm_append, [send(scall('JcOrderItemsEntityFactory', jm_getInstance, []), jm_createTable, [])])),
            do(send(l_stringBuffer, jm_append, [send(send(scall('JcTransactionEntityFactory', jm_getInstance, []), jm_getTransactionEntityInstance, []), jm_createTable, [])])),
            do(send(l_stringBuffer, jm_append, [send(send(scall('JcTransactionResultEntityFactory', jm_getInstance, []), jm_getTransactionResultEntityInstance, []), jm_createTable, [])])),
            do(send(l_stringBuffer, jm_append, [send(scall('JcPaymentGatewayEntityFactory', jm_getInstance, []), jm_createTable, [])])),
            do(send(l_stringBuffer, jm_append, [send(send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, []), jm_createTable, [])])),
            do(send(l_stringBuffer, jm_append, [send(new('JcInitInfoEntity', []), jm_createTable, [])])),
            do(send(l_stringBuffer, jm_append, [send(send(scall('JcLogTableEntityFactory', jm_getInstance, []), jm_getLogTableEntityInstance, []), jm_createTable, [])])),
            do(send(l_stringBuffer, jm_append, [send(send(scall('JcStaticPagesEntityFactory', jm_getInstance, []), jm_getStaticPagesEntityInstance, []), jm_createTable, [])])),
            do(send(l_stringBuffer, jm_append, [send(scall('JcTransformInfoEntityBuilder', jm_getInstance, []), jm_createTable, [])])),
            do(send(fld(this, f_logUtil_InitDbCrypted), jm_putF, [cat(str(fld(this, f_ADD_TABLES_RESULTS_LABEL)), str(send(l_stringBuffer, jm_toString, []))), this, fld(this, f_METHOD_ADD_TABLES)])),
            ret(true)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_InitDbCrypted), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(this, f_METHOD_ADD_TABLES), l_e])),
            ret(false)])], none)]).

