% Generated Code Do Not Modify

jclass('JcArtificialIntelligenceLayerManager', 'JcLayerManager', [], [], [], 'org.allbinary.ai', class).

jmethod('JcArtificialIntelligenceLayerManager', s, jclinit, [],
    [nop,
        do(scall('JcLayerManager', jclinit, []))]).

    
jmethod('JcArtificialIntelligenceLayerManager', s, jnew, [],
    [ret(alloc('JcArtificialIntelligenceLayerManager', jinit_JcArtificialIntelligenceLayerManager, [], false))]).

jmethod('JcArtificialIntelligenceLayerManager', i, jinit_JcArtificialIntelligenceLayerManager, [],
    [nop,
        do(nv(this, 'JcLayerManager', jinit_JcLayerManager, [scall('JcLayerManagerNoDebug', jm_getInstance, [])]))]).

