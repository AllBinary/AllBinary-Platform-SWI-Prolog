% Generated Code Do Not Modify

jclass('JcOptimizedArtificialIntelligenceLayerProcessorForCollidableLayer', 'JcLayerProcessor', [], [], [], 'org.allbinary.ai', class).

jmethod('JcOptimizedArtificialIntelligenceLayerProcessorForCollidableLayer', s, jclinit, [],
    [nop,
        do(scall('JcLayerProcessor', jclinit, []))]).

    
jmethod('JcOptimizedArtificialIntelligenceLayerProcessorForCollidableLayer', s, jnew, [],
    [ret(alloc('JcOptimizedArtificialIntelligenceLayerProcessorForCollidableLayer', jinit_JcOptimizedArtificialIntelligenceLayerProcessorForCollidableLayer, [], false))]).

jmethod('JcOptimizedArtificialIntelligenceLayerProcessorForCollidableLayer', i, jinit_JcOptimizedArtificialIntelligenceLayerProcessorForCollidableLayer, [],
    [nop,
        do(nv(this, 'JcLayerProcessor', jinit_JcLayerProcessor, [new('JcOptimizedArtificialIntelligenceLayerManager', [])]))]).

    
jmethod('JcOptimizedArtificialIntelligenceLayerProcessorForCollidableLayer', i, jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_index],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager'))), and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerProcessor', jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_index]))], []),
        local(l_artificialIntelligenceCompositeInterface, l_layerInterface),
        do(send(send(l_artificialIntelligenceCompositeInterface, jm_getArtificialIntelligenceInterface, []), jm_processAI, [l_allBinaryLayerManager]))]).

    
jmethod('JcOptimizedArtificialIntelligenceLayerProcessorForCollidableLayer', i, jm_isProcessorLayer, [l_layerInterface],
    [nop,
        if(any([and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerProcessor', jm_isProcessorLayer, [l_layerInterface]))], []),
        if(send(l_layerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, []), [
            ret(true)], [
            ret(false)])]).

