% Generated Code Do Not Modify

jclass('JcOptimizedArtificialIntelligenceLayerManager', 'JcLayerManager', [], [], [], 'org.allbinary.ai', class).

jmethod('JcOptimizedArtificialIntelligenceLayerManager', s, jclinit, [],
    [nop,
        do(scall('JcLayerManager', jclinit, []))]).

    
jmethod('JcOptimizedArtificialIntelligenceLayerManager', s, jnew, [],
    [ret(alloc('JcOptimizedArtificialIntelligenceLayerManager', jinit_JcOptimizedArtificialIntelligenceLayerManager, [], false))]).

jmethod('JcOptimizedArtificialIntelligenceLayerManager', i, jinit_JcOptimizedArtificialIntelligenceLayerManager, [],
    [nop,
        do(nv(this, 'JcLayerManager', jinit_JcLayerManager, [scall('JcLayerManagerNoDebug', jm_getInstance, [])]))]).

