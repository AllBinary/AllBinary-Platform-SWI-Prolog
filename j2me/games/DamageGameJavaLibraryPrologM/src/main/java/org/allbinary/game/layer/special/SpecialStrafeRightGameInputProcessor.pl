% Generated Code Do Not Modify

jclass('JcSpecialStrafeRightGameInputProcessor', 'JcSpecialGameInputProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecialStrafeRightGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputProcessor', jclinit, []))]).

    
jmethod('JcSpecialStrafeRightGameInputProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecialStrafeRightGameInputProcessor', jinit_JcSpecialStrafeRightGameInputProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecialStrafeRightGameInputProcessor', i, jinit_JcSpecialStrafeRightGameInputProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputProcessor', jinit_JcSpecialGameInputProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecialStrafeRightGameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_collidableDestroyableDamageableLayer), jm_strafeRight, []))]).

