% Generated Code Do Not Modify

jclass('JcHttpData', 'JObject', [], [f_EQUALS = null, f_PARAM_SEP = null, f_URL_PARAM_SEP = null, f_URL_LABEL = null], ['instance' = null], 'org.allbinary.logic.communication.http', class).

jmethod('JcHttpData', s, jclinit, [],
    [nop,
        set(sf('JcHttpData', 'instance'), new('JcHttpData', []))]).

    
jmethod('JcHttpData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHttpData', 'instance'))]).

    
jmethod('JcHttpData', s, jnew, [],
    [ret(alloc('JcHttpData', jinit_JcHttpData, [], false))]).

jmethod('JcHttpData', i, jinit_JcHttpData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_URL_LABEL), "Url: "),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_EQUALS), fld(l_commonSeps, f_EQUALS)),
        set(fld(this, f_PARAM_SEP), fld(l_commonSeps, f_AMPERSAND)),
        set(fld(this, f_URL_PARAM_SEP), fld(l_commonSeps, f_QUESTION))]).

