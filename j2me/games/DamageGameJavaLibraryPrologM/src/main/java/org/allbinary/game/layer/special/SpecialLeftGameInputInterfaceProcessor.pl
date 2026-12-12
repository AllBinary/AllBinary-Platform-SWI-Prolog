% Generated Code Do Not Modify

jclass('JcSpecialLeftGameInputInterfaceProcessor', 'JcSpecialGameInputInterfaceProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecialLeftGameInputInterfaceProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputInterfaceProcessor', jclinit, []))]).

    
jmethod('JcSpecialLeftGameInputInterfaceProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecialLeftGameInputInterfaceProcessor', jinit_JcSpecialLeftGameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecialLeftGameInputInterfaceProcessor', i, jinit_JcSpecialLeftGameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputInterfaceProcessor', jinit_JcSpecialGameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecialLeftGameInputInterfaceProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_specialGameInputInterface), jm_left, []))]).

