% Generated Code Do Not Modify

jclass('JcUserEmailEventConfiguration', 'JObject', ['JcUserEmailEventConfigurationInterface'], [f_logUtil = null, f_name = null, f_eventListenerClassPath = null], [], 'org.allbinary.logic.communication.smtp.configuration.user.event', class).

jmethod('JcUserEmailEventConfiguration', s, jclinit, [],
    [nop]).

    
jmethod('JcUserEmailEventConfiguration', s, jnew, [],
    [ret(alloc('JcUserEmailEventConfiguration', jinit_JcUserEmailEventConfiguration, [], false))]).

jmethod('JcUserEmailEventConfiguration', i, jinit_JcUserEmailEventConfiguration, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setName, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        do(send(this, jm_setEventListenerClassPath, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, ["New", this, " Constructor"]))], [])]).

    
jmethod('JcUserEmailEventConfiguration', s, jnew, [l_hashMap],
    [ret(alloc('JcUserEmailEventConfiguration', jinit_JcUserEmailEventConfiguration, [l_hashMap], false))]).

jmethod('JcUserEmailEventConfiguration', i, jinit_JcUserEmailEventConfiguration, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setName, [send(l_hashMap, jm_get, [sf('JcUserEmailEventConfigurationData', 'NAME')])])),
        do(send(this, jm_setEventListenerClassPath, [send(l_hashMap, jm_get, [sf('JcUserEmailEventConfigurationData', 'LISTENER_CLASSPATH')])])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Log: "), str(send(this, jm_log, []))), this, " Constructor"]))], [])]).

    
jmethod('JcUserEmailEventConfiguration', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcUserEmailEventConfiguration', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcUserEmailEventConfiguration', i, jm_getEventListenerClassPath, [],
    [nop,
        ret(fld(this, f_eventListenerClassPath))]).

    
jmethod('JcUserEmailEventConfiguration', i, jm_setEventListenerClassPath, [l_eventListenerClassPath],
    [nop,
        set(fld(this, f_eventListenerClassPath), l_eventListenerClassPath)]).

    
jmethod('JcUserEmailEventConfiguration', i, jm_log, [],
    [nop,
        ret(cat(str(cat(str(cat(str(cat(str(jesc("\\nUser Email Event Log Info:")), str(jesc("\\nName: ")))), str(send(this, jm_getName, [])))), str(jesc("\\nEventListenerClassPath: ")))), str(send(this, jm_getEventListenerClassPath, []))))]).

