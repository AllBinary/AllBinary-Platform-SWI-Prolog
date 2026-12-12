% Generated Code Do Not Modify

jclass('JcTickableLayerManager', 'JcLayerManager', [], [], [], 'org.allbinary.game.tick', class).

jmethod('JcTickableLayerManager', s, jclinit, [],
    [nop,
        do(scall('JcLayerManager', jclinit, []))]).

    
jmethod('JcTickableLayerManager', s, jnew, [],
    [ret(alloc('JcTickableLayerManager', jinit_JcTickableLayerManager, [], false))]).

jmethod('JcTickableLayerManager', i, jinit_JcTickableLayerManager, [],
    [nop,
        do(nv(this, 'JcLayerManager', jinit_JcLayerManager, [scall('JcLayerManagerNoDebug', jm_getInstance, [])]))]).

