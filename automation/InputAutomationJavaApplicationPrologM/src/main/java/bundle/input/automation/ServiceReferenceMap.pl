% Generated Code Do Not Modify

jclass('JcServiceReferenceMap', 'JObject', ['JcMap'], [f_serviceReference = null], [], 'bundle.input.automation', class).

jmethod('JcServiceReferenceMap', s, jclinit, [],
    [nop]).

    
jmethod('JcServiceReferenceMap', s, jnew, [l_serviceReference],
    [ret(alloc('JcServiceReferenceMap', jinit_JcServiceReferenceMap, [l_serviceReference], false))]).

jmethod('JcServiceReferenceMap', i, jinit_JcServiceReferenceMap, [l_serviceReference],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_serviceReference), l_serviceReference)]).

    
jmethod('JcServiceReferenceMap', i, jm_size, [],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcServiceReferenceMap', i, jm_isEmpty, [],
    [nop,
        ret(false)]).

    
jmethod('JcServiceReferenceMap', i, jm_containsKey, [l_key],
    [nop,
        ret(false)]).

    
jmethod('JcServiceReferenceMap', i, jm_containsValue, [l_value],
    [nop,
        ret(false)]).

    
jmethod('JcServiceReferenceMap', i, jm_get, [l_key],
    [nop,
        ret(send(fld(this, f_serviceReference), jm_getProperty, [l_key]))]).

    
jmethod('JcServiceReferenceMap', i, jm_put, [l_key, l_value],
    [nop,
        ret(null)]).

    
jmethod('JcServiceReferenceMap', i, jm_remove, [l_key],
    [nop,
        ret(null)]).

    
jmethod('JcServiceReferenceMap', i, jm_putAll, [l_m],
    [nop]).

    
jmethod('JcServiceReferenceMap', i, jm_clear, [],
    [nop]).

    
jmethod('JcServiceReferenceMap', i, jm_keySet, [],
    [nop,
        local(l_keyStringArray, send(fld(this, f_serviceReference), jm_getPropertyKeys, [])),
        ret(null)]).

    
jmethod('JcServiceReferenceMap', i, jm_values, [],
    [nop,
        ret(null)]).

    
jmethod('JcServiceReferenceMap', i, jm_entrySet, [],
    [nop,
        ret(null)]).

    
jmethod('JcServiceReferenceMap', s, jm_toString, [l_map],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        ret(send(l_stringBuffer, jm_toString, []))]).

