% Generated Code Do Not Modify

jclass('JcExceptionUtil', 'JObject', [], [f_NONE = null], ['instance' = null, 'PRETEND_EXCEPTION' = null], 'org.allbinary.logic.java.exception', class).

jmethod('JcExceptionUtil', s, jclinit, [],
    [nop,
        set(sf('JcExceptionUtil', 'instance'), new('JcExceptionUtil', [])),
        set(sf('JcExceptionUtil', 'PRETEND_EXCEPTION'), new('JcException', ["Not Really An Exception"]))]).

    
jmethod('JcExceptionUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcExceptionUtil', 'instance'))]).

    
jmethod('JcExceptionUtil', s, jnew, [],
    [ret(alloc('JcExceptionUtil', jinit_JcExceptionUtil, [], false))]).

jmethod('JcExceptionUtil', i, jinit_JcExceptionUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NONE), "No Stack Trace")]).

    
jmethod('JcExceptionUtil', i, jm_getStackTrace, [l_e],
    [nop,
        if(ne(l_e, null), [
            local(l_byteArrayOutputStream, new('JcByteArrayOutputStream', [])),
            local(l_printStream, new('JcPrintStream', [l_byteArrayOutputStream])),
            do(send(l_e, jm_printStackTrace, [l_printStream])),
            local(l_output, send(l_byteArrayOutputStream, jm_toString, [])),
            ret(rt(newString, [l_output]))], []),
        ret(fld(this, f_NONE))]).

