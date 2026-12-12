% Generated Code Do Not Modify

jclass('JcOptimizedGameInputLayerManager', 'JcLayerManager', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcOptimizedGameInputLayerManager', s, jclinit, [],
    [nop,
        do(scall('JcLayerManager', jclinit, []))]).

    
jmethod('JcOptimizedGameInputLayerManager', s, jnew, [],
    [ret(alloc('JcOptimizedGameInputLayerManager', jinit_JcOptimizedGameInputLayerManager, [], false))]).

jmethod('JcOptimizedGameInputLayerManager', i, jinit_JcOptimizedGameInputLayerManager, [],
    [nop,
        do(nv(this, 'JcLayerManager', jinit_JcLayerManager, [scall('JcLayerManagerNoDebug', jm_getInstance, [])]))]).

