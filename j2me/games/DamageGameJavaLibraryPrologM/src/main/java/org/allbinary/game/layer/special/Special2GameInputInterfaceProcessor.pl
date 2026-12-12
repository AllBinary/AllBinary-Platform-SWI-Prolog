% Generated Code Do Not Modify

jclass('JcSpecial2GameInputInterfaceProcessor', 'JcSpecialGameInputInterfaceProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecial2GameInputInterfaceProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputInterfaceProcessor', jclinit, []))]).

    
jmethod('JcSpecial2GameInputInterfaceProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecial2GameInputInterfaceProcessor', jinit_JcSpecial2GameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecial2GameInputInterfaceProcessor', i, jinit_JcSpecial2GameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputInterfaceProcessor', jinit_JcSpecialGameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecial2GameInputInterfaceProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_specialGameInputInterface), jm_special2, [l_allbinaryLayerManager, l_gameKeyEvent]))]).

