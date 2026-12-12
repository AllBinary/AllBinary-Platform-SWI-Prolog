% Generated Code Do Not Modify

jclass('JcLayerInterfaceFactory', 'JObject', [], [f_logUtil = null, f_list = null, f_HASHTABLE_LABEL = null], ['SINGLETON' = null], 'org.allbinary.layer', class).

jmethod('JcLayerInterfaceFactory', s, jclinit, [],
    [nop,
        set(sf('JcLayerInterfaceFactory', 'SINGLETON'), new('JcLayerInterfaceFactory', []))]).

jmethod('JcLayerInterfaceFactory', s, jnew, [],
    [ret(alloc('JcLayerInterfaceFactory', jinit_JcLayerInterfaceFactory, [], false))]).

jmethod('JcLayerInterfaceFactory', i, jinit_JcLayerInterfaceFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_list), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])),
        set(fld(this, f_HASHTABLE_LABEL), "Hashtable: ")]).

    
jmethod('JcLayerInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLayerInterfaceFactory', 'SINGLETON'))]).

    
jmethod('JcLayerInterfaceFactory', i, jm_init, [],
    [nop,
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcLayerInterfaceFactory', i, jm_getNexInstance, [l_hashtable, l_x, l_y, l_z],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_HASHTABLE_LABEL)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_hashtable])]), jm_toString, []), this, fld(l_commonStrings, f_GET_INSTANCE)])),
        local(l_typeInteger, send(l_hashtable, jm_get, [sf('JcLayer', 'ID')])),
        local(l_layerInterfaceFactoryInterface, idx(fld(fld(this, f_list), f_objectArray), bin(i, sub, send(l_typeInteger, jm_intValue, []), 1))),
        ret(send(l_layerInterfaceFactoryInterface, jm_getNextInstance, [l_hashtable, l_x, l_y, l_z]))]).

    
jmethod('JcLayerInterfaceFactory', i, jm_add, [l_layerInterfaceFactoryInterface],
    [nop,
        do(send(fld(this, f_list), jm_add, [l_layerInterfaceFactoryInterface]))]).

