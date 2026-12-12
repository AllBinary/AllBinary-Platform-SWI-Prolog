% Generated Code Do Not Modify

jclass('JcOrderStatusEmail', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_abeClientInformation = null, f_orderHistory = null, f_storeFrontInterface = null, f_user = null], [], 'org.allbinary.business.user.commerce.inventory.order.status', class).

jmethod('JcOrderStatusEmail', s, jclinit, [],
    [nop]).

    
jmethod('JcOrderStatusEmail', s, jnew, [l_abeClientInformation, l_orderHistory],
    [ret(alloc('JcOrderStatusEmail', jinit_JcOrderStatusEmail, [l_abeClientInformation, l_orderHistory], false))]).

jmethod('JcOrderStatusEmail', i, jinit_JcOrderStatusEmail, [l_abeClientInformation, l_orderHistory],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), l_abeClientInformation),
        set(fld(this, f_orderHistory), l_orderHistory),
        local(l_storeName, send(l_orderHistory, jm_getStoreName, [])),
        set(fld(this, f_storeFrontInterface), scall('JcStoreFrontFactory', jm_getInstance, [l_storeName])),
        set(fld(this, f_user), send(scall('JcUserEntityFactory', jm_getInstance, []), jm_getUser, [send(l_orderHistory, jm_getUserName, [])]))]).

    
jmethod('JcOrderStatusEmail', i, jm_process, [],
    [nop,
        do(send(this, jm_notifyStoreAdmin, [])),
        do(send(this, jm_notifyUser, []))]).

    
jmethod('JcOrderStatusEmail', i, jm_notifyStoreAdmin, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Order Email", this, "emailStoreAdmin"]))], []),
            local(l_adminEmailSubject, cat(str(cat(str("Order "), str(send(fld(this, f_orderHistory), jm_getStatus, [])))), str(" Attempt"))),
            local(l_adminEmailTextBody, cat(str(cat(str(cat(str("Order attempt: "), str(send(fld(this, f_orderHistory), jm_getId, [])))), str(" Preprocessing by: "))), str(send(fld(this, f_user), jm_getUserName, [])))),
            local(l_adminBasicEmailInfo, new('JcAdminEmailInfo', [l_adminEmailSubject, l_adminEmailTextBody])),
            local(l_storeAdminBasicEmailInfo, new('JcStoreEmailInfo', [fld(this, f_storeFrontInterface), l_adminEmailSubject, l_adminEmailTextBody])),
            local(l_storeAdminEmailInfo, new('JcEmailInfo', [l_storeAdminBasicEmailInfo])),
            local(l_adminEmailInfo, new('JcEmailInfo', [l_adminBasicEmailInfo])),
            local(l_userEmailEventNameData, scall('JcUserEmailEventNameData', jm_getInstance, [send(fld(this, f_orderHistory), jm_getStatus, [])])),
            local(l_adminUserEmailEventHandler, send(scall('JcAdminUserEmailEventHandlerSingletons', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), l_userEmailEventNameData])),
            local(l_storeAdminUserEmailEventHandler, send(scall('JcStoreAdminUserEmailEventHandlerSingletons', jm_getInstance, []), jm_getInstance, [l_userEmailEventNameData, fld(this, f_abeClientInformation), fld(this, f_storeFrontInterface)])),
            do(send(l_storeAdminUserEmailEventHandler, jm_receiveEmailInfo, [l_userEmailEventNameData, l_storeAdminEmailInfo])),
            do(send(l_adminUserEmailEventHandler, jm_receiveEmailInfo, [l_userEmailEventNameData, l_adminEmailInfo]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "emailAdmin", l_e]))], [])])], none)]).

    
jmethod('JcOrderStatusEmail', i, jm_notifyUser, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Email User", this, "notifyUser()"]))], []),
            local(l_subject, cat(str(cat(str("Order "), str(send(fld(this, f_orderHistory), jm_getStatus, [])))), str(" Attempt"))),
            local(l_textBody, cat(str(cat(str(cat(str("Order attempt: "), str(send(fld(this, f_orderHistory), jm_getId, [])))), str(" Preprocessing by: "))), str(send(fld(this, f_user), jm_getUserName, [])))),
            local(l_basicEmailInfo, new('JcStoreEmailInfo', [fld(this, f_storeFrontInterface), l_subject, l_textBody])),
            local(l_emailInfo, new('JcEmailInfo', [l_basicEmailInfo])),
            local(l_userEmailEventNameData, scall('JcUserEmailEventNameData', jm_getInstance, [send(fld(this, f_orderHistory), jm_getStatus, [])])),
            local(l_userEmailEventHandler, send(scall('JcUserEmailEventHandlerSingletons', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), l_userEmailEventNameData, fld(this, f_user)])),
            do(send(l_userEmailEventHandler, jm_receiveEmailInfo, [l_userEmailEventNameData, l_emailInfo]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "notifyUser", l_e]))], []),
            throw(l_e)])], none)]).

