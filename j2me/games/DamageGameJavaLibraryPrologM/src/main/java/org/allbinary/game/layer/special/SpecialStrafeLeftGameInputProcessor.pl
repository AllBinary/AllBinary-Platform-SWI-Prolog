% Generated Code Do Not Modify

jclass('JcSpecialStrafeLeftGameInputProcessor', 'JcSpecialGameInputProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecialStrafeLeftGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputProcessor', jclinit, []))]).

    
jmethod('JcSpecialStrafeLeftGameInputProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecialStrafeLeftGameInputProcessor', jinit_JcSpecialStrafeLeftGameInputProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecialStrafeLeftGameInputProcessor', i, jinit_JcSpecialStrafeLeftGameInputProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputProcessor', jinit_JcSpecialGameInputProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecialStrafeLeftGameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_collidableDestroyableDamageableLayer), jm_strafeLeft, []))]).

