% Generated Code Do Not Modify

jclass('JcLogFormatUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.communication.log', class).

jmethod('JcLogFormatUtil', s, jclinit, [],
    [nop,
        set(sf('JcLogFormatUtil', 'instance'), new('JcLogFormatUtil', []))]).

    
jmethod('JcLogFormatUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLogFormatUtil', 'instance'))]).

    
jmethod('JcLogFormatUtil', s, jnew, [],
    [ret(alloc('JcLogFormatUtil', jinit_JcLogFormatUtil, [], false))]).

jmethod('JcLogFormatUtil', i, jinit_JcLogFormatUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLogFormatUtil', i, jm_get, [l_className, l_functionName, l_specialMessage, l_exception],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLogFormatUtil', i, jm_getS, [l_className, l_functionName, l_specialMessage],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLogFormatUtil', i, jm_getO, [l_exception],
    [nop,
        throw(new('JcRuntimeException', []))]).

