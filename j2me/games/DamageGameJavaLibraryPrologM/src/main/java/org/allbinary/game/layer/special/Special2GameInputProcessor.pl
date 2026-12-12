% Generated Code Do Not Modify

jclass('JcSpecial2GameInputProcessor', 'JcSpecialGameInputProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecial2GameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputProcessor', jclinit, []))]).

    
jmethod('JcSpecial2GameInputProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecial2GameInputProcessor', jinit_JcSpecial2GameInputProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecial2GameInputProcessor', i, jinit_JcSpecial2GameInputProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputProcessor', jinit_JcSpecialGameInputProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecial2GameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_collidableDestroyableDamageableLayer), jm_special2, [l_allbinaryLayerManager, l_gameKeyEvent]))]).

