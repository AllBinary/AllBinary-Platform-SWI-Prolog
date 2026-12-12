% Generated Code Do Not Modify

jclass('JcErrorData', 'JObject', [], [f_NAME = null, f_TEXT = null], ['instance' = null], 'org.allbinary.business.error', class).

jmethod('JcErrorData', s, jclinit, [],
    [nop,
        set(sf('JcErrorData', 'instance'), new('JcErrorData', []))]).

    
jmethod('JcErrorData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcErrorData', 'instance'))]).

    
jmethod('JcErrorData', s, jnew, [],
    [ret(alloc('JcErrorData', jinit_JcErrorData, [], false))]).

jmethod('JcErrorData', i, jinit_JcErrorData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "ERROR_NAME"),
        set(fld(this, f_TEXT), "ERROR_TEXT")]).

