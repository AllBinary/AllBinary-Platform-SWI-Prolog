% Generated Code Do Not Modify

jclass('JcThreedObjResources', 'JObject', [], [f_hashtable = null], ['instance' = null], 'org.platform', class).

jmethod('JcThreedObjResources', s, jclinit, [],
    [nop,
        set(sf('JcThreedObjResources', 'instance'), new('JcThreedObjResources', []))]).

jmethod('JcThreedObjResources', s, jnew, [],
    [ret(alloc('JcThreedObjResources', jinit_JcThreedObjResources, [], false))]).

jmethod('JcThreedObjResources', i, jinit_JcThreedObjResources, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

    
jmethod('JcThreedObjResources', s, jm_getInstance, [],
    [nop,
        ret(sf('JcThreedObjResources', 'instance'))]).

    
jmethod('JcThreedObjResources', i, jm_get, [l_resourceName],
    [nop,
        local(l_resourceName2, send(fld(this, f_hashtable), jm_get, [l_resourceName])),
        if(ne(l_resourceName2, null), [
            ret(l_resourceName2)], []),
        ret(l_resourceName)]).

