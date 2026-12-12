% Generated Code Do Not Modify

jclass('JcLayerProcessor', 'JObject', ['JcLayerProcessorInterface'], [f_commonStrings = null, f_layerManager = null], [], 'org.allbinary.layer', class).

jmethod('JcLayerProcessor', s, jclinit, [],
    [nop]).

    
jmethod('JcLayerProcessor', s, jnew, [l_layerManager],
    [ret(alloc('JcLayerProcessor', jinit_JcLayerProcessor, [l_layerManager], false))]).

jmethod('JcLayerProcessor', i, jinit_JcLayerProcessor, [l_layerManager],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_layerManager), l_layerManager)]).

    
jmethod('JcLayerProcessor', i, jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_index],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcLayerProcessor', i, jm_isProcessorLayer, [l_layerInterface],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcLayerProcessor', i, jm_getLayerManager, [],
    [nop,
        ret(fld(this, f_layerManager))]).

    
jmethod('JcLayerProcessor', i, jm_process, [l_allBinaryLayerManager],
    [nop,
        local(l_layerManager, send(this, jm_getLayerManager, [])),
        local(l_size, send(l_layerManager, jm_getSize, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(this, jm_processAt, [l_allBinaryLayerManager, send(l_layerManager, jm_getLayerAt, [l_index]), l_index]))])]).

