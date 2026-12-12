% Generated Code Do Not Modify

jclass('JcCommandUriAction', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.content', class).

jmethod('JcCommandUriAction', s, jclinit, [],
    [nop,
        set(sf('JcCommandUriAction', 'instance'), new('JcCommandUriAction', []))]).

jmethod('JcCommandUriAction', s, jnew, [],
    [ret(alloc('JcCommandUriAction', jinit_JcCommandUriAction, [], false))]).

jmethod('JcCommandUriAction', i, jinit_JcCommandUriAction, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCommandUriAction', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCommandUriAction', 'instance'))]).

    
jmethod('JcCommandUriAction', i, jm_add, [l_command, l_url],
    [nop]).

    
jmethod('JcCommandUriAction', i, jm_process, [l_command],
    [nop]).

