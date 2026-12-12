% Generated Code Do Not Modify

jclass('JcOptimizedGameInputLayerProcessorForCollidableLayer', 'JcLayerProcessor', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcOptimizedGameInputLayerProcessorForCollidableLayer', s, jclinit, [],
    [nop,
        do(scall('JcLayerProcessor', jclinit, []))]).

    
jmethod('JcOptimizedGameInputLayerProcessorForCollidableLayer', s, jnew, [],
    [ret(alloc('JcOptimizedGameInputLayerProcessorForCollidableLayer', jinit_JcOptimizedGameInputLayerProcessorForCollidableLayer, [], false))]).

jmethod('JcOptimizedGameInputLayerProcessorForCollidableLayer', i, jinit_JcOptimizedGameInputLayerProcessorForCollidableLayer, [],
    [nop,
        do(nv(this, 'JcLayerProcessor', jinit_JcLayerProcessor, [new('JcOptimizedGameInputLayerManager', [])]))]).

    
jmethod('JcOptimizedGameInputLayerProcessorForCollidableLayer', i, jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_index],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager'))), and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerProcessor', jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_index]))], []),
        local(l_gameInputInterface, l_layerInterface),
        do(send(l_gameInputInterface, jm_processInput, [l_allBinaryLayerManager]))]).

    
jmethod('JcOptimizedGameInputLayerProcessorForCollidableLayer', i, jm_isProcessorLayer, [l_layerInterface],
    [nop,
        if(any([and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerProcessor', jm_isProcessorLayer, [l_layerInterface]))], []),
        if(send(l_layerInterface, jm_implmentsGameInputInterface, []), [
            ret(true)], [
            ret(false)])]).

