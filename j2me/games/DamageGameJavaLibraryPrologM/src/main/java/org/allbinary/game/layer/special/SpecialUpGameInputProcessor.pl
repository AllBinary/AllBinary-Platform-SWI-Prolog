% Generated Code Do Not Modify

jclass('JcSpecialUpGameInputProcessor', 'JcSpecialGameInputProcessor', [], [], [], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecialUpGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSpecialGameInputProcessor', jclinit, []))]).

    
jmethod('JcSpecialUpGameInputProcessor', s, jnew, [l_collidableDestroyableDamageableLayer],
    [ret(alloc('JcSpecialUpGameInputProcessor', jinit_JcSpecialUpGameInputProcessor, [l_collidableDestroyableDamageableLayer], false))]).

jmethod('JcSpecialUpGameInputProcessor', i, jinit_JcSpecialUpGameInputProcessor, [l_collidableDestroyableDamageableLayer],
    [nop,
        do(nv(this, 'JcSpecialGameInputProcessor', jinit_JcSpecialGameInputProcessor, [l_collidableDestroyableDamageableLayer]))]).

    
jmethod('JcSpecialUpGameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_collidableDestroyableDamageableLayer), jm_up, []))]).

