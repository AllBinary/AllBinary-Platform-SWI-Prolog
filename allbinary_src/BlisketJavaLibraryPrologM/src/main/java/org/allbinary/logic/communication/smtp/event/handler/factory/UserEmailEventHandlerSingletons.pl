% Generated Code Do Not Modify

jclass('JcUserEmailEventHandlerSingletons', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_userEmailEventHandlerHashMap = null], ['instance' = null], 'org.allbinary.logic.communication.smtp.event.handler.factory', class).

jmethod('JcUserEmailEventHandlerSingletons', s, jclinit, [],
    [nop,
        set(sf('JcUserEmailEventHandlerSingletons', 'instance'), new('JcUserEmailEventHandlerSingletons', []))]).

    
jmethod('JcUserEmailEventHandlerSingletons', s, jm_getInstance, [],
    [nop,
        ret(sf('JcUserEmailEventHandlerSingletons', 'instance'))]).

    
jmethod('JcUserEmailEventHandlerSingletons', s, jnew, [],
    [ret(alloc('JcUserEmailEventHandlerSingletons', jinit_JcUserEmailEventHandlerSingletons, [], false))]).

jmethod('JcUserEmailEventHandlerSingletons', i, jinit_JcUserEmailEventHandlerSingletons, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_userEmailEventHandlerHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcUserEmailEventHandlerSingletons', i, jm_getInstance, [l_abeClientInformation, l_userEmailEventNameData, l_userInterface],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)]))], []),
        local(l_userEmailEventHandler, send(fld(this, f_userEmailEventHandlerHashMap), jm_get, [l_userEmailEventNameData])),
        if(eq(l_userEmailEventHandler, null), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Creating New Named UserEmailEventHandler", this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)]))], []),
            local(l_newUserEmailEventHandler, new('JcUserEmailEventHandler', [])),
            local(l_vector, scall('JcEmailEventHandlerUtil', jm_getUserEmailEventListenerVector, [l_abeClientInformation, l_userEmailEventNameData, l_userInterface])),
            do(send(l_newUserEmailEventHandler, jm_addListener, [l_vector])),
            do(send(l_newUserEmailEventHandler, jm_addListener, [new('JcLogUserEmailEventListenerModule', [])])),
            do(send(fld(this, f_userEmailEventHandlerHashMap), jm_put, [l_userEmailEventNameData, l_newUserEmailEventHandler])),
            ret(l_newUserEmailEventHandler)], [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Returning existing UserEmailEventHandler", this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)]))], []),
            ret(l_userEmailEventHandler)])]).

