% Generated Code Do Not Modify

jclass('JcLogUtil', 'JObject', [], [f_logFormatUtil = null], ['instance' = null, 'LOG_SUCCESS' = null], 'org.allbinary.logic.communication.log', class).

jmethod('JcLogUtil', s, jclinit, [],
    [nop,
        set(sf('JcLogUtil', 'instance'), new('JcLogUtil', [])),
        set(sf('JcLogUtil', 'LOG_SUCCESS'), "org.allbinary: ")]).

    
jmethod('JcLogUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLogUtil', 'instance'))]).

    
jmethod('JcLogUtil', s, jnew, [],
    [ret(alloc('JcLogUtil', jinit_JcLogUtil, [], false))]).

jmethod('JcLogUtil', i, jinit_JcLogUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logFormatUtil), scall('JcLogFormatUtil', jm_getInstance, []))]).

    
jmethod('JcLogUtil', i, jm_putL, [l_log],
    [nop,
        local(l_specialMessage, send(l_log, jm_getSpecialMessage, [])),
        local(l_anyType, send(l_log, jm_getObject, [])),
        local(l_functionName, send(l_log, jm_getFunctionName, [])),
        local(l_exception, send(l_log, jm_getThrowable, [])),
        do(send(this, jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception]))]).

    
jmethod('JcLogUtil', i, jm_putF, [l_specialMessage, l_anyType, l_functionName],
    [nop,
        local(l_className, fld(scall('JcCommonStrings', jm_getInstance, []), f_EMPTY)),
        if(ne(send(send(l_anyType, jm_getClass, []), jm_getName, []), null), [
            set(l_className, rt(newString, [send(send(send(send(new('JcStringMaker', []), jm_append, [send(send(l_anyType, jm_getClass, []), jm_getName, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON)]), jm_append, [scall('JcInteger', jm_toHexString, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [l_anyType])])]), jm_toString, [])]))], []),
        local(l_message, send(fld(this, f_logFormatUtil), jm_getS, [l_className, l_functionName, l_specialMessage])),
        do(rt(print, [str(sf('JcLogUtil', 'LOG_SUCCESS'))])),
        do(rt(println, [str(l_message)]))]).

    
jmethod('JcLogUtil', i, jm_putFS, [l_specialMessage, l_className, l_functionName],
    [nop,
        set(l_className, rt(newString, [send(send(send(send(new('JcStringMaker', []), jm_append, [l_className]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON)]), jm_append, [scall('JcInteger', jm_toHexString, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [fld(this, f_anyType)])])]), jm_toString, [])])),
        local(l_message, send(fld(this, f_logFormatUtil), jm_getS, [l_className, l_functionName, l_specialMessage])),
        do(rt(print, [str(sf('JcLogUtil', 'LOG_SUCCESS'))])),
        do(rt(println, [str(l_message)]))]).

    
jmethod('JcLogUtil', i, jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        local(l_className, fld(scall('JcCommonStrings', jm_getInstance, []), f_EMPTY)),
        if(ne(send(send(l_anyType, jm_getClass, []), jm_getName, []), null), [
            set(l_className, rt(newString, [send(send(send(send(new('JcStringMaker', []), jm_append, [send(send(l_anyType, jm_getClass, []), jm_getName, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON)]), jm_append, [scall('JcInteger', jm_toHexString, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [l_anyType])])]), jm_toString, [])]))], []),
        local(l_message, send(fld(this, f_logFormatUtil), jm_get, [l_className, l_functionName, l_specialMessage, l_exception])),
        do(rt(print, [str(sf('JcLogUtil', 'LOG_SUCCESS'))])),
        do(rt(println, [str(l_message)]))]).

