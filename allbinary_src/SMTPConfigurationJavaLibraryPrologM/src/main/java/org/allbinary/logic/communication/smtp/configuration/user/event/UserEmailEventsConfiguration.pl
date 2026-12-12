% Generated Code Do Not Modify

jclass('JcUserEmailEventsConfiguration', 'JObject', ['JcUserEmailEventsConfigurationInterface'], [f_logUtil = null, f_commonStrings = null, f_emailEventHashMap = null], [], 'org.allbinary.logic.communication.smtp.configuration.user.event', class).

jmethod('JcUserEmailEventsConfiguration', s, jclinit, [],
    [nop]).

    
jmethod('JcUserEmailEventsConfiguration', s, jnew, [],
    [ret(alloc('JcUserEmailEventsConfiguration', jinit_JcUserEmailEventsConfiguration, [], false))]).

jmethod('JcUserEmailEventsConfiguration', i, jinit_JcUserEmailEventsConfiguration, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(this, jm_init, []))]).

    
jmethod('JcUserEmailEventsConfiguration', s, jnew, [l_hashMap],
    [ret(alloc('JcUserEmailEventsConfiguration', jinit_JcUserEmailEventsConfiguration, [l_hashMap], false))]).

jmethod('JcUserEmailEventsConfiguration', i, jinit_JcUserEmailEventsConfiguration, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(this, jm_init, []))]).

    
jmethod('JcUserEmailEventsConfiguration', i, jm_init, [],
    [nop,
        set(fld(this, f_emailEventHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_CONSTRUCTOR), this, " Constructor"]))], [])]).

    
jmethod('JcUserEmailEventsConfiguration', i, jm_getEventConfigurationHashMap, [],
    [nop,
        ret(fld(this, f_emailEventHashMap))]).

    
jmethod('JcUserEmailEventsConfiguration', i, jm_addUserEmailEventConfiguration, [l_userEmailEventConfigurationInterface],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Adding: "), str(send(l_userEmailEventConfigurationInterface, jm_log, []))), this, "addUserEmailEventConfiguration"]))], []),
        do(send(fld(this, f_emailEventHashMap), jm_put, [send(l_userEmailEventConfigurationInterface, jm_getName, []), l_userEmailEventConfigurationInterface]))]).

    
jmethod('JcUserEmailEventsConfiguration', i, jm_getEventListener, [l_abeClientInformation, l_userEmailEventNameData, l_userInterface],
    [nop,
        local(l_userEmailEventConfigurationInterface, send(fld(this, f_emailEventHashMap), jm_get, [send(l_userEmailEventNameData, jm_toString, [])])),
        ret(scall('JcUserEmailEventListenerFactory', jm_getInstance, [l_abeClientInformation, l_userEmailEventConfigurationInterface, l_userInterface]))]).

