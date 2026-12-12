% Generated Code Do Not Modify

jclass('JcSpecial4GameInputProcessor', 'JcSpecialGameInputProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecial4GameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputProcessor', jclinit, []))]).

    
jmethod('JcSpecial4GameInputProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecial4GameInputProcessor', jinit_JcSpecial4GameInputProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecial4GameInputProcessor', i, jinit_JcSpecial4GameInputProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputProcessor', jinit_JcSpecialGameInputProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecial4GameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_collidableDestroyableDamageableLayer), jm_special4, [l_allbinaryLayerManager, l_gameKeyEvent]))]).

