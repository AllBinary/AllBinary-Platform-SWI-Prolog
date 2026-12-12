% Generated Code Do Not Modify

jclass('JcStoreAdminUserEmailEventHandlerSingletons', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_userEmailEventHandlerHashMap = null], ['instance' = null], 'org.allbinary.logic.communication.smtp.event.handler.factory', class).

jmethod('JcStoreAdminUserEmailEventHandlerSingletons', s, jclinit, [],
    [nop,
        set(sf('JcStoreAdminUserEmailEventHandlerSingletons', 'instance'), new('JcStoreAdminUserEmailEventHandlerSingletons', []))]).

    
jmethod('JcStoreAdminUserEmailEventHandlerSingletons', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStoreAdminUserEmailEventHandlerSingletons', 'instance'))]).

    
jmethod('JcStoreAdminUserEmailEventHandlerSingletons', s, jnew, [],
    [ret(alloc('JcStoreAdminUserEmailEventHandlerSingletons', jinit_JcStoreAdminUserEmailEventHandlerSingletons, [], false))]).

jmethod('JcStoreAdminUserEmailEventHandlerSingletons', i, jinit_JcStoreAdminUserEmailEventHandlerSingletons, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_userEmailEventHandlerHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcStoreAdminUserEmailEventHandlerSingletons', i, jm_getInstance, [l_userEmailEventNameData, l_abeClientInformation, l_storeFrontInterface],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)]))], []),
        local(l_userEmailEventHandler, send(fld(this, f_userEmailEventHandlerHashMap), jm_get, [l_userEmailEventNameData])),
        if(eq(l_userEmailEventHandler, null), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Creating New Named UserEmailEventHandler", this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)]))], []),
            local(l_userVector, send(scall('JcUserEntityFactory', jm_getInstance, []), jm_getStoreManagers, [l_storeFrontInterface])),
            local(l_newUserEmailEventHandler, send(scall('JcEmailEventHandlerUtil', jm_getInstance, []), jm_getEventHandler, [l_abeClientInformation, l_userEmailEventNameData, l_userVector])),
            do(send(fld(this, f_userEmailEventHandlerHashMap), jm_put, [l_userEmailEventNameData, l_newUserEmailEventHandler])),
            ret(l_newUserEmailEventHandler)], [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Returning existing UserEmailEventHandler", this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)]))], []),
            ret(l_userEmailEventHandler)])]).

