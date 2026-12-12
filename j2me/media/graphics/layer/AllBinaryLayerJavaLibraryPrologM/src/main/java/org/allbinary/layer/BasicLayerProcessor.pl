% Generated Code Do Not Modify

jclass('JcBasicLayerProcessor', 'JObject', [], [f_logUtil = null, f_list = null], ['NULL_LAYER_PROCESSOR' = null], 'org.allbinary.layer', class).

jmethod('JcBasicLayerProcessor', s, jclinit, [],
    [nop,
        set(sf('JcBasicLayerProcessor', 'NULL_LAYER_PROCESSOR'), new('JcBasicLayerProcessor', []))]).

    
jmethod('JcBasicLayerProcessor', s, jnew, [],
    [ret(alloc('JcBasicLayerProcessor', jinit_JcBasicLayerProcessor, [], false))]).

jmethod('JcBasicLayerProcessor', i, jinit_JcBasicLayerProcessor, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcBasicLayerProcessor', i, jm_add, [l_layerInterface],
    [nop,
        if(not(send(fld(this, f_list), jm_contains, [l_layerInterface])), [
            do(send(fld(this, f_list), jm_add, [l_layerInterface]))], [])]).

    
jmethod('JcBasicLayerProcessor', i, jm_process, [l_allBinaryLayerManager],
    [nop,
        throw(new('JcException', [fld(scall('JcCommonStrings', jm_getInstance, []), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcBasicLayerProcessor', i, jm_getList, [],
    [nop,
        ret(fld(this, f_list))]).

