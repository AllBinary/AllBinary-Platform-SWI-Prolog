% Generated Code Do Not Modify

jclass('JcSpecialUpGameInputInterfaceProcessor', 'JcSpecialGameInputInterfaceProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecialUpGameInputInterfaceProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputInterfaceProcessor', jclinit, []))]).

    
jmethod('JcSpecialUpGameInputInterfaceProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecialUpGameInputInterfaceProcessor', jinit_JcSpecialUpGameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecialUpGameInputInterfaceProcessor', i, jinit_JcSpecialUpGameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputInterfaceProcessor', jinit_JcSpecialGameInputInterfaceProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecialUpGameInputInterfaceProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_specialGameInputInterface), jm_up, []))]).

