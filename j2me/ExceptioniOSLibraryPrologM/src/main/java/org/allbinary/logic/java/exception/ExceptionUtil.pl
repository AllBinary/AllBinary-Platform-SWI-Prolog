% Generated Code Do Not Modify

jclass('JcExceptionUtil', 'JObject', [], [f_PRETEND_EXCEPTION = null, f_NONE = null], ['instance' = null], 'org.allbinary.logic.java.exception', class).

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
        set(fld(this, f_PRETEND_EXCEPTION), new('JcException', ["Not Really An Exception"])),
        set(fld(this, f_NONE), "No Stack Trace")]).

    
jmethod('JcExceptionUtil', i, jm_getStackTrace, [l_e],
    [nop,
        local(l_bs, new('JcByteArrayOutputStream', [])),
        do(send(l_e, jm_printStackTrace, [])),
        local(l_output, send(l_bs, jm_toString, [])),
        if(ne(l_output, null), [
            ret(rt(newString, [l_output]))], []),
        ret(fld(this, f_NONE))]).

