% Generated Code Do Not Modify

jclass('JcCompositeSound', 'JcSound', [], [], [], 'org.allbinary.media.audio', class).

jmethod('JcCompositeSound', s, jclinit, [],
    [nop,
        do(scall('JcSound', jclinit, []))]).

    
jmethod('JcCompositeSound', s, jnew, [l_resource],
    [ret(alloc('JcCompositeSound', jinit_JcCompositeSound, [l_resource], false))]).

jmethod('JcCompositeSound', i, jinit_JcCompositeSound, [l_resource],
    [nop,
        do(nv(this, 'JcSound', jinit_JcSound, [l_resource]))]).

    
jmethod('JcCompositeSound', i, jm_init, [],
    [nop,
        do(send(this, jm_setPlayerP, [new('JcPlayerComposite', [scall('JcAllBinaryMediaManager', jm_createPlayer, [send(this, jm_getResource, [])]), 570])]))]).

