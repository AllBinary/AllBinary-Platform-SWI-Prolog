% Generated Code Do Not Modify

jclass('JcJ2SEUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary', class).

jmethod('JcJ2SEUtil', s, jclinit, [],
    [nop,
        set(sf('JcJ2SEUtil', 'instance'), new('JcJ2SEUtil', []))]).

jmethod('JcJ2SEUtil', s, jnew, [],
    [ret(alloc('JcJ2SEUtil', jinit_JcJ2SEUtil, [], false))]).

jmethod('JcJ2SEUtil', i, jinit_JcJ2SEUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcJ2SEUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcJ2SEUtil', 'instance'))]).

    
jmethod('JcJ2SEUtil', i, jm_getHashMapAsArray, [l_hashMap],
    [nop,
        local(l_objectArray, send(send(l_hashMap, jm_keySet, []), jm_toArray, [])),
        ret(l_objectArray)]).

    
jmethod('JcJ2SEUtil', i, jm_getMapAsArray, [l_map],
    [nop,
        local(l_objectArray, send(send(l_map, jm_keySet, []), jm_toArray, [])),
        ret(l_objectArray)]).

    
jmethod('JcJ2SEUtil', i, jm_getSetAsArray, [l_set],
    [nop,
        local(l_objectArray, send(l_set, jm_toArray, [])),
        ret(l_objectArray)]).

