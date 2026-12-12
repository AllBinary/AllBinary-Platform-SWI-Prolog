% Generated Code Do Not Modify

jclass('JcExceptionUtil', 'JObject', [], [f_PRETEND_EXCEPTION = null], ['instance' = null], 'org.allbinary.logic.java.exception', class).

jmethod('JcExceptionUtil', s, jclinit, [],
    [nop,
        set(sf('JcExceptionUtil', 'instance'), new('JcExceptionUtil', []))]).

    
jmethod('JcExceptionUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcExceptionUtil', 'instance'))]).

    
jmethod('JcExceptionUtil', s, jnew, [],
    [ret(alloc('JcExceptionUtil', jinit_JcExceptionUtil, [], false))]).

jmethod('JcExceptionUtil', i, jinit_JcExceptionUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_PRETEND_EXCEPTION), new('JcException', ["Not Really An Exception"]))]).

    
jmethod('JcExceptionUtil', i, jm_getStackTrace, [l_e],
    [nop,
        throw(new('JcRuntimeException', []))]).

