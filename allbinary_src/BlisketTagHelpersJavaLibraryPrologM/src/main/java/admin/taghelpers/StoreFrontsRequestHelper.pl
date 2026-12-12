% Generated Code Do Not Modify

jclass('JcStoreFrontsRequestHelper', 'JcModifyTable', [], [f_logUtil = null, f_abeClientInformation = null, f_pageContext = null, f_request = null, f_weblisketSession = null, f_storeName = null, f_modifyingStoreFrontInterface = null, f_portion = null], [], 'admin.taghelpers', class).

jmethod('JcStoreFrontsRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcModifyTable', jclinit, []))]).

    
jmethod('JcStoreFrontsRequestHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcStoreFrontsRequestHelper', jinit_JcStoreFrontsRequestHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcStoreFrontsRequestHelper', i, jinit_JcStoreFrontsRequestHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcModifyTable', jinit_JcModifyTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        set(fld(this, f_pageContext), l_pageContext),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        set(fld(this, f_weblisketSession), new('JcWeblisketSession', [l_hashMap, l_pageContext])),
        set(fld(this, f_portion), new('JcPortion', [l_hashMap])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcStoreFrontsRequestHelper', i, jm_getFormData, [],
    [nop,
        set(fld(this, f_storeName), send(fld(this, f_weblisketSession), jm_getStoreName, [])),
        set(fld(this, f_modifyingStoreFrontInterface), new('JcStoreFront', [fld(this, f_request)]))]).

    
jmethod('JcStoreFrontsRequestHelper', i, jm_update, [],
    [nop,
        try([
            local(l_success, "Updated Successfully"),
            local(l_hashMapData, send(fld(this, f_modifyingStoreFrontInterface), jm_toHashMap, [])),
            do(send(send(scall('JcStoreFrontsEntityFactory', jm_getInstance, []), jm_getStoreFrontsEntityInstance, []), jm_update, [l_hashMapData])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "update()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to update storefronts table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcStoreFrontsRequestHelper', i, jm_sendStoreCreatedEmails, [],
    [nop,
        local(l_storeManagerEmailSubject, cat(str("Store Manager Nofification For Store: "), str(send(fld(this, f_modifyingStoreFrontInterface), jm_getName, [])))),
        local(l_adminEmailSubject, cat(str("Admin Notification For Store: "), str(send(fld(this, f_modifyingStoreFrontInterface), jm_getName, [])))),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Store Created: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_modifyingStoreFrontInterface), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [jesc("\\n\\n")])),
        do(send(l_stringBuffer, jm_append, [jesc("Click here for the Admin Interface:\\n")])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_modifyingStoreFrontInterface), jm_getCurrentHomeHostName, [])])),
        do(send(l_stringBuffer, jm_append, [jesc("/admin/login.jsp\\n\\n")])),
        do(send(l_stringBuffer, jm_append, [jesc("Goto Your Store:\\n")])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_modifyingStoreFrontInterface), jm_getCurrentHomeHostName, [])])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_modifyingStoreFrontInterface), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, ["/index.jsp"])),
        do(send(l_stringBuffer, jm_append, [jesc("\\n\\n")])),
        do(send(l_stringBuffer, jm_append, ["UserName: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_weblisketSession), jm_getUserName, [])])),
        local(l_adminEmailTextBody, send(l_stringBuffer, jm_toString, [])),
        local(l_adminBasicEmailInfo, new('JcAdminEmailInfo', [l_adminEmailSubject, l_adminEmailTextBody])),
        local(l_storeAdminBasicEmailInfo, new('JcStoreEmailInfo', [fld(this, f_modifyingStoreFrontInterface), l_storeManagerEmailSubject, l_adminEmailTextBody])),
        local(l_storeAdminEmailInfo, new('JcEmailInfo', [l_storeAdminBasicEmailInfo])),
        local(l_adminEmailInfo, new('JcEmailInfo', [l_adminBasicEmailInfo])),
        local(l_adminUserEmailEventHandler, send(scall('JcAdminUserEmailEventHandlerSingletons', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), sf('JcUserEmailEventNameData', 'STORECREATED')])),
        local(l_storeAdminUserEmailEventHandler, send(scall('JcStoreAdminUserEmailEventHandlerSingletons', jm_getInstance, []), jm_getInstance, [sf('JcUserEmailEventNameData', 'STORECREATED'), fld(this, f_abeClientInformation), fld(this, f_modifyingStoreFrontInterface)])),
        do(send(l_storeAdminUserEmailEventHandler, jm_receiveEmailInfo, [sf('JcUserEmailEventNameData', 'STORECREATED'), l_storeAdminEmailInfo])),
        do(send(l_adminUserEmailEventHandler, jm_receiveEmailInfo, [sf('JcUserEmailEventNameData', 'STORECREATED'), l_adminEmailInfo]))]).

    
jmethod('JcStoreFrontsRequestHelper', i, jm_install, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Intall StoreFront Successfully: "])),
            do(send(l_stringBuffer, jm_appendint, [send(send(fld(this, f_portion), jm_getCurrent, []), jm_intValue, [])])),
            do(send(l_stringBuffer, jm_append, [" of "])),
            do(send(l_stringBuffer, jm_appendint, [send(send(fld(this, f_portion), jm_getTotal, []), jm_intValue, [])])),
            local(l_success, send(l_stringBuffer, jm_toString, [])),
            do(send(fld(this, f_modifyingStoreFrontInterface), jm_install, [send(send(fld(this, f_portion), jm_getCurrent, []), jm_intValue, []), send(send(fld(this, f_portion), jm_getTotal, []), jm_intValue, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "install()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to Install storefront"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "install()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcStoreFrontsRequestHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_success, "Added Successfully"),
            local(l_values, send(fld(this, f_modifyingStoreFrontInterface), jm_toVector, [])),
            do(send(send(scall('JcStoreFrontsEntityFactory', jm_getInstance, []), jm_getStoreFrontsEntityInstance, []), jm_insert, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "insert()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to add storefront"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "insert()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcStoreFrontsRequestHelper', i, jm_delete, [],
    [nop,
        try([
            local(l_success, "Delete Successfully"),
            do(send(send(scall('JcStoreFrontsEntityFactory', jm_getInstance, []), jm_getStoreFrontsEntityInstance, []), jm_delete, [fld(this, f_storeName)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "delete()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to delete storefronts table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e]))], []),
            ret(l_error)])], none)]).

