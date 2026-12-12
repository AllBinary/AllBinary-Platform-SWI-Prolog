% Generated Code Do Not Modify

jclass('JcCommandUriAction', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_hashtable = null], ['instance' = null], 'org.allbinary.content', class).

jmethod('JcCommandUriAction', s, jclinit, [],
    [nop,
        set(sf('JcCommandUriAction', 'instance'), new('JcCommandUriAction', []))]).

jmethod('JcCommandUriAction', s, jnew, [],
    [ret(alloc('JcCommandUriAction', jinit_JcCommandUriAction, [], false))]).

jmethod('JcCommandUriAction', i, jinit_JcCommandUriAction, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

    
jmethod('JcCommandUriAction', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCommandUriAction', 'instance'))]).

    
jmethod('JcCommandUriAction', i, jm_add, [l_command, l_url],
    [nop,
        do(send(fld(this, f_hashtable), jm_put, [l_command, l_url]))]).

    
jmethod('JcCommandUriAction', i, jm_process, [l_command],
    [nop,
        try([], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))])], none)]).

    
jmethod('JcCommandUriAction', i, jm_getIntent, [l_command],
    [nop,
        local(l_url, send(fld(this, f_hashtable), jm_get, [l_command])),
        ret(fld(this, f_intent))]).

