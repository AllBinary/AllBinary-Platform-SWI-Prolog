% Generated Code Do Not Modify

jclass('JcLevelLayersFinder', 'JObject', [], [f_enumerationUtil = null], ['instance' = null], 'org.allbinary.game.layer', class).

jmethod('JcLevelLayersFinder', s, jclinit, [],
    [nop,
        set(sf('JcLevelLayersFinder', 'instance'), new('JcLevelLayersFinder', []))]).

jmethod('JcLevelLayersFinder', s, jnew, [],
    [ret(alloc('JcLevelLayersFinder', jinit_JcLevelLayersFinder, [], false))]).

jmethod('JcLevelLayersFinder', i, jinit_JcLevelLayersFinder, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_enumerationUtil), scall('JcEnumerationUtil', jm_getInstance, []))]).

    
jmethod('JcLevelLayersFinder', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLevelLayersFinder', 'instance'))]).

    
jmethod('JcLevelLayersFinder', i, jm_get, [l_hashtable],
    [nop,
        local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
        local(l_list, new('JcBasicArrayListD', [])),
        local(l_enumeration, send(l_hashtable, jm_keys, [])),
        local(l_layerHashtableCanBeNull, null),
        local(l_integerCanBeNull, null),
        local(l_cachedIntegerCanBeNull, null),
        while(send(fld(this, f_enumerationUtil), jm_hasMoreElements, [l_enumeration]), [
            set(l_layerHashtableCanBeNull, send(l_hashtable, jm_get, [send(fld(this, f_enumerationUtil), jm_nextElement, [l_enumeration])])),
            set(l_integerCanBeNull, send(l_layerHashtableCanBeNull, jm_get, [sf('JcLayer', 'ID')])),
            set(l_cachedIntegerCanBeNull, send(l_smallIntegerSingletonFactory, jm_getAt, [send(l_integerCanBeNull, jm_intValue, [])])),
            if(not(send(l_list, jm_contains, [l_cachedIntegerCanBeNull])), [
                do(send(l_list, jm_add, [l_cachedIntegerCanBeNull]))], [])]),
        ret(l_list)]).

