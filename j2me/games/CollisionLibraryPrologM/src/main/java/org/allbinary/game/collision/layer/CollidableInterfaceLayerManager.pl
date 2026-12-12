% Generated Code Do Not Modify

jclass('JcCollidableInterfaceLayerManager', 'JcLayerManager', [], [], [], 'org.allbinary.game.collision.layer', class).

jmethod('JcCollidableInterfaceLayerManager', s, jclinit, [],
    [nop,
        do(scall('JcLayerManager', jclinit, []))]).

    
jmethod('JcCollidableInterfaceLayerManager', s, jnew, [],
    [ret(alloc('JcCollidableInterfaceLayerManager', jinit_JcCollidableInterfaceLayerManager, [], false))]).

jmethod('JcCollidableInterfaceLayerManager', i, jinit_JcCollidableInterfaceLayerManager, [],
    [nop,
        do(nv(this, 'JcLayerManager', jinit_JcLayerManager, [scall('JcLayerManagerNoDebug', jm_getInstance, [])]))]).

