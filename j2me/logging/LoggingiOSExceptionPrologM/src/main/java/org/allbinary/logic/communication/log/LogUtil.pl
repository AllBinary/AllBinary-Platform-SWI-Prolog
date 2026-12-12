% Generated Code Do Not Modify

jclass('JcLogUtil', 'JObject', [], [f_logFormatUtil = null, f_LOG_SUCCESS = null], ['instance' = null], 'org.allbinary.logic.communication.log', class).

jmethod('JcLogUtil', s, jclinit, [],
    [nop,
        set(sf('JcLogUtil', 'instance'), new('JcLogUtil', []))]).

    
jmethod('JcLogUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLogUtil', 'instance'))]).

    
jmethod('JcLogUtil', s, jnew, [],
    [ret(alloc('JcLogUtil', jinit_JcLogUtil, [], false))]).

jmethod('JcLogUtil', i, jinit_JcLogUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logFormatUtil), scall('JcLogFormatUtil', jm_getInstance, [])),
        set(fld(this, f_LOG_SUCCESS), "org.allbinary: ")]).

    
jmethod('JcLogUtil', i, jm_putL, [l_log],
    [nop,
        if(eq(l_log, sf('JcLogFactory', 'LOG')), [
            ret], []),
        local(l_exception, send(l_log, jm_getThrowable, [])),
        if(eq(l_exception, null), [
            ret], []),
        local(l_specialMessage, send(l_log, jm_getSpecialMessage, [])),
        local(l_anyType, send(l_log, jm_getObject, [])),
        local(l_functionName, send(l_log, jm_getFunctionName, [])),
        do(send(this, jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception]))]).

    
jmethod('JcLogUtil', i, jm_putF, [l_specialMessage, l_anyType, l_functionName],
    [nop]).

    
jmethod('JcLogUtil', i, jm_putFS, [l_specialMessage, l_className, l_functionName],
    [nop]).

    
jmethod('JcLogUtil', i, jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        local(l_className, fld(scall('JcCommonStrings', jm_getInstance, []), f_EMPTY)),
        if(ne(send(send(l_anyType, jm_getClass, []), jm_getName, []), null), [
            set(l_className, rt(newString, [send(send(l_anyType, jm_getClass, []), jm_getName, [])]))], []),
        local(l_message, send(fld(this, f_logFormatUtil), jm_get, [l_className, l_functionName, l_specialMessage, l_exception])),
        do(rt(print, [str(fld(this, f_LOG_SUCCESS))])),
        do(rt(println, [str(l_message)]))]).

