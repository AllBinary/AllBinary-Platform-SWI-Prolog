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
        do(scall('JcPreLogUtil', jm_putOE, [l_specialMessage, l_anyType, l_functionName, fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)]))]).

    
jmethod('JcPreLogUtil', s, jm_putOE, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        local(l_className, fld(scall('JcCommonStrings', jm_getInstance, []), f_EMPTY)),
        if(ne(send(send(l_anyType, jm_getClass, []), jm_getName, []), null), [
            set(l_className, rt(newString, [send(send(l_anyType, jm_getClass, []), jm_getName, [])]))], []),
        local(l_message, send(scall('JcLogFormatUtil', jm_getInstance, []), jm_get, [l_className, l_functionName, l_specialMessage, l_exception])),
        do(rt(print, [str(sf('JcPreLogUtil', 'LOG_SUCCESS'))])),
        do(rt(println, [str(l_message)]))]).

    
jmethod('JcPreLogUtil', s, jm_putS, [l_specialMessage, l_className, l_functionName],
    [nop,
        do(scall('JcPreLogUtil', jm_putSE, [l_specialMessage, l_className, l_functionName, fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)]))]).

    
jmethod('JcPreLogUtil', s, jm_putSE, [l_specialMessage, l_className, l_functionName, l_exception],
    [nop,
        local(l_message, send(scall('JcLogFormatUtil', jm_getInstance, []), jm_get, [l_className, l_functionName, l_specialMessage, l_exception])),
        do(rt(print, [str(sf('JcPreLogUtil', 'LOG_SUCCESS'))])),
        do(rt(println, [str(l_message)]))]).

    
jmethod('JcPreLogUtil', s, jm_getClassName, [l_anyType],
    [nop,
        ret(send(send(l_anyType, jm_getClass, []), jm_getName, []))]).

