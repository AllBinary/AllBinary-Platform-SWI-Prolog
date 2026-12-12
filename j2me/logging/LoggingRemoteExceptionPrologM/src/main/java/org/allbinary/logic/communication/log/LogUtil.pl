% Generated Code Do Not Modify

jclass('JcLogUtil', 'JObject', [], [f_MESSAGE = null, f_isFirstException = false, f_timeDelayHelper = null, f_abeClientInformation = null, f_stringBuffer = null], ['instance' = null], 'org.allbinary.logic.communication.log', class).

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
        set(fld(this, f_MESSAGE), "message"),
        set(fld(this, f_isFirstException), true),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [200000])),
        set(fld(this, f_stringBuffer), new('JcStringMaker', []))]).

    
jmethod('JcLogUtil', i, jm_putL, [l_log],
    [nop,
        if(eq(l_log, null), [
            ret], []),
        local(l_specialMessage, send(l_log, jm_getSpecialMessage, [])),
        local(l_anyType, send(l_log, jm_getObject, [])),
        local(l_functionName, send(l_log, jm_getFunctionName, [])),
        local(l_exception, send(l_log, jm_getThrowable, [])),
        do(send(this, jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception]))]).

    
jmethod('JcLogUtil', i, jm_putF, [l_specialMessage, l_anyType, l_functionName],
    [nop]).

    
jmethod('JcLogUtil', i, jm_putFS, [l_specialMessage, l_className, l_functionName],
    [nop]).

    
jmethod('JcLogUtil', i, jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        if(ne(l_exception, null), [
            if(eq(send(send(send(l_exception, jm_getClass, []), jm_getName, []), jm_compareTo, [send(cls('JcXmlRpcException'), jm_getName, [])]), 0), [
                ret], []),
            if(eq(send(send(send(l_exception, jm_getClass, []), jm_getName, []), jm_compareTo, [send(cls('JcIOException'), jm_getName, [])]), 0), [
                ret], []),
            if(or(fld(this, f_isFirstException), send(fld(this, f_timeDelayHelper), jm_isTimeTNT, [])), [
                local(l_className, fld(scall('JcCommonStrings', jm_getInstance, []), f_EMPTY)),
                set(fld(this, f_isFirstException), false),
                if(and(ne(l_anyType, null), ne(send(send(l_anyType, jm_getClass, []), jm_getName, []), null)), [
                    set(l_className, rt(newString, [send(send(l_anyType, jm_getClass, []), jm_getName, [])]))], []),
                local(l_message, send(scall('JcLogFormatUtil', jm_getInstance, []), jm_get, [l_className, l_functionName, l_specialMessage, l_exception])),
                try([
                    do(rt(println, [str("Eeeek")])),
                    if(eq(fld(this, f_abeClientInformation), null), [
                        throw(new('JcRuntimeException', []))], []),
                    local(l_hashtable, send(fld(this, f_abeClientInformation), jm_toHashtable, [])),
                    do(send(fld(this, f_stringBuffer), jm_delete, [0, send(fld(this, f_stringBuffer), jm_length, [])])),
                    do(send(fld(this, f_stringBuffer), jm_append, [l_message])),
                    do(send(fld(this, f_stringBuffer), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
                    do(send(fld(this, f_stringBuffer), jm_append, [send(scall('JcSpecialMessageUtil', jm_getInstance, []), jm_get, [])])),
                    do(send(l_hashtable, jm_put, [fld(this, f_MESSAGE), send(fld(this, f_stringBuffer), jm_toString, [])])),
                    do(send(new('JcXmlRpcRemoteLogClient', [fld(this, f_abeClientInformation)]), jm_get, [l_hashtable]))], [c(['JcThrowable'], l_e, [
                    do(rt(println, [str("Exception")])),
                    do(send(l_e, jm_printStackTrace, []))])], none)], [])], [])]).

