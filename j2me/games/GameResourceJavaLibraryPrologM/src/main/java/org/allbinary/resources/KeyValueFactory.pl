% Generated Code Do Not Modify

jclass('JcKeyValueFactory', 'JObject', [], [f_MAP = null], ['instance' = null], 'org.allbinary.resources', class).

jmethod('JcKeyValueFactory', s, jclinit, [],
    [nop,
        set(sf('JcKeyValueFactory', 'instance'), new('JcKeyValueFactory', []))]).

jmethod('JcKeyValueFactory', s, jnew, [],
    [ret(alloc('JcKeyValueFactory', jinit_JcKeyValueFactory, [], false))]).

jmethod('JcKeyValueFactory', i, jinit_JcKeyValueFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_MAP), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

    
jmethod('JcKeyValueFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcKeyValueFactory', 'instance'))]).

    
jmethod('JcKeyValueFactory', i, jm_get, [l_key],
    [nop,
        if(not(send(fld(this, f_MAP), jm_containsKey, [l_key])), [
            ret(l_key)], []),
        ret(send(fld(this, f_MAP), jm_get, [l_key]))]).

