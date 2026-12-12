% Generated Code Do Not Modify

jclass('JcSpecialDownGameInputInterfaceProcessor', 'JcSpecialGameInputInterfaceProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecialDownGameInputInterfaceProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputInterfaceProcessor', jclinit, []))]).

    
jmethod('JcSpecialDownGameInputInterfaceProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecialDownGameInputInterfaceProcessor', jinit_JcSpecialDownGameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecialDownGameInputInterfaceProcessor', i, jinit_JcSpecialDownGameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputInterfaceProcessor', jinit_JcSpecialGameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecialDownGameInputInterfaceProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_specialGameInputInterface), jm_down, []))]).

