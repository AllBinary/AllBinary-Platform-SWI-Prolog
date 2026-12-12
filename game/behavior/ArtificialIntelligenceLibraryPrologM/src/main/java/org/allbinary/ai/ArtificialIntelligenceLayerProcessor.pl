% Generated Code Do Not Modify

jclass('JcArtificialIntelligenceLayerProcessor', 'JcLayerProcessor', [], [], [], 'org.allbinary.ai', class).

jmethod('JcArtificialIntelligenceLayerProcessor', s, jclinit, [],
    [nop,
        do(scall('JcLayerProcessor', jclinit, []))]).

    
jmethod('JcArtificialIntelligenceLayerProcessor', s, jnew, [],
    [ret(alloc('JcArtificialIntelligenceLayerProcessor', jinit_JcArtificialIntelligenceLayerProcessor, [], false))]).

jmethod('JcArtificialIntelligenceLayerProcessor', i, jinit_JcArtificialIntelligenceLayerProcessor, [],
    [nop,
        do(nv(this, 'JcLayerProcessor', jinit_JcLayerProcessor, [new('JcArtificialIntelligenceLayerManager', [])]))]).

    
jmethod('JcArtificialIntelligenceLayerProcessor', i, jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_index],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager'))), and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerProcessor', jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_index]))], []),
        local(l_artificialIntelligenceCompositeInterface, l_layerInterface),
        do(send(send(l_artificialIntelligenceCompositeInterface, jm_getArtificialIntelligenceInterface, []), jm_processAI, [l_allBinaryLayerManager]))]).

    
jmethod('JcArtificialIntelligenceLayerProcessor', i, jm_isProcessorLayer, [l_layerInterface],
    [nop,
        if(any([and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerProcessor', jm_isProcessorLayer, [l_layerInterface]))], []),
        if(send(l_layerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, []), [
            ret(true)], [
            ret(false)])]).

