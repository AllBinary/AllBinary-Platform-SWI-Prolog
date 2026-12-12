% Generated Code Do Not Modify

jclass('JcHashtableUtil', 'JObject', [], [f_enumerationUtil = null], ['instance' = null], 'org.allbinary.util', class).

jmethod('JcHashtableUtil', s, jclinit, [],
    [nop,
        set(sf('JcHashtableUtil', 'instance'), new('JcHashtableUtil', []))]).

jmethod('JcHashtableUtil', s, jnew, [],
    [ret(alloc('JcHashtableUtil', jinit_JcHashtableUtil, [], false))]).

jmethod('JcHashtableUtil', i, jinit_JcHashtableUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_enumerationUtil), scall('JcEnumerationUtil', jm_getInstance, []))]).

    
jmethod('JcHashtableUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHashtableUtil', 'instance'))]).

    
jmethod('JcHashtableUtil', i, jm_putAll, [l_fromHashtable, l_hashtable],
    [nop,
        local(l_enumeration, send(l_fromHashtable, jm_keys, [])),
        local(l_keyCanBeNull, null),
        local(l_valueCanBeNull, null),
        while(send(fld(this, f_enumerationUtil), jm_hasMoreElements, [l_enumeration]), [
            set(l_keyCanBeNull, send(fld(this, f_enumerationUtil), jm_nextElement, [l_enumeration])),
            set(l_valueCanBeNull, send(l_hashtable, jm_get, [l_keyCanBeNull])),
            if(eq(l_valueCanBeNull, null), [], [
                do(send(l_hashtable, jm_put, [l_keyCanBeNull, l_valueCanBeNull]))])])]).

    
jmethod('JcHashtableUtil', i, jm_getKeysAsArray, [l_hashtable],
    [nop,
        local(l_objectArray, newarr([send(l_hashtable, jm_size, [])], null)),
        local(l_index, 0),
        local(l_enumeration, send(l_hashtable, jm_keys, [])),
        while(send(fld(this, f_enumerationUtil), jm_hasMoreElements, [l_enumeration]), [
            set(idx(l_objectArray, post(l_index, i, 1)), send(fld(this, f_enumerationUtil), jm_nextElement, [l_enumeration]))]),
        ret(l_objectArray)]).

    
jmethod('JcHashtableUtil', i, jm_getKeysAsList, [l_hashtable],
    [nop,
        local(l_list, new('JcBasicArrayListS', [send(l_hashtable, jm_size, [])])),
        local(l_enumeration, send(l_hashtable, jm_keys, [])),
        while(send(fld(this, f_enumerationUtil), jm_hasMoreElements, [l_enumeration]), [
            do(send(l_list, jm_add, [send(fld(this, f_enumerationUtil), jm_nextElement, [l_enumeration])]))]),
        ret(l_list)]).

