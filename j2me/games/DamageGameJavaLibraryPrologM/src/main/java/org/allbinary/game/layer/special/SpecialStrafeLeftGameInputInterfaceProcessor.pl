% Generated Code Do Not Modify

jclass('JcSpecialStrafeLeftGameInputInterfaceProcessor', 'JcSpecialGameInputInterfaceProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecialStrafeLeftGameInputInterfaceProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputInterfaceProcessor', jclinit, []))]).

    
jmethod('JcSpecialStrafeLeftGameInputInterfaceProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecialStrafeLeftGameInputInterfaceProcessor', jinit_JcSpecialStrafeLeftGameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecialStrafeLeftGameInputInterfaceProcessor', i, jinit_JcSpecialStrafeLeftGameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputInterfaceProcessor', jinit_JcSpecialGameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecialStrafeLeftGameInputInterfaceProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_specialGameInputInterface), jm_strafeLeft, []))]).

