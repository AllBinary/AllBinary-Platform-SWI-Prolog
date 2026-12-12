% Generated Code Do Not Modify

jclass('JcSingleLayerLayerProcessor', 'JcLayerProcessor', [], [], [], 'org.allbinary.layer', class).

jmethod('JcSingleLayerLayerProcessor', s, jclinit, [],
    [nop,
        do(scall('JcLayerProcessor', jclinit, []))]).

    
jmethod('JcSingleLayerLayerProcessor', s, jnew, [],
    [ret(alloc('JcSingleLayerLayerProcessor', jinit_JcSingleLayerLayerProcessor, [], false))]).

jmethod('JcSingleLayerLayerProcessor', i, jinit_JcSingleLayerLayerProcessor, [],
    [nop,
        do(nv(this, 'JcLayerProcessor', jinit_JcLayerProcessor, [new('JcSingleLayerLayerManager', [])]))]).

    
jmethod('JcSingleLayerLayerProcessor', i, jm_process, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcLayerProcessor', jm_process, [l_allBinaryLayerManager]))], []),
        local(l_layerManager, send(this, jm_getLayerManager, [])),
        do(send(this, jm_processAt, [l_allBinaryLayerManager, send(l_layerManager, jm_getLayerAt, [0]), 0]))]).

