% Generated Code Do Not Modify

jclass('JcLogUtil', 'JObject', [], [f_logFormatUtil = null, f_LABEL = null, f_LOG_SUCCESS = null], ['instance' = null], 'org.allbinary.logic.communication.log', class).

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
        set(fld(this, f_LABEL), "org.allbinary"),
        set(fld(this, f_LOG_SUCCESS), "org.allbinary: ")]).

    
jmethod('JcLogUtil', i, jm_putL, [l_log],
    [nop,
        local(l_specialMessage, send(l_log, jm_getSpecialMessage, [])),
        local(l_anyType, send(l_log, jm_getObject, [])),
        local(l_functionName, send(l_log, jm_getFunctionName, [])),
        local(l_exception, send(l_log, jm_getThrowable, [])),
        if(ne(l_log, null), [
            do(send(this, jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception]))], [])]).

    
jmethod('JcLogUtil', i, jm_putF, [l_specialMessage, l_anyType, l_functionName],
    [nop]).

    
jmethod('JcLogUtil', i, jm_putFS, [l_specialMessage, l_className, l_functionName],
    [nop]).

    
jmethod('JcLogUtil', i, jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        local(l_className, fld(this, f_LABEL)),
        set(l_className, send(send(l_anyType, jm_getClass, []), jm_getName, [])),
        local(l_message, send(fld(this, f_logFormatUtil), jm_get, [l_className, l_functionName, l_specialMessage, l_exception])),
        do(send(fld(sf('Jcandroid', 'util'), f_Log), jm_i, [fld(this, f_LABEL), cat(str(fld(this, f_LOG_SUCCESS)), str(l_message))]))]).

