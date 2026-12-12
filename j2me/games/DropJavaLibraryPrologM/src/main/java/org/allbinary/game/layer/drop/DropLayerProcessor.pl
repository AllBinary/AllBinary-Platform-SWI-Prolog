% Generated Code Do Not Modify

jclass('JcDropLayerProcessor', 'JcBasicLayerProcessor', [], [], ['LAYER_PROCESSOR' = null], 'org.allbinary.game.layer.drop', class).

jmethod('JcDropLayerProcessor', s, jclinit, [],
    [nop,
        do(scall('JcBasicLayerProcessor', jclinit, [])),
        set(sf('JcDropLayerProcessor', 'LAYER_PROCESSOR'), new('JcDropLayerProcessor', []))]).

    
jmethod('JcDropLayerProcessor', s, jnew, [],
    [ret(alloc('JcDropLayerProcessor', jinit_JcDropLayerProcessor, [], false))]).

jmethod('JcDropLayerProcessor', i, jinit_JcDropLayerProcessor, [],
    [nop,
        do(nv(this, 'JcBasicLayerProcessor', jinit_JcBasicLayerProcessor, []))]).

    
jmethod('JcDropLayerProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDropLayerProcessor', 'LAYER_PROCESSOR'))]).

    
jmethod('JcDropLayerProcessor', i, jm_process, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicLayerProcessor', jm_process, [l_allBinaryLayerManager]))], []),
        local(l_list, send(this, jm_getList, [])),
        local(l_size, send(l_list, jm_size, [])),
        local(l_layerInterface, null),
        local(l_dropLayerInterface, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_layerInterface, idx(fld(l_list, f_objectArray), l_index)),
            set(l_dropLayerInterface, l_layerInterface),
            set(l_layerInterface, send(l_dropLayerInterface, jm_getDroppedLayer, [])),
            do(send(l_allBinaryLayerManager, jm_append, [l_layerInterface]))]),
        do(send(l_list, jm_clear, []))]).

