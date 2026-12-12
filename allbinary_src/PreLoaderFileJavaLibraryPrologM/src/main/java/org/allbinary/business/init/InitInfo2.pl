% Generated Code Do Not Modify

jclass('JcInitInfo2', 'JObject', [], [f_directory = null], ['instance' = null], 'org.allbinary.business.init', class).

jmethod('JcInitInfo2', s, jclinit, [],
    [nop,
        set(sf('JcInitInfo2', 'instance'), new('JcInitInfo2', []))]).

jmethod('JcInitInfo2', s, jnew, [],
    [ret(alloc('JcInitInfo2', jinit_JcInitInfo2, [], false))]).

jmethod('JcInitInfo2', i, jinit_JcInitInfo2, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_directory), scall('JcDirectory', jm_getInstance, []))]).

    
jmethod('JcInitInfo2', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInitInfo2', 'instance'))]).

    
jmethod('JcInitInfo2', i, jm_isTestHtmlPathValid, [l_value],
    [nop,
        ret(send(fld(this, f_directory), jm_create, [l_value]))]).

    
jmethod('JcInitInfo2', i, jm_isMainPathValid, [l_value],
    [nop,
        ret(send(fld(this, f_directory), jm_create, [l_value]))]).

