% Generated Code Do Not Modify

jclass('JcTickableLayerProcessor', 'JcLayerProcessor', [], [], [], 'org.allbinary.game.tick', class).

jmethod('JcTickableLayerProcessor', s, jclinit, [],
    [nop,
        do(scall('JcLayerProcessor', jclinit, []))]).

    
jmethod('JcTickableLayerProcessor', s, jnew, [],
    [ret(alloc('JcTickableLayerProcessor', jinit_JcTickableLayerProcessor, [], false))]).

jmethod('JcTickableLayerProcessor', i, jinit_JcTickableLayerProcessor, [],
    [nop,
        do(nv(this, 'JcLayerProcessor', jinit_JcLayerProcessor, [new('JcTickableLayerManager', [])]))]).

    
jmethod('JcTickableLayerProcessor', i, jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_index],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager'))), and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerProcessor', jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_index]))], []),
        local(l_tickableInterface, l_layerInterface),
        do(send(l_tickableInterface, jm_processTick, [l_allBinaryLayerManager]))]).

    
jmethod('JcTickableLayerProcessor', i, jm_isProcessorLayer, [l_layerInterface],
    [nop,
        if(any([and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerProcessor', jm_isProcessorLayer, [l_layerInterface]))], []),
        if(send(l_layerInterface, jm_implmentsTickableInterface, []), [
            ret(true)], [
            ret(false)])]).

