% Generated Code Do Not Modify

jclass('JcEmailEventHandlerUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.communication.smtp.event.handler', class).

jmethod('JcEmailEventHandlerUtil', s, jclinit, [],
    [nop,
        set(sf('JcEmailEventHandlerUtil', 'instance'), new('JcEmailEventHandlerUtil', []))]).

    
jmethod('JcEmailEventHandlerUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcEmailEventHandlerUtil', 'instance'))]).

    
jmethod('JcEmailEventHandlerUtil', s, jnew, [],
    [ret(alloc('JcEmailEventHandlerUtil', jinit_JcEmailEventHandlerUtil, [], false))]).

jmethod('JcEmailEventHandlerUtil', i, jinit_JcEmailEventHandlerUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcEmailEventHandlerUtil', i, jm_getEventHandler, [l_abeClientInformation, l_userEmailEventNameData, l_userVector],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Returning UserEmailEventHandler for "])),
            do(send(l_stringBuffer, jm_appendint, [send(l_userVector, jm_size, [])])),
            do(send(l_stringBuffer, jm_append, [" users."])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "getEventHandler"]))], []),
        local(l_userEmailEventHandler, new('JcUserEmailEventHandler', [])),
        do(send(l_userEmailEventHandler, jm_addListener, [new('JcLogUserEmailEventListenerModule', [])])),
        local(l_size, send(l_userVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_userInterface, send(l_userVector, jm_get, [l_index])),
            local(l_vector, scall('JcEmailEventHandlerUtil', jm_getUserEmailEventListenerVector, [l_abeClientInformation, l_userEmailEventNameData, l_userInterface])),
            do(send(l_userEmailEventHandler, jm_addListener, [l_vector]))]),
        ret(l_userEmailEventHandler)]).

    
jmethod('JcEmailEventHandlerUtil', s, jm_getUserEmailEventListenerVector, [l_abeClientInformation, l_userEmailEventNameData, l_userInterface],
    [nop,
        local(l_userConfigurationInterface, send(l_userInterface, jm_getUserConfigurationInterface, [])),
        local(l_userEmailConfigurationInterface, send(l_userConfigurationInterface, jm_getUserEmailConfigurationInterface, [])),
        local(l_userEmailEventsConfigurationInterface, send(l_userEmailConfigurationInterface, jm_getUserEmailEventsConfigurationInterface, [])),
        local(l_userEmailEventListenerInterface, send(l_userEmailEventsConfigurationInterface, jm_getEventListener, [l_abeClientInformation, l_userEmailEventNameData, l_userInterface])),
        local(l_vector, new('JcBasicArrayListD', [])),
        do(send(l_vector, jm_add, [l_userEmailEventListenerInterface])),
        ret(l_vector)]).

