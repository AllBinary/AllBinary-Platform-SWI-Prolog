% Generated Code Do Not Modify

jclass('JcGameInputLayerManager', 'JcLayerManager', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcGameInputLayerManager', s, jclinit, [],
    [nop,
        do(scall('JcLayerManager', jclinit, []))]).

    
jmethod('JcGameInputLayerManager', s, jnew, [],
    [ret(alloc('JcGameInputLayerManager', jinit_JcGameInputLayerManager, [], false))]).

jmethod('JcGameInputLayerManager', i, jinit_JcGameInputLayerManager, [],
    [nop,
        do(nv(this, 'JcLayerManager', jinit_JcLayerManager, [scall('JcLayerManagerNoDebug', jm_getInstance, [])]))]).

