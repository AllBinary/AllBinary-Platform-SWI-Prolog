% Generated Code Do Not Modify

jclass('JcSpecial1GameInputProcessor', 'JcSpecialGameInputProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecial1GameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputProcessor', jclinit, []))]).

    
jmethod('JcSpecial1GameInputProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecial1GameInputProcessor', jinit_JcSpecial1GameInputProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecial1GameInputProcessor', i, jinit_JcSpecial1GameInputProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputProcessor', jinit_JcSpecialGameInputProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecial1GameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_collidableDestroyableDamageableLayer), jm_special1, [l_allbinaryLayerManager, l_gameKeyEvent]))]).

