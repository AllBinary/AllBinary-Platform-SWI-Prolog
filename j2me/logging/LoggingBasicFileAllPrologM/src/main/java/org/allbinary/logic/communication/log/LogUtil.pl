% Generated Code Do Not Modify

jclass('JcLogUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.communication.log', class).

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
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLogUtil', i, jm_putL, [l_log],
    [nop,
        local(l_specialMessage, send(l_log, jm_getSpecialMessage, [])),
        local(l_anyType, send(l_log, jm_getObject, [])),
        local(l_functionName, send(l_log, jm_getFunctionName, [])),
        local(l_exception, send(l_log, jm_getThrowable, [])),
        do(send(this, jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception]))]).

    
jmethod('JcLogUtil', i, jm_putF, [l_specialMessage, l_anyType, l_functionName],
    [nop,
        do(scall('JcFileLog', jm_put, [l_specialMessage, l_anyType, l_functionName]))]).

    
jmethod('JcLogUtil', i, jm_putFS, [l_specialMessage, l_className, l_functionName],
    [nop,
        do(scall('JcFileLog', jm_put, [l_specialMessage, l_className, l_functionName]))]).

    
jmethod('JcLogUtil', i, jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        do(scall('JcFileLog', jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception]))]).

