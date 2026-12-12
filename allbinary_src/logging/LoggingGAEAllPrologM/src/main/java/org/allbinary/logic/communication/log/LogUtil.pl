% Generated Code Do Not Modify

jclass('JcLogUtil', 'JObject', [], [f_logger = null, f_logFormatUtil = null], ['instance' = null], 'org.allbinary.logic.communication.log', class).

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
        set(fld(this, f_logger), scall('JcLogger', jm_getLogger, [send(cls('JcLogUtil'), jm_getName, [])])),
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
        do(send(this, jm_put, [l_specialMessage, l_anyType, l_functionName, fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)]))]).

    
jmethod('JcLogUtil', i, jm_putFS, [l_specialMessage, l_className, l_functionName],
    [nop,
        do(send(this, jm_putS, [l_specialMessage, l_className, l_functionName, fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)]))]).

    
jmethod('JcLogUtil', i, jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        try([
            local(l_className, fld(scall('JcCommonStrings', jm_getInstance, []), f_EMPTY)),
            local(l_clazz, send(l_anyType, jm_getClass, [])),
            if(ne(send(l_clazz, jm_getName, []), null), [
                set(l_className, send(l_clazz, jm_getName, []))], []),
            local(l_message, send(fld(this, f_logFormatUtil), jm_getS, [l_className, l_functionName, l_specialMessage])),
            if(ne(l_exception, null), [
                do(send(fld(this, f_logger), jm_log, [sf('JcLevel', 'SEVERE'), l_message, l_exception]))], [
                do(send(fld(this, f_logger), jm_log, [sf('JcLevel', 'INFO'), l_message]))])], [c(['JcException'], l_e, [])], none)]).

    
jmethod('JcLogUtil', i, jm_putS, [l_specialMessage, l_className, l_functionName, l_exception],
    [nop,
        try([
            local(l_message, send(fld(this, f_logFormatUtil), jm_getS, [l_className, l_functionName, l_specialMessage])),
            if(ne(l_exception, null), [
                do(send(fld(this, f_logger), jm_log, [sf('JcLevel', 'SEVERE'), l_message, l_exception]))], [
                do(send(fld(this, f_logger), jm_log, [sf('JcLevel', 'INFO'), l_message]))])], [c(['JcException'], l_e, [])], none)]).

