% Generated Code Do Not Modify

jclass('JcOptimizedTickableLayerManager', 'JcLayerManager', [], [], [], 'org.allbinary.game.tick', class).

jmethod('JcOptimizedTickableLayerManager', s, jclinit, [],
    [nop,
        do(scall('JcLayerManager', jclinit, []))]).

    
jmethod('JcOptimizedTickableLayerManager', s, jnew, [],
    [ret(alloc('JcOptimizedTickableLayerManager', jinit_JcOptimizedTickableLayerManager, [], false))]).

jmethod('JcOptimizedTickableLayerManager', i, jinit_JcOptimizedTickableLayerManager, [],
    [nop,
        do(nv(this, 'JcLayerManager', jinit_JcLayerManager, [scall('JcLayerManagerNoDebug', jm_getInstance, [])]))]).

