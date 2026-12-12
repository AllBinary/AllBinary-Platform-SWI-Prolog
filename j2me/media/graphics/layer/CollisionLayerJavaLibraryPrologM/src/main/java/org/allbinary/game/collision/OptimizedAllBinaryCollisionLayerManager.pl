% Generated Code Do Not Modify

jclass('JcOptimizedAllBinaryCollisionLayerManager', 'JcLayerManager', [], [], [], 'org.allbinary.game.collision', class).

jmethod('JcOptimizedAllBinaryCollisionLayerManager', s, jclinit, [],
    [nop,
        do(scall('JcLayerManager', jclinit, []))]).

    
jmethod('JcOptimizedAllBinaryCollisionLayerManager', s, jnew, [],
    [ret(alloc('JcOptimizedAllBinaryCollisionLayerManager', jinit_JcOptimizedAllBinaryCollisionLayerManager, [], false))]).

jmethod('JcOptimizedAllBinaryCollisionLayerManager', i, jinit_JcOptimizedAllBinaryCollisionLayerManager, [],
    [nop,
        do(nv(this, 'JcLayerManager', jinit_JcLayerManager, [scall('JcLayerManagerNoDebug', jm_getInstance, [])]))]).

