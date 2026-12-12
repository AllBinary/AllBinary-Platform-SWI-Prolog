% Generated Code Do Not Modify

jclass('JcSingleLayerLayerManager', 'JcLayerManager', [], [], [], 'org.allbinary.layer', class).

jmethod('JcSingleLayerLayerManager', s, jclinit, [],
    [nop,
        do(scall('JcLayerManager', jclinit, []))]).

    
jmethod('JcSingleLayerLayerManager', s, jnew, [],
    [ret(alloc('JcSingleLayerLayerManager', jinit_JcSingleLayerLayerManager, [], false))]).

jmethod('JcSingleLayerLayerManager', i, jinit_JcSingleLayerLayerManager, [],
    [nop,
        do(nv(this, 'JcLayerManager', jinit_JcLayerManager, [scall('JcLayerManagerNoDebug', jm_getInstance, [])]))]).

