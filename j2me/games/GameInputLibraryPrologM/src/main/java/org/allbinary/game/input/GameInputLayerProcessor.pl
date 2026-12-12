% Generated Code Do Not Modify

jclass('JcGameInputLayerProcessor', 'JcLayerProcessor', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcGameInputLayerProcessor', s, jclinit, [],
    [nop,
        do(scall('JcLayerProcessor', jclinit, []))]).

    
jmethod('JcGameInputLayerProcessor', s, jnew, [],
    [ret(alloc('JcGameInputLayerProcessor', jinit_JcGameInputLayerProcessor, [], false))]).

jmethod('JcGameInputLayerProcessor', i, jinit_JcGameInputLayerProcessor, [],
    [nop,
        do(nv(this, 'JcLayerProcessor', jinit_JcLayerProcessor, [new('JcGameInputLayerManager', [])]))]).

    
jmethod('JcGameInputLayerProcessor', i, jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_index],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager'))), and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerProcessor', jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_index]))], []),
        local(l_gameInputInterface, l_layerInterface),
        do(send(l_gameInputInterface, jm_processInput, [l_allBinaryLayerManager]))]).

    
jmethod('JcGameInputLayerProcessor', i, jm_isProcessorLayer, [l_layerInterface],
    [nop,
        if(any([and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerProcessor', jm_isProcessorLayer, [l_layerInterface]))], []),
        if(send(l_layerInterface, jm_implmentsGameInputInterface, []), [
            ret(true)], [
            ret(false)])]).

