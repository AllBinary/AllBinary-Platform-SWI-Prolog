% Generated Code Do Not Modify

jclass('JcPreLogUtil', 'JObject', [], [], ['LOG_SUCCESS' = null], 'org.allbinary.logic.communication.log', class).

jmethod('JcPreLogUtil', s, jclinit, [],
    [nop,
        set(sf('JcPreLogUtil', 'LOG_SUCCESS'), "org.allbinary: ")]).

    
jmethod('JcPreLogUtil', s, jnew, [],
    [ret(alloc('JcPreLogUtil', jinit_JcPreLogUtil, [], false))]).

jmethod('JcPreLogUtil', i, jinit_JcPreLogUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPreLogUtil', s, jm_put, [l_specialMessage, l_anyType, l_functionName],
    [nop,
        local(l_className, scall('JcPreLogUtil', jm_getClassName, [l_anyType])),
        if(eq(l_className, null), [
            set(l_className, fld(scall('JcCommonStrings', jm_getInstance, []), f_EMPTY))], []),
        set(l_className, send(send(send(send(new('JcStringMaker', []), jm_append, [l_className]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_FORWARD_SLASH)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_anyType])]), jm_toString, [])),
        local(l_message, send(scall('JcLogFormatUtil', jm_getInstance, []), jm_getS, [l_className, l_functionName, l_specialMessage])),
        do(send(send(scall('JcPlayN', jm_getInstance, []), jm_log, []), jm_debug, [cat(str(sf('JcPreLogUtil', 'LOG_SUCCESS')), str(l_message))]))]).

    
jmethod('JcPreLogUtil', s, jm_putOE, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        local(l_className, scall('JcPreLogUtil', jm_getClassName, [l_anyType])),
        if(eq(l_className, null), [
            set(l_className, fld(scall('JcCommonStrings', jm_getInstance, []), f_EMPTY))], []),
        set(l_className, send(send(send(send(new('JcStringMaker', []), jm_append, [l_className]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_FORWARD_SLASH)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_anyType])]), jm_toString, [])),
        local(l_message, send(scall('JcLogFormatUtil', jm_getInstance, []), jm_get, [l_className, l_functionName, l_specialMessage, l_exception])),
        do(send(send(scall('JcPlayN', jm_getInstance, []), jm_log, []), jm_error, [cat(str(sf('JcPreLogUtil', 'LOG_SUCCESS')), str(l_message)), l_exception]))]).

    
jmethod('JcPreLogUtil', s, jm_putS, [l_specialMessage, l_className, l_functionName],
    [nop,
        local(l_message, send(scall('JcLogFormatUtil', jm_getInstance, []), jm_getS, [l_className, l_functionName, l_specialMessage])),
        do(send(send(scall('JcPlayN', jm_getInstance, []), jm_log, []), jm_debug, [cat(str(sf('JcPreLogUtil', 'LOG_SUCCESS')), str(l_message))]))]).

    
jmethod('JcPreLogUtil', s, jm_putSE, [l_specialMessage, l_className, l_functionName, l_exception],
    [nop,
        local(l_message, send(scall('JcLogFormatUtil', jm_getInstance, []), jm_get, [l_className, l_functionName, l_specialMessage, l_exception])),
        do(send(send(scall('JcPlayN', jm_getInstance, []), jm_log, []), jm_error, [cat(str(sf('JcPreLogUtil', 'LOG_SUCCESS')), str(l_message)), l_exception]))]).

    
jmethod('JcPreLogUtil', s, jm_getClassName, [l_anyType],
    [native('JcPreLogUtil.getClassName')]).

