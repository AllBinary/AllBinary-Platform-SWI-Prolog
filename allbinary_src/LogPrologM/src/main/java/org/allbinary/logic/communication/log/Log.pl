% Generated Code Do Not Modify

jclass('JcLog', 'JObject', [], [f_logFormatUtil = null, f_specialMessage = null, f_anyType = null, f_functionName = null, f_exception = null], [], 'org.allbinary.logic.communication.log', class).

jmethod('JcLog', s, jclinit, [],
    [nop]).

    
jmethod('JcLog', s, jnew, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [ret(alloc('JcLog', jinit_JcLog, [l_specialMessage, l_anyType, l_functionName, l_exception], false))]).

jmethod('JcLog', i, jinit_JcLog, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logFormatUtil), scall('JcLogFormatUtil', jm_getInstance, [])),
        set(fld(this, f_specialMessage), l_specialMessage),
        set(fld(this, f_anyType), l_anyType),
        set(fld(this, f_functionName), l_functionName),
        set(fld(this, f_exception), l_exception)]).

    
jmethod('JcLog', i, jm_getSpecialMessage, [],
    [nop,
        ret(fld(this, f_specialMessage))]).

    
jmethod('JcLog', i, jm_getObject, [],
    [nop,
        ret(fld(this, f_anyType))]).

    
jmethod('JcLog', i, jm_getFunctionName, [],
    [nop,
        ret(fld(this, f_functionName))]).

    
jmethod('JcLog', i, jm_getThrowable, [],
    [nop,
        ret(fld(this, f_exception))]).

    
jmethod('JcLog', i, jm_toString, [],
    [nop,
        local(l_className, fld(scall('JcCommonStrings', jm_getInstance, []), f_EMPTY)),
        local(l_clazz, send(fld(this, f_anyType), jm_getClass, [])),
        if(ne(send(l_clazz, jm_getName, []), null), [
            set(l_className, send(l_clazz, jm_getName, []))], []),
        ret(send(fld(this, f_logFormatUtil), jm_get, [l_className, fld(this, f_functionName), fld(this, f_specialMessage), fld(this, f_exception)]))]).

