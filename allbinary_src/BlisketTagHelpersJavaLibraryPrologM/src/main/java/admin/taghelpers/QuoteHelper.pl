% Generated Code Do Not Modify

jclass('JcQuoteHelper', 'JcBasicTable', [], [f_logUtil = null, f_abeClientInformation = null, f_weblisketSession = null, f_storeFrontInterface = null, f_portion = null], [], 'admin.taghelpers', class).

jmethod('JcQuoteHelper', s, jclinit, [],
    [nop,
        do(scall('JcBasicTable', jclinit, []))]).

    
jmethod('JcQuoteHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcQuoteHelper', jinit_JcQuoteHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcQuoteHelper', i, jinit_JcQuoteHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcBasicTable', jinit_JcBasicTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        local(l_storeName, send(l_hashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        if(ne(l_storeName, null), [
            set(fld(this, f_storeFrontInterface), scall('JcStoreFrontFactory', jm_getInstance, [l_storeName]))], [
            set(fld(this, f_storeFrontInterface), new('JcStoreFront', []))]),
        set(fld(this, f_weblisketSession), new('JcWeblisketSession', [l_hashMap, l_pageContext])),
        set(fld(this, f_portion), new('JcPortion', [l_hashMap]))]).

    
jmethod('JcQuoteHelper', i, jm_emailUser, [l_quoteRequest],
    [nop,
        local(l_user, send(scall('JcUserEntityFactory', jm_getInstance, []), jm_getUser, [send(l_quoteRequest, jm_getUserName, [])])),
        local(l_userEmailSubject, "Quote Request Receipt"),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["This is just a verification email. "])),
        do(send(l_stringBuffer, jm_append, ["We usually respond to quote request within 24 hours."])),
        do(send(l_stringBuffer, jm_append, [jesc("\\n\\nThank You For Your Business.")])),
        local(l_userEmailTextBody, send(l_stringBuffer, jm_toString, [])),
        local(l_basicEmailInfo, new('JcStoreEmailInfo', [fld(this, f_storeFrontInterface), l_userEmailSubject, l_userEmailTextBody])),
        local(l_emailInfo, new('JcEmailInfo', [l_basicEmailInfo])),
        local(l_userEmailEventHandler, send(scall('JcUserEmailEventHandlerSingletons', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), sf('JcUserEmailEventNameData', 'QUOTEREQUEST'), l_user])),
        do(send(l_userEmailEventHandler, jm_receiveEmailInfo, [sf('JcUserEmailEventNameData', 'QUOTEREQUEST'), l_emailInfo]))]).

    
jmethod('JcQuoteHelper', i, jm_emailAdmins, [l_quoteRequest],
    [nop,
        local(l_adminEmailSubject, "Quote Request"),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nUserName: ")])),
        do(send(l_stringBuffer, jm_append, [send(l_quoteRequest, jm_getUserName, [])])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nProject Info: \\n")])),
        do(send(l_stringBuffer, jm_append, [send(l_quoteRequest, jm_getProjectInfo, [])])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nUser Comments: \\n")])),
        do(send(l_stringBuffer, jm_append, [send(l_quoteRequest, jm_getUserComments, [])])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nBudget: \\n")])),
        do(send(l_stringBuffer, jm_append, [send(l_quoteRequest, jm_getBudget, [])])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nTime Frame: \\n")])),
        do(send(l_stringBuffer, jm_append, [send(l_quoteRequest, jm_getTimeFrame, [])])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nComments: \\n")])),
        do(send(l_stringBuffer, jm_append, [send(l_quoteRequest, jm_getComments, [])])),
        local(l_adminEmailTextBody, send(l_stringBuffer, jm_toString, [])),
        local(l_basicEmailInfo, new('JcStoreEmailInfo', [fld(this, f_storeFrontInterface), l_adminEmailSubject, l_adminEmailTextBody])),
        local(l_emailInfo, new('JcEmailInfo', [l_basicEmailInfo])),
        local(l_storeAdminUserEmailEventHandler, send(scall('JcAdminUserEmailEventHandlerSingletons', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), sf('JcUserEmailEventNameData', 'QUOTEREQUEST')])),
        local(l_adminUserEmailEventHandler, send(scall('JcStoreAdminUserEmailEventHandlerSingletons', jm_getInstance, []), jm_getInstance, [sf('JcUserEmailEventNameData', 'QUOTEREQUEST'), fld(this, f_abeClientInformation), fld(this, f_storeFrontInterface)])),
        do(send(l_storeAdminUserEmailEventHandler, jm_receiveEmailInfo, [sf('JcUserEmailEventNameData', 'QUOTEREQUEST'), l_emailInfo])),
        do(send(l_adminUserEmailEventHandler, jm_receiveEmailInfo, [sf('JcUserEmailEventNameData', 'QUOTEREQUEST'), l_emailInfo]))]).

    
jmethod('JcQuoteHelper', i, jm_email, [],
    [nop,
        try([
            local(l_quoteRequestEntity, send(scall('JcQuoteRequestEntityFactory', jm_getInstance, []), jm_getQuoteRequestEntityInstance, [])),
            local(l_userName, send(fld(this, f_weblisketSession), jm_getUserName, [])),
            local(l_vector, send(l_quoteRequestEntity, jm_getIds, [l_userName])),
            local(l_id, 0),
            local(l_size, send(l_vector, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_nextId, send(send(l_vector, jm_get, [l_index]), jm_intValue, [])),
                if(cmp(lt, l_id, l_nextId), [
                    set(l_id, l_nextId)], [])]),
            local(l_quoteRequest, send(l_quoteRequestEntity, jm_get, [l_userName, l_id])),
            if(ne(l_quoteRequest, null), [
                do(send(this, jm_emailUser, [l_quoteRequest])),
                do(send(this, jm_emailAdmins, [l_quoteRequest])),
                ret("Thank You For Your Business.<p/>")], [
                throw(new('JcException', ["No Quote Request"]))])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "email", l_e]))], []),
            ret("Thank You For Your Business.<p>")])], none)]).

    
jmethod('JcQuoteHelper', i, jm_drop, [],
    [nop,
        try([
            local(l_success, send(send(scall('JcQuoteRequestEntityFactory', jm_getInstance, []), jm_getQuoteRequestEntityInstance, []), jm_dropTable, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, fld(fld(this, f_commonStrings), f_DROP)]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to drop QuoteRequest table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_DROP), l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcQuoteHelper', i, jm_create, [],
    [nop,
        try([
            local(l_success, send(send(scall('JcQuoteRequestEntityFactory', jm_getInstance, []), jm_getQuoteRequestEntityInstance, []), jm_createTable, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "create()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to create new QuoteRequest table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "create()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcQuoteHelper', i, jm_restore, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_restoreTable, [send(scall('JcQuoteRequestEntityFactory', jm_getInstance, []), jm_getQuoteRequestEntityInstance, []), fld(this, f_portion)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "restore()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to restore backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "restore()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcQuoteHelper', i, jm_backup, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_backupTable, [send(scall('JcQuoteRequestEntityFactory', jm_getInstance, []), jm_getQuoteRequestEntityInstance, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "backup()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to make backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backup()", l_e]))], []),
            ret(l_error)])], none)]).

